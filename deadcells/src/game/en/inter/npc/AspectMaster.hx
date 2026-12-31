// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import ui.AspectSelect;
import ui.LightTip;
import libs.RandDeck;
import libs.data.GetText;

class AspectMaster extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [51661, 151, 47977, 38538];

    public var headFlip: Bool = false;
    public var selectedAspectId: Int = -1;
    public var locked: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.AspectMaster);
        super.autoPlace(r, "aspect", 1);
        this.xr = 0.5;
        this.needsLongPress = true;
        this.radius = 24.0;
        this.hei = 60.0;
        super.set_targetable(false);
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.requireNoMobAround = false;
        this.activationPriority += 1.0;
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy1);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy2);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy3);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy4);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy5);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy6);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy7);
        this.speechSfxDeck.push(hxd.Res.sfx.npc.npc_speech_boy8);
        this.speechSfxDeck.shuffle();
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var dy2: Float = this.dy;
        this.dy = -(dy2 < 0.0 ? -dy2 : dy2);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "merchantAspectsIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("MerchantAspectsNoPerkIdle", 2, 0.1, () -> this.locked);
        this.spr.get_anim().registerStateAnim("merchantAspectsIdleFlip", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("merchantAspectsIdle", 0, 0.2, null);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t.get("Parler",null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var user: User;
        var cd3: tool.Cooldown;
        var cd4: tool.Cooldown;
        var toolCdInst: tool.Cooldown.ToolCdInst;
        var frames: Float;
        super.onActivate(by, lp);
        if (this._level == null) {
            user = null;
        } else {
            user = this._level.game.user;
        }
        user.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 3, true);
        var hasJustUnlockedGuillainHead: Bool = tool.HeadCheckHelper.checkGuillainMeetHeads(null);
        if (this.locked) {
            var text: String = Lang.t.get("U35_ASPECTMASTER_NOTAVAILABLE",null);
            if (this.life > 0 && !this.destroyed) {
                super.say(text, null, null, null);
                if (this.lastSay != null) {
                    cd3 = this.cd;
                    cd4 = this.cd;
                    toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                    if (toolCdInst == null) {
                        frames = 0.0;
                    } else {
                        frames = toolCdInst.frames;
                    }
                    cd3.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
            if (hasJustUnlockedGuillainHead) {
                this._level.game.log.head("Guillain");
            }
            return;
        }
        if (this.progress == 0 && !this.cd.has("hasChatted")) {
            var onComplete: (Void -> Void) = () -> {
        var user2: User;
        this.h.spr.get_anim().stopWithStateAnims();
        this.closeAllSays();
        this.stopTalking();
        this._level.viewport.track(this.h, null);
        if (this._level == null) {
            user2 = null;
        } else {
            user2 = this._level.game.user;
        }
        user2.story.incNpcProgress(this.npcId);
        this.cd.setF("hasChatted", 99999.0 * this.cd.baseFps, false);
        if (hasJustUnlockedGuillainHead) {
            this._level.game.log.head("Guillain");
        }
        return;
    };
            var gc: GameCinematic = new GameCinematic();
            gc.cm.create({
                this.h.lookAt(this);
                this._level.viewport.track(this, null);
                400;
                gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, (null:Void->Void));
                end;
                100;
                this.say(Lang.t.get("Hello! I just arrived here! || Doc Guillain first dialog",null), null, null, null);
                end;
                this.say(Lang.t.get("I'm the new doctor.",null), null, null, null);
                end;
                this.say(Lang.t.get("I noticed that you were having a hard time surviving the island and I'm looking for a new guin... ahem... collaborator, to help me do some experiments! I call them Aspects.",null), null, null, null);
                end;
                this.say(Lang.t.get("They are incredible enhancements, designed to make their host way stronger.",null), null, null, null);
                end;
                this.say(Lang.t.get("Would you like to try one? Come on, it's free!",null), null, null, null);
                end;
                this.say(Lang.t.get("I mean, I owe you that much, considering that I developed them using your corp... errrm, stuff that I found.",null), null, null, null);
                end;
                this.say(Lang.t.get("Oh and come back often! I tend to develop new Aspects with every new... source of material!",null), null, null, null);
                end;
                this.closeSay();
                onComplete();
                gc.destroyed = true;
            });
            gc.onSkip = onComplete;
        } else {
            var selectUi: AspectSelect = new AspectSelect(by, this, this.selectedAspectId);
            if (hasJustUnlockedGuillainHead) {
                selectUi.onClose = () -> this._level.game.log.head("Guillain");
            }
        }
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        super.lookAt(h);
        if (this.progress == 0) {
            return;
        }
        var random: Int = Std.random(3);
        switch (random) {
            case 0:
                var text: String = Lang.t.get("Howdy, science friend! How are we going to enhance you today? || Doc Guillain emotes",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd2.setF("keepSaying", frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var text2: String = Lang.t.get("Over here! Come give your body to science!",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text2, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames2: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd4.setF("keepSaying", frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var text3: String = Lang.t.get("My other collaborators? Let's just say that they... HAD to quit.",null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(text3, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var toolCdInst: tool.Cooldown.ToolCdInst;
                        toolCdInst = this.cd.fastCheck.get(this.cd.key("keepSaying"));
                        var frames3: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                        cd6.setF("keepSaying", frames3 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.has("talking")) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.headFlip = dir != this.dir;
        } else {
            this.headFlip = false;
        }
    }

    public function lock(): Void {
        this.locked = true;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.AspectMaster.__eclids;
    }
}
