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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.CollectorIntern);

    public var isFocused: Bool;
    public var headFlip: Bool;

    public function new(lvl: pr.Level, r: Room) {
        this.headFlip = false;
        this.isFocused = false;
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

    public override function initGfx(): Void {
        var var49: Null<Int>;
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/collectorIntern.atlas"), "Idle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        this.spr.get_anim().registerStateAnim("IdleFlip", 1, 0.2, () -> this.headFlip, true, null);
        this.spr.get_anim().registerStateAnim("Idle", 0, 0.2, null, true, null);
        super.createConfLight("CollectorIntern");
        var userStory: tool.StoryManager = this._level.game.user.story;
        if (userStory.counters.exists("kickedBackByBerserk")) {
            var49 = userStory.counters.get("kickedBackByBerserk");
        } else {
            var49 = 0;
        }
        if (var49 == 1) {
            super.setGlitch(true);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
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
            new MeetCollectorIntern(h, this);
        } else {
            var var27: String = GetText.inlineL113(Lang.t, "Salut !", null);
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
        }
    }

    public override function getIdleAnimForPanel(listMask: h2d.Mask): HSprite {
        var var3: Null<Int> = 0;
        var var6: Null<Float> = cast 0;
        var var7: Null<Float> = 0.5;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(this.spr.lib, "Idle", var3, null);
        if (listMask != null) {
            listMask.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var6, Float);
        pivot2.centerFactorY = cast(var7, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        return hSprite;
    }

    public override function getPanelPixelOffset(): Int {
        return 10;
    }

    public override function onPanelClose(): Void {
        var var3: User;
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.game.user;
        }
        var3.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 5, true);
        if (tool.HeadCheckHelper.checkGuillainMeetHeads(null)) {
            this._level.game.log.head("Guillain");
        }
        super.onPanelClose();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.CollectorIntern.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.npc.CollectorIntern.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.isFocused = false;
        this.headFlip = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
