// This file has been completely decompiled.
package en.inter.npc;

import cine.LeaveCollector;
import cine.MeetCollector;
import level.Room;
import libs.RandDeck;
import libs.data.GetText;

class Collector extends en.inter.npc.CollectorPanelNpc {
    public static var __eclids: Array<Int> = [54831, 19243, 151, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.Collector);

    public var isFocused: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.isFocused = false;
        super(lvl, NpcId.Collector);
        super.autoPlace(r, null, null);
        this.xr = 0.5;
        this.radius = 36.0;
        this.hei = this.radius * 3.5;
        super.set_targetable(false);
        this.requireNoMobAround = false;
        super.disableAllPhysics();
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector1.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector2.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector3.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector4.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector5.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector6.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector7.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.push((cast hxd.Res.get_loader().loadCache("sfx/npc/npc_speech_collector8.wav", hxd.res.Sound) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function initGfx(): Void {
        var var40: Null<Int>;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/collector.atlas"), "npcCollectorIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("npcCollectorIdle", 0, 0.2, null, true, null);
        super.createConfLight("Collector");
        var userStory: tool.StoryManager = this._level.game.user.story;
        if (userStory.counters.exists("kickedBackByBerserk")) {
            var40 = userStory.counters.get("kickedBackByBerserk");
        } else {
            var40 = 0;
        }
        if (var40 == 1) {
            super.setGlitch(true);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.cachedLights[0].offX = -this.dir * 24;
    }

    public override function onGreet(h: en.Hero): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var20: Float;
        var var41: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onGreet(h);
        super.lookAt(h);
        if (this.progress == 0) {
            new MeetCollector(h, this);
        } else {
            var var27: String = GetText.inlineL113(Lang.t, "Tiens, tiens. Mais qui voilà...", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(var27, null, null, null);
                if (this.lastSay != null) {
                    cd2 = this.cd;
                    cd3 = this.cd;
                    get2 = this.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var20 = 0.0;
                    } else {
                        var20 = get2.frames;
                    }
                    var41 = Math.ffloor(var20 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                    get3 = cd2.fastCheck.get(226492416);
                    if (get3 == null || var41 >= get3.frames || !false) {
                        if (var41 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var41;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var41);
                                cd2.fastCheck.set(226492416, cdInst);
                                cd2.cdList.push(cdInst);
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
        var var10: User;
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(524288000) && !this._level.game.hasCinematic()) {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.game.user;
            }
            if (var10.story.getNpcProgress(this.npcId) == 1) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(524288000);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
                new LeaveCollector(this._level.game.hero, this);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.Collector.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.npc.Collector.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isFocused = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
