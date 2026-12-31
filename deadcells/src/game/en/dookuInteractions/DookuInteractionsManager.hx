// This file has been completely decompiled.
package en.dookuInteractions;

import libs.RandDeck;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.misc.Lib;

class DookuInteractionsManager extends Entity {
    @:generated public static var __eclids: Array<Int> = [61344, 38538];

    @:s public var type: String;
    @:s public var uses: Int = 0;
    @:s public var hero: en.Hero;
    public var allInteractions: Array<en.dookuInteractions.DookuInteraction>;
    public var interactionList: Array<en.dookuInteractions.DookuInteraction>;
    public var interactionDh: tool.DecisionHelper<Dynamic>;
    public var ignoreCdInteractionList: Array<en.dookuInteractions.DookuInteraction>;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        super(lvl, cx, cy);
        this.hero = hero;
        super.disableAllPhysics();
        this.hei = 111.60000000000001;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        this.type = "Manager";
        this.initInteractionList();
        var cd2: tool.Cooldown = this.cd;
        var byId: haxe.ds.StringMap<Dynamic> = Data.dookuInteraction.byId;
        cd2._setF(784334848, (cast byId.get(this.type) : Rows.DookuInteractionRow).globalCd * cd2.baseFps, false);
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
        this.spr.get_anim().registerStateAnim("idle", 0, null, () -> true);
        this.spr.blendMode = h2d.BlendMode.Alpha;
        super.set_sprAlpha(0.0);
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_ghost8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public function initInteractionList(): Void {
        this.allInteractions = [new en.dookuInteractions.DookuInteractionTurnMobIntoElite(this), new en.dookuInteractions.DookuInteractionSpawnBats(this), new en.dookuInteractions.DookuInteractionCurseFood(this), new en.dookuInteractions.DookuInteractionProjectileWave(this), new en.dookuInteractions.DookuInteractionKillMerchant(this), new en.dookuInteractions.DookuInteractionSpawnGhostEnemies(this), new en.dookuInteractions.DookuInteractionFlipScreen(this)];
        this.interactionList = ([] : Array<en.dookuInteractions.DookuInteraction>);
        this.ignoreCdInteractionList = ([] : Array<en.dookuInteractions.DookuInteraction>);
        for (interaction in this.allInteractions) {
            var dataDookuInteraction: cdb.Types.IndexId<Dynamic, Dynamic>;
            dataDookuInteraction = Data.dookuInteraction;
            if ((cast dataDookuInteraction.byId.get(interaction.type) : Rows.DookuInteractionRow).ignoreGlobalCd) {
                this.ignoreCdInteractionList.push(interaction);
            } else {
                this.interactionList.push(interaction);
            }
        }
        this.interactionDh = new tool.DecisionHelper((cast this.interactionList : Array<Dynamic>));
        var interactionDh: tool.DecisionHelper<en.dookuInteractions.DookuInteraction> = cast this.interactionDh;
        for (i in 0...interactionDh.elementsCount) {
            if (!interactionDh.all[i].out) {
                var all: tool.DecisionHelper.DecisionElement<en.dookuInteractions.DookuInteraction>;
                all = interactionDh.all[i];
                all.score += (cast Data.dookuInteraction.byId.get(interactionDh.all[i].item.type) : Rows.DookuInteractionRow).chance;
            }
        }
    }

