// This file has been completely decompiled.
package en.dookuInteractions;

import libs.RandDeck;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.Lib;

class DookuInteractionsManager extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.dookuInteractions.DookuInteractionsManager);
    public static var __eclids: Array<Int> = [61344, 38538];

    public var type: String;
    public var uses: Int;
    public var hero: en.Hero;
    public var allInteractions: Array<en.dookuInteractions.DookuInteraction>;
    public var interactionList: Array<en.dookuInteractions.DookuInteraction>;
    public var interactionDh: tool.DecisionHelper;
    public var ignoreCdInteractionList: Array<en.dookuInteractions.DookuInteraction>;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        var cdInst: tool.Cooldown.CdInst;
        this.uses = 0;
        super(lvl, cx, cy);
        this.hero = hero;
        super.disableAllPhysics();
        this.hei = 111.60000000000001;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this.type = "Manager";
        this.initInteractionList();
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).globalCd * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(784334848);
        if (get2 == null || var31 >= get2.frames || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(784334848, var31);
                    cd2.fastCheck.set(784334848, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.colLayer = 0;
    }

    public override function init(): Void {
        super.init();
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
        this.initInteractionList();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/DookuHumanoid.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/DookuHumanoid0_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setColorMap("DookuHumanoid", "default", null);
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> true, true, null);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        super.set_sprAlpha(0.0);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_ghost8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public function initInteractionList(): Void {
        var dataDookuInteraction: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var64: tool.DecisionHelper.DecisionElement;
        this.allInteractions = [new en.dookuInteractions.DookuInteractionTurnMobIntoElite(this), new en.dookuInteractions.DookuInteractionSpawnBats(this), new en.dookuInteractions.DookuInteractionCurseFood(this), new en.dookuInteractions.DookuInteractionProjectileWave(this), new en.dookuInteractions.DookuInteractionKillMerchant(this), new en.dookuInteractions.DookuInteractionSpawnGhostEnemies(this), new en.dookuInteractions.DookuInteractionFlipScreen(this)];
        this.interactionList = ([] : Array<en.dookuInteractions.DookuInteraction>);
        this.ignoreCdInteractionList = ([] : Array<en.dookuInteractions.DookuInteraction>);
        for (interaction in this.allInteractions) {
            dataDookuInteraction = Data.dookuInteraction;
            byId2 = dataDookuInteraction.byId;
            if ((cast dataDookuInteraction.byId.get(interaction.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).ignoreGlobalCd) {
                this.ignoreCdInteractionList.push(interaction);
            } else {
                this.interactionList.push(interaction);
            }
        }
        this.interactionDh = new tool.DecisionHelper((cast this.interactionList : Array<Dynamic>));
        var interactionDh2: tool.DecisionHelper = this.interactionDh;
        var elementsCount2: Int = interactionDh2.elementsCount;
        for (var57 in 0...elementsCount2) {
            if (!interactionDh2.all[var57].out) {
                var64 = interactionDh2.all[var57];
                var64.score += (cast Data.dookuInteraction.byId.get((interactionDh2.all[var57].item : en.dookuInteractions.DookuInteraction).type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).chance;
            }
        }
    }

    public override function fixedUpdate(): Void {
        var canTrigger: Bool;
        var dataDookuInteraction: cdb.Types.IndexId<Dynamic, Dynamic>;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var chance2: Float;
        var pct: Bool;
        var var33: Bool;
        var canTrigger2: Bool;
        var cdInst: tool.Cooldown.CdInst;
        for (interaction in this.ignoreCdInteractionList) {
            canTrigger = interaction.canTrigger();
            dataDookuInteraction = Data.dookuInteraction;
            byId2 = dataDookuInteraction.byId;
            chance2 = (cast dataDookuInteraction.byId.get(interaction.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).chance;
            pct = Math.random() < (chance2 < 0.0 ? 0.0 : (chance2 > 1.0 ? 1.0 : chance2));
            if (canTrigger && pct) {
                this.triggerInteraction(interaction);
                return;
            }
            if (canTrigger) {
                interaction.onTriggerFail();
            }
        }
        var canUpdate: Bool = !this.cd.fastCheck.exists(784334848) && !this.cd.fastCheck.exists(1136656384) && this.uses < (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).maxUses;
        if (!canUpdate) {
            return;
        }
        this.interactionDh.reset(true, false);
        var canTriggerAnInteraction: Bool = false;
        var chosenInteraction: en.dookuInteractions.DookuInteraction = null;
        while (true) {
            if (this.interactionDh != null) {
                var interactionDh2: tool.DecisionHelper = this.interactionDh;
                var var56: Int = 0;
                var elementsCount2: Int = interactionDh2.elementsCount;
                for (var29 in 0...elementsCount2) {
                    if (!interactionDh2.all[var29].out) {
                        var56++;
                    }
                }
                var33 = var56 != 0;
            } else {
                var33 = false;
            }
            if (!var33 || canTriggerAnInteraction != false) {
                break;
            }
            var scoredRandom: en.dookuInteractions.DookuInteraction = this.interactionDh.getScoredRandom(Lib.rnd);
            chosenInteraction = scoredRandom;
            if (chosenInteraction == null) {
                break;
            }
            canTrigger2 = scoredRandom.canTrigger();
            if (canTrigger2) {
                canTriggerAnInteraction = true;
                this.triggerInteraction(scoredRandom);
            } else {
                var interactionDh3: tool.DecisionHelper = this.interactionDh;
                var elementsCount3: Int = interactionDh3.elementsCount;
                for (var71 in 0...elementsCount3) {
                    if (!interactionDh3.all[var71].out) {
                        if (interactionDh3.all[var71].item == chosenInteraction) {
                            interactionDh3.all[var71].out = true;
                        }
                    }
                }
            }
        }
        if (!canTriggerAnInteraction) {
            var cd2: tool.Cooldown = this.cd;
            var var104: Float = Math.ffloor((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).retryCd * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1136656384);
            if (get2 == null || var104 >= get2.frames || !false) {
                if (var104 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var104;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1136656384, var104);
                        cd2.fastCheck.set(1136656384, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public function triggerInteraction(toTrigger: en.dookuInteractions.DookuInteraction): Void {
        var cdInst: tool.Cooldown.CdInst;
        toTrigger.triggerStartup();
        var cd2: tool.Cooldown = this.cd;
        var var29: Float = Math.ffloor((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).globalCd * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(784334848);
        if (get2 == null || var29 >= get2.frames || !false) {
            if (var29 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var29;
                } else {
                    cdInst = new tool.Cooldown.CdInst(784334848, var29);
                    cd2.fastCheck.set(784334848, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var pos: h2d.col.IPoint = toTrigger.getDookuPos();
        super.setPosCase(pos.x, pos.y, null, null);
        var var46: Int = (toTrigger.getDookuDir() >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var46) {
            this.onDirChange(var46);
        }
        this.dir = var46;
        this.uses++;
        this.dookuAppear();
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        for (interaction in this.allInteractions) {
            interaction.update(super.get_tmod());
        }
    }

    public function dookuAppear(): Void {
        var var25: LibGroup;
        var var96: LibGroup;
        super.set_sprAlpha(1.0);
        var play2: AnimManager = this.spr.get_anim().play("tpLoop", null, null);
        var var48: Float = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time + (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time;
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var25 = sprLib.currentGroup;
            } else {
                var25 = sprLib.groups.get(group2);
            }
            play2.stack[play2.stack.length - 1].speed = var25.anim.length * (1.0 / var48 / 30.0);
        }
        var anim2: AnimManager = this.spr.get_anim();
        anim2.play("tpEnd", 1, true);
        var recoveryTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.time;
        if (!anim2.destroyed && anim2.stack.length > 0) {
            var sprLib2: SpriteLib = anim2.spr.lib;
            var group3: String = anim2.stack[0].group;
            if (group3 == null) {
                var96 = sprLib2.currentGroup;
            } else {
                var96 = sprLib2.groups.get(group3);
            }
            anim2.stack[anim2.stack.length - 1].speed = var96.anim.length * (1.0 / recoveryTime / 30.0);
        }
        var startup2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup;
        if (startup2.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.sfx).toSound();
            this._level.lAudio.playEventAt(sfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public function dookuDisable(): Void {
        this.delayer.addS(null, this.dookuDisappear, cast((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).props.delay, Float));
    }

    public function dookuDisappear(): Void {
        var var25: LibGroup;
        var play2: AnimManager = this.spr.get_anim().play("tpLoad", null, null);
        var var58: Float = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).startup.time + (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).execute.time + (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.time;
        if (!play2.destroyed && play2.stack.length > 0) {
            var sprLib: SpriteLib = play2.spr.lib;
            var group2: String = play2.stack[0].group;
            if (group2 == null) {
                var25 = sprLib.currentGroup;
            } else {
                var25 = sprLib.groups.get(group2);
            }
            play2.stack[play2.stack.length - 1].speed = var25.anim.length * (1.0 / var58 / 30.0);
        }
        play2.stopOnLastFrame().onEnd(function() {
        this.set_sprAlpha(0.0);
        if (this.lastSay != null) {
            this.lastSay.destroyed = true;
        }
    });
        var recovery2: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery;
        if (recovery2.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : { var active: Bool; var chance: Float; var comment: String; var execute: { var anim: String; var sfx: String; var time: Float; }; var globalCd: Float; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var ignoreGlobalCd: Bool; var maxDist: Float; var maxUses: Int; var minDist: Float; var props: { @:optional var bumpX: Null<Float>; @:optional var bumpY: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var duration: Null<Float>; @:optional var max: Dynamic; @:optional var min: Dynamic; @:optional var offsetCx: Null<Float>; @:optional var offsetCy: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var radius: Null<Float>; @:optional var speed: Null<Float>; }; var recovery: { var anim: String; var sfx: String; var time: Float; }; var retryCd: Float; var startup: { var anim: String; var sfx: String; var time: Float; }; }).recovery.sfx).toSound();
            this._level.lAudio.playEventAt(sfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function getCLID(): Int {
        return en.dookuInteractions.DookuInteractionsManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var type2: String = this.type;
        if (type2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(type2, null);
            var var20: Int = ofString2.length + 1;
            if (var20 >= 0 && var20 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var20;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var20);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var uses2: Int = this.uses;
        if (uses2 >= 0 && uses2 < 128) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = uses2;
        } else {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = 128;
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
                (@:privateAccess out8.__expand(0));
            }
            (@:privateAccess out8.b).setI32((@:privateAccess out8.pos), uses2);
            @:privateAccess out8.pos += 4;
        }
        __ctx.addKnownRef(this.hero);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("type");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("uses");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("hero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.dookuInteractions.DookuInteractionsManager.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.uses = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var v0: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var15: Int = input2.get(inPos2);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var15 == 0) {
            v0 = null;
        } else {
            v0 = __ctx.input.getString(__ctx.inPos, var15 - 1, null);
            __ctx.inPos += var15 - 1;
        }
        this.type = v0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var30: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var32: Int = input3.get(inPos3);
        if (var32 == 128) {
            var32 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.uses = var32;
        this.hero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.dookuInteractions.DookuInteractionsManager.__eclids;
    }
}
