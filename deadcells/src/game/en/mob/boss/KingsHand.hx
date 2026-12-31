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

class KingsHand extends en.mob.Boss implements en.interfaces.BossRushEntity {
    @:generated public static var __eclids: Array<Int> = [50208, 44161, 32068, 38538];

    @:s public var stompStart: Float = -1.0;
    @:s public var stompLeft: Float = -1.0;
    @:s public var stompRight: Float = -1.0;
    @:s public var stompY: Int = -1;
    @:s public var combatPhase: Int = 0;
    @:s public var lastActions: haxe.ds.Vector<en.mob.boss.KHAction>;
    @:s public var action: en.mob.boss.KHAction;
    @:s public var curActionTimeF: Float = 0.0;
    @:s public var shieldChargeCpt: Int = 0;
    @:s public var bossRushModifiers: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; };
    public var headPoint: tool.FPoint;
    public var playZone: Platform;
    public var scarf: tool.ScarfSegment.ScarfManager;
    public var sbFx: HSpriteBatch;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "KingsHand", dmgTier, lifeTier);
        this.allowHitOverlapAnims = false;
        this.hei = 79.19999999999999;
        this.radius = 21.6;
        this.setAction(en.mob.boss.KHAction.KH_HeavyCC);
        var lastActions: Array<en.mob.boss.KHAction> = ([] : Array<en.mob.boss.KHAction>);
        lastActions[1] = null;
        this.lastActions = cast lastActions;
        this.offsetCamY = -96;
        this.lootDropDelay = 1.5;
        super.setAffectResist(15, 0.66);
        super.setAffectResist(23, 0.7);
        super.setAffectResist(46, 0.7);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(8, 1.0);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(157286400, 99999.0 * this.cd.baseFps, false);
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 56619) : Array<en.ltrap.UnstablePF>)) {
            var n: Int;
            if (e._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var cellToRoom: Int = (eCx >= 0 && eCx < levelMap.wid && eCy >= 0 && eCy < levelMap.hei ? levelMap.cellToRoom[eCx + eCy * levelMap.wid] : -1);
                n = cellToRoom;
            }
            var n2: Int;
            if (this._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom2: Int = (cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei ? levelMap2.cellToRoom[cx2 + cy2 * levelMap2.wid] : -1);
                n2 = cellToRoom2;
            }
            if (n == n2) {
                e.beforeOpenS = 0.55;
                e.openedDurationS = 5.5;
            }
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        var armoryUnlocked: Bool = user.itemMeta.hasUnlockedItem("ArmoryUnlock");
        var bossCellGreaterThanOne: Bool = pr.Game.ME.user.br_numActivated() >= 1;
        if (bossCellGreaterThanOne && !armoryUnlocked) {
            super.addToLoot(LootType.Blueprint("ArmoryUnlock"));
        }
        var user2: User = (this._level == null ? null : this._level.game.user);
        var story2: tool.StoryManager = user2.story;
        var counter: Null<Int> = (story2.counters.exists("kingKilled") ? story2.counters.get("kingKilled") : 0);
        if (counter != 1) {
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
        var user3: User = (this._level == null ? null : this._level.game.user);
        var story3: tool.StoryManager = user3.story;
        var counter2: Null<Int> = (story3.counters.exists("metHotK") ? story3.counters.get("metHotK") : 0);
        if (counter2 != 1) {
            var user4: User = (this._level == null ? null : this._level.game.user);
            user4.story.counters.set("metHotK", 1);
        }
        this.bossRushModifiers = { enabled: false, hasShockers: false, chargeChainAttack: false, stompChain: 0, stompChainNumber: -1, tougherElitePhase: false };
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.boss.KingsHand {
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
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_hotk1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_hotk2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_hotk3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_hotk4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_hotk5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_hotk6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_hotk7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_hotk8.wav", hxd.res.Sound); }) : hxd.res.Sound));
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
        this.spr.get_anim().registerStateAnim(super.getOldSkillInfos("parry").chargeAnim, 13, null, () -> this.cd.fastCheck.exists(1843396608));
        this.spr.get_anim().registerStateAnim("runShield", 12, null, function(): Bool {
        if (this.cd.fastCheck.exists(134217728)) {
            return !this.cd.fastCheck.exists(1845493760);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("summon", 11, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap4: LevelMap;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                levelMap2 = (this._level == null ? null : this._level.map);
                if (levelMap2.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap3 = (this._level == null ? null : this._level.map);
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap4 = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap4 = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        return !flag;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 8, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap5: LevelMap;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap6: LevelMap;
        if (this._level != null) {
            levelMap = (this._level == null ? null : this._level.map);
            if (levelMap != null) {
                levelMap5 = (this._level == null ? null : this._level.map);
                if (levelMap5.hasColl(this.cx, this.cy + 1)) {
                    arg0Yr = this.yr;
                    levelMap3 = (this._level == null ? null : this._level.map);
                    groundYr = levelMap3.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (arg0Yr >= groundYr && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            levelMap6 = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap6.wid && this.cy >= 0 && this.cy < levelMap6.hei && levelMap6.collisions[this.cx + this.cy * levelMap6.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        levelMap6 = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap6.wid && this.cy >= 0 && this.cy < levelMap6.hei && levelMap6.collisions[this.cx + this.cy * levelMap6.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("runShieldLoad", 2, null, () -> this.cd.fastCheck.exists(1845493760));
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value = ["land"];
        var list: Array<String> = ["idle"];
        for (item in value) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
        var anim2: AnimManager = this.spr.get_anim();
        var value2 = ["stomp"];
        var list2: Array<String> = ["idle", "walk"];
        for (item3 in value2) {
            for (item4 in list2) {
                anim2.registerTransition(item3, item4, "stompIdle", 1.0, false, null);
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
        this.animationTracks = Assets.getAnimationTracks(({ var loader = hxd.Res.get_loader(); loader.loadCache("atlas/HotK_tracks.json", hxd.res.Resource); }));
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
        if (this.scarf != null) {
            this.scarf.dispose();
        }
        this.scarf = tool.ScarfSegment.ScarfManager.create(this, "KingsHandBoss");
        for (s in this.scarf.scarfs) {
            for (seg in (cast s.segs : Array<tool.Cooldown.ScarfSegment>)) {
                var segSpr: HSpriteBE;
                segSpr = seg.spr;
                var pivot: SpritePivot;
                pivot = segSpr.pivot;
                pivot.centerFactorX = 0.2;
                pivot.centerFactorY = 0.5;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                segSpr.updateTile();
            }
        }
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("ccCircle1");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        var a: tool.Area = new tool.Area(cast(inf.props.distance, Float) * 24.0, 36.0);
        a.setRelativePos(this, a.widPx * 0.5, 0.0);
        atk.areas.push(a);
        atk.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
            atk.playChargeSfx(null, null);
            return;
        };
        atk.dynOnAttackAnim = () -> {
            this.spr.get_anim().play(inf.execAnim, null, null);
            atk.playReleaseSfx(null, null);
            return;
        };
        atk.dynOnChargeComplete = function():Void {
            this.pushScarf(-this.dir * 2);
            this.bump(this.dir * cast(inf.props.move, Float), 0.0, true);
            if (ui.Console.ME.flags.exists("area") && atk.chargeArea != null) {
                pr.Game.ME.curLevel.fx.debugArea(atk.chargeArea, 16711680);
            }
            var a: tool.Area = new tool.Area(cast(inf.props.distance, Float) * 24.0, 36.0);
            a.setRelativePos(this, -a.widPx * 0.5, 0.0);
            this.delayedHit(atk, a, function(atk: Entity) {
                var n2: Int;
                this.pushScarf(this.dir);
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, atk);
                atk.bump((atk==null ? this.dir : ((this.cx+this.xr)*24.0 > (atk.cx+atk.xr)*24.0  ? -1:1))*cast(inf.props.bump, Float)*(a.isSuccess()?1.0:0.6),0.2,null);
            }, cast(inf.props.triggerDelay, Float));
            var oldSkill: OldSkill = this.getOldSkill("ccCircle2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "ccCircle2";
            }
            var downcast: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast, false, null);
        };
        atk.dynOnTouchEntity = (this_) -> {
            var n3: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf.power, null, this_);
            this_.bump((this_==null ? this.dir : ((this.cx+this.xr)*24.0 > (this_.cx+this_.xr)*24.0  ? -1:1))*cast(inf.props.bump, Float)*(a.isSuccess()?1.0:0.6),0.2,null);
            return;
        };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("ccCircle2");
        var atk1: tool.skill.OldMobSkill = super.createOldMobSkill(inf1);
        a = new tool.Area(cast(inf1.props.distance, Float) * 24.0, 36.0);
        a.setRelativePos(this, a.widPx * 0.5, 0.0);
        atk1.areas.push(a);
        atk1.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
            atk1.playChargeSfx(null, null);
            return;
        };
        atk1.dynOnAttackAnim = () -> {
            this.spr.get_anim().play(inf1.execAnim, null, null);
            atk1.playReleaseSfx(null, null);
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
            var n3: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf1.power, null, inf);
            inf.bump((inf==null ? this.dir : ((this.cx+this.xr)*24.0 > (inf.cx+inf.xr)*24.0  ? -1:1))*cast(inf1.props.bump, Float)*(a.isSuccess()?1.0:0.6),0.2,null);
            return;
        };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("ccHeavy1");
        var atk2: tool.skill.OldMobSkill = super.createOldMobSkill(inf2);
        var area: tool.Area = new tool.Area(cast(inf2.props.distance, Float) * 24.0, cast(inf2.props.height, Float) * 24.0);
        area.setRelativePos(this, area.widPx * 0.5, -area.heiPx * 0.2);
        atk2.areas.push(area);
        atk2.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
            atk2.playChargeSfx(null, null);
            this.pushScarf(-this.dir);
            return;
        };
        atk2.dynOnAttackAnim = () -> {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkD", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk2.getCastSpeed());
            this.spr.get_anim().play(inf2.execAnim, null, null);
            atk2.playReleaseSfx(null, null);
            return;
        };
        atk2.dynOnChargeComplete = function() {
            this.resetAction();
            this.pushScarf(-this.dir * 2);
        };
        atk2.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf2.power, null, inf);
        };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("ccStomp1");
        var atk3: tool.skill.OldMobSkill = super.createOldMobSkill(inf3);
        atk3.addFrontRect(cast(inf3.props.distance, Float), 3.0, null, null, null);
        atk3.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
            atk3.playChargeSfx(null, null);
            return;
        };
        atk3.dynOnAttackAnim = () -> {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk3.getCastSpeed());
            this.spr.get_anim().play(inf3.execAnim, null, null);
            atk3.playReleaseSfx(null, null);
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
        atk3.dynOnTouchEntity = function(inf): Void {
            tool.atk.AttackUtils.createFromMobAndHit(this, inf3.power, null, inf);
        };
        var inf4: Rows.MobSkillRow = super.getOldSkillInfos("ccStomp2");
        var atk4: tool.skill.OldMobSkill = super.createOldMobSkill(inf4);
        atk4.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf4.chargeAnim, null, null).loop(null);
            atk4.playChargeSfx(null, null);
            this.lookAt(this.aTarget);
            return;
        };
        atk4.dynOnAttackAnim = () -> {
            var dir: Float;
            var marker: Int;
            var aTarget2: Entity = this.aTarget;
            var dir2 = aTarget2 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget2.cx + aTarget2.xr) * 24.0 ? -1 : 1);
            if (this.get_pf() == null) {
                dir = 0.0;
            } else {
                var value: Float = this.cx + this.xr;
                var left: Int;
                if (dir2 == -1) {
                    left = this.get_pf().left;
                } else {
                    var pf: Platform = this.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var value2: Float = value - left;
                dir = (value2 < 0.0 ? -value2 : value2);
            }
            if (dir > 5.0) {
                var aTarget3: Entity = this.aTarget;
                this.bump((aTarget3==null?this.dir:((this.cx+this.xr)*24.0 > (aTarget3.cx+aTarget3.xr)*24.0  ? -1:1))*cast(inf4.props.move,Float),0.0,true);
            }
            this.setAffectS(5, inf4.charge * 0.9);
            this.disableRepellingForS(inf4.charge * 0.9, true);
            var play: AnimManager = this.spr.get_anim().play(inf4.execAnim, null, null);
            if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = cast(inf4.execAnimSpd, Float);
            }
            play.stopOnLastFrame();
            atk4.playReleaseSfx(null, null);
            return;
        };
        atk4.dynOnChargeComplete = function() {
            var levelMap: LevelMap;
            this.stompStart = this.cx;
            var arg0Cx: Float = this.cx;
            this.stompLeft = this.stompRight = arg0Cx + 0.5;
            if (this.bossRushModifiers.stompChain > 0 && this.bossRushModifiers.stompChainNumber < 0) {
                this.bossRushModifiers.stompChainNumber = this.bossRushModifiers.stompChain;
            }
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            this.stompY = levelMap.getGroundY(this.cx, this.cy);
            this.pushScarf(-this.dir * 2);
            this.resetAction();
        };
        var inf5: Rows.MobSkillRow = super.getOldSkillInfos("ccCharge1");
        var atk5: tool.skill.OldMobSkill = super.createOldMobSkill(inf5);
        atk5.addFrontRect(cast(inf5.props.distance, Float), 2.0, null, null, null);
        atk5.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf5.chargeAnim, null, null).loop(null);
            atk5.playChargeSfx(null, null);
            this.pushScarf(-this.dir);
            return;
        };
        atk5.dynOnAttackAnim = () -> {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkA", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk5.getCastSpeed());
            this.spr.get_anim().play(inf5.execAnim, null, null);
            atk5.playReleaseSfx(null, null);
            return;
        };
        atk5.dynOnChargeComplete = () -> {
            this.pushScarf(-this.dir * 2);
            this.bump(this.dir * cast(inf5.props.move, Float), 0.0, true);
            var oldSkill: OldSkill = this.getOldSkill("ccCharge2");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "ccCharge2";
            }
            var downcast2: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast2, false, null);
            return;
        };
        atk5.dynOnTouchEntity = (inf) -> {
            var n3: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf5.power, null, inf);
            inf.bump((inf==null ? this.dir : ((this.cx+this.xr)*24.0 > (inf.cx+inf.xr)*24.0  ? -1:1))*cast(inf5.props.bump, Float)*(a.isSuccess()?1.0:0.6),0.2,null);
            return;
        };
        var inf6: Rows.MobSkillRow = super.getOldSkillInfos("ccCharge2");
        var atk6: tool.skill.OldMobSkill = super.createOldMobSkill(inf6);
        atk6.addFrontRect(cast(inf6.props.distance, Float), 1.5, null, null, null);
        atk6.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf6.chargeAnim, null, null).loop(null);
            atk6.playChargeSfx(null, null);
            return;
        };
        atk6.dynOnAttackAnim = () -> {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkB", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk6.getCastSpeed());
            this.spr.get_anim().play(inf6.execAnim, null, null);
            atk6.playReleaseSfx(null, null);
            return;
        };
        atk6.dynOnChargeComplete = function(): Void {
            this.pushScarf(-this.dir * 2);
            this.bump(this.dir * cast(inf6.props.move, Float), 0.0, true);
            var a: tool.Area = new tool.Area(cast(inf6.props.distance, Float) * 24.0, 36.0);
            a.setRelativePos(this, -a.widPx * 0.5, 0.0);
            this.delayedHit(atk6, a, function(inf: Entity) {
                var n2: Int;
                this.pushScarf(this.dir);
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf6.power, null, inf);
                inf.bump((inf==null ? this.dir : ((this.cx+this.xr)*24.0 > (inf.cx+inf.xr)*24.0  ? -1:1))*cast(inf6.props.bump, Float)*(a.isSuccess()?1.0:0.6),0.2,null);
            }, cast(inf6.props.triggerDelay, Float));
            var oldSkill: OldSkill = this.getOldSkill("ccCharge3");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "ccCharge3";
            }
            var downcast3: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
            this.queueAttack(downcast3, false, null);
        };
        atk6.dynOnTouchEntity = (inf) -> {
            var n3: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf6.power, null, inf);
            inf.bump((inf==null ? this.dir : ((this.cx+this.xr)*24.0 > (inf.cx+inf.xr)*24.0  ? -1:1))*cast(inf6.props.bump, Float)*(a.isSuccess()?1.0:0.6),0.2,null);
            return;
        };
        var inf7: Rows.MobSkillRow = super.getOldSkillInfos("ccCharge3");
        var atk7: tool.skill.OldMobSkill = super.createOldMobSkill(inf7);
        atk7.addFrontRect(cast(inf7.props.distance, Float), 2.0, null, null, null);
        atk7.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf7.chargeAnim, null, null).loop(null);
            atk7.playChargeSfx(null, null);
            this.lookAt(this.aTarget);
            return;
        };
        atk7.dynOnAttackAnim = () -> {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxAtkC", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk7.getCastSpeed());
            this.spr.get_anim().play(inf7.execAnim, null, null);
            atk7.playReleaseSfx(null, null);
            return;
        };
        atk7.dynOnChargeComplete = () -> {
            this.pushScarf(-this.dir * 2);
            this.bump(this.dir * cast(inf7.props.move, Float), 0.0, true);
            this.resetAction();
            return;
        };
        atk7.dynOnTouchEntity = (inf) -> {
            var n3: Int;
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMobAndHit(this, inf7.power, null, inf);
            inf.bump((inf==null ? this.dir : ((this.cx+this.xr)*24.0 > (inf.cx+inf.xr)*24.0  ? -1:1))*cast(inf7.props.bump, Float)*(a.isSuccess()?1.0:0.6),0.2,null);
            return;
        };
        var inf8: Rows.MobSkillRow = super.getOldSkillInfos("globalStomp");
        var atk8: tool.skill.OldMobSkill = super.createOldMobSkill(inf8);
        atk8.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf8.chargeAnim, null, null).loop(null);
            atk8.playChargeSfx(null, null);
            this.lookAt(this.aTarget);
            this._level.fx.chargeStarFree((this.cx + this.xr) * 24.0 - this.dir * 38, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 16.0, inf8.charge, 16754176);
            this.setAffectS(5, inf8.charge * 0.9);
            this.disableRepellingForS(inf8.charge * 0.9, true);
            return;
        };
        atk8.dynOnAttackAnim = () -> {
            this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxStomp", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 1);
            this.spr.get_anim().play(inf8.execAnim, null, null).stopOnLastFrame();
            atk8.playReleaseSfx(null, null);
            this._level.viewport.bumpAng(1.57, cast 4);
            this._level.viewport.shakeS(0.0, 0.5, 1.0);
            return;
        };
        atk8.dynOnCharging = function(r: Float) {
            var flag: Bool;
            var frames: Float;
            var get2: tool.Cooldown.ToolCdInst;
            var cdInst: tool.Cooldown.ToolCdInst;
            var value3: Bool;
            var cdInst2: tool.Cooldown.ToolCdInst;
            if (r <= 0.6) {
                var arg0Cd: tool.Cooldown = this.cd;
                var value4: Float = 0.09 * this.cd.baseFps;
                if (arg0Cd.fastCheck.exists(1847590912)) {
                    flag = true;
                } else {
                    frames = Math.ffloor(value4 * 1000.0) / 1000.0;
                    get2 = arg0Cd.fastCheck.get(1847590912);
                    if (get2 != null && frames < get2.frames && false) {} else {
                        if (frames <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                arg0Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                arg0Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = frames;
                            } else {
                                cdInst = new tool.Cooldown.ToolCdInst(1847590912, frames);
                                arg0Cd.fastCheck.set(1847590912, cdInst);
                                arg0Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    flag = false;
                }
                value3 = !flag;
            } else {
                value3 = false;
            }
            if (value3) {
                var arg0PlayZone: Platform = this.playZone;
                var cx: { function hasNext(): Bool; function next(): Int; } = new IntIterator(arg0PlayZone.left, arg0PlayZone.left + arg0PlayZone.wid - 1 + 1);
                while (cx.hasNext()) {
                    var cx1: Int = cx.next();
                    this._level.fx.khRaiseStonesAt((cx1 + 0.5) * 24.0, (this.playZone.walkY + 1) * 24, 10197186, 5840463);
                }
            }
            if (r <= 0.55 && !this.cd.fastCheck.exists(1849688064)) {
                var value5: Null<Float> = 0.1;
                var value6: Null<Float> = 0.2;
                if (value6 == null) {
                    value6 = 0.1;
                }
                if (value5 == null) {
                    value5 = 0.35;
                }
                this._level.fx.customMask((r >= 0.4 ? 16762368 : 14688031), cast(value5, Float), 0.04, cast(value6, Float), cast(value6, Float) * 1.5, null);
                this.cd._setS(1849688064, (0.15 + Math.random() * 0.1), false);
            }
        };
        atk8.dynOnChargeComplete = () -> {
            this.pushScarf(-this.dir * 2);
            this.globalStomp(inf8, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.cx, this.cy);
            this.resetAction();
            return;
        };
        var inf9: Rows.MobSkillRow = super.getOldSkillInfos("shieldCharge");
        var atk9: tool.skill.OldMobSkill = super.createOldMobSkill(inf9);
        a = new tool.Area(24 * (cast(inf9.props.range, Int) : Int), cast 72);
        a.setRelativePos(this, a.widPx * 0.5 + cast(inf9.props.distance, Float) * 24.0, 12.0);
        atk9.areas.push(a);
        atk9.dynOnCharging = function(_arg): Void { this.lookAtDelayed(this.aTarget); };
        atk9.dynOnChargeStart = () -> {
            this.pushScarf(-this.dir);
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.lookAt(this.aTarget);
            this.spr.get_anim().play(inf9.chargeAnim, null, null).loop(null);
            atk9.playChargeSfx(null, null);
            var n4: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
            this.setAffectS(96, 0.2, n4, null);
            return;
        };
        atk9.dynOnCharging = function(r: Float) {
            var cdInst: tool.Cooldown.ToolCdInst;
            this.setAffectS(96, 0.1, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
            var arg0Cd: tool.Cooldown = this.cd;
            var value7: Float = 0.03 * this.cd.baseFps;
            var flag2: Bool;
            if (arg0Cd.fastCheck.exists(1851785216)) {
                flag2 = true;
            } else {
                var frames2: Float = Math.ffloor(value7 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1851785216);
                if (get2 != null && frames2 < get2.frames && false) {} else {
                    if (frames2 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames2;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(1851785216, frames2);
                            arg0Cd.fastCheck.set(1851785216, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                flag2 = false;
            }
            if (!flag2) {
                this._level.fx.electricCharge((this.cx + this.xr) * 24.0 + this.dir * 24, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 10.0, 15373589, r);
            }
        };
        atk9.dynOnAttackAnim = () -> {
            this.spr.get_anim().stopWithStateAnims();
            atk9.playReleaseSfx(null, null);
            return;
        };
        atk9.dynOnChargeComplete = function() {
            var cdInst: tool.Cooldown.ToolCdInst;
            var cdInst2: tool.Cooldown.ToolCdInst;
            this.shieldChargeCpt = (this.combatPhase >= 2 ? 2 : 1);
            var arg0Cd: tool.Cooldown = this.cd;
            var frames3: Float = Math.ffloor(3.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(134217728);
            if (get2 != null && frames3 < get2.frames && false) {} else {
                if (frames3 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames3;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(134217728, frames3);
                        arg0Cd.fastCheck.set(134217728, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            this.cd._setS(1853882368, 0.9, false);
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(134217728);
            var frames4: Float;
            if (get4 == null) {
                frames4 = 0.0;
            } else {
                frames4 = get4.frames;
            }
            this.lockAiS(frames4 / this.cd.baseFps);
            this.removeAllAffects(15);
        };
        var inf10: Rows.MobSkillRow = super.getOldSkillInfos("parry");
        var s: OldSkill = super.createOldSkill(inf10.id, null);
        s.setTimers(inf10.charge, inf10.coolDown, null);
        s.dynOnExecute = (inf) -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            if (this.delayedVolte != null) {
                this.onDelayedVolteCancel();
                this.delayedVolte = null;
            }
            this.lockAiS(cast(inf10.props.duration, Float));
            var propsDuration: Null<Float> = inf10.props.duration;
            var n5: Int = Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0);
            this.setAffectS(96, cast(propsDuration, Float), n5, null);
            var cd2: tool.Cooldown = this.cd;
            var downcast3: Float = Math.ffloor(cast(inf10.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(1843396608);
            if (get2 != null && downcast3 < get2.frames && false) {} else {
                if (downcast3 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = downcast3;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(1843396608, downcast3);
                        cd2.fastCheck.set(1843396608, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            return;
        };
        var tPoint: tool.FPoint = new tool.FPoint(0.0, 0.0);
        var tLocked=false;
        var inf11: Rows.MobSkillRow = super.getOldSkillInfos("grenade");
        var atk10: tool.skill.OldMobSkill = super.createOldMobSkill(inf11);
        var lastGrenFx: Array<HParticle> = ([] : Array<HParticle>);
        atk10.lockControlsAfterUseS = 0.0;
        atk10.canUse = function(): Bool {
            var levelMap2: LevelMap;
            var arg0Cx: Int;
            var value8: Int;
            var levelMap: LevelMap;
            if (this._level != null) {
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                if (levelMap2 != null) {
                    var levelMap3: LevelMap;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    arg0Cx = this.cx;
                    value8 = this.cy + 1;
                    if (levelMap3.hasColl(arg0Cx, value8)) {
                        var arg0Yr: Float = this.yr;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        if (arg0Yr >= levelMap.getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            return true;
                        }
                    }
                    var levelMap4: LevelMap;
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = this._level.map;
                        }
                    } else {
                        return false;
                    }
                    var arg0Cx2: Int = this.cx;
                    var arg0Cy: Int = this.cy;
                    var collision: Int;
                    if (arg0Cx2 >= 0 && arg0Cx2 < levelMap4.wid && arg0Cy >= 0 && arg0Cy < levelMap4.hei) {
                        collision = levelMap4.collisions[arg0Cx2 + arg0Cy * levelMap4.wid];
                    } else {
                        return false;
                    }
                    return collision & 512 != 0;
                }
            }
            return false;
        };
        atk10.dynOnChargeStart = () -> {
            this.spr.get_anim().play(inf11.chargeAnim, null, null).loop(null);
            tLocked=false;
            var aTarget2: Entity = this.aTarget;
            var aTarget3: Entity = this.aTarget;
            tPoint.x = (aTarget2.cx + aTarget2.xr) * 24.0;
            tPoint.y = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
            atk10.playChargeSfx(null, null);
            return;
        };
        atk10.dynOnAttackAnim = () -> {
            var playDynamicAtlasAnim: HParticle = this._level.fx.playDynamicAtlasAnim(this.sbFx, DynamicLoadAtlas.FxHandOfTheKing, "kingsGuardianFxThrow", (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.dir, 90, 1.0, atk10.getCastSpeed());
            var lastGrenFx3: Array<HParticle> = lastGrenFx;
            lastGrenFx3[0] = playDynamicAtlasAnim;
            this.spr.get_anim().play(inf11.execAnim, null, null);
            atk10.playReleaseSfx(null, null);
            return;
        };
        atk10.dynOnCharging = function(value9: Float): Void {
            var lastGrenFx2: HParticle = lastGrenFx[0];
            if (lastGrenFx2 != null) {
                lastGrenFx[0].scaleX = this.dir;
            }
            if (!this.cd._hasSetF(1855979520, 0.03 * this.cd.baseFps, false)) {
                this._level.fx.khGrenade((this.cx + this.xr) * 24.0 - this.dir * 24 * 3.7, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 72.0, 14361737, value9);
            }
            var tLocked2: Bool = tLocked;
            if (!tLocked2) {
                this.grenadeTrack(tPoint);
            }
        };
        atk10.dynOnAnnounce = () -> {
            tLocked=true;
            var lastGrenFx3: Int = ((tPoint.x < (this.cx + this.xr) * 24.0 ? -1 : 1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != lastGrenFx3) {
                this.onDirChange(lastGrenFx3);
            }
            @:bypassAccessor this.dir = lastGrenFx3;
            return;
        };
        atk10.dynOnExecute = function(value9: Float): Void {
            lastGrenFx[0]=null;
            var dir: Int = -this.dir;
            var value3: Float = 1.0 + Math.random();
            this.pushScarf(dir * value3);
            var length: Int = this.affects[15].length;
            if (length <= 0) {
                this.shortCautiousJump(this.dir, 1.0, null);
            }
            var g: en.gr.BossGrenade = new en.gr.BossGrenade(this);
            g.init();
            var gCd: tool.Cooldown = g.cd;
            gCd._setF(369098752, cast(inf11.props.triggerDelay, Float) * g.cd.baseFps, false);
            var n6: Int = Std.int(tPoint.x / 24.0);
            var n7: Int = Std.int(tPoint.y / 24.0);
            g.throwUsingFakePhysics(n6, n7);
            g.onTrigger = () -> this.grenadeExplosion(inf11, g, 1.0);
            var g1: en.gr.BossGrenade = new en.gr.BossGrenade(this);
            g1.init();
            var g1Cd: tool.Cooldown = g1.cd;
            g1Cd._setF(369098752, cast(inf11.props.triggerDelay2, Float) * g1.cd.baseFps, false);
            var n8: Int = Std.int(tPoint.x / 24.0);
            var value10: Float = 3.0 + Math.random();
            var n9: Int = (Std.int(tPoint.x / 24.0) < this.cx ? 1 : -1);
            var n10: Int = Std.int(tPoint.y / 24.0);
            var random: Int = Std.random(3);
            g1.throwUsingFakePhysics(n8 + value10 * n9, n10 - random);
            g1.onTrigger = () -> this.grenadeExplosion(inf11, g1, 1.0);
            if(atk10.data!=null && cast(atk10.data,Int)>0){
                var oldSkill: OldSkill = this.getOldSkill("grenade");
                if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                    throw "Not a OldMobSkill: " + "grenade";
                }
                var downcast4: tool.skill.OldMobSkill = Std.downcast(oldSkill, tool.skill.OldMobSkill);
                this.queueAttack(downcast4, false, (cast(atk10.data, Int) : Int) - 1);
            } else {
                this.lockAiS(inf11.lockAiAfter);
                this.resetAction();
            }
        };
        var inf12: Rows.MobSkillRow = super.getOldSkillInfos("castMegaBomb");
        var atk11: tool.skill.OldMobSkill = super.createOldMobSkill(inf12);
        atk11.canUse = () -> !this.bossRushModifiers.hasShockers || (pr.Level.inlineL41(this._level.entitiesByClass, 15555) : Array<en.mob.Shocker>).length > 1;
        atk11.dynNeedFacing = () -> false;
        atk11.dynOnChargeStart = () -> {
            var loop: AnimManager = this.spr.get_anim().play(inf12.chargeAnim, null, null).loop(null);
            if (!loop.destroyed && loop.stack.length > 0) {
                loop.stack[loop.stack.length - 1].speed = cast(inf12.chargeAnimSpd, Float);
            }
            atk11.playChargeSfx(null, null);
            return;
        };
        atk11.dynOnAttackAnim = function(): Void {
            this.spr.get_anim().play(inf12.execAnim, null, null);
        };
        atk11.dynOnExecute = (inf) -> {
            var playZone: Platform;
            var bossRushModifiers3: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; };
            atk11.playReleaseSfx(null, null);
            this._level.viewport.bumpAng(1.57, cast 2);
            var n11: Int = -this.dir;
            var value11: Float = 1.0 + Math.random();
            this.pushScarf(n11 * value11);
            var downcast2: Array<Marker> = ([] : Array<Marker>);
            for (value8 in this.bossRoom.getMarkersOfType("CustomSpot")) {
                if (value8.customId == "topSpawn") {
                    downcast2.push(value8);
                }
            }
            var marker: Marker = downcast2[0];
            var unusedCX = marker.cx + this.bossRoom.x;
            var n12: Int = marker.cy + this.bossRoom.y;
            var rpUid = (hxbit.Serializer.SEQ << 24) | ++hxbit.Serializer.UID;
            var spawnY=n12;    var width: Int = marker.width;
            var height: Int = marker.height;
            var bossRushModifiers2: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; } = this.bossRushModifiers;
            var n:Null<Int> = if(bossRushModifiers2.hasShockers){ (cast(inf12.props.count,Int):Int)-1; }else{ inf12.props.count; };
            var idx=0;var count=n;while(idx<cast(count,Int)){var i=idx++;
                var value12:Float=this.playZone.left+5;        var tx: Float = value12 + (this.playZone.wid - 10 - 1) * i / (cast(n, Int) - 1) + Std.random(6) * (Std.random(2) * 2 - 1);
                bossRushModifiers3 = this.bossRushModifiers;
                if (bossRushModifiers3.hasShockers) {
                    var shoker: en.mob.Shocker = new en.mob.Shocker(this._level, Std.int(tx), spawnY, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), this.trueLifeTier);
                    shoker.init();
                    shoker.setAffectS(63, 99999.0);
                    shoker.gravity /= 2.0;
                } else {
                    var b: en.inter.KingsHandBomb = new en.inter.KingsHandBomb(this._level, Std.int(tx), spawnY, inf12);
                    b.init();
                    b.onBombLand = () -> {
                        this._level.fx.landDirt((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0);
                        this._level.lAudio.playEventAt(hxd.Res.load(inf12.sfxHit).toSound(), (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, null, null, null);
                        return;
                    };
                    b.onTrigger = () -> {
                        var value13: Float;
                        var n7: Float;
                        var r: Float = inf12.radius * 24.0;
                        this._level.fx.khBombExplosion((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, r, 14700575);
                        var e: tool.Team.TeamIterator;
                        if (this._team == null) {
                            e = null;
                        } else {
                            var team: tool.Team = this._team;
                            e = team.opponentsIterator.reset(team);
                        }
                        while (e.hasNext()) {
                            var e1: Entity = e.next();
                            var flag3: Bool;
                            if (e1.canBeHitBy(b)) {
                                var value14: Float;
                                if (e1 == null) {
                                    value14 = 99999.0;
                                } else {
                                    value13 = (b.cx + b.xr) * 24.0;
                                    var value15: Float = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                                    var value16: Float = (e1.cx + e1.xr) * 24.0;
                                    n7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                    value14 = (value13 - value16) * (value13 - value16) + (value15 - n7) * (value15 - n7);
                                }
                                flag3 = value14 <= r * r;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf12.props.power2, null);
                                a.addTag(9);
                                a.carrier = b;
                                tool.atk.AttackUtils.hit(a, e1);
                                if (a.isSuccess()) {
                                    var dir3 = e1 == null ? b.dir : ((b.cx + b.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1);
                                    e1.bump(dir3 * 0.3, -0.2, null);
                                }
                            }
                        }
                        this._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/explode.wav", hxd.res.Sound); }) : hxd.res.Sound), (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, null, null, null);
                        return;
                    };
                }
            }
            this.resetAction();
            return;
        };
        var inf13: Rows.MobSkillRow = super.getOldSkillInfos("castElites");
        s = super.createOldSkill(inf13.id, null);
        s.setTimers(inf13.charge, inf13.coolDown, inf13.lockAiAfter);
        s.dynOnChargeStart = () -> {
            this.hasGravity = false;
            this.forceIntoPlayZone(1);
            var n13: Int = -this.dir;
            var value17: Float = 0.7 + Math.random() * 0.30000000000000004;
            this.pushScarf(n13 * value17);
            this.spr.get_anim().play(inf13.chargeAnim, null, null).loop(null);
            var playZone: Platform = this.playZone;
            var value18: Float = playZone.left + playZone.wid * 0.5;
            var dir: Int = ((this.cx < Std.int(value18) ? 1 : -1) >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            this.setAffectS(5, inf13.charge + 1.0);
            Audio.ME.playUIEvent(hxd.Res.load(inf13.sfxCharge).toSound(), null);
            return;
        };
        s.dynOnCharging = function(r: Float) {
            var flag: Bool;
            var cdInst: tool.Cooldown.ToolCdInst;
            var n2: LevelMap;
            var cdInst2: tool.Cooldown.ToolCdInst;
            var arg0Cd: tool.Cooldown = this.cd;
            var value4: Float = 0.06 * this.cd.baseFps;
            if (arg0Cd.fastCheck.exists(1858076672)) {
                flag = true;
            } else {
                var frames: Float = Math.ffloor(value4 * 1000.0) / 1000.0;
                var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(1858076672);
                if (get2 != null && frames < get2.frames && false) {} else {
                    if (frames <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            arg0Cd.cdList.remove(get2);
                            get2.frames = 0.0;
                            arg0Cd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = frames;
                        } else {
                            cdInst = new tool.Cooldown.ToolCdInst(1858076672, frames);
                            arg0Cd.fastCheck.set(1858076672, cdInst);
                            arg0Cd.cdList.push(cdInst);
                        }
                    }
                }
                flag = false;
            }
            if (!flag) {
                var fx2: Fx = this._level.fx;
                var downcast3: Float = this.cx + this.xr;
                if (this._level == null) {
                    n2 = null;
                } else {
                    n2 = this._level.map;
                }
                fx2.khRaiseStones(this, downcast3 * 24.0, (n2.getGroundY(this.cx, this.cy) + 1) * 24, 150.0, 10197186);
            }
            this.dy = 0.3 * (this.playZone.walkY - 8.5 - this.cy) / 24.0;
            if (!this.cd._hasSetS(1860173824, (0.06 + Math.random() * 0.09), false)) {
                var fx3: Fx = this._level.fx;
                var value8: Null<Float> = 0.05 + Math.random() * 0.05;
                var value5: Null<Float> = 0.1;
                if (value5 == null) {
                    value5 = 0.1;
                }
                if (value8 == null) {
                    value8 = 0.35;
                }
                fx3.customMask(6858958, cast(value8, Float), 0.04, cast(value5, Float), cast(value5, Float) * 1.5, null);
            }
            this._level.viewport.shakeS(0.3, 0.3, 0.4);
        };
        s.dynOnExecute = (inf) -> {
            var cdInst: tool.Cooldown.ToolCdInst;
            Audio.ME.playUIEvent(hxd.Res.load(inf13.sfxRelease).toSound(), null);
            var frames: Null<Float> = 0.35;
            var value19: Null<Float> = 0.4;
            if (value19 == null) {
                value19 = 0.1;
            }
            if (frames == null) {
                frames = 0.35;
            }
            this._level.fx.customMask(6858958, cast(frames, Float), 0.04, cast(value19, Float), cast(value19, Float) * 1.5, null);
            en.loot.Ammo.dropFromEntity(this, null, null);
            this.setTopFloorState(true);
            this.createAllies();
            this.setAction(en.mob.boss.KHAction.KH_OutOfCombat);
            var cd2: tool.Cooldown = this.cd;
            var combatPhase: Int = this.combatPhase;
            var duration: Float;
            if (combatPhase == 1) {
                duration = cast(inf13.props.duration, Float);
            } else {
                duration = cast(inf13.props.duration2, Float);
            }
            cd2._setF(1862270976, duration * this.cd.baseFps, false);
            return;
        };
    }

    public function globalStomp(inf: Rows.MobSkillRow, footX: Float, footY: Float, cx: Int, cy: Int): Void {
        this._level.fx.khStompCore(footX, footY, 5840463, 16711680);
        this._level.viewport.bumpAng(-1.57, cast 8);
        this._level.viewport.shakeS(0.2, 2.0, 2.5);
        var x: Int = cx;
        var m: LevelMap = this._level == null ? null : this._level.map;
        var y: Int = m.getGroundY(cx, cy);
        while (!(this._level == null ? null : this._level.map).hasColl(x - 1, y) && (this._level == null ? null : this._level.map).hasColl(x - 1, y + 1)) {
            x--;
        }
        var xs: Array<Float> = ([] : Array<Float>);
        while (!(this._level == null ? null : this._level.map).hasColl(x, y) && (this._level == null ? null : this._level.map).hasColl(x, y + 1)) {
            if (x % 2 == 0) {
                xs.push(x + 0.5);
            }
            x++;
        }
        for (j in 0...cast(inf.props.count, Int)) {
            Lib.shuffleArray((cast xs : Array<Dynamic>), Std.random);
            var xsLength: Int = xs.length;
            for (i in 0...xsLength) {
                this.delayer.addS(null, () -> this.stompHit(inf, xs[i], y), j * cast(inf.props.duration, Float) * 0.8 + cast(inf.props.duration, Float) * i / (xs.length - 1));
            }
        }
    }

    public function createAllies(): Void {
        var bcActivated: Int = this._level.game.user.br_numActivated();
        var rlist: RandList<String> = new RandList(null, cast null);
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
            var rlist1: RandList<String> = new RandList(null, cast null);
            rlist1.add("Zombie", 10);
            rlist1.add("Worm", 5);
            this.createAlly(rlist1.draw(null), "bottomSpawn", null);
            var rlist11: RandList<String> = new RandList(null, cast null);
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
        super.onReload();
        if (this.action == en.mob.boss.KHAction.KH_NextPhase) {
            if (this.playZone == null) {
                var markers: Array<Marker>;
                markers = ([] : Array<Marker>);
                for (item in this.bossRoom.getMarkersOfType("CustomSpot")) {
                    if (item.customId == "playZone") {
                        markers.push(item);
                    }
                }
                var marker: Marker;
                marker = markers[0];
                hxbit.Serializer.SEQ << 24;
                hxbit.Serializer.UID++;
                var n: Int;
                n = marker.cx + this.bossRoom.x;
                var n2: Int;
                n2 = marker.cy + this.bossRoom.y;
                var width: Int;
                width = marker.width;
                var height: Int;
                height = marker.height;
                this.playZone = new Platform((this._level == null ? null : this._level.map), n, n2, width);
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
        this.delayer.addS(null, function(): Void {
            if (ui.Console.ME.flags.exists("area")) {
                this._level.fx.debugArea(area, null);
            }
            var e: tool.Team.TeamIterator;
            if (this._team == null) {
                e = null;
            } else {
                var team: tool.Team = this._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var flag: Bool;
                if (e1.life > 0 && !e1.destroyed) {
                    var this2: en.mob.boss.KingsHand = this;
                    if (e1.canBeHitBy(this2)) {
                        if (e1.life > 0 && !e1.destroyed) {
                            if (e1.useRectHitbox) {
                                if (area.isCircle) {
                                    var value: Float;
                                    if (area.relativeTo == null) {
                                        value = area.x;
                                    } else {
                                        var relativeTo2: Entity;
                                        relativeTo2 = area.relativeTo;
                                        value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var flag2: Bool;
                                    if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                        var value2: Float;
                                        if (area.relativeTo == null) {
                                            value2 = area.x;
                                        } else {
                                            var relativeTo3: Entity;
                                            relativeTo3 = area.relativeTo;
                                            value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                                        }
                                        flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag2 = false;
                                    }
                                    var flag3: Bool;
                                    if (flag2) {
                                        var value3: Float;
                                        if (area.relativeTo == null) {
                                            value3 = area.y;
                                        } else {
                                            var length2: Int;
                                            length2 = area.relativeTo.affects[0].length;
                                            if (length2 > 0) {
                                                var relativeTo4: Entity;
                                                relativeTo4 = area.relativeTo;
                                                value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var relativeTo5: Entity;
                                                relativeTo5 = area.relativeTo;
                                                value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                            }
                                        }
                                        flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag3 = false;
                                    }
                                    if (flag3) {
                                        var value4: Float;
                                        if (area.relativeTo == null) {
                                            value4 = area.y;
                                        } else {
                                            var length3: Int;
                                            length3 = area.relativeTo.affects[0].length;
                                            if (length3 > 0) {
                                                var relativeTo6: Entity;
                                                relativeTo6 = area.relativeTo;
                                                value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var relativeTo7: Entity;
                                                relativeTo7 = area.relativeTo;
                                                value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                            }
                                        }
                                        flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                    } else {
                                        flag = false;
                                    }
                                } else {
                                    var value5: Float;
                                    if (area.relativeTo == null) {
                                        value5 = area.x;
                                    } else {
                                        var relativeTo8: Entity;
                                        relativeTo8 = area.relativeTo;
                                        value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var flag4: Bool;
                                    if (value5 >= (e1.cx + e1.xr) * 24.0 - e1.radius - area.widPx * 0.5) {
                                        var value6: Float;
                                        if (area.relativeTo == null) {
                                            value6 = area.x;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = area.relativeTo;
                                            value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                                        }
                                        flag4 = value6 < (e1.cx + e1.xr) * 24.0 + e1.radius + area.widPx * 0.5;
                                    } else {
                                        flag4 = false;
                                    }
                                    var flag5: Bool;
                                    if (flag4) {
                                        var value7: Float;
                                        if (area.relativeTo == null) {
                                            value7 = area.y;
                                        } else {
                                            var length4: Int;
                                            length4 = area.relativeTo.affects[0].length;
                                            if (length4 > 0) {
                                                var relativeTo10: Entity;
                                                relativeTo10 = area.relativeTo;
                                                value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var relativeTo11: Entity;
                                                relativeTo11 = area.relativeTo;
                                                value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                            }
                                        }
                                        flag5 = value7 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - area.heiPx * 0.5;
                                    } else {
                                        flag5 = false;
                                    }
                                    if (flag5) {
                                        var value8: Float;
                                        if (area.relativeTo == null) {
                                            value8 = area.y;
                                        } else {
                                            var length5: Int;
                                            length5 = area.relativeTo.affects[0].length;
                                            if (length5 > 0) {
                                                var relativeTo12: Entity;
                                                relativeTo12 = area.relativeTo;
                                                value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var relativeTo13: Entity;
                                                relativeTo13 = area.relativeTo;
                                                value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                            }
                                        }
                                        flag = value8 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + area.heiPx * 0.5;
                                    } else {
                                        flag = false;
                                    }
                                }
                            } else {
                                if (area.isCircle) {
                                    var value9: Float;
                                    if (area.relativeTo == null) {
                                        value9 = area.x;
                                    } else {
                                        var relativeTo14: Entity;
                                        relativeTo14 = area.relativeTo;
                                        value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var value10: Float;
                                    if (area.relativeTo == null) {
                                        value10 = area.y;
                                    } else {
                                        var length6: Int;
                                        length6 = area.relativeTo.affects[0].length;
                                        if (length6 > 0) {
                                            var relativeTo15: Entity;
                                            relativeTo15 = area.relativeTo;
                                            value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                        } else {
                                            var relativeTo16: Entity;
                                            relativeTo16 = area.relativeTo;
                                            value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                                        }
                                    }
                                    var value11: Float;
                                    value11 = (e1.cx + e1.xr) * 24.0;
                                    var value12: Float;
                                    value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                                    flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                                } else {
                                    var value13: Float;
                                    if (area.relativeTo == null) {
                                        value13 = area.x;
                                    } else {
                                        var relativeTo17: Entity;
                                        relativeTo17 = area.relativeTo;
                                        value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                    }
                                    var flag6: Bool;
                                    if ((e1.cx + e1.xr) * 24.0 >= value13 - area.widPx * 0.5 - e1.radius * 0.75) {
                                        var value14: Float;
                                        if (area.relativeTo == null) {
                                            value14 = area.x;
                                        } else {
                                            var relativeTo18: Entity;
                                            relativeTo18 = area.relativeTo;
                                            value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                                        }
                                        flag6 = (e1.cx + e1.xr) * 24.0 < value14 + area.widPx * 0.5 + e1.radius * 0.75;
                                    } else {
                                        flag6 = false;
                                    }
                                    var flag7: Bool;
                                    if (flag6) {
                                        var value15: Float;
                                        if (area.relativeTo == null) {
                                            value15 = area.y;
                                        } else {
                                            var length7: Int;
                                            length7 = area.relativeTo.affects[0].length;
                                            if (length7 > 0) {
                                                var relativeTo19: Entity;
                                                relativeTo19 = area.relativeTo;
                                                value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var relativeTo20: Entity;
                                                relativeTo20 = area.relativeTo;
                                                value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                            }
                                        }
                                        flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - area.heiPx * 0.5 - e1.radius * 0.75;
                                    } else {
                                        flag7 = false;
                                    }
                                    if (flag7) {
                                        var value16: Float;
                                        if (area.relativeTo == null) {
                                            value16 = area.y;
                                        } else {
                                            var length8: Int;
                                            length8 = area.relativeTo.affects[0].length;
                                            if (length8 > 0) {
                                                var relativeTo21: Entity;
                                                relativeTo21 = area.relativeTo;
                                                value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                            } else {
                                                var relativeTo22: Entity;
                                                relativeTo22 = area.relativeTo;
                                                value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                            }
                                        }
                                        flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + area.heiPx * 0.5 + e1.radius * 0.75;
                                    } else {
                                        flag = false;
                                    }
                                }
                            }
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                if (flag) {
                    onTouch(e1);
                }
            }
        }, sec);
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
        var markers: Array<Marker> = ([] : Array<Marker>);
        for (item in this.bossRoom.getMarkersOfType("CustomSpot")) {
            if (item.customId == markerId) {
                markers.push(item);
            }
        }
        var marker: Marker = markers[0];
        hxbit.Serializer.SEQ << 24;
        hxbit.Serializer.UID++;
        var n: Int = marker.cx + this.bossRoom.x;
        var n2: Int = marker.cy + this.bossRoom.y;
        var width: Int = marker.width;
        var height: Int = marker.height;
        var xs: Array<Int> = ([] : Array<Int>);
        for (cx in n...n + width - 1 + 1) {
            xs.push(cx);
        }
        var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast xs : Array<Dynamic>));
        for (i2 in 0...(dh.elementsCount)) {
            if (!dh.all[i2].out) {
                cast(dh.all[i2].item, Int);
                var all: tool.DecisionHelper.DecisionElement<Dynamic>;
                all = dh.all[i2];
                all.score += Std.random(4);
            }
        }
        for (e in this._team.members) {
            var flag: Bool;
            if (e != this) {
                var n3: Int;
                if (this._level == null) {
                    n3 = -1;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                    n3 = cellToRoom;
                }
                var n4: Int;
                if (e._level == null) {
                    n4 = -1;
                } else {
                    var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap2.wid && eCy >= 0 && eCy < levelMap2.hei ? levelMap2.cellToRoom[eCx + eCy * levelMap2.wid] : -1);
                    n4 = cellToRoom2;
                }
                flag = n3 == n4;
            } else {
                flag = false;
            }
            if (flag && e.cy >= n2 && n2 + height - 1 >= e.cy) {
                for (i3 in 0...dh.elementsCount) {
                    if (!dh.all[i3].out) {
                        var value: Float;
                        value = (cast(dh.all[i3].item, Int) : Int) - (e.cx : Int);
                        var all2: tool.DecisionHelper.DecisionElement<Dynamic>;
                        all2 = dh.all[i3];
                        var score: Float;
                        score = all2.score;
                        score = all2.score + ((value < 0.0 ? -value : value) <= 4.0 ? -5.0 : 0.0);
                        all2.score = score;
                    }
                }
            }
        }
        var x: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
        var level2: pr.Level = this._level;
        var n5: Int = cast(x, Int);
        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
        var e1: en.Mob = en.Mob.create(k, level2, n5, n2, levelMap3.mobDmgTier);
        var shared99999_0: Float = 99999.0;
        e1.setAffectS(35, shared99999_0);
        e1.setAffectS(63, 3.0);
        e1.setNemesisTarget(this.aTarget);
        var i: Int = 0;
        var countAffect: Int = super.countAffect(115);
        while (i < countAffect) {
            i++;
            e1.setAffectS(115, shared99999_0, cast 0, null);
        }
        e1.reveal();
        if (cast(elite, Bool)) {
            e1.setElite(true);
            e1.setAffectS(28, 1.0);
            e1.lockAiS(3.0);
        } else {
            e1.setAffectS(28, 1.0);
            e1.lockAiS(1.5);
        }
        return e1;
    }

    public override function queueAttack(a: tool.skill.OldMobSkill, requiresTarget: Bool, data: Null<Int>): Void {
        super.queueAttack(a, requiresTarget, data);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(327155712, 99.0 * this.cd.baseFps, false);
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
        cx2 = this.cx;
        if (playZone3.left + playZone3.wid - 1 - cast(padding, Int) < cx2) {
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
        super.tryToPreventDeath(a, prevLife);
        this.life = 1;
        this._level.viewport.track(this, null);
        super.setAffectS(5, 99999.0);
        super.lockAiS(99999.0);
        super.interruptSkills();
        super.cancelVelocities();
        this.secureEnvironment();
        this.forceIntoPlayZone(null);
        var gameHero3: Entity = this._level.game.hero;
        var gameHero4: en.Hero = this._level.game.hero;
        gameHero4.bump((gameHero3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero3.cx + gameHero3.xr) * 24.0 ? -1 : 1)) * 0.7, -0.15, null);
        var gc: GameCinematic = new GameCinematic();
        var unlockHeadItems: (Void -> Void) = function(): Void {
            var t: Int = 0;
            var bitterHeadItem: String = "Bitter";
            var user: User = (this._level == null ? null : this._level.game.user);
            var hasUnlockedItem: Bool = user.itemMeta.hasUnlockedItem(bitterHeadItem);
            if (!hasUnlockedItem && Std.is(a.source, en.mob.S_HeroWorm)) {
                var user2: User = (this._level == null ? null : this._level.game.user);
                user2.itemMeta.unlockItem(bitterHeadItem);
                this._level.game.log.head(bitterHeadItem);
                t += 2;
            }
            if (Std.is(a.source, en.active.Turret) && tool.HeadCheckHelper.unlockHead("HordesZeroHood")) {
                this.delayer.addS(null, () -> this._level.game.log.head("HordesZeroHood"), t);
            }
        };
        en.loot.Ammo.dropFromEntity(this, null, null);
        gc.cm.__beginNewQueue();
        gc.cm.__add(function(): Void { Boot.ME.slowMo(1.5, 0.6, true, null); }, 0, null);
        gc.cm.__add(function(): Void { this.spr.get_anim().play("lethalHit", null, null).stopOnLastFrame(); }, 0, null);
        gc.cm.__add(function() {
        var gameHero: en.Hero = this._level.game.hero;
        var fx2: Fx = this._level.fx;
        var value2: Float = (this.cx + this.xr) * 24.0 + this.dir * 3;
        var value3: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        fx2.bloodHitFree(value2, value3, -(gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)));
    }, 0, null);
        gc.cm.__add(function() {
        var fx2: Fx = this._level.fx;
        var headX: Float = this.get_headX();
        var headY: Float = this.get_headY();
        var gameHero: en.Hero = this._level.game.hero;
        fx2.bloodHitFree(headX, headY, -(gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)));
    }, 0, null);
        gc.cm.__add(function() {
        var value: Null<Float> = 0.35;
        var value4: Null<Float> = 0.6;
        if (value4 == null) {
            value4 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(11865614, cast(value, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
    }, 0, null);
        gc.cm.__add(function(): Void {
            gc.cm.__addParallel(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_stunmace_release3.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.35, null, null); }, 1500, null);
        }, 0, null);
        gc.cm.__add(function(): Void {
        }, 2900, null);
        gc.cm.__add(function(): Void { this._level.viewport.bumpAng(-1.57, cast 2); }, 0, null);
        gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/stomp_char2.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
        gc.cm.__add(function(): Void { this._level.fx.khDeathLand((this.cx + this.xr) * 24.0 + this.dir * 12, (this.cy + this.yr) * 24.0); }, 0, null);
        gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_hand_bigjump.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.7, null, null); }, 0, null);
        gc.cm.__add(function(): Void {
        }, 100, null);
        gc.cm.__add(function() {
        var fn: ((Float) -> Void);
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        var user: (Void -> Dynamic) = function(): Dynamic { return viewport.zoom; };
        var user3: (Void -> Float) = user;
        var fn2: ((Dynamic) -> Void) = function(rpZoom: Dynamic): Void { viewport.set_zoom(cast(rpZoom, Float)); };
        fn = fn2;
        tw2.create_(user3, fn, null, 1.4, null, cast 3000).update(viewport.updateSizes);
    }, 0, null);
        gc.cm.__add(function(): Void { this._level.viewport.bumpAng(-1.57, cast 1); }, 0, null);
        gc.cm.__add(function(): Void { this._level.fx.khDeathCharge((this.cx + this.xr) * 24.0 + this.dir * 12, (this.cy + this.yr) * 24.0, 3.0); }, 0, null);
        gc.cm.__add(function(): Void { this._level.viewport.shakeS(0.2, 0.2, 7.0); }, 0, null);
        gc.cm.__add(function(): Void {
        }, 3000, null);
        gc.cm.__add(function(): Void { this._level.game.hero.spr.get_anim().play("crouch", null, null).stopOnLastFrame(); }, 0, null);
        gc.cm.__add(function(): Void { this._level.game.delayer.addS(null, () -> this._level.game.hero.spr.get_anim().stopWithStateAnims(), 0.75); }, 0, null);
        gc.cm.__add(function(): Void { this._level.game.hero.lockControlsS(1.0); }, 0, null);
        gc.cm.__add(function() {
        var gameHero: Entity = this._level.game.hero;
        var gameHero2: en.Hero = this._level.game.hero;
        gameHero2.bump((gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)) * 0.7, 0.0, null);
    }, 0, null);
        gc.cm.__add(function() {
        var fn: ((Float) -> Void);
        var viewport: Viewport = this._level.viewport;
        var tw2: Tweenie = viewport.tw;
        var user: (Void -> Dynamic) = function(): Dynamic { return viewport.zoom; };
        var user3: (Void -> Float) = user;
        var fn2: ((Dynamic) -> Void) = function(rpZoom: Dynamic): Void { viewport.set_zoom(cast(rpZoom, Float)); };
        fn = fn2;
        tw2.create_(user3, fn, null, 1.0, null, 60.0).update(viewport.updateSizes);
    }, 0, null);
        gc.cm.__add(function(): Void { this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/cine/king_shield_off.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null); }, 0, null);
        gc.cm.__add(function(): Void { Boot.ME.slowMo(1.3, 0.6, true, null); }, 0, null);
        gc.cm.__add(function() {
        var value: Null<Float> = 0.4;
        var value4: Null<Float> = 0.6;
        if (value4 == null) {
            value4 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(15053824, cast(value, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
    }, 0, null);
        gc.cm.__add(function(): Void { this._level.fx.khDeathExplosion((this.cx + this.xr) * 24.0 + this.dir * 12, (this.cy + this.yr) * 24.0); }, 0, null);
        gc.cm.__add(function(): Void { this._level.viewport.shakeS(1.0, 1.0, 2.0); }, 0, null);
        gc.cm.__add(function(): Void { this._level.viewport.track(this._level.game.hero, null); }, 0, null);
        gc.cm.__add(function(): Void { this.kill(); }, 0, null);
        gc.cm.__add(function(): Void { unlockHeadItems(); }, 0, null);
        gc.cm.__add(function(): Void { gc.destroyed = true; }, 0, null);
        super.notifyHeroOfDeath();
        return true;
    }

    public function secureEnvironment(): Void {
        this.setSideFloorState(true);
        this.setSpikesState(false);
        if (!this._level.game.isTraining()) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47407) : Array<en.inter.ForceField>)) {
                var n: Int;
                if (this._level == null) {
                    n = -1;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                    n = cellToRoom;
                }
                var n2: Int;
                if (e._level == null) {
                    n2 = -1;
                } else {
                    var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                    var eCx: Int;
                    eCx = e.cx;
                    var eCy: Int;
                    eCy = e.cy;
                    var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap2.wid && eCy >= 0 && eCy < levelMap2.hei ? levelMap2.cellToRoom[eCx + eCy * levelMap2.wid] : -1);
                    n2 = cellToRoom2;
                }
                if (n == n2) {
                    e.open();
                }
            }
            for (e1 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 30847) : Array<en.inter.door.BossDoor>)) {
                var n3: Int;
                if (this._level == null) {
                    n3 = -1;
                } else {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    var cx3: Int;
                    cx3 = this.cx;
                    var cy3: Int;
                    cy3 = this.cy;
                    var cellToRoom3: Int = (cx3 >= 0 && cx3 < levelMap3.wid && cy3 >= 0 && cy3 < levelMap3.hei ? levelMap3.cellToRoom[cx3 + cy3 * levelMap3.wid] : -1);
                    n3 = cellToRoom3;
                }
                var n4: Int;
                if (e1._level == null) {
                    n4 = -1;
                } else {
                    var levelMap4: LevelMap = (e1._level == null ? null : e1._level.map);
                    var e1Cx: Int;
                    e1Cx = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    var cellToRoom4: Int = (e1Cx >= 0 && e1Cx < levelMap4.wid && e1Cy >= 0 && e1Cy < levelMap4.hei ? levelMap4.cellToRoom[e1Cx + e1Cy * levelMap4.wid] : -1);
                    n4 = cellToRoom4;
                }
                if (n3 == n4) {
                    var dir: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    e1.open(dir, null, null);
                }
            }
        }
        for (e2 in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var n5: Int;
            if (this._level == null) {
                n5 = -1;
            } else {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                var cx4: Int;
                cx4 = this.cx;
                var cy4: Int;
                cy4 = this.cy;
                var cellToRoom5: Int = (cx4 >= 0 && cx4 < levelMap5.wid && cy4 >= 0 && cy4 < levelMap5.hei ? levelMap5.cellToRoom[cx4 + cy4 * levelMap5.wid] : -1);
                n5 = cellToRoom5;
            }
            var n6: Int;
            if (e2._level == null) {
                n6 = -1;
            } else {
                var levelMap6: LevelMap = (e2._level == null ? null : e2._level.map);
                var e2Cx: Int;
                e2Cx = e2.cx;
                var e2Cy: Int;
                e2Cy = e2.cy;
                var cellToRoom6: Int = (e2Cx >= 0 && e2Cx < levelMap6.wid && e2Cy >= 0 && e2Cy < levelMap6.hei ? levelMap6.cellToRoom[e2Cx + e2Cy * levelMap6.wid] : -1);
                n6 = cellToRoom6;
            }
            if (n5 == n6 && e2 != this) {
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
        if (this._level.game.isBossRush()) {
            this._level.game.bossRush.onBossDeath(this);
        }
        super.onDie();
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/gpfeedback/jingle_boss_win.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        this.secureEnvironment();
        if (!this._level.game.isTraining()) {
            super.giveAchievements();
        }
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_hand_die.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, cast 1, null, null);
        this._level.game.hero.noDamageDuringBossBattle = null;
        if (!this._level.game.get_isInSubMode()) {
            var user: User = (this._level == null ? null : this._level.game.user);
            var br_numActivated: Int = user.br_numActivated();
            if (br_numActivated == 4) {
                var user2: User = (this._level == null ? null : this._level.game.user);
                if (!user2.itemMeta.hasPermanentItem("BossRune5")) {
                    var spawnX: Int;
                    spawnX = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var spawnY: Int;
                    spawnY = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var gameHero: en.Hero;
                    gameHero = this._level.game.hero;
                    (new en.inter.HotkBossCellNote(this._level, spawnX, spawnY, (gameHero == null ? this.dir : ((this.cx + this.xr) * 24.0 > (gameHero.cx + gameHero.xr) * 24.0 ? -1 : 1)))).init();
                }
            }
        }
    }

    public function setTopFloorState(walkable: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
            var n: Int;
            if (this._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                n = cellToRoom;
            }
            var n2: Int;
            if (e._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap2.wid && eCy >= 0 && eCy < levelMap2.hei ? levelMap2.cellToRoom[eCx + eCy * levelMap2.wid] : -1);
                n2 = cellToRoom2;
            }
            if (n == n2 && e.cy < this.playZone.walkY) {
                if (walkable) {
                    e.close();
                } else {
                    e.open();
                }
            }
        }
    }

    public function setSideFloorState(walkable: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 4391) : Array<en.ltrap.TriggeredPF>)) {
            var n: Int;
            if (this._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                n = cellToRoom;
            }
            var n2: Int;
            if (e._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap2.wid && eCy >= 0 && eCy < levelMap2.hei ? levelMap2.cellToRoom[eCx + eCy * levelMap2.wid] : -1);
                n2 = cellToRoom2;
            }
            if (n == n2 && e.cy >= this.playZone.walkY) {
                if (walkable) {
                    e.close();
                } else {
                    e.open();
                }
            }
        }
    }

    public function setSpikesState(out: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 38199) : Array<en.ltrap.TriggeredSpikes>)) {
            var n: Int;
            if (this._level == null) {
                n = -1;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                n = cellToRoom;
            }
            var n2: Int;
            if (e._level == null) {
                n2 = -1;
            } else {
                var levelMap2: LevelMap = (e._level == null ? null : e._level.map);
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var cellToRoom2: Int = (eCx >= 0 && eCx < levelMap2.wid && eCy >= 0 && eCy < levelMap2.hei ? levelMap2.cellToRoom[eCx + eCy * levelMap2.wid] : -1);
                n2 = cellToRoom2;
            }
            if (n == n2 && e.cy >= this.playZone.walkY) {
                if (out) {
                    e.goOut(false);
                } else {
                    e.goIn(false);
                }
            }
        }
    }

    public function grenadeTrack(tPoint: tool.FPoint): Void {
        var aTarget2: Entity = this.aTarget;
        var tx: Float = (aTarget2.cx + aTarget2.xr) * 24.0 + Std.int(this.aTarget.dx * 24.0 * 20.0);
        var value: Float = tx - (this.cx + this.xr) * 24.0;
        if ((value < 0.0 ? -value : value) <= 48.0) {
            var aTarget3: Entity = this.aTarget;
            var value2: Float = this.cx + this.xr;
            var dir: Int = (aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            tx = value2 * 24.0 + dir * 24 * 2;
        }
        var tPointX: Float = tPoint.x;
        var value3: Float = (tx - tPoint.x) * 0.4;
        tPoint.x = tPointX + value3;
    }

    public function grenadeExplosion(inf: Rows.MobSkillRow, g: en.Grenade, feedBack: Float): Void {
        var r: Float = inf.radius * 24.0;
        g._level.fx.deflagration((g.cx + g.xr) * 24.0, (g.cy + g.yr) * 24.0 - g.hei * 0.5, r, 16711680, 6041984);
        g._level.viewport.shakeS(feedBack, feedBack, 0.5 * feedBack);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var flag: Bool;
            if (e1.canBeHitBy(g)) {
                var value: Float;
                if (e1 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    value2 = (g.cx + g.xr) * 24.0;
                    var value3: Float;
                    value3 = (g.cy + g.yr) * 24.0 - g.hei * 0.5;
                    var value4: Float;
                    value4 = (e1.cx + e1.xr) * 24.0;
                    var value5: Float;
                    value5 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                    value = (value2 - value4) * (value2 - value4) + (value3 - value5) * (value3 - value5);
                }
                flag = value <= r * r;
            } else {
                flag = false;
            }
            if (flag) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                a.addTag(9);
                a.carrier = g;
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    var dir: Int;
                    if (e1 == null) {
                        dir = g.dir;
                    } else {
                        dir = ((g.cx + g.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1);
                    }
                    e1.bump(dir * 0.3, -0.2);
                }
            }
        }
        var infRadius: Float = inf.radius;
        var infPower: Dynamic = inf.power;
        var rand: libs.Rand = null;
        var flag2: Bool = false;
        var infPower2: Float;
        if (infPower == null) {
            infPower2 = 0.0;
        } else {
            var typeof: Type.ValueType = Type.typeof(infPower);
            switch (typeof) {
                case TInt, TFloat:
                    infPower2 = cast(infPower, Float);
                case TBool:
                    infPower2 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                case TClass(Array):
                    var infPower3: Array<Float>;
                    infPower3 = infPower;
                    if (infPower3.length == 1) {
                        if (flag2 || Cdb.NO_RANDOM) {
                            infPower2 = infPower3[0];
                        } else {
                            var infPower4: Float = infPower3[0];
                            var value6: Float;
                            if (rand == null) {
                                value6 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed;
                                value6 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value7: Float = infPower4 * value6;
                            infPower2 = (Type.typeof(infPower3[0]) == Type.ValueType.TInt ? Std.int((value7 > 0.0 ? value7 + 0.5 : (value7 < 0.0 ? value7 - 0.5 : 0.0))) : value7);
                        }
                    } else {
                        if (flag2) {
                            infPower2 = (infPower3[0] + infPower3[1]) * 0.5;
                        } else {
                            if (rand == null) {
                                var infPower5: Float = infPower3[0];
                                var infPower6: Float = infPower3[1];
                                infPower2 = infPower5 + Math.random() * (infPower6 - infPower5);
                            } else {
                                var infPower7: Float = infPower3[0];
                                var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                rand.seed = seed2;
                                infPower2 = infPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (infPower3[1] - infPower7);
                            }
                        }
                    }
                case TClass(String):
                    infPower2 = cast(Std.parseInt("0x" + (infPower == null ? null : Std.string(infPower)).substr(1, 999)), Int);
                default:
                    infPower2 = 0.0;
            }
        }
        if (!(0.0 >= infPower2) && g._level != null) {
            for (listCurrentQuadElement in g._level.listCurrentQuadElements) {
                var value8: Float;
                if (listCurrentQuadElement == null) {
                    value8 = 99999.0;
                } else {
                    var value9: Float;
                    if (listCurrentQuadElement == null) {
                        value9 = 99999.0;
                    } else {
                        var value10: Float;
                        value10 = 0.020833333333333332;
                        var value11: Float;
                        value11 = g.cx + g.xr - (listCurrentQuadElement.cx + listCurrentQuadElement.xr);
                        var value12: Float;
                        value12 = g.cy + g.yr - value10 * g.hei - (listCurrentQuadElement.cy + listCurrentQuadElement.yr - value10 * listCurrentQuadElement.hei);
                        value9 = value11 * value11 + value12 * value12;
                    }
                    value8 = Math.sqrt(value9);
                }
                if (value8 < infRadius) {
                    var value13: Float;
                    value13 = infPower2 * g.getIntensityFromDist(listCurrentQuadElement, infRadius);
                    if (value13 <= 0.0) {
                        continue;
                    }
                    var is2: Bool;
                    is2 = true;
                    if (g.parent != null) {
                        is2 = Std.is(g.parent, en.Hero);
                    }
                    if (is2) {
                        tool.atk.AttackUtils.createFromHeroAndHit(g.parent, value13, null, listCurrentQuadElement);
                    } else {
                        tool.atk.AttackUtils.createFromMobAndHit(g.parent, value13, null, listCurrentQuadElement);
                    }
                }
            }
        }
    }

    public override function behaviourAi(): Void {
        if (this.nemesisTarget != null) {
            if (this.move.canGoto(this.nemesisTarget.cx, this.cy)) {
                super.setAttackTarget(this.nemesisTarget);
                this.move.goto(this.nemesisTarget.cx, this.cy);
            } else {
                if (this.aTarget == null || !this.move.goto(this.aTarget.cx, this.cy)) {
                    var doorSocle: en.active.EtheralDoorSocle;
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
        var flag: Bool;
        if (super.getOldSkill("parry").isReady()) {
            var queuedSkill: tool.skill.OldMobSkill = null;
            var flag2: Bool = (this.queuedOldSkill == null ? false : queuedSkill == null || this.queuedOldSkill.a == queuedSkill);
            flag = !flag2;
        } else {
            flag = false;
        }
        var flag3: Bool;
        if (flag && this.action != en.mob.boss.KHAction.KH_OutOfCombat) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                var groundMap: LevelMap = (this._level == null ? null : this._level.map);
                var groundX: Int = this.cx;
                var groundY: Int = this.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0)) {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var slopeMap: LevelMap = (this._level == null ? null : this._level.map);
                        var slopeX: Int = this.cx;
                        var slopeY: Int = this.cy;
                        flag3 = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag3 = false;
                    }
                } else {
                    flag3 = true;
                }
            } else {
                flag3 = false;
            }
        } else {
            flag3 = false;
        }
        var flag4: Bool;
        if (flag3 && !super.aiLocked() && !super.isUnconscious()) {
            var aTarget: Entity = this.aTarget;
            var value: Float;
            if (aTarget == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (aTarget.cy + aTarget.yr - roundtripScale * aTarget.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            flag4 = value >= cast(super.getOldSkillInfos("parry").props.distance, Float);
        } else {
            flag4 = false;
        }
        if (flag4) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                var flag5: Bool;
                if (e.life > 0 && !e.destroyed && e._team == this._level.teamHero) {
                    var dir: Int;
                    dir = this.dir;
                    var dir3: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
                    if (dir == dir3) {
                        var value5: Float;
                        if (e == null) {
                            value5 = 99999.0;
                        } else {
                            var value6: Float;
                            if (e == null) {
                                value6 = 99999.0;
                            } else {
                                var roundtripScale:Float = 0.020833333333333332;
                                var value7: Float;
                                value7 = this.cx + this.xr - (e.cx + e.xr);
                                var value8: Float;
                                value8 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                                value6 = value7 * value7 + value8 * value8;
                            }
                            value5 = Math.sqrt(value6);
                        }
                        flag5 = value5 <= 3.0;
                    } else {
                        flag5 = false;
                    }
                } else {
                    flag5 = false;
                }
                var flag6: Bool;
                if (flag5) {
                    var eDx: Float;
                    eDx = e.dx;
                    flag6 = (eDx > 0.0 ? 1 : (eDx < 0.0 ? -1 : 0)) == ((e.cx + e.xr) * 24.0 > (this.cx + this.xr) * 24.0 ? -1 : 1);
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    super.getOldSkill("parry").prepare(null);
                    break;
                }
            }
        }
    }

    public function chooseAction(force: Bool = false): Void {
        if (!force && (this.action != en.mob.boss.KHAction.KH_Wait || this.curActionTimeF / 60.0 <= 1.4)) {
            return;
        }
        var combatPhase: Int = this.combatPhase;
        var rlist: RandList<en.mob.boss.KHAction>;
        var a: en.mob.boss.KHAction;
        switch (combatPhase) {
            case 0:
                rlist = new RandList(null, cast null);
                rlist.add(en.mob.boss.KHAction.KH_HeavyCC, 50);
                rlist.add(en.mob.boss.KHAction.KH_ChargePush, 50);
                rlist.add(en.mob.boss.KHAction.KH_Grenade, 40);
                var n: Int = 0;
                var lastActions3: Array<en.mob.boss.KHAction> = cast this.lastActions;
                while (true) {
                    if (n >= lastActions3.length) {
                        break;
                    }
                    a = lastActions3[n];
                    n++;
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
                var n2: Int = 0;
                var lastActions4: Array<en.mob.boss.KHAction> = cast this.lastActions;
                while (true) {
                    if (n2 >= lastActions4.length) {
                        break;
                    }
                    a = lastActions4[n2];
                    n2++;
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
                var n3: Int = 0;
                var lastActions2: Array<en.mob.boss.KHAction> = cast this.lastActions;
                while (true) {
                    if (n3 >= lastActions2.length) {
                        break;
                    }
                    a = lastActions2[n3];
                    n3++;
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
        var enumIndex: Int = Type.enumIndex(this.action);
        switch (enumIndex) {
            case 0:
                this.move.stop();
                super.lookAtDelayed(this.aTarget);
            case 1:
                if (super.lookAtDelayed(this.aTarget)) {
                    var aTarget2: Entity = this.aTarget;
                    var aTargetCx: Int = this.aTarget.cx;
                    var dir = aTarget2==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget2.cx + aTarget2.xr)*24.0 ? -1:1);
                    var moveDestCX = aTargetCx - dir * 3;
                    var oldSkill: OldSkill = super.getOldSkill("ccHeavy1");
                    if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "ccHeavy1";
                    }
                    if (Std.downcast(oldSkill, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null) {
                        var oldSkill2: OldSkill = super.getOldSkill("ccHeavy1");
                        if (!Std.is(oldSkill2, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccHeavy1";
                        }
                        Std.downcast(oldSkill2, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        var flag: Bool;
                        if (moveDestCX != this.cx) {
                            var value: Float = this.aTarget.cx - this.cx;
                            flag = (value < 0.0 ? -value : value) > 2.0;
                        } else {
                            flag = false;
                        }
                        var flag2: Bool;
                        if (flag && moveDestCX >= this.playZone.left) {
                            var playZone4: Platform = this.playZone;
                            flag2 = moveDestCX <= playZone4.left + playZone4.wid - 1;
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            this.move.goto(moveDestCX, this.cy);
                        } else {
                            var value2: Float = this.aTarget.cy - this.cy;
                            var flag3: Bool;
                            if ((value2 < 0.0 ? -value2 : value2) > 2.0 && this.cx > this.playZone.left) {
                                var playZone5: Platform = this.playZone;
                                flag3 = this.cx < playZone5.left + playZone5.wid - 1;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var n2: Int;
                                if (this.dir > 0) {
                                    var n3: Int = this.playZone.left - this.cx;
                                    var d = (n3 < 0 ? -n3 : n3); n2=d;
                                } else {
                                    var playZone6: Platform = this.playZone;
                                    var n4: Int = playZone6.left + playZone6.wid - 1 - this.cx;
                                    var d = (n4 < 0 ? -n4 : n4); n2=d;
                                }
                                var jumpDir = -this.dir;                             super.shortCautiousJump(jumpDir, (((n2 > 7 ? 7 : n2):Int):Float), cast 2);
                            } else {
                                this.chooseAction(true);
                            }
                        }
                    }
                }
            case 2:
                if (super.lookAtDelayed(this.aTarget)) {
                    var aTarget3: Entity = this.aTarget;
                    var aTargetCx2: Int = this.aTarget.cx;
                    var dir2 = aTarget3==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget3.cx + aTarget3.xr)*24.0 ? -1:1);
                    var moveDestCX = aTargetCx2 - dir2 * 3;
                    var oldSkill3: OldSkill = super.getOldSkill("ccCircle1");
                    if (!Std.is(oldSkill3, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "ccCircle1";
                    }
                    if (Std.downcast(oldSkill3, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null) {
                        var oldSkill4: OldSkill = super.getOldSkill("ccCircle1");
                        if (!Std.is(oldSkill4, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccCircle1";
                        }
                        Std.downcast(oldSkill4, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        var flag4: Bool;
                        if (moveDestCX != this.cx) {
                            var value3: Float = this.aTarget.cx - this.cx;
                            flag4 = (value3 < 0.0 ? -value3 : value3) > 2.0;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4 && moveDestCX >= this.playZone.left) {
                            var playZone7: Platform = this.playZone;
                            flag5 = moveDestCX <= playZone7.left + playZone7.wid - 1;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            this.move.goto(moveDestCX, this.cy);
                        } else {
                            var value4: Float = this.aTarget.cy - this.cy;
                            if ((value4 < 0.0 ? -value4 : value4) > 2.0) {
                                var flag6: Bool;
                                if (this.cx > this.playZone.left) {
                                    var playZone8: Platform = this.playZone;
                                    flag6 = this.cx < playZone8.left + playZone8.wid - 1;
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    var n5: Int;
                                    if (this.dir > 0) {
                                        var n6: Int = this.playZone.left - this.cx;
                                        var d = (n6 < 0 ? -n6 : n6); n5=d;
                                    } else {
                                        var playZone9: Platform = this.playZone;
                                        var n7: Int = playZone9.left + playZone9.wid - 1 - this.cx;
                                        var d = (n7 < 0 ? -n7 : n7); n5=d;
                                    }
                                    var jumpDir = -this.dir;                                 super.shortCautiousJump(jumpDir, (((n5 > 3 ? 3 : n5):Int):Float), cast 2);
                                }
                                this.setAction(en.mob.boss.KHAction.KH_HeavyCC);
                            }
                        }
                    }
                }
            case 3:
                if (super.lookAtDelayed(this.aTarget)) {
                    var aTarget4: Entity = this.aTarget;
                    var aTargetCx3: Int = this.aTarget.cx;
                    var dir3 = aTarget4==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget4.cx + aTarget4.xr)*24.0 ? -1:1);
                    var moveDestCX = aTargetCx3 - dir3 * 3;
                    var oldSkill5: OldSkill = super.getOldSkill("ccStomp1");
                    if (!Std.is(oldSkill5, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "ccStomp1";
                    }
                    if (Std.downcast(oldSkill5, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null) {
                        var oldSkill6: OldSkill = super.getOldSkill("ccStomp1");
                        if (!Std.is(oldSkill6, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccStomp1";
                        }
                        Std.downcast(oldSkill6, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        var flag7: Bool;
                        if (moveDestCX != this.cx) {
                            var value5: Float = this.aTarget.cx - this.cx;
                            flag7 = (value5 < 0.0 ? -value5 : value5) > 2.0;
                        } else {
                            flag7 = false;
                        }
                        var flag8: Bool;
                        if (flag7 && moveDestCX >= this.playZone.left) {
                            var playZone10: Platform = this.playZone;
                            flag8 = moveDestCX <= playZone10.left + playZone10.wid - 1;
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            this.move.goto(moveDestCX, this.cy);
                        } else {
                            this.chooseAction(true);
                        }
                    }
                }
            case 4:
                if (super.lookAtDelayed(this.aTarget)) {
                    var aTarget5: Entity = this.aTarget;
                    var aTargetCx4: Int = this.aTarget.cx;
                    var dir4 = aTarget5==null ? this.dir : ((this.cx+this.xr)*24.0 > (aTarget5.cx + aTarget5.xr)*24.0 ? -1:1);
                    var moveDestCX = aTargetCx4 - dir4 * 3;
                    var oldSkill7: OldSkill = super.getOldSkill("ccCharge1");
                    if (!Std.is(oldSkill7, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "ccCharge1";
                    }
                    if (Std.downcast(oldSkill7, tool.skill.OldMobSkill).getTouchingAreaFor(this.aTarget) != null) {
                        var oldSkill8: OldSkill = super.getOldSkill("ccCharge1");
                        if (!Std.is(oldSkill8, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccCharge1";
                        }
                        Std.downcast(oldSkill8, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                    } else {
                        var flag9: Bool;
                        if (moveDestCX != this.cx) {
                            var value6: Float = this.aTarget.cx - this.cx;
                            flag9 = (value6 < 0.0 ? -value6 : value6) > 2.0;
                        } else {
                            flag9 = false;
                        }
                        var flag10: Bool;
                        if (flag9 && moveDestCX >= this.playZone.left) {
                            var playZone11: Platform = this.playZone;
                            flag10 = moveDestCX <= playZone11.left + playZone11.wid - 1;
                        } else {
                            flag10 = false;
                        }
                        if (flag10) {
                            this.move.goto(moveDestCX, this.cy);
                        } else {
                            var value7: Float = this.aTarget.cy - this.cy;
                            if ((value7 < 0.0 ? -value7 : value7) > 2.0) {
                                var flag11: Bool;
                                if (this.cx > this.playZone.left) {
                                    var playZone12: Platform = this.playZone;
                                    flag11 = this.cx < playZone12.left + playZone12.wid - 1;
                                } else {
                                    flag11 = false;
                                }
                                if (flag11) {
                                    var n8: Int;
                                    if (this.dir > 0) {
                                        var n9: Int = this.playZone.left - this.cx;
                                        var d = (n9 < 0 ? -n9 : n9); n8=d;
                                    } else {
                                        var playZone13: Platform = this.playZone;
                                        var n10: Int = playZone13.left + playZone13.wid - 1 - this.cx;
                                        var d = (n10 < 0 ? -n10 : n10); n8=d;
                                    }
                                    var jumpDir = -this.dir;                                 super.shortCautiousJump(jumpDir, (((n8 > 3 ? 3 : n8):Int):Float), cast 2);
                                }
                                this.setAction(en.mob.boss.KHAction.KH_HeavyCC);
                            }
                        }
                    }
                }
            case 5:
                var value9 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (value9 && !super.hasSkillCharging()) {
                    if (this.affects[15].length <= 0) {
                        var value10: Float = this.aTarget.cy - this.cy;
                        var value8 = (value10 < 0.0 ? -value10 : value10);
                        if (value8 >= 3.0) {
                            this.setAction(en.mob.boss.KHAction.KH_HeavyCC);
                        } else {
                            var aTarget6: Entity = this.aTarget;
                            if (aTarget6 == null) {
                                value8 = 99999.0;
                            } else {
                                var value11: Float;
                                if (aTarget6 == null) {
                                    value11 = 99999.0;
                                } else {
                                    var scale=0.020833333333333332;
                                    var value13: Float = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                                    var value12 = this.cy + this.yr - scale * this.hei - (aTarget6.cy + aTarget6.yr - scale * aTarget6.hei);
                                    value11 = value13 * value13 + value12 * value12;
                                }
                                value8 = Math.sqrt(value11);
                            }
                            if (value8 >= 6.0) {
                                var oldSkill9: OldSkill = super.getOldSkill("shieldCharge");
                                if (!Std.is(oldSkill9, tool.skill.OldMobSkill)) {
                                    throw "Not a OldMobSkill: " + "shieldCharge";
                                }
                                Std.downcast(oldSkill9, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                            } else {
                                if (this.cx < this.aTarget.cx) {
                                    var value14: Float = this.cx - this.playZone.left;
                                    if ((value14 < 0.0 ? -value14 : value14) >= 4.0) {
                                        if (this.delayedVolte != null) {
                                            super.onDelayedVolteCancel();
                                            this.delayedVolte = null;
                                        }
                                        var face = 1;                                    if (this.onDirChange != null && this.dir != face) {
                                            this.onDirChange(face);
                                        }
                                        @:bypassAccessor this.dir = face;
                                        var n11: Int = this.playZone.left - this.cx;
                                        var n12: Int = (n11 < 0 ? -n11 : n11);
                                        super.shortCautiousJump(-this.dir, (((n12 > 7 ? 7 : n12):Int):Float), cast 2);
                                    } else {
                                        var oldSkill10: OldSkill = super.getOldSkill("shieldCharge");
                                        if (!Std.is(oldSkill10, tool.skill.OldMobSkill)) {
                                            throw "Not a OldMobSkill: " + "shieldCharge";
                                        }
                                        Std.downcast(oldSkill10, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                                    }
                                } else {
                                    var playZone14: Platform = this.playZone;
                                    var value15: Float = this.cx - (playZone14.left + playZone14.wid - 1);
                                    if ((value15 < 0.0 ? -value15 : value15) >= 4.0) {
                                        if (this.delayedVolte != null) {
                                            super.onDelayedVolteCancel();
                                            this.delayedVolte = null;
                                        }
                                        var face = -1;                                    if (this.onDirChange != null && this.dir != face) {
                                            this.onDirChange(face);
                                        }
                                        @:bypassAccessor this.dir = face;
                                        var playZone2: Platform = this.playZone;
                                        var n13: Int = playZone2.left + playZone2.wid - 1 - this.cx;
                                        var n14: Int = (n13 < 0 ? -n13 : n13);
                                        super.shortCautiousJump(-this.dir, (((n14 > 7 ? 7 : n14):Int):Float), cast 2);
                                    } else {
                                        var oldSkill11: OldSkill = super.getOldSkill("shieldCharge");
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
                var value16 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var flag12: Bool;
                if (value16) {
                    var value17: Float = this.aTarget.cx - this.cx;
                    if (!((value17 < 0.0 ? -value17 : value17) > 2.0)){
                        var dy:Float=this.aTarget.cy-this.cy;
                        flag12 = (dy < 0.0 ? -dy : dy) < 3.0;
                    } else {
                        flag12 = true;
                    }
                } else {
                    flag12 = false;
                }
                if (flag12) {
                    var oldSkill12: OldSkill = super.getOldSkill("grenade");
                    if (!Std.is(oldSkill12, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "grenade";
                    }
                    Std.downcast(oldSkill12, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, (cast(super.getOldSkillInfos("grenade").props.count, Int) : Int) - 1);
                } else {
                    var flag13: Bool;
                    if (this.cx > this.playZone.left) {
                        var playZone15: Platform = this.playZone;
                        flag13 = this.cx < playZone15.left + playZone15.wid - 1;
                    } else {
                        flag13 = false;
                    }
                    if (flag13) {
                        var n15: Int;
                        if (this.dir > 0) {
                            var n16: Int = this.playZone.left - this.cx;
                            var d = (n16 < 0 ? -n16 : n16); n15=d;
                        } else {
                            var playZone16: Platform = this.playZone;
                            var n17: Int = playZone16.left + playZone16.wid - 1 - this.cx;
                            var d = (n17 < 0 ? -n17 : n17); n15=d;
                        }
                        var jumpDir = -this.dir;                     super.shortCautiousJump(jumpDir, (((n15 > 7 ? 7 : n15):Int):Float), cast 2);
                    } else {
                        this.chooseAction(true);
                    }
                }
            case 7:
                var value18 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                var canUse: Bool;
                if (value18) {
                    var oldSkill13: OldSkill = super.getOldSkill("castMegaBomb");
                    if (!Std.is(oldSkill13, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "castMegaBomb";
                    }
                    canUse = Std.downcast(oldSkill13, tool.skill.OldMobSkill).canUse();
                } else {
                    canUse = false;
                }
                if (canUse) {
                    var oldSkill14: OldSkill = super.getOldSkill("castMegaBomb");
                    if (!Std.is(oldSkill14, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "castMegaBomb";
                    }
                    Std.downcast(oldSkill14, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                } else {
                    this.chooseAction(true);
                }
            case 8:
                var playZone17: Platform = this.playZone;
                var value12:Float = this.cx - Std.int(playZone17.left + playZone17.wid * 0.5);
                if ((value12 < 0.0 ? -value12 : value12) >= 4.0) {
                    var mover = this.move;                var playZone18: Platform = this.playZone;
                    var n18: Int = Std.int(playZone18.left + playZone18.wid * 0.5);
                    var playZone3: Platform = this.playZone;
                    mover.goto(n18 + 4 * (this.cx < Std.int(playZone3.left + playZone3.wid * 0.5) ? 1 : -1), this.cy);
                } else {
                    var oldSkill15: OldSkill = super.getOldSkill("globalStomp");
                    if (!Std.is(oldSkill15, tool.skill.OldMobSkill)) {
                        throw "Not a OldMobSkill: " + "globalStomp";
                    }
                    Std.downcast(oldSkill15, tool.skill.OldMobSkill).prepareOnOwnerTarget(null, null);
                }
            case 9:
                var value19 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (value19) {
                    super.getOldSkill("castElites").prepare(null);
                }
            case 10:
                var n: Int = 0;
                var n19: Int = 0;
                var inlineL41: Array<en.Mob> = pr.Level.inlineL41(this._level.entitiesByClass, 32068);
                while (n19 < inlineL41.length) {
                    var e: en.Mob = inlineL41[n19];
                    n19++;
                    var n20: Int;
                    if (this._level == null) {
                        n20 = -1;
                    } else {
                        var levelMap: LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var cx6: Int = this.cx;
                        var cy2: Int = this.cy;
                        var cellToRoom: Int;
                        if (cx6 >= 0 && cx6 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                            cellToRoom = levelMap.cellToRoom[cx6 + cy2 * levelMap.wid];
                        } else {
                            cellToRoom = -1;
                        }
                        n20 = cellToRoom;
                    }
                    var n21: Int;
                    if (e._level == null) {
                        n21 = -1;
                    } else {
                        var levelMap2: LevelMap;
                        if (e._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = e._level.map;
                        }
                        var eCx: Int = e.cx;
                        var eCy: Int = e.cy;
                        var cellToRoom2: Int;
                        if (eCx >= 0 && eCx < levelMap2.wid && eCy >= 0 && eCy < levelMap2.hei) {
                            cellToRoom2 = levelMap2.cellToRoom[eCx + eCy * levelMap2.wid];
                        } else {
                            cellToRoom2 = -1;
                        }
                        n21 = cellToRoom2;
                    }
                    if (n20 == n21 && e.elite && e.life > 0 && !e.destroyed) {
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

    public function stompHit(inf: Rows.MobSkillRow, scx: Float, scy: Int): Void {
        var value: Float = scx - this.stompStart;
        var value2: Float = (inf.props.distance == null ? 1.0 : 1.0 - (value < 0.0 ? -value : value) / cast(inf.props.distance, Float));
        this._level.fx.khStomp((scx + 0.5) * 24.0, (scy + 1) * 24, 5840463, 16204843, null, null);
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/stomp_char2.wav", hxd.res.Sound) : hxd.res.Sound), scx * 24.0, scy * 24, null, null, null);
        this._level.viewport.shakeS(0.0, 0.3, 1.0);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && !(e1.cy + this.yr < scy)) {
                var value3: Float = (e1.cx + e1.xr) * 24.0 - scx * 24.0;
                if ((value3 < 0.0 ? -value3 : value3) <= 48.0 && !e1.cd._hasSetF(1386217472, cast(inf.props.effectCD, Float) * e1.cd.baseFps, false)) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this, inf.power, null);
                    a.addTag(7);
                    a.addTag(9);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        var dir: Int = (e1 == null ? this.dir : ((e1.cx + e1.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                        e1.bump(dir * cast(inf.props.bump, Float), 0.3, null);
                    }
                    if (Std.is(e1, en.Hero)) {
                        (cast e1 : en.Hero).cancelMainSkills(null);
                    }
                }
            }
        }
    }

    public override function onLand(floors: Float): Void {
        super.setAffectS(63, 99999.0);
        super.onLand(floors);
        if (floors >= 0.2) {
            this._level.viewport.shakeS(0.5, 0.5, 0.5);
            this._level.viewport.bumpAng(1.57, cast 6);
        }
    }

    public override function beforeRender(): Void {
        super.beforeRender();
        var at: Array<Int> = (this.animationTracks.get(this.spr.groupName) : haxe.ds.StringMap<Dynamic>).get("Bip001 Head");
        var value: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
        var n: Int = (at : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
        this.headPoint.x = value + n;
        var value2: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
        var y2: Int = (at : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
        this.headPoint.y = value2 + y2;
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        if (this.playZone == null) {
            var markers: Array<Marker> = ([] : Array<Marker>);
            for (item in this.bossRoom.getMarkersOfType("CustomSpot")) {
                if (item.customId == "playZone") {
                    markers.push(item);
                }
            }
            var marker: Marker = markers[0];
            hxbit.Serializer.SEQ << 24;
            hxbit.Serializer.UID++;
            var n: Int = marker.cx + this.bossRoom.x;
            var n2: Int = marker.cy + this.bossRoom.y;
            var width: Int = marker.width;
            var height: Int = marker.height;
            this.playZone = new Platform((this._level == null ? null : this._level.map), n, n2, width);
        }
        if (this.aTarget == null) {
            super.setNemesisTarget(this._level.game.hero);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.spr.groupName == "volteTaunt" || this.spr.groupName == "tauntCrouch") {
            var spr: HSprite = this.spr;
            spr.scaleX *= -1.0;
        }
        this.curActionTimeF += super.get_tmod();
        if (this.action != en.mob.boss.KHAction.KH_OutOfCombat && this.action != en.mob.boss.KHAction.KH_NextPhase) {
            super.set_sprAlpha(this.sprAlpha + (1.0 - this.sprAlpha) * 0.1);
        } else {
            super.set_sprAlpha(this.sprAlpha + (0.4 - this.sprAlpha) * 0.03);
        }
        if (this.affects[96].length > 0 && !this.cd._hasSetS(1874853888, 0.03, false)) {
            if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
                this._level.fx.khFrontShieldCharge(this, 67.19999999999999, 16767232, 14104348);
            } else {
                this._level.fx.khFrontShield(this, 24.0, (super.isChargingSkill("shieldCharge") ? 16089098 : 3115216));
            }
        }
        if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760) && !this.cd._hasSetS(1876951040, 0.03, false)) {
            this._level.fx.khSparkTrail(this);
        }
        if (this.action == en.mob.boss.KHAction.KH_OutOfCombat && !this.cd._hasSetS(1879048192, 0.03, false)) {
            this._level.fx.khOutOfCombat(this, 5165995, 9069504);
        }
        var flag: Bool;
        if (this.action == en.mob.boss.KHAction.KH_OutOfCombat) {
            var get5: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1862270976);
            var frames: Float = (get5 == null ? 0.0 : get5.frames);
            flag = frames / this.cd.baseFps <= 7.0;
        } else {
            flag = false;
        }
        if (flag) {
            var cd5: tool.Cooldown = this.cd;
            var cd6: tool.Cooldown = this.cd;
            var get6: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1862270976);
            var frames2: Float = (get6 == null ? 0.0 : get6.frames);
            if (!cd5._hasSetF(1881145344, (frames2 / this.cd.baseFps <= 3.0 ? 0.2 : 1.0) * cd6.baseFps, false)) {
                super.set_sprAlpha(1.0);
                var get8: tool.Cooldown.ToolCdInst;
                get8 = this.cd.fastCheck.get(1862270976);
                var frames3: Float = (get8 == null ? 0.0 : get8.frames);
                super.colorBlink((frames3 / this.cd.baseFps <= 3.0 ? 16726272 : 16757504), cast 1, 0.25);
            }
        }
        this.scarf.postUpdate();
    }

    public function onElitesDone(): Void {
        this.combatPhase++;
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1862270976);
        this.hasGravity = true;
        this.setAction(en.mob.boss.KHAction.KH_Wait);
        this.setTopFloorState(false);
        this.spr.get_anim().stopWithStateAnims();
        var playCustomSequence: AnimManager = this.spr.get_anim().playCustomSequence("stomp", 18, 22, null);
        if (!playCustomSequence.destroyed && playCustomSequence.stack.length > 0) {
            playCustomSequence.stack[playCustomSequence.stack.length - 1].speed = 0.5;
        }
        super.lockAiS(super.getOldSkillInfos("castElites").lockAiAfter);
        var value: Null<Float> = 0.2;
        var value2: Null<Float> = 0.7;
        if (value2 == null) {
            value2 = 0.1;
        }
        if (value == null) {
            value = 0.35;
        }
        this._level.fx.customMask(16372998, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        Audio.ME.playUIEvent(hxd.Res.load(super.getOldSkillInfos("castElites").sfxHit).toSound(), null);
        if (this.combatPhase == 1) {
            var inf: Rows.MobSkillRow = super.getOldSkillInfos("ccHeavy1");
            var oldSkill: OldSkill = super.getOldSkill("ccHeavy1");
            if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                throw "Not a OldMobSkill: " + "ccHeavy1";
            }
            Std.downcast(oldSkill, tool.skill.OldMobSkill).setTimers(inf.charge * 0.75, inf.coolDown * 0.75, inf.lockAiAfter * 0.75);
        }
    }

    public function nextPhase(): Void {
        var lastActions: Array<en.mob.boss.KHAction> = ([] : Array<en.mob.boss.KHAction>);
        lastActions[2] = null;
        this.lastActions = cast lastActions;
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
                var playZone2: Platform;
                playZone2 = this.playZone;
                super.setPosCase(playZone2.left + playZone2.wid - 1, this.playZone.walkY, null, null);
            }
        }
        this.setAction(en.mob.boss.KHAction.KH_NextPhase);
        this.setSideFloorState(false);
    }

    public override function fixedUpdate(): Void {
        if (this.inCombat()) {
            if (this.life / this.maxLife <= 0.9 && !this.cd._hasSetF(1883242496, 99999.0 * this.cd.baseFps, false)) {
                this.setSideFloorState(false);
            }
            if (this.action != en.mob.boss.KHAction.KH_OutOfCombat && this.action != en.mob.boss.KHAction.KH_NextPhase && !super.aiLocked() && !super.hasSkillCharging() && !super.isUnconscious()) {
                var combatPhase: Int = this.combatPhase;
                switch (combatPhase) {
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
                seg.push(Math.cos(pr.Game.ME.ftime * 0.02 + seg.infos.cosOffset * 2.3) * 0.25 * (0.6 + 0.4 * Math.cos(pr.Game.ME.ftime * 0.02)));
                }
            }
        }
        if (this.inCombat()) {
            if (this.action == en.mob.boss.KHAction.KH_OutOfCombat || this.action == en.mob.boss.KHAction.KH_NextPhase) {
                for (s in this.scarf.scarfs) {
                    for (seg in (cast s.segs : Array<tool.Cooldown.ScarfSegment>)) {
                seg.push(Math.cos(pr.Game.ME.ftime * 0.02 + seg.infos.cosOffset * 2.3) * 0.25 * (0.6 + 0.4 * Math.cos(pr.Game.ME.ftime * 0.02)));
                    }
                }
            } else {
                this.pushScarf(-this.dir * 0.07 * (0.6 + 0.4 * Math.cos(pr.Game.ME.ftime * 0.02)));
            }
            if (!super.aiLocked() && this.spr.groupName == "stomp") {
                this.spr.get_anim().stopWithStateAnims();
            }
            var flag: Bool;
            if (this.action != en.mob.boss.KHAction.KH_NextPhase) {
                flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                if (this.cx >= this.playZone.left) {
                    var playZone2: Platform = this.playZone;
                    flag2 = this.cx > playZone2.left + playZone2.wid - 1;
                } else {
                    flag2 = true;
                }
            } else {
                flag2 = false;
            }
            if (flag2 && !this.cd._hasSetF(1885339648, 0.3 * this.cd.baseFps, false)) {
                this.setAction(en.mob.boss.KHAction.KH_Wait);
                this.move.stop();
                var playZone3: Platform = this.playZone;
                super.bump(0.5 * (this.cx < Std.int(playZone3.left + playZone3.wid * 0.5) ? 1 : -1), -0.85, true);
            }
            var flag3: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            if (flag3 && this.cy < this.playZone.walkY) {
                super.popText(GetText.inlineL113(Lang.t, "Mais que fais-je ici ?!", null), 9353412);
                this.setAction(en.mob.boss.KHAction.KH_Wait);
                this.move.stop();
                var playZone4: Platform = this.playZone;
                super.bump(0.3 * (this.cx < Std.int(playZone4.left + playZone4.wid * 0.5) ? 1 : -1), -0.1, true);
            }
            var flag4: Bool;
            if (this.stompLeft != -1.0 || this.stompRight != -1.0) {
                var cd5: tool.Cooldown = this.cd;
                var rpCd = this.cd;
                var value: Float = cast(super.getOldSkillInfos("ccStomp2").props.tick, Float) * rpCd.baseFps;
                var flag5: Bool;
                if (cd5.fastCheck.exists(1384120320)) {
                    flag5 = true;
                } else {
                    cd5._setF(1384120320, value, false);
                    flag5 = false;
                }
                flag4 = !flag5;
            } else flag4 = false;
            var inf: Rows.MobSkillRow;
            var a: tool.atk.AttackData;
            if (flag4) {
                inf = super.getOldSkillInfos("ccStomp2");
                this.stompHit(inf, this.stompLeft, this.stompY);
                this.stompHit(inf, this.stompRight, this.stompY);
                if (this.stompLeft != -1.0) {
                    this.stompLeft -= cast(inf.props.speed, Float);
                    var hasColl: Bool;
                var rpLeft = this.stompLeft;
                if (!(this.stompStart - cast(inf.props.distance, Float) >= rpLeft)) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var stompLeft2: Int = Std.int(this.stompLeft);
                        var stompY2: Int = this.stompY;
                        hasColl = levelMap.hasColl(stompLeft2, stompY2);
                    } else {
                        hasColl = true;
                    }
                    var flag6: Bool;
                    if (!hasColl) {
                        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                        var stompLeft3: Int = Std.int(this.stompLeft);
                        var n: Int = this.stompY + 1;
                        flag6 = !(levelMap2.hasColl(stompLeft3, n));
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        this.stompLeft = -1.0;
                    }
                }
                if (this.stompRight != -1.0) {
                    this.stompRight += cast(inf.props.speed, Float);
                    var hasColl2: Bool;
                    if (!(this.stompRight >= this.stompStart + cast(inf.props.distance, Float))) {
                        var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                        var stompRight2: Int = Std.int(this.stompRight);
                        var stompY3: Int = this.stompY;
                        hasColl2 = levelMap3.hasColl(stompRight2, stompY3);
                    } else {
                        hasColl2 = true;
                    }
                    var flag7: Bool;
                    if (!hasColl2) {
                        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                        var stompRight3: Int = Std.int(this.stompRight);
                        var n2: Int = this.stompY + 1;
                        flag7 = !(levelMap4.hasColl(stompRight3, n2));
                    } else {
                        flag7 = true;
                    }
                    if (flag7) {
                        this.stompRight = -1.0;
                    }
                }
                if (this.stompRight == -1.0 && this.stompLeft == -1.0 && this.bossRushModifiers.stompChain > 0) {
                    if (this.bossRushModifiers.stompChainNumber > 0) {
                        var oldSkill: OldSkill = super.getOldSkill("ccStomp2");
                        if (!Std.is(oldSkill, tool.skill.OldMobSkill)) {
                            throw "Not a OldMobSkill: " + "ccStomp2";
                        }
                        this.queueAttack(Std.downcast(oldSkill, tool.skill.OldMobSkill), false, null);
                    }
                    var bossRushModifiers: { var chargeChainAttack: Bool; var enabled: Bool; var hasShockers: Bool; var stompChain: Int; var stompChainNumber: Int; var tougherElitePhase: Bool; };
                    bossRushModifiers = this.bossRushModifiers;
                    bossRushModifiers.stompChainNumber--;
                }
            }
            if (this.action == en.mob.boss.KHAction.KH_OutOfCombat) {
                super.setAffectS(5, 0.1);
                super.disableRepellingForS(0.1, true);
            }
            if (this.cd.fastCheck.exists(134217728) && !this.cd.fastCheck.exists(1845493760)) {
                var inf = super.getOldSkillInfos("shieldCharge");
                super.removeAllAffects(15);
                if (this.delayedVolte == null) {
                    this.dx += cast(inf.props.speed, Float) * this.dir * super.getMoveSpeedMul();
                }
                super.setAffectS(96, 0.1, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), null);
                var e: tool.Team.TeamIterator;
                if (this._team == null) {
                    e = null;
                } else {
                    var team: tool.Team = this._team;
                    e = team.opponentsIterator.reset(team);
                }
                while (e.hasNext()) {
                    var e1: Entity = e.next();
                    var flag8: Bool;
                    if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this) && this.dir == (e1 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e1.cx + e1.xr) * 24.0 ? -1 : 1))) {
                            var cx6: Int = this.cx;
                            var cx7: Float = cx6;
                            var xr3: Float = this.xr;
                            var value2: Float = (cx7 + xr3) * 24.0;
                            var e1Cx3: Int = e1.cx;
                            var e1Cx4: Float = e1Cx3;
                            var e1Xr2: Float = e1.xr;
                            var value3: Float = value2 - (e1Cx4 + e1Xr2) * 24.0;
                            flag8 = ((value3 < 0.0 ? -value3 : value3) <= 86.4);
                    } else {
                        flag8 = false;
                    }
                    if (flag8 && e1.cy >= this.cy - 2 && e1.cy <= this.cy + 1) {
                        var e1Cd: tool.Cooldown = e1.cd;
                        var infProps: Rows.MobSkillRowProps;
                        infProps = inf.props;
                        var propsEffectCD: Float = cast(infProps.effectCD, Float);
                        var e1Cd2: tool.Cooldown = e1.cd;
                        var value4: Float = propsEffectCD * e1Cd2.baseFps;
                        var flag9: Bool;
                        if (e1Cd.fastCheck.exists(1887436800)) {
                            flag9 = true;
                        } else {
                            e1Cd._setF(1887436800, value4, false);
                            flag9 = false;
                        }
                        if (!flag9) {
                            var infPower: Dynamic = inf.power;
                            a = tool.atk.AttackUtils.createFromMob(this, infPower, null);
                            tool.atk.AttackUtils.hit(a, e1);
                            if (a.isSuccess()) {
                                e1.setAffectS(8, cast(inf.props.duration, Float));
                                var dir3: Int = this.dir;
                                e1.bump(dir3 * 1.2, 0.0, null);
                            } else {
                                if (a.hitResult == HitResult.Block) {
                                    if (e1.affects[3].length <= 0) {
                                        var dir4: Int = this.dir;
                                        e1.bump(dir4 * 0.6, 0.3, null);
                                    }
                                    super.cancelVelocities();
                                    var dir5: Int = this.dir;
                                    super.bump(-dir5 * 0.3, 0.0, null);
                                    var cd6: tool.Cooldown = this.cd;
                                    var cd3: tool.Cooldown = cd6;
                                    var frames: Float = Math.ffloor(0.1 * this.cd.baseFps * 1000.0) / 1000.0;
                                    var fastCheck5: haxe.ds.IntMap<tool.Cooldown.ToolCdInst> = cd6.fastCheck;
                                    var get6: tool.Cooldown.ToolCdInst = fastCheck5.get(1845493760);
                                    if (!(get6 != null && frames < get6.frames && false)) {
                                    if (frames <= 0.0 && get6 != null) {
                                        if (get6 != null) {
                                            var cdList: Array<tool.Cooldown.ToolCdInst> = cast cd6.cdList;
                                            cdList.remove(get6);
                                            get6.frames = 0.0;
                                            cd6.fastCheck.remove(get6.k);
                                        }
                                    } else {
                                        if (get6 != null) {
                                            get6.frames = frames;
                                        } else {
                                            var cdInst: tool.Cooldown.ToolCdInst = new tool.Cooldown.ToolCdInst(1845493760, frames);
                                            var fastCheck6: haxe.ds.IntMap<tool.Cooldown.ToolCdInst> = cd6.fastCheck;
                                            fastCheck6.set(1845493760, cdInst);
                                            cd6.cdList.push(cdInst);
                                        }
                                    }
                    }
                                }
                            }
                        } else {
                            if (e1.affects[3].length <= 0) {
                                var dir6: Int = this.dir;
                                e1.bump(dir6 * 0.4, 0.0, null);
                            }
                        }
                    }
                }
                var flag10: Bool;
                if (this.affects[15].length <= 0) {
                if (!(this.dir == -1 && this.cx <= this.playZone.left + 1)) {
                        if (this.dir == 1) {
                            var playZone5: Platform = this.playZone;
                            flag10 = (this.cx >= playZone5.left + playZone5.wid - 1 - 1);
                        } else {
                            flag10 = false;
                        }
                } else flag10 = true;
                } else {
                    flag10 = false;
                }
                if (flag10) {
                    var audioTmp3 = this._level.lAudio;
                    var loaderTmp3 = hxd.Res.get_loader();
                    audioTmp3.playEventOn((cast loaderTmp3.loadCache("sfx/inter/forge_piston_hit.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
                    if (--this.shieldChargeCpt > 0) {
                        this.cd._setF(1845493760, 0.3 * this.cd.baseFps, false);
                        var audioTmp4 = this._level.lAudio;
                        var loaderTmp4 = hxd.Res.get_loader();
                        audioTmp4.playEventAt((cast loaderTmp4.loadCache("sfx/enm/enm_hand_cccharge2.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                        var dir: Int = ((this : en.mob.boss.KingsHand).dir * -1 >= 0 ? 1 : -1);
                        if ((this : en.mob.boss.KingsHand).onDirChange != null && (this : en.mob.boss.KingsHand).dir != dir) {
                            (this : en.mob.boss.KingsHand).onDirChange(dir);
                        }
                        @:bypassAccessor (this : en.mob.boss.KingsHand).dir = dir;
                        this.dx *= 0.3;
                        this._level.viewport.shakeS(0.5, 0.0, 1.0);
                        this._level.viewport.bumpDir(this.dir, cast 3);
                        this.spr.get_anim().play("rise", null, null);
                    } else {
                        if (this.bossRushModifiers.chargeChainAttack) {
                            var baseActions: RandList<en.mob.boss.KHAction> = new RandList(null, (cast [en.mob.boss.KHAction.KH_HeavyCC, en.mob.boss.KHAction.KH_CircularCC, en.mob.boss.KHAction.KH_StompCC, en.mob.boss.KHAction.KH_ChargeCC, en.mob.boss.KHAction.KH_ChargePush] : Array<Dynamic>));
                            this.setAction(baseActions.draw(null));
                        } else {
                            this.resetAction();
                        }
                        super.removeAllAffects(96);
                        var cd8: tool.Cooldown = this.cd;
                        cd8._unsetK(134217728);
                        super.unlockAi();
                        this._level.viewport.shakeS(0.5, 0.0, 1.0);
                        this._level.viewport.bumpDir(this.dir, cast 3);
                        var value5: Float = -this.dir * 0.55;
                        if (this.life > 0 && !this.destroyed) {
                            var n3: Int = (value5 > 0.0 ? 1 : -1);
                            var value6: Float = 0.5 + (this.dx + this.bdx + (value5 < 0.0 ? -value5 : value5)) * 5.0;
                            var value7: Float;
                            if (super.get_pf() == null) {
                                value7 = 0.0;
                            } else {
                                var value8: Float = this.cx + this.xr;
                                var left: Int;
                                if (n3 == -1) {
                                    left = super.get_pf().left;
                                } else {
                                    var pf: Platform = super.get_pf();
                                    left = pf.left + pf.wid - 1 + 1;
                                }
                                var value9: Float = value8 - left;
                                value7 = (value9 < 0.0 ? -value9 : value9);
                            }
                            if (value6 < value7) {
                                super.bump(value5, 0.0, true);
                            }
                        }
                        this.dx *= 0.3;
                    }
                }
            }
        }
        this.cameraTrackingDisabled = this.action == en.mob.boss.KHAction.KH_NextPhase || this.action == en.mob.boss.KHAction.KH_OutOfCombat;
    }

    public function applyBossRushModifier(bossRushData: Rows.BossRushBossesRowProps): Void {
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
            var sbFx: HSpriteBatch = this.sbFx;
            if (sbFx != null && sbFx.parent != null) {
                sbFx.parent.removeChild(sbFx);
            }
            this.sbFx = null;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.KingsHand.__eclids;
    }
}
