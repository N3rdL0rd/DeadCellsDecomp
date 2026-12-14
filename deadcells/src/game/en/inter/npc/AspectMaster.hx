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
        this.spr.get_anim().registerStateAnim("MerchantAspectsNoPerkIdle", 2, 0.1, () -> this.locked, true, null);
        this.spr.get_anim().registerStateAnim("merchantAspectsIdleFlip", 1, 0.2, () -> this.headFlip, true, null);
        this.spr.get_anim().registerStateAnim("merchantAspectsIdle", 0, 0.2, null, true, null);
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
        var var57: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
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
                    var57 = Math.ffloor(var27 / this.cd.baseFps * 0.7 * cd4.baseFps * 1000.0) / 1000.0;
                    get4 = cd3.fastCheck.get(226492416);
                    if (get4 == null || var57 >= get4.frames || !false) {
                        if (var57 <= 0.0 && get4 != null) {
                            if (get4 != null) {
                                cd3.cdList.remove(get4);
                                get4.frames = 0.0;
                                cd3.fastCheck.remove(get4.k);
                            }
                        } else {
                            if (get4 != null) {
                                get4.frames = var57;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(226492416, var57);
                                cd3.fastCheck.set(226492416, cdInst2);
                                cd3.cdList.push(cdInst2);
                            }
                        }
                    }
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
        var cdInst: tool.Cooldown.CdInst;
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
        var cd2: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1017118720);
        if (get2 == null || var43 >= get2.frames || !false) {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1017118720, var43);
                    cd2.fastCheck.set(1017118720, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (hasJustUnlockedGuillainHead) {
            this._level.game.log.head("Guillain");
        }
        return;
    };
            var gc: GameCinematic = new GameCinematic();
            gc.cm.__beginNewQueue();
            gc.cm.__add(() -> this.h.lookAt(this), 0, null);
            gc.cm.__add(() -> this._level.viewport.track(this, null), 0, null);
            gc.cm.__add(__anon_25355, 400, null);
            gc.cm.__add(() -> gc.heroWalkUntil(this.h, (this.cx + this.xr) * 24.0 + this.dir * 24 * 2.4, -this.dir, 2.0, null), 0, null);
            gc.cm.__add(__anon_25357, 0, "");
            gc.cm.__add(__anon_25358, 100, null);
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Hello! I just arrived here! || Doc Guillain first dialog", null), null, null, null), 0, null);
            gc.cm.__add(__anon_25360, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "I'm the new doctor.", null), null, null, null), 0, null);
            gc.cm.__add(__anon_25362, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "I noticed that you were having a hard time surviving the island and I'm looking for a new guin... ahem... collaborator, to help me do some experiments! I call them Aspects.", null), null, null, null), 0, null);
            gc.cm.__add(__anon_25364, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "They are incredible enhancements, designed to make their host way stronger.", null), null, null, null), 0, null);
            gc.cm.__add(__anon_25366, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Would you like to try one? Come on, it's free!", null), null, null, null), 0, null);
            gc.cm.__add(__anon_25368, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "I mean, I owe you that much, considering that I developed them using your corp... errrm, stuff that I found.", null), null, null, null), 0, null);
            gc.cm.__add(__anon_25370, 0, "");
            gc.cm.__add(() -> this.say(GetText.inlineL113(Lang.t, "Oh and come back often! I tend to develop new Aspects with every new... source of material!", null), null, null, null), 0, null);
            gc.cm.__add(__anon_25372, 0, "");
            gc.cm.__add(() -> this.closeSay(), 0, null);
            gc.cm.__add(() -> onComplete(), 0, null);
            gc.cm.__add(() -> gc.destroyed = true, 0, null);
            gc.onSkip = onComplete;
        } else {
            var selectUi: AspectSelect = new AspectSelect(by, this, this.selectedAspectId);
            if (hasJustUnlockedGuillainHead) {
                selectUi.onClose = () -> this._level.game.log.head("Guillain");
            }
        }
    }

    public override function onGreet(h: en.Hero): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var42: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var82: Float;
        var var94: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var138: Float;
        var var150: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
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
                        cd2 = this.cd;
                        cd3 = this.cd;
                        get2 = this.cd.fastCheck.get(226492416);
                        if (get2 == null) {
                            var19 = 0.0;
                        } else {
                            var19 = get2.frames;
                        }
                        var42 = Math.ffloor(var19 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                        get3 = cd2.fastCheck.get(226492416);
                        if (get3 == null || var42 >= get3.frames || !false) {
                            if (var42 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd2.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd2.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var42;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(226492416, var42);
                                    cd2.fastCheck.set(226492416, cdInst);
                                    cd2.cdList.push(cdInst);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 1:
                var var67: String = GetText.inlineL113(Lang.t, "Over here! Come give your body to science!", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var67, null, null, null);
                    if (this.lastSay != null) {
                        cd4 = this.cd;
                        cd5 = this.cd;
                        get4 = this.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var82 = 0.0;
                        } else {
                            var82 = get4.frames;
                        }
                        var94 = Math.ffloor(var82 / this.cd.baseFps * 0.7 * cd5.baseFps * 1000.0) / 1000.0;
                        get5 = cd4.fastCheck.get(226492416);
                        if (get5 == null || var94 >= get5.frames || !false) {
                            if (var94 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var94;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var94);
                                    cd4.fastCheck.set(226492416, cdInst2);
                                    cd4.cdList.push(cdInst2);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
            case 2:
                var var123: String = GetText.inlineL113(Lang.t, "My other collaborators? Let's just say that they... HAD to quit.", null);
                if (this.life > 0 && !this.destroyed) {
                    super.say(var123, null, null, null);
                    if (this.lastSay != null) {
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(226492416);
                        if (get6 == null) {
                            var138 = 0.0;
                        } else {
                            var138 = get6.frames;
                        }
                        var150 = Math.ffloor(var138 / this.cd.baseFps * 0.7 * cd7.baseFps * 1000.0) / 1000.0;
                        get7 = cd6.fastCheck.get(226492416);
                        if (get7 == null || var150 >= get7.frames || !false) {
                            if (var150 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd6.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd6.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var150;
                                } else {
                                    cdInst3 = new tool.Cooldown.CdInst(226492416, var150);
                                    cd6.fastCheck.set(226492416, cdInst3);
                                    cd6.cdList.push(cdInst3);
                                }
                            }
                        }
                        this.lastSay.hideBg();
                        this.lastSay.tf.set_textColor(16777215);
                    }
                }
        }
    }

    public override function fixedUpdate(): Void {
        var var16: Int;
        super.fixedUpdate();
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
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
