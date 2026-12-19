// This file has been completely decompiled.
package en.inter.npc;

import level.Room;
import ui.AspectSelect;
import ui.LightTip;
import libs.RandDeck;
import libs.data.GetText;
class AspectMaster extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.AspectMaster);
    public static var __eclids: Array<Int> = [51661, 151, 47977, 38538];

    public var headFlip: Bool;
    public var selectedAspectId: Int;
    public var locked: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.locked = false;
        this.selectedAspectId = -1;
        this.headFlip = false;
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
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_boy8.wav", hxd.res.Sound) : hxd.res.Sound));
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
        e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var6: User;
        var cd3: tool.Cooldown;
        var cd4: tool.Cooldown;
        var get3: tool.Cooldown.CdInst;
        var var27: Float;
        super.onActivate(by, lp);
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.game.user;
        }
        var6.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 3, true);
        var hasJustUnlockedGuillainHead: Bool = tool.HeadCheckHelper.checkGuillainMeetHeads(null);
        if (this.locked) {
            var var43: String = GetText.inlineL113(Lang.t, "U35_ASPECTMASTER_NOTAVAILABLE", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var43, null, null, null);
                if (this.lastSay != null) {
                    cd3 = this.cd;
                    cd4 = this.cd;
                    get3 = this.cd.fastCheck.get(226492416);
                    if (get3 == null) {
                        var27 = 0.0;
                    } else {
                        var27 = get3.frames;
                    }
                    cd3._setF(226492416, var27 / this.cd.baseFps * 0.7 * cd4.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
            if (hasJustUnlockedGuillainHead) {
                this._level.game.log.head("Guillain");
            }
            return;
        }
        if (this.progress == 0 && !this.cd.fastCheck.exists(1017118720)) {
            var onComplete: (Void -> Void) = () -> {
        var var10: User;
        this.h.spr.get_anim().stopWithStateAnims();
        this.closeAllSays();
        this.stopTalking();
        this._level.viewport.track(this.h, null);
        if (this._level == null) {
            var10 = null;
        } else {
            var10 = this._level.game.user;
        }
        var10.story.incNpcProgress(this.npcId);
        this.cd._setS(1017118720, 99999.0, false);
        if (hasJustUnlockedGuillainHead) {
            this._level.game.log.head("Guillain");
        }
        return;
    };
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this.h.lookAt(this), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(function() {}, 400, null);
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(function() {}, 100, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hello! I just arrived here! || Doc Guillain first dialog", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "I'm the new doctor.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "I noticed that you were having a hard time surviving the island and I'm looking for a new guin... ahem... collaborator, to help me do some experiments! I call them Aspects.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "They are incredible enhancements, designed to make their host way stronger.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Would you like to try one? Come on, it's free!", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "I mean, I owe you that much, considering that I developed them using your corp... errrm, stuff that I found.", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Oh and come back often! I tend to develop new Aspects with every new... source of material!", null), null, null, null), 0, null);
            gc.cm.__add(function() {}, 0, "");
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(() -> onComplete(), 0, null);
            gc.cm.__add(function() { gc.destroyed = true; }, 0, null);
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
        var random2: Int = Std.random(3);
        switch (random2) {
            case 0:
                var var28: String = GetText.inlineL113(Lang.t, "Howdy, science friend! How are we going to enhance you today? || Doc Guillain emotes", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var28, null, null, null);
                    if (this.lastSay != null) {
                        var cd2: tool.Cooldown;
                        cd2 = this.cd;
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var get2: tool.Cooldown.CdInst;
                        get2 = this.cd.fastCheck.get(226492416);
                        var var19: Float;
                        if (get2 == null) {
                            var19 = 0.0;
                        } else {
                            var19 = get2.frames;
                        }
                        cd2._setF(226492416, var19 / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var var67: String = GetText.inlineL113(Lang.t, "Over here! Come give your body to science!", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var67, null, null, null);
                    if (this.lastSay != null) {
                        var cd4: tool.Cooldown;
                        cd4 = this.cd;
                        var cd5: tool.Cooldown;
                        cd5 = this.cd;
                        var get4: tool.Cooldown.CdInst;
                        get4 = this.cd.fastCheck.get(226492416);
                        var var82: Float;
                        if (get4 == null) {
                            var82 = 0.0;
                        } else {
                            var82 = get4.frames;
                        }
                        cd4._setF(226492416, var82 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var var123: String = GetText.inlineL113(Lang.t, "My other collaborators? Let's just say that they... HAD to quit.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var123, null, null, null);
                    if (this.lastSay != null) {
                        var cd6: tool.Cooldown;
                        cd6 = this.cd;
                        var cd7: tool.Cooldown;
                        cd7 = this.cd;
                        var get6: tool.Cooldown.CdInst;
                        get6 = this.cd.fastCheck.get(226492416);
                        var var138: Float;
                        if (get6 == null) {
                            var138 = 0.0;
                        } else {
                            var138 = get6.frames;
                        }
                        cd6._setF(226492416, var138 / this.cd.baseFps * 0.7 * cd7.baseFps, false);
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
            var var16: Int;
            if (gameHero == null) {
                var16 = this.dir;
            } else {
                var16 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            this.headFlip = var16 != this.dir;
        } else {
            this.headFlip = false;
        }
    }

    public function lock(): Void {
        this.locked = true;
    }

    public override function getCLID(): Int {
        return en.inter.npc.AspectMaster.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
        this.selectedAspectId = -1;
        this.locked = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.AspectMaster.__eclids;
    }

    public static function __anon_25355(): Void {
    }

    public static function __anon_25357(): Void {
    }

    public static function __anon_25358(): Void {
    }

    public static function __anon_25360(): Void {
    }

    public static function __anon_25362(): Void {
    }

    public static function __anon_25364(): Void {
    }

    public static function __anon_25366(): Void {
    }

    public static function __anon_25368(): Void {
    }

    public static function __anon_25370(): Void {
    }

    public static function __anon_25372(): Void {
    }
}
