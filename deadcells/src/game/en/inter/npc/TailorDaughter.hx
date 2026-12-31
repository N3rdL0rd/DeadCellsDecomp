// This file has been completely decompiled.
package en.inter.npc;

import cine.TailorDaughterCine;
import level.LevelMap;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.LightTip;
import libs.RandDeck;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.misc.Tweenie;
import ui.sel.HeadSelector;

class TailorDaughter extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [8539, 151, 47977, 38538];

    @:s public var pose: Int;
    public var sid: Int = 0;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.TailorDaughter);
        this.pose = Std.random(2);
        this.greetDistance = 10;
        this.hei = 48.0;
        super.autoPlace(r, "tailordaughter" + this.progress, null);
        {
            var dir: Int = (Std.random(2) * 2 - 1 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
        }
        if (this.progress == 0) {
            var dir2: Int = -1;
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/barber.atlas"), "barber_standing", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var animIndex: Int = (this.progress == 0 ? 0 : Std.random(3));
        switch (animIndex) {
            case 0:
                var loop3: AnimManager = this.spr.get_anim().play("barber_standing", null, null).loop(null);
                if (!loop3.destroyed && loop3.stack.length > 0) {
                    loop3.stack[loop3.stack.length - 1].speed = 0.4;
                }
            case 1:
                var loop4: AnimManager = this.spr.get_anim().play("TailorDaughter_Headphones", null, null).loop(null);
                if (!loop4.destroyed && loop4.stack.length > 0) {
                    loop4.stack[loop4.stack.length - 1].speed = 0.4;
                }
            default:
                var loop2: AnimManager = this.spr.get_anim().play("TailorDaughter_Sitting", null, null).loop(null);
                if (!loop2.destroyed && loop2.stack.length > 0) {
                    loop2.stack[loop2.stack.length - 1].speed = 0.4;
                }
        }
    }

    public override function initSpeechDeck(): Void {
        this.speechSfxDeck = new RandDeck(null);
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_1.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_2.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_3.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_4.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_5.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_6.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_7.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_8.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_9.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_10.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_11.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.push((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/npc/npc_daughter_voice_12.wav", hxd.res.Sound); }) : hxd.res.Sound));
        this.speechSfxDeck.shuffle();
    }

    public override function onGreet(h: en.Hero): Void {
    super.onGreet(h);
    if (this.progress == 0) {
        this.checkHeads();
        new TailorDaughterCine(h, this);
    } else {
        if (this.checkHeads()) {
            var t: String = GetText.inlineL113(Lang.t, "U35_TAILORDAUGHTER_NEWHEADS", null);
            if (this.life > 0 && !this.destroyed) {
                super.say(t, null, null, null);
                if (this.lastSay != null) {
                    var cd2: tool.Cooldown = this.cd;
                    var cd3: tool.Cooldown = this.cd;
                    var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                    var frames: Float = (get2 == null ? 0.0 : get2.frames);
                    cd2._setF(226492416, frames / this.cd.baseFps * 0.7 * cd3.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            var s: String = switch (Std.random(4)) {
                case 0: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_1", null);
                case 1: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_2", null);
                case 2: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_3", null);
                case 3: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_4", null);
                default: GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_GREET_5", null);
            };
            if (this.life > 0 && !this.destroyed) {
                super.say(s, null, null, null);
                if (this.lastSay != null) {
                    var cd4: tool.Cooldown = this.cd;
                    var cd5: tool.Cooldown = this.cd;
                    var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(226492416);
                    var frames2: Float = (get4 == null ? 0.0 : get4.frames);
                    cd4._setF(226492416, frames2 / this.cd.baseFps * 0.7 * cd5.baseFps, false);
                    this.lastSay.hideBg();
                    this.lastSay.tf.set_textColor(16777215);
                }
            }
        }
    }
}

    public function onEndCine(): Void {
        for (fe in (cast pr.Level.inlineL41(this._level.entitiesByClass, 8781) : Array<en.FocusEntity>)) {
            var roomAt: Room;
            if (fe._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (fe._level == null ? null : fe._level.map);
                roomAt = levelMap.getRoomAt(fe.cx, fe.cy);
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt == roomAt2) {
                fe.isActive = true;
            }
        }
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.incNpcProgress(this.npcId);
        var user2: User = (this._level == null ? null : this._level.game.user);
        this.progress = cast(user2.story.getNpcProgress(this.npcId), Int);
    }

    public override function onFocus(): Void {
        var e: LightTip = super.createLightTip(null);
        if (this._level.game.hero.heroHead.heroHasHead) {
            e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
        } else {
            e.addActivate(GetText.inlineL113(Lang.t, "U34_TAILORDAUGHTER_CHANGE_HEAD", null), null, null);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (by.heroHead.heroHasHead && !by.getSkinInfo().onlyDefaultHead) {
            this.openHeadSelectUI();
            return;
        }
        var nativeArray: hl.NativeArray<String> = new hl.NativeArray<String>(5);
        var t: String;
        var langT: GetText = Lang.t;
        nativeArray[0] = GetText.inlineL113(langT, "U34_TAILORDAUGHTER_TEXT_1", null);
        var langT2: GetText = Lang.t;
        nativeArray[1] = GetText.inlineL113(langT2, "U34_TAILORDAUGHTER_TEXT_2", null);
        var langT3: GetText = Lang.t;
        nativeArray[2] = GetText.inlineL113(langT3, "U34_TAILORDAUGHTER_TEXT_3", null);
        var langT4: GetText = Lang.t;
        nativeArray[3] = GetText.inlineL113(langT4, "U34_TAILORDAUGHTER_TEXT_4", null);
        var langT5: GetText = Lang.t;
        nativeArray[4] = GetText.inlineL113(langT5, "U34_TAILORDAUGHTER_TEXT_5", null);
        var texts: Array<String> = cast hl.types.ArrayObj.alloc(nativeArray);
        if (this.sid < texts.length) {
            t = texts[this.sid];
        } else {
            t = GetText.inlineL113(Lang.t, "...", null);
        }
        if (this.life > 0 && !this.destroyed) {
            super.say(t, null, null, null);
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
        this.sid++;
    }

    public function openHeadSelectUI(): Void {
        if (!this.cd._hasSetF(1021313024, 1.5 * this.cd.baseFps, false)) {
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            tw2.create_(function(): Dynamic { return viewport2.zoom; }, function(cd2: Dynamic): Void { viewport2.set_zoom(cast(cd2, Float)); }, null, 1.25, null, 250.0).update(viewport2.updateSizes);
            this._level.viewport.showFocus((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0);
            var viewport3: Viewport = this._level.viewport;
            var value: Float = (this.cx + this.xr) * 24.0;
            var value2: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0;
            viewport3.tw.create_(function(): Dynamic { return viewport3.realX; }, function(cd2: Dynamic): Void { viewport3.realX = cast(cd2, Float); }, null, value, null, 500.0);
            viewport3.tw.create_(function(): Dynamic { return viewport3.realY; }, function(cd2: Dynamic): Void { viewport3.realY = cast(cd2, Float); }, null, value2, null, 500.0);
            var cd2: Cooldown = viewport3.cd;
            cd2._setCd(155189248, 0.5 * viewport3.cd.baseFps, false, null);
            viewport3.goTo(value, value2, true);
            this.delayer.addS(null, function(): Void { new HeadSelector(); }, 0.25);
        }
    }

    public function checkHeads(): Bool {
        var newHeads: Array<String> = ([] : Array<String>);
        if ((this._level == null ? null : this._level.game.user).itemMeta.hasUnlockedItem("BobbyFlame")) {
            if ((this._level == null ? null : this._level.game.user).itemMeta.hasUnlockedItem("Bobby")) {
                (this._level == null ? null : this._level.game.user).itemMeta.unlockItem("BobbyFlame");
            }
        }
        tool.HeadCheckHelper.checkItemsUnlockedHeads(newHeads);
        tool.HeadCheckHelper.checkMetaItemsUnlockedHeads(newHeads);
        tool.HeadCheckHelper.checkGuillainMeetHeads(newHeads);
        tool.HeadCheckHelper.checkPierHead(newHeads);
        tool.HeadCheckHelper.checkFlawless(newHeads);
        tool.HeadCheckHelper.checkTrueEnding(newHeads);
        tool.HeadCheckHelper.checkAllBosses(newHeads);
        tool.HeadCheckHelper.checkBossCells(newHeads);
        tool.HeadCheckHelper.checkGlitch(newHeads);
        var unlockedHeadCount: Int = 0;
        for (head in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>).filter(item -> item.group == 14)) {
            if ((this._level == null ? null : this._level.game.user).itemMeta.hasUnlockedItem(head.id)) {
                unlockedHeadCount++;
            }
        }
        var headsArray: Array<String> = ["BlackHoleRed", "VortexFoundry", "GlitchyHeadDeepSpace", "Pecheur"];
        for (headKind in headsArray) {
            if ((this._level == null ? null : this._level.game.user).itemMeta.hasUnlockedItem(headKind)) continue;
            if (unlockedHeadCount >= cast((cast Data.item.byId.get(headKind) : Rows.ItemRow2).props.count, Int)) {
                (this._level == null ? null : this._level.game.user).itemMeta.unlockItem(headKind);
                newHeads.push(headKind);
            }
        }
        var t: Int = 0;
        for (newHead in newHeads) {
            var callback = this.giveHeadFeedback.bind(newHead);
            this.delayer.addS(null, callback, t);
            t += 2;
        }
        return newHeads.length > 0;
    }

    public function giveHeadFeedback(headItem: String): Void {
        this._level.game.log.head(headItem);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.TailorDaughter.__eclids;
    }
}
