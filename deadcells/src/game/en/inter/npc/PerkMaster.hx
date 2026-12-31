// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.Room;
import ui.PerkSelect;
import libs.RandDeck;
import libs.data.GetText;
import ui.Position;
import ui.Tooltip;

class PerkMaster extends en.inter.Npc {
    @:generated public static var __eclids: Array<Int> = [4509, 151, 47977, 38538];

    public var headFlip: Bool = false;
    @:s public var speechId: Int = 0;
    @:s public var inBag: Bool = false;
    @:s public var perkAllowBypass: Map<CdbKey, Bool>;
    @:s public var maxPerkHere: Int;

    public function new(lvl: pr.Level, r: Room) {
        super(lvl, NpcId.PerkMaster);
        super.autoPlace(r, "perk", -1);
        this.xr = 0.5;
        this.perkAllowBypass = new haxe.ds.StringMap();
        this.needsLongPress = true;
        this.radius = 24.0;
        this.hei = 60.0;
        super.set_targetable(false);
        this.collisionMode = CollisionMode.Normal;
        this.hasGravity = true;
        this.requireNoMobAround = false;
        this.activationPriority += 1.0;
        if (!this._level.game.isTraining() && !this._level.game.isBossRush()) {
            this.maxPerkHere = this._level.game.hero.inventory.countItemGroup(12) + 1;
        } else {
            this.maxPerkHere = 3;
        }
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

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var dy2: Float = this.dy;
        this.dy = -(dy2 < 0.0 ? -dy2 : dy2);
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (!this._level.game.isTraining()) {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmallIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmallNoPerkIdle", 2, 0.2, () -> this.inBag);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdleFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdle", 0, 0.2, null);
        } else {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmaltrainer", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmaltrainerNoPerk", 2, 0.2, () -> this.inBag);
            this.spr.get_anim().registerStateAnim("MerchantSmaltrainerFlip", 1, 0.2, () -> this.headFlip);
            this.spr.get_anim().registerStateAnim("MerchantSmaltrainer", 0, 0.2, null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        super.removeLightTip();
        var e: Tooltip = super.createLargeTip(null);
        e.trackEntity(this._level.viewport, this, Position.Bottom, cast 80);
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.perkDisabled) {
            e.activate(GetText.inlineL113(Lang.t, "Parler à Guillain", null), null, null);
        } else {
            var n: Int = this.getAvailablePerks();
            if (n > 0) {
                var inlineL113: String = (n > 1 ? GetText.inlineL113(Lang.t, "::n:: mutations disponibles", { _n: n }) : GetText.inlineL113(Lang.t, "1 mutation disponible", null));
                e.title(inlineL113);
            }
            e.activate(GetText.inlineL113(Lang.t, "Mutations", null), null, null);
            e.activate(GetText.inlineL113(Lang.t, "Parler à Guillain", null), null, true);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        var user: User = (this._level == null ? null : this._level.game.user);
        user.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 0, true);
        var hasJustUnlockedGuillainHead: Bool = tool.HeadCheckHelper.checkGuillainMeetHeads(null);
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.perkDisabled) {
            super.say(GetText.inlineL113(Lang.t, "Vous... vous z'avez pas le droit aux mutations auzourd'hui !", null), null, null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(522190848, 0.5 * this.cd.baseFps, false);
            if (hasJustUnlockedGuillainHead) {
                this._level.game.log.head("Guillain");
            }
            return;
        }
        if (lp) {
            var speechId: Int = this.speechId;
            switch (speechId) {
                case 0:
                    super.say(GetText.inlineL113(Lang.t, "Z... Ze suis bien content d'avoir découvert ce tas de cadavres !", null), null, null, null);
                case 1:
                    super.say(GetText.inlineL113(Lang.t, "Vous n'imazinez pas tout ce qu'on trouve là dedans !", null), null, null, null);
                case 2:
                    super.say(GetText.inlineL113(Lang.t, "Tiens, d... d... d'ailleurs, ce... c'est drôle, vous leur ressemblez beaucoup.", null), null, null, null);
                case 3:
                    super.say(GetText.inlineL113(Lang.t, "Ah, et d... désolé pour l'odeur.", null), null, null, null);
                case 4:
                    super.say(GetText.inlineL113(Lang.t, "En tous cas, c'est b... bien plus amusant que de revendre de la ca... c... camelotte.", null), null, null, null);
                case 5:
                    super.say(GetText.inlineL113(Lang.t, "Bon, ze vais regarder si ze peux vous tr... trouver d'autres immondices dans ces c... corps !", null), null, null, null);
                case 6:
                    super.say(GetText.inlineL113(Lang.t, "On se reparle p... plus tard !", null), null, null, null);
                case 7:
                    super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
                case 8:
                    super.say(GetText.inlineL113(Lang.t, "Euh...", null), null, null, null);
                case 9:
                    super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
                case 10:
                    super.say(GetText.inlineL113(Lang.t, "*tousse*", null), null, null, null);
                default:
                    super.say(GetText.inlineL113(Lang.t, "...", null), null, null, null);
            }
            this.speechId++;
            if (hasJustUnlockedGuillainHead) {
                this._level.game.log.head("Guillain");
            }
        } else {
            super.removeLargeTip(true);
            super.closeSay();
            var uiSelect: PerkSelect = new PerkSelect(by, this);
            if (hasJustUnlockedGuillainHead) {
                uiSelect.onClose = () -> this._level.game.log.head("Guillain");
            }
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(522190848, 0.5 * this.cd.baseFps, false);
        }
    }

    public function getAvailablePerks(): Int {
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.perkDisabled) {
            return 0;
        }
        var pm: en.inter.npc.PerkMaster = this;
        var perkItems: Array<Rows.ItemRow2> = ([] : Array<Rows.ItemRow2>);
        for (item in (cast (cast (Data.item.all)) : Array<Rows.ItemRow2>)) {
            if (item.group == 12 && pm.isVisible(item.id) && item.droppable && !pm._level.game.hero.inventory.hasItem(item.id)) {
                perkItems.push(item);
            }
        }
        if (perkItems.length == 0) {
            return 0;
        }
        var maxTotalPerk: Int = (this._level.game.data.cgData != null && this._level.game.data.cgData.mutationLimit > -1 ? this._level.game.data.cgData.mutationLimit : Std.int(cast 3));
        var maxPerkHere: Int = this.maxPerkHere;
        var maxTotalPerk2: Int = (maxTotalPerk < maxPerkHere ? maxTotalPerk : maxPerkHere);
        return maxTotalPerk2 - this._level.game.hero.inventory.countItemGroup(12);
    }

    public function isVisible(k: String): Bool {
        if (pr.Game.ME.user.itemMeta.hasUnlockedItem(k)) {
            if (pr.Game.ME.data.cgData != null) {
                return !pr.Game.ME.data.cgData.itemIsLocked(k);
            }
            return true;
        }
        return false;
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        super.lookAt(h);
        var inlineL113: String = GetText.inlineL113(Lang.t, "Hé, bonjour monsieur le prisonnier !", null);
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

    public function setDoor(wantOpen: Bool): Void {
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<en.inter.door.TriggeredDoor>)) {
            var roomAt: Room;
            if (e._level == null) {
                roomAt = null;
            } else {
                var levelMap: LevelMap = (e._level == null ? null : e._level.map);
                roomAt = levelMap.getRoomAt(e.cx, e.cy);
            }
            var roomAt2: Room;
            if (this._level == null) {
                roomAt2 = null;
            } else {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                roomAt2 = levelMap2.getRoomAt(this.cx, this.cy);
            }
            if (roomAt == roomAt2 && !e.broken) {
                if (wantOpen && e._closed) {
                    var dir: Int = (e == null ? this.dir : ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
                    e.open(dir, null, null);
                    break;
                }
                if (!wantOpen && !e._closed) {
                    e.closeFast(null);
                    break;
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var value: Float = 2.0 * this.cd.baseFps;
        var flag: Bool;
        if (cd2.fastCheck.exists(522190848)) {
            flag = true;
        } else {
            cd2._setF(522190848, value, false);
            flag = false;
        }
        if (!flag && !this.cd.fastCheck.exists(228589568)) {
            var n: Int = this.getAvailablePerks();
            if (n <= 0) {
                this.setDoor(true);
                if (!this.inBag) {
                    this.dy = -0.4;
                    this.inBag = true;
                    this._level.fx.guillainBag((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
                }
            } else {
                this.setDoor(false);
                if (this.inBag) {
                    this.dy = -0.4;
                    this.inBag = false;
                    this._level.fx.guillainBag((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
                }
            }
        }
        if (!this._level.game.hasCinematic() && !this.cd.fastCheck.exists(228589568)) {
            var gameHero: en.Hero = this._level.game.hero;
            var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            this.headFlip = dir != this.dir;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.PerkMaster.__eclids;
    }
}
