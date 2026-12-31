// This file has been completely decompiled.
package en.inter.npc;

import cine.MeetCollectorIntern;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class CollectorIntern extends en.inter.npc.CollectorPanelNpc {
    public static var __eclids: Array<Int> = [56033, 19243, 151, 47977, 38538];

    public var isFocused: Bool = false;
    public var headFlip: Bool = false;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.CollectorIntern);
        super.autoPlace(r, null, null);
        this.xr = 0.5;
        this.hei = 48.0;
        this.radius = 12.0;
        super.set_targetable(false);
        this.requireNoMobAround = false;
        super.disableAllPhysics();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/collectorIntern.atlas"), "Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("IdleFlip", 1, 0.2, () -> this.headFlip);
        this.spr.get_anim().registerStateAnim("Idle", 0, 0.2, null);
        super.createConfLight("CollectorIntern");
        var userStory: tool.StoryManager = this._level.game.user.story;
        var counter: Null<Int> = (userStory.counters.exists("kickedBackByBerserk") ? userStory.counters.get("kickedBackByBerserk") : 0);
        if (counter == 1) {
            super.setGlitch(true);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        super.lookAt(h);
        if (this.progress == 0) {
            new MeetCollectorIntern(h, this);
        } else {
            var inlineL113: String = GetText.inlineL113(Lang.t, "Salut !", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(inlineL113, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    var cd3: tool.Cooldown;
                    cd3 = this.cd;
                    var get2: tool.Cooldown.ToolCdInst;
                    get2 = this.cd.fastCheck.get(226492416);
                    var frames: Float = (get2 == null ? 0.0 : get2.frames);
                    cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.headFlip = dir != this.dir;
        }
    }

    public override function getIdleAnimForPanel(listMask: h2d.Mask): HSprite {
        var __dcNs: Null<Bool> = null;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = cast 0;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(this.spr.lib, "Idle", n);
        if (listMask != null) {
            listMask.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        return hSprite;
    }

    public override function getPanelPixelOffset(): Int {
        return 10;
    }

    public override function onPanelClose(): Void {
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 5, true);
        if (tool.HeadCheckHelper.checkGuillainMeetHeads(null)) {
            this._level.game.log.head("Guillain");
        }
        super.onPanelClose();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.CollectorIntern.__eclids;
    }
}
