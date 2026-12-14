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
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.PerkMaster);
    public static var __eclids: Array<Int> = [4509, 151, 47977, 38538];

    public var headFlip: Bool;
    public var speechId: Int;
    public var inBag: Bool;
    public var perkAllowBypass: haxe.Constraints.IMap<Dynamic, Dynamic>;
    public var maxPerkHere: Int;

    public function new(lvl: pr.Level, r: Room) {
        this.inBag = false;
        this.speechId = 0;
        this.headFlip = false;
        super(lvl, NpcId.PerkMaster);
        super.autoPlace(r, "perk", -1);
        this.xr = 0.5;
        this.perkAllowBypass = new haxe.ds.StringMap<Dynamic>();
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
        if (!this._level.game.isTraining()) {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmallIdle", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmallNoPerkIdle", 2, 0.2, () -> this.inBag, true, null);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdleFlip", 1, 0.2, () -> this.headFlip, true, null);
            this.spr.get_anim().registerStateAnim("MerchantSmallIdle", 0, 0.2, null, true, null);
        } else {
            super.initSprite(Assets.lib.get("atlas/merchantSmall.atlas"), "MerchantSmaltrainer", 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
            this.spr.get_anim().registerStateAnim("MerchantSmaltrainerNoPerk", 2, 0.2, () -> this.inBag, true, null);
            this.spr.get_anim().registerStateAnim("MerchantSmaltrainerFlip", 1, 0.2, () -> this.headFlip, true, null);
            this.spr.get_anim().registerStateAnim("MerchantSmaltrainer", 0, 0.2, null, true, null);
        }
    }

    public override function onFocus(): Void {
        var var33: String;
        super.onFocus();
        super.removeLightTip();
        var e: Tooltip = super.createLargeTip(null);
        e.trackEntity(this._level.viewport, this, Position.Bottom, cast 80);
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.perkDisabled) {
            e.activate(GetText.inlineL113(Lang.t, "Parler à Guillain", null), null, null);
        } else {
            var n: Int = this.getAvailablePerks();
            if (n > 0) {
                if (n > 1) {
                    var33 = GetText.inlineL113(Lang.t, "::n:: mutations disponibles", { _n: n });
                } else {
                    var33 = GetText.inlineL113(Lang.t, "1 mutation disponible", null);
                }
                e.title(var33);
            }
            e.activate(GetText.inlineL113(Lang.t, "Mutations", null), null, null);
            e.activate(GetText.inlineL113(Lang.t, "Parler à Guillain", null), null, true);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var6: User;
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this._level == null) {
            var6 = null;
        } else {
            var6 = this._level.game.user;
        }
        var6.story.setBitFlag(tool.HeadCheckHelper.guillainHeadFlagName, 0, true);
        var hasJustUnlockedGuillainHead: Bool = tool.HeadCheckHelper.checkGuillainMeetHeads(null);
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.perkDisabled) {
            super.say(GetText.inlineL113(Lang.t, "Vous... vous z'avez pas le droit aux mutations auzourd'hui !", null), null, null, null);
            var cd2: tool.Cooldown = this.cd;
            var var48: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(522190848);
            if (get2 == null || var48 >= get2.frames || !false) {
                if (var48 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var48;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(522190848, var48);
                        cd2.fastCheck.set(522190848, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            if (hasJustUnlockedGuillainHead) {
                this._level.game.log.head("Guillain");
            }
            return;
        }
        if (lp) {
            var speechId2: Int = this.speechId;
            switch (speechId2) {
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
            var var181: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(522190848);
            if (get3 == null || var181 >= get3.frames || !false) {
                if (var181 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var181;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(522190848, var181);
                        cd3.fastCheck.set(522190848, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
    }

    public function getAvailablePerks(): Int {
        var maxTotalPerk: Int;
        var var59: Int;
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.perkDisabled) {
            return 0;
        }
        var perkItems: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }> = ([] : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>);
        for (var18 in (cast (cast (Data.item.all)) : Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }>)) {
            if (var18.group == 12 && this.isVisible(var18.id) && var18.droppable && !this._level.game.hero.inventory.hasItem(var18.id)) {
                perkItems.push(var18);
            }
        }
        if (perkItems.length == 0) {
            return 0;
        }
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.mutationLimit > -1) {
            maxTotalPerk = this._level.game.data.cgData.mutationLimit;
        } else {
            maxTotalPerk = Std.int(cast 3);
        }
        var maxPerkHere2: Int = this.maxPerkHere;
        if (maxTotalPerk < maxPerkHere2) {
            var59 = maxTotalPerk;
        } else {
            var59 = maxPerkHere2;
        }
        return var59 - this._level.game.hero.inventory.countItemGroup(12);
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
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var19: Float;
        var var38: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onGreet(h);
        super.lookAt(h);
        var var26: String = GetText.inlineL113(Lang.t, "Hé, bonjour monsieur le prisonnier !", null);
        if (this.life > 0 && !this.destroyed) {
            super.say(var26, null, null, null);
            if (this.lastSay != null) {
                cd2 = this.cd;
                cd3 = this.cd;
                get2 = this.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var19 = 0.0;
                } else {
                    var19 = get2.frames;
                }
                var38 = Math.ffloor(var19 / this.cd.baseFps * 0.7 * cd3.baseFps * 1000.0) / 1000.0;
                get3 = cd2.fastCheck.get(226492416);
                if (get3 == null || var38 >= get3.frames || !false) {
                    if (var38 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            cd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            cd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var38;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var38);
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

    public function setDoor(wantOpen: Bool): Void {
        var var12: Room;
        var var13: LevelMap;
        var var14: Room;
        var var31: LevelMap;
        var var36: Int;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<en.inter.door.TriggeredDoor>)) {
            if (e._level == null) {
                var12 = null;
            } else {
                if (e._level == null) {
                    var13 = null;
                } else {
                    var13 = e._level.map;
                }
                var12 = var13.getRoomAt(e.cx, e.cy);
            }
            if (this._level == null) {
                var14 = null;
            } else {
                if (this._level == null) {
                    var31 = null;
                } else {
                    var31 = this._level.map;
                }
                var14 = var31.getRoomAt(this.cx, this.cy);
            }
            if (var12 == var14 && !e.broken) {
                if (wantOpen && e._closed) {
                    if (e == null) {
                        var36 = this.dir;
                    } else {
                        var36 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    e.open(var36, null, null);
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
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var86: Int;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var22: Float = 2.0 * this.cd.baseFps;
        if (cd2.fastCheck.exists(522190848)) {
            var9 = true;
        } else {
            var var25: Float = Math.ffloor(var22 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(522190848);
            if (get2 == null || var25 >= get2.frames || !false) {
                if (var25 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var25;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(522190848, var25);
                        cd2.fastCheck.set(522190848, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9 && !this.cd.fastCheck.exists(228589568)) {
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
            if (gameHero == null) {
                var86 = this.dir;
            } else {
                var86 = ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            this.headFlip = var86 != this.dir;
        }
    }

    public override function getCLID(): Int {
        return en.inter.npc.PerkMaster.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        var out10: haxe.io.BytesBuffer;
        var b8: hl.Bytes;
        var pos8: Int;
        var ofString2: haxe.io.Bytes;
        var var118: Int;
        var out11: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var out12: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out13: haxe.io.BytesBuffer;
        var var154: Int;
        var out14: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        super.serialize(__ctx);
        var speechId2: Int = this.speechId;
        if (speechId2 >= 0 && speechId2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = speechId2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), speechId2);
            @:privateAccess out4.pos += 4;
        }
        var var48: Int = (this.inBag ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var48;
        var perkAllowBypass2: haxe.Constraints.IMap<Dynamic, Dynamic> = this.perkAllowBypass;
        if (perkAllowBypass2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var var11: Array<String> = ([] : Array<String>);
            var keys2: { function hasNext(): Bool; function next(): String; } = perkAllowBypass2.keys();
            while (keys2.hasNext()) {
                var11.push(keys2.next());
            }
            var var71: Int = var11.length + 1;
            if (var71 >= 0 && var71 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var71;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var71);
                @:privateAccess out9.pos += 4;
            }
            for (var105 in var11) {
                if (var105 == null) {
                    out10 = __ctx.out;
                    if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                        (@:privateAccess out10.__expand(0));
                    }
                    b8 = (@:privateAccess out10.b);
                    pos8 = (@:privateAccess out10.pos);
                    @:privateAccess out10.pos = pos8 + 1;
                    b8[pos8] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(var105, null);
                    var118 = ofString2.length + 1;
                    if (var118 >= 0 && var118 < 128) {
                        out11 = __ctx.out;
                        if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                            (@:privateAccess out11.__expand(0));
                        }
                        b9 = (@:privateAccess out11.b);
                        pos9 = (@:privateAccess out11.pos);
                        @:privateAccess out11.pos = pos9 + 1;
                        b9[pos9] = var118;
                    } else {
                        out12 = __ctx.out;
                        if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                            (@:privateAccess out12.__expand(0));
                        }
                        b10 = (@:privateAccess out12.b);
                        pos10 = (@:privateAccess out12.pos);
                        @:privateAccess out12.pos = pos10 + 1;
                        b10[pos10] = 128;
                        out13 = __ctx.out;
                        if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                            (@:privateAccess out13.__expand(0));
                        }
                        (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var118);
                        @:privateAccess out13.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
                var154 = (cast(perkAllowBypass2.get(var105), Bool) ? 1 : 0);
                out14 = __ctx.out;
                if ((@:privateAccess out14.pos) == (@:privateAccess out14.size)) {
                    (@:privateAccess out14.__expand(0));
                }
                b11 = (@:privateAccess out14.b);
                pos11 = (@:privateAccess out14.pos);
                @:privateAccess out14.pos = pos11 + 1;
                b11[pos11] = var154;
            }
        }
        var maxPerkHere2: Int = this.maxPerkHere;
        if (maxPerkHere2 >= 0 && maxPerkHere2 < 128) {
            var out15: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                (@:privateAccess out15.__expand(0));
            }
            var b12: hl.Bytes = (@:privateAccess out15.b);
            var pos12: Int = (@:privateAccess out15.pos);
            @:privateAccess out15.pos = pos12 + 1;
            b12[pos12] = maxPerkHere2;
        } else {
            var out16: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                (@:privateAccess out16.__expand(0));
            }
            var b13: hl.Bytes = (@:privateAccess out16.b);
            var pos13: Int = (@:privateAccess out16.pos);
            @:privateAccess out16.pos = pos13 + 1;
            b13[pos13] = 128;
            var out17: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out17.size) < (@:privateAccess out17.pos) + 4) {
                (@:privateAccess out17.__expand(0));
            }
            (@:privateAccess out17.b).setI32((@:privateAccess out17.pos), maxPerkHere2);
            @:privateAccess out17.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("speechId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("inBag");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("perkAllowBypass");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PMap((hxbit.PropTypeDesc.PString : Dynamic), (hxbit.PropTypeDesc.PBool : Dynamic)));
        schema.fieldsNames.push("maxPerkHere");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.PerkMaster.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.headFlip = false;
        this.speechId = 0;
        this.inBag = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var10: haxe.Constraints.IMap<Dynamic, Dynamic>;
        var input5: haxe.io.Bytes;
        var inPos5: Int;
        var var47: Int;
        var var49: Int;
        var k0: String;
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var64: Int;
        var get2: Int;
        var v0: Bool;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var19: Int = input2.get(inPos2);
        if (var19 == 128) {
            var19 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.speechId = var19;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.inBag = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var34: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var36: Int = input4.get(inPos4);
        if (var36 == 128) {
            var36 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var43: Int = var36;
        if (var36 == 0) {
            var10 = null;
        } else {
            var10 = new haxe.ds.StringMap<Dynamic>();
            while (true) {
                var43--;
                if (var43 <= 0) {
                    break;
                }
                input5 = __ctx.input;
                inPos5 = __ctx.inPos;
                var47 = inPos5;
                __ctx.inPos = inPos5 + 1;
                var49 = input5.get(inPos5);
                if (var49 == 128) {
                    var49 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var49 == 0) {
                    k0 = null;
                } else {
                    k0 = __ctx.input.getString(__ctx.inPos, var49 - 1, null);
                    __ctx.inPos += var49 - 1;
                }
                input6 = __ctx.input;
                inPos6 = __ctx.inPos;
                var64 = inPos6;
                __ctx.inPos = inPos6 + 1;
                get2 = input6.get(inPos6);
                v0 = get2 != 0;
                var10.set(k0, v0);
            }
        }
        this.perkAllowBypass = var10;
        var input7: haxe.io.Bytes = __ctx.input;
        var inPos7: Int = __ctx.inPos;
        var var70: Int = inPos7;
        __ctx.inPos = inPos7 + 1;
        var var72: Int = input7.get(inPos7);
        if (var72 == 128) {
            var72 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxPerkHere = var72;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.PerkMaster.__eclids;
    }
}