    public override function fixedUpdate(): Void {
        var flag: Bool;
        for (interaction in this.ignoreCdInteractionList) {
            var canTrigger: Bool = interaction.canTrigger();
            var chance: Float = (cast Data.dookuInteraction.byId.get(interaction.type) : Rows.DookuInteractionRow).chance;
            var success: Bool = Math.random() < (chance < 0.0 ? 0.0 : (chance > 1.0 ? 1.0 : chance));
            if (canTrigger && success) {
                this.triggerInteraction(interaction);
                return;
            }
            if (canTrigger) {
                interaction.onTriggerFail();
            }
        }
                var available: Bool = !this.cd.fastCheck.exists(784334848) && !this.cd.fastCheck.exists(1136656384) && this.uses < (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).maxUses;
        if (!available) {
            return;
        }
        this.interactionDh.reset(true, false);
        var canTriggerAnInteraction: Bool = false;
        var chosenInteraction: en.dookuInteractions.DookuInteraction = null;
        while (true) {
            if (this.interactionDh != null) {
                var interactionDh: tool.DecisionHelper<Dynamic> = this.interactionDh;
                var n: Int = 0;
                for (i in 0...interactionDh.elementsCount) {
                    if (!interactionDh.all[i].out) {
                        n++;
                    }
                }
                flag = n != 0;
            } else {
                flag = false;
            }
            if (!flag || canTriggerAnInteraction != false) {
                break;
            }
            var scoredRandom: en.dookuInteractions.DookuInteraction = (cast this.interactionDh : tool.DecisionHelper<en.dookuInteractions.DookuInteraction>).getScoredRandom(Lib.rnd);
            chosenInteraction = scoredRandom;
            if (chosenInteraction == null) {
                break;
            }
            if (scoredRandom.canTrigger()) {
                canTriggerAnInteraction = true;
                this.triggerInteraction(scoredRandom);
            } else {
                (cast this.interactionDh : tool.DecisionHelper<en.dookuInteractions.DookuInteraction>).remove(function(element) return element == chosenInteraction);
            }
        }
        if (!canTriggerAnInteraction) {
            var cdRecv = this.cd;
            var cdFps = this.cd;
            cdRecv._setF(1136656384, (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).retryCd * cdFps.baseFps, false);
        }
    }

    public function triggerInteraction(toTrigger: en.dookuInteractions.DookuInteraction): Void {
        toTrigger.triggerStartup();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(784334848, (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).globalCd * cd2.baseFps, false);
        var pos: h2d.col.IPoint = toTrigger.getDookuPos();
        super.setPosCase(pos.x, pos.y, null, null);
        var dir: Int = (toTrigger.getDookuDir() >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.uses++;
        this.dookuAppear();
    }

    public override function preUpdate(): Void {
        super.preUpdate();
        for (interaction in this.allInteractions) {
            interaction.update(super.get_tmod());
        }
    }

    public function dookuAppear(): Void { super.set_sprAlpha(1.0); var play: AnimManager = this.spr.get_anim().play("tpLoop", null, null); var value: Float = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.time + (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute.time; if (!play.destroyed && play.stack.length > 0) { var sprLib: SpriteLib = play.spr.lib; var group2: String = play.stack[0].group; var currentGroup: LibGroup = (group2 == null ? sprLib.currentGroup : sprLib.groups.get(group2)); var speed: Float = currentGroup.anim.length * (1.0 / value / 30.0); play.stack[play.stack.length - 1].speed = speed; } var anim2: AnimManager = this.spr.get_anim(); anim2.play("tpEnd", 1, true); var recoveryTime: Float = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery.time; if (!anim2.destroyed && anim2.stack.length > 0) { var sprLib2: SpriteLib = anim2.spr.lib; var group3: String = anim2.stack[0].group; var currentGroup2: LibGroup = (group3 == null ? sprLib2.currentGroup : sprLib2.groups.get(group3)); var speed2: Float = currentGroup2.anim.length * (1.0 / recoveryTime / 30.0); anim2.stack[anim2.stack.length - 1].speed = speed2; } var startup: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup; if (startup.sfx != null) { var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.sfx).toSound(); this._level.lAudio.playEventAt(sfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null); } }

    public function dookuDisable(): Void {
        this.delayer.addS(null, this.dookuDisappear, cast((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).props.delay, Float));
    }

    public function dookuDisappear(): Void {
        var play: AnimManager = this.spr.get_anim().play("tpLoad", null, null);
        var value: Float = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).startup.time + (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).execute.time + (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery.time;
        if (!play.destroyed && play.stack.length > 0) {
            var sprLib: SpriteLib = play.spr.lib;
            var group: String = play.stack[0].group;
            var currentGroup: LibGroup = (group == null ? sprLib.currentGroup : sprLib.groups.get(group));
            var spd: Float = currentGroup.anim.length * (1.0 / value / 30.0);
            play.stack[play.stack.length - 1].speed = spd;
        }
        play.stopOnLastFrame().onEnd(function() {
        this.set_sprAlpha(0.0);
        if (this.lastSay != null) {
            this.lastSay.destroyed = true;
        }
    });
        var recovery: { var anim: String; var sfx: String; var time: Float; } = (cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery;
        if (recovery.sfx != null) {
            var sfx: hxd.res.Sound = hxd.Res.load((cast Data.dookuInteraction.byId.get(this.type) : Rows.DookuInteractionRow).recovery.sfx).toSound();
            this._level.lAudio.playEventAt(sfx, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.dookuInteractions.DookuInteractionsManager.__eclids;
    }
}
