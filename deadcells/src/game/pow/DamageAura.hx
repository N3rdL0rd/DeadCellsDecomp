// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;
class DamageAura extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.DamageAura);

    public var parts: Array<HSprite>;
    public var ang: Float;
    public var distScale: Float;
    public var range: Float;

    public function new(owner: Entity, i: tool.InventItem) {
        this.distScale = 0.0;
        this.ang = 0.0;
        super(owner, i);
        var var7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String;
        var var18: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (this.item == null) {
            var7 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam96):
                        var13 = enumParam96;
                    case Active(enumParam97):
                        var13 = enumParam97;
                    case Talisman(enumParam98):
                        var13 = enumParam98;
                    case BagItem(enumParam99):
                        var13 = enumParam99;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam100):
                        var13 = enumParam100;
                    case PreciousLoot(enumParam101):
                        var13 = enumParam101;
                    case Meta(enumParam102):
                        var13 = enumParam102;
                    case Perk(enumParam103):
                        var13 = enumParam103;
                    case Skin(enumParam104):
                        var13 = enumParam104;
                    case Head(enumParam105):
                        var13 = enumParam105;
                    case Aspect(enumParam106):
                        var13 = enumParam106;
                    case BossRushStatueUnlock(enumParam107):
                        var13 = enumParam107;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var7 = item3._itemData;
        }
        super.setDurationS(super.getModifiedDuration(cast(var7.props.duration, Float)));
        if (this.item == null) {
            var18 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam108):
                        var13 = enumParam108;
                    case Active(enumParam109):
                        var13 = enumParam109;
                    case Talisman(enumParam110):
                        var13 = enumParam110;
                    case BagItem(enumParam111):
                        var13 = enumParam111;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam112):
                        var13 = enumParam112;
                    case PreciousLoot(enumParam113):
                        var13 = enumParam113;
                    case Meta(enumParam114):
                        var13 = enumParam114;
                    case Perk(enumParam115):
                        var13 = enumParam115;
                    case Skin(enumParam116):
                        var13 = enumParam116;
                    case Head(enumParam117):
                        var13 = enumParam117;
                    case Aspect(enumParam118):
                        var13 = enumParam118;
                    case BossRushStatueUnlock(enumParam119):
                        var13 = enumParam119;
                }
                item4._itemData = dataItem2.byId.get(var13);
            }
            var18 = item4._itemData;
        }
        this.range = cast(var18.props.distance, Float) * 24.0;
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/active/active_laceration.wav", hxd.res.Sound) : hxd.res.Sound), (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.5, null, null);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().hideIcon();
        }
    }

    public function get_hudSkill(): Skill {
        var owner2: en.Hero;
        var inventory2: tool.Inventory;
        var inventoryNbActives: Int = (cast this.owner : en.Hero).inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            owner2 = (cast this.owner : en.Hero);
            inventory2 = owner2.inventory;
            if (owner2.inventory.getActiveOn(i) == this.item) {
                return HUD.ME.skillPowers[i];
            }
        }
        return null;
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        var var10: pr.Level;
        var fx2: Fx;
        super.onEnd();
        if (this.parts != null) {
            for (e in this.parts) {
                var10 = this.owner._level;
                fx2 = var10.fx;
                var10.fx.smallIceExplosion(e.x, e.y, 8560063);
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
        var lAudio2: LevelAudio = this.owner._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_laceration_end.wav", hxd.res.Sound) : hxd.res.Sound);
        var owner3: Entity = this.owner;
        var owner2: Entity = this.owner;
        lAudio2.playEventAt(loadCache2, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 0.5, null, null);
        (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().showIcon();
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.parts != null) {
            for (e in this.parts) {
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var var12: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var22: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var28: String;
        var parts2: Array<HSprite>;
        var var34: Int;
        var e: HSprite;
        var assetsGameElements: SpriteLib;
        var var43: ((Int) -> Int);
        var var32: Null<Int>;
        var hSprite: HSprite;
        var pivot2: SpritePivot;
        var ePivot: SpritePivot;
        var a: Float;
        var owner2: Entity;
        var var143: Float;
        var var152: Float;
        var owner3: Entity;
        var var161: Float;
        var var170: Float;
        var var175: Float;
        var var197: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        super.postUpdate();
        if (this.parts == null) {
            this.parts = ([] : Array<HSprite>);
        }
        var cd2: tool.Cooldown = this.cd;
        var var57: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(423624704)) {
            var12 = true;
        } else {
            var var61: Float = Math.ffloor(var57 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
            if (get2 != null && var61 < get2.frames && false) {
            } else {
                if (var61 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var61;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(423624704, var61);
                        cd2.fastCheck.set(423624704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var12 = false;
        }
        if (!var12) {
            this.owner._level.fx.damageAura(this.owner, this.range, 7961032, 0.3);
        }
        if (this.item == null) {
            var22 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam230):
                        var28 = enumParam230;
                    case Active(enumParam231):
                        var28 = enumParam231;
                    case Talisman(enumParam232):
                        var28 = enumParam232;
                    case BagItem(enumParam233):
                        var28 = enumParam233;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam234):
                        var28 = enumParam234;
                    case PreciousLoot(enumParam235):
                        var28 = enumParam235;
                    case Meta(enumParam236):
                        var28 = enumParam236;
                    case Perk(enumParam237):
                        var28 = enumParam237;
                    case Skin(enumParam238):
                        var28 = enumParam238;
                    case Head(enumParam239):
                        var28 = enumParam239;
                    case Aspect(enumParam240):
                        var28 = enumParam240;
                    case BossRushStatueUnlock(enumParam241):
                        var28 = enumParam241;
                }
                item3._itemData = dataItem.byId.get(var28);
            }
            var22 = item3._itemData;
        }
        var propsCount: Null<Int> = var22.props.count;
        for (i in 0...cast(propsCount, Int)) {
            parts2 = cast this.parts;
            var34 = parts2.length;
            e = parts2[i];
            if (e == null) {
                assetsGameElements = Assets.gameElements;
                if (0 < 0 || !assetsGameElements.groups.exists("auraShard") || (assetsGameElements.groups.get("auraShard") : LibGroup).frames.length <= 0) {
                    throw "Unknown group " + "auraShard";
                }
                var43 = (null == null ? Std.random : null);
                var34 = (assetsGameElements.groups.get("auraShard") : LibGroup).frames.length;
                var34 = var43(var34);
                var32 = var34;
                if (var32 == null) {
                    var32 = 0;
                }
                hSprite = new HSprite(assetsGameElements, "auraShard", var32, null);
                if (null != null) {
                    null.addChild(hSprite);
                }
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = 0.0;
                pivot2.centerFactorY = 0.0;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                e = hSprite;
                ePivot = e.pivot;
                ePivot.centerFactorX = 0.5;
                ePivot.centerFactorY = 0.5;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                this.owner._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
                this.parts.push(e);
            }
            a = this.ang + 6.28 * i / this.parts.length;
            owner2 = this.owner;
            if (owner2.spr != null) {
                var143 = owner2.spr.x;
            } else {
                var143 = (owner2.cx + owner2.xr) * 24.0;
            }
            var152 = Math.cos(a) * this.range * this.distScale;
            e.posChanged = true;
            e.x = var143 + var152 * (i % 2 == 0 ? 0.55 : 1.0);
            owner3 = this.owner;
            if (owner3.spr != null) {
                var161 = owner3.spr.y;
            } else {
                var161 = (owner3.cy + owner3.yr) * 24.0;
            }
            var170 = var161 - this.owner.hei * 0.5;
            var175 = Math.sin(a) * this.range * this.distScale;
            e.posChanged = true;
            e.y = var170 + var175 * (i % 2 == 0 ? 0.7 : 1.0);
            e.alpha = (i % 2 == 0 ? 0.6 : 1.0);
            e.posChanged = true;
            e.rotation = a;
        }
        var distScale2: Float = this.distScale;
        var var193: Float = (1.0 - this.distScale) * 0.2;
        this.distScale = distScale2 + var193;
        var ang2: Float = this.ang;
        if (this.item == null) {
            var197 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam242):
                        var28 = enumParam242;
                    case Active(enumParam243):
                        var28 = enumParam243;
                    case Talisman(enumParam244):
                        var28 = enumParam244;
                    case BagItem(enumParam245):
                        var28 = enumParam245;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam246):
                        var28 = enumParam246;
                    case PreciousLoot(enumParam247):
                        var28 = enumParam247;
                    case Meta(enumParam248):
                        var28 = enumParam248;
                    case Perk(enumParam249):
                        var28 = enumParam249;
                    case Skin(enumParam250):
                        var28 = enumParam250;
                    case Head(enumParam251):
                        var28 = enumParam251;
                    case Aspect(enumParam252):
                        var28 = enumParam252;
                    case BossRushStatueUnlock(enumParam253):
                        var28 = enumParam253;
                }
                item4._itemData = dataItem2.byId.get(var28);
            }
            var197 = item4._itemData;
        }
        this.ang = ang2 + cast(var197.props.speed, Float) * this.owner._level.tmod;
    }

    public override function fixedUpdate(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var10: Float;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var112: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var117: Float;
        var hei2: Float;
        var var120: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var126: Float;
        var e1Cy2: Int;
        var e1Cy3: Float;
        var e1Yr: Float;
        var var131: Float;
        var e1Hei: Float;
        var var133: Float;
        var var19: Bool;
        var var29: Bool;
        var var26: LevelMap;
        var e1Cx3: Int;
        var e1Cy: Int;
        var wid2: Int;
        var e1Cx4: Int;
        var var168: Int;
        var e1Cy4: Int;
        var var178: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var187: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var193: Float;
        var hei3: Float;
        var var200: Int;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr2: Float;
        var var209: Int;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr2: Float;
        var var215: Float;
        var e1Hei2: Float;
        var var222: Int;
        var var223: Int;
        var var39: Int;
        var var40: Int;
        var var41: Int;
        var var225: LevelMap;
        var wid3: Int;
        var var244: Bool;
        var wid5: Int;
        var var32: LevelMap;
        var var263: Array<Int>;
        var var264: Int;
        var var266: Int;
        var var268: Int;
        var var47: Bool;
        var var311: LevelMap;
        var var313: Int;
        var wid6: Int;
        var var316: Int;
        var var50: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var51: SpotFlags;
        var var321: Int;
        var var327: LevelMap;
        var wid7: Int;
        var var349: Bool;
        var wid8: Int;
        var var45: LevelMap;
        var var368: Array<Int>;
        var var369: Int;
        var var371: Int;
        var var373: Int;
        var var54: Bool;
        var var418: LevelMap;
        var var420: Int;
        var wid9: Int;
        var var423: Int;
        var var55: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var428: SpotFlags;
        var var432: Int;
        var var437: Bool;
        var var440: Int;
        var var441: Int;
        var var443: Int;
        var var445: Int;
        var var446: Bool;
        var var447: Int;
        var var448: Int;
        var var449: Int;
        var var450: Int;
        var var452: Int;
        var var456: Int;
        var var59: Int;
        var var60: Int;
        var var457: Bool;
        var var62: Int;
        var var460: LevelMap;
        var wid4: Int;
        var var479: Bool;
        var wid10: Int;
        var var493: LevelMap;
        var var499: Array<Int>;
        var var500: Int;
        var var502: Int;
        var var504: Int;
        var var68: Bool;
        var var547: LevelMap;
        var var549: Int;
        var wid11: Int;
        var var552: Int;
        var var70: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var557: SpotFlags;
        var var561: Int;
        var var567: Int;
        var var573: Int;
        var var576: LevelMap;
        var wid12: Int;
        var var598: Bool;
        var wid13: Int;
        var var612: LevelMap;
        var var618: Array<Int>;
        var var619: Int;
        var var621: Int;
        var var623: Int;
        var var667: Bool;
        var var669: LevelMap;
        var var671: Int;
        var wid14: Int;
        var var674: Int;
        var var677: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var680: SpotFlags;
        var var684: Int;
        var var690: Int;
        var var694: Int;
        var var695: Int;
        var var696: Int;
        var var697: Int;
        var var71: ((Int, Int) -> Bool);
        var var701: Int;
        var var702: Int;
        var var704: Int;
        var var706: Int;
        var var707: Bool;
        var var708: Int;
        var var709: Int;
        var var710: Int;
        var var711: Int;
        var var715: Int;
        var var719: Int;
        var var720: Int;
        var var721: Int;
        var var722: Bool;
        var var725: Int;
        var var727: Bool;
        var var729: Int;
        var var735: Int;
        var var737: Bool;
        var var739: Int;
        var var74: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var79: String;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var765: Float;
        var typeof2: Type.ValueType;
        var var885: String;
        var var89: Array<Float>;
        var var784: Float;
        var var793: Float;
        var seed2: Float;
        var var798: Float;
        var var811: Float;
        var typeof3: Type.ValueType;
        var var91: Type.ValueType;
        var var824: Float;
        var var842: Float;
        var var858: Float;
        var seed3: Float;
        var var866: Float;
        var var92: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var var96: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var byId4: haxe.ds.StringMap<Dynamic>;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var988: Bool;
        var owner3: Entity;
        var var1022: Float;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var1028: Float;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var1034: Float;
        var hei4: Float;
        var var1038: Float;
        var entityCx: Int;
        var entityCx2: Float;
        var entityXr: Float;
        var var1044: Float;
        var entityCy: Int;
        var entityCy2: Float;
        var entityYr: Float;
        var var1050: Float;
        var entityHei: Float;
        var var1053: Float;
        var entityRadius: Float;
        var owner9: Entity;
        var owner6: en.Hero;
        var var1070: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var byId5: haxe.ds.StringMap<Dynamic>;
        var props5: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDps2: Dynamic;
        var var1098: Float;
        var typeof4: Type.ValueType;
        var var1227: String;
        var var1110: Array<Float>;
        var var1123: Float;
        var var1132: Float;
        var seed4: Float;
        var var1137: Float;
        var var1150: Float;
        var typeof5: Type.ValueType;
        var var1159: Type.ValueType;
        var var1166: Float;
        var var1184: Float;
        var var1200: Float;
        var seed5: Float;
        var var1208: Float;
        var var1236: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item8: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var byId6: haxe.ds.StringMap<Dynamic>;
        var props6: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        super.fixedUpdate();
        var owner2: Entity = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var105: tool.Team = owner2._team;
            e = var105.opponentsIterator.reset(var105);
        }
        while (e.hasNext()) {
            e1 = e.next();
            var owner5: Entity = this.owner;
            var e1CanBeHitBy: Bool = e1.canBeHitBy(this.owner);
            if (e1CanBeHitBy) {
                var owner4: Entity = this.owner;
                if (e1 == null) {
                    var10 = 99999.0;
                } else {
                    cx2 = owner4.cx;
                    cx3 = owner4.cx;
                    xr2 = owner4.xr;
                    var112 = (cx3 + owner4.xr) * 24.0;
                    cy2 = owner4.cy;
                    cy3 = owner4.cy;
                    yr2 = owner4.yr;
                    var117 = (cy3 + owner4.yr) * 24.0;
                    hei2 = owner4.hei;
                    var120 = var117 - owner4.hei * 0.5;
                    e1Cx = e1.cx;
                    e1Cx2 = e1.cx;
                    e1Xr = e1.xr;
                    var126 = (e1Cx2 + e1.xr) * 24.0;
                    e1Cy2 = e1.cy;
                    e1Cy3 = e1.cy;
                    e1Yr = e1.yr;
                    var131 = (e1Cy3 + e1.yr) * 24.0;
                    e1Hei = e1.hei;
                    var133 = e1.hei * 0.5;
                    var10 = Math.sqrt((var112 - var126) * (var112 - var126) + (var120 - (var131 - var133)) * (var120 - (var131 - var133)));
                }
                var e1Radius: Float = e1.radius;
                var19 = var10 <= this.range + e1.radius * 0.8;
            } else {
                var19 = false;
            }
            if (var19 && !e1.cd.fastCheck.exists(-1986002944)) {
                var owner7: Entity = this.owner;
                var is2: Bool = Std.is(e1, en.inter.Door);
                if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var29 = false;
                } else {
                    if (owner7._level == null) {
                        var26 = null;
                    } else {
                        var26 = owner7._level.map;
                    }
                    e1Cx3 = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx3 >= 0 && e1Cx3 < var26.wid && e1Cy >= 0 && e1Cy < var26.hei) {
                        wid2 = var26.wid;
                        var29 = var26.collisions[e1Cx3 + e1Cy * var26.wid] & 1 != 0;
                    } else {
                        var29 = true;
                    }
                }
                if (var29) {
                    e1Cx4 = e1.cx;
                    var168 = e1.cx - 1;
                    e1Cy4 = e1.cy;
                    var178 = owner7.sightCheckCase(var168, e1.cy, false, null) || owner7.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    cx4 = owner7.cx;
                    cx5 = owner7.cx;
                    xr3 = owner7.xr;
                    var187 = Std.int((cx5 + owner7.xr) * 24.0 / 24.0);
                    cy4 = owner7.cy;
                    cy5 = owner7.cy;
                    yr3 = owner7.yr;
                    var193 = (cy5 + owner7.yr) * 24.0;
                    hei3 = owner7.hei;
                    var200 = Std.int((var193 - owner7.hei * 0.5) / 24.0);
                    e1Cx5 = e1.cx;
                    e1Cx6 = e1.cx;
                    e1Xr2 = e1.xr;
                    var209 = Std.int((e1Cx6 + e1.xr) * 24.0 / 24.0);
                    e1Cy5 = e1.cy;
                    e1Cy6 = e1.cy;
                    e1Yr2 = e1.yr;
                    var215 = (e1Cy6 + e1.yr) * 24.0;
                    e1Hei2 = e1.hei;
                    var222 = Std.int((var215 - e1.hei * 0.5) / 24.0);
                    if (null != null) {
                        var223 = var187;
                        var39 = var200;
                        var40 = var209;
                        var41 = var222;
                        if (owner7._level == null) {
                            var225 = null;
                        } else {
                            var225 = owner7._level.map;
                        }
                        if (var187 >= 0 && var187 < var225.wid && var200 >= 0 && var200 < var225.hei) {
                            if (var187 >= 0 && var187 < var225.wid && var200 >= 0 && var200 < var225.hei) {
                                wid3 = var225.wid;
                                var244 = var225.collisions[var187 + var200 * var225.wid] & 1 != 0;
                            } else {
                                var244 = true;
                            }
                            if (var244) {
                                wid5 = var225.wid;
                                if (var225.collisions[var187 + var200 * var225.wid] & 4 == 0) {
                                    if (false) {
                                        if (owner7._level == null) {
                                            var32 = null;
                                        } else {
                                            var32 = owner7._level.map;
                                        }
                                        if (var187 >= 0 && var187 < var32.wid && var200 >= 0 && var200 < var32.hei) {
                                            var263 = var32.collisions;
                                            var264 = var32.wid;
                                            var266 = var187 + var200 * var264;
                                            var268 = var263[var266];
                                            if (var268 & 8 != 0) {
                                                if (var187 < 0 || var187 >= var32.wid || var200 + 1 < 0 || var200 + 1 >= var32.hei || var32.collisions[var187 + (var200 + 1) * var32.wid] & 1 != 0) {
                                                    var47 = var187 >= 0 && var187 < var32.wid && var200 - 1 >= 0 && var200 - 1 < var32.hei && var32.collisions[var187 + (var200 - 1) * var32.wid] & 512 != 0;
                                                } else {
                                                    var47 = true;
                                                }
                                            } else {
                                                var47 = false;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                var47 = true;
                            }
                        } else {
                            if (false) {
                                if (owner7._level == null) {
                                    var32 = null;
                                } else {
                                    var32 = owner7._level.map;
                                }
                                if (var187 >= 0 && var187 < var32.wid && var200 >= 0 && var200 < var32.hei) {
                                    var263 = var32.collisions;
                                    var264 = var32.wid;
                                    var266 = var187 + var200 * var264;
                                    var268 = var263[var266];
                                    if (var268 & 8 != 0) {
                                        if (var187 < 0 || var187 >= var32.wid || var200 + 1 < 0 || var200 + 1 >= var32.hei || var32.collisions[var187 + (var200 + 1) * var32.wid] & 1 != 0) {
                                            var47 = var187 >= 0 && var187 < var32.wid && var200 - 1 >= 0 && var200 - 1 < var32.hei && var32.collisions[var187 + (var200 - 1) * var32.wid] & 512 != 0;
                                        } else {
                                            var47 = true;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        }
                        if (!var47) {
                            if (owner7._level == null) {
                                var311 = null;
                            } else {
                                var311 = owner7._level.map;
                            }
                            var313 = cast(null, Int);
                            wid6 = var311.wid;
                            var316 = var187 + var200 * var311.wid;
                            if (var316 >= var311.fastSpots.length) {
                                var50 = false;
                            } else {
                                fastSpots2 = cast var311.fastSpots;
                                var51 = var311.fastSpots[var316];
                                if (var51 != null) {
                                    if (var313 > 31) {
                                        var321 = var51.high;
                                    } else {
                                        var321 = var51.low;
                                    }
                                    var50 = var321 & 1 << var313 != 0;
                                } else {
                                    var50 = false;
                                }
                            }
                        } else {
                            var50 = true;
                        }
                        if (var50) {
                            if (owner7._level == null) {
                                var327 = null;
                            } else {
                                var327 = owner7._level.map;
                            }
                            if (var209 >= 0 && var209 < var327.wid && var222 >= 0 && var222 < var327.hei) {
                                if (var209 >= 0 && var209 < var327.wid && var222 >= 0 && var222 < var327.hei) {
                                    wid7 = var327.wid;
                                    var349 = var327.collisions[var209 + var222 * var327.wid] & 1 != 0;
                                } else {
                                    var349 = true;
                                }
                                if (var349) {
                                    wid8 = var327.wid;
                                    if (var327.collisions[var209 + var222 * var327.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var45 = null;
                                            } else {
                                                var45 = owner7._level.map;
                                            }
                                            if (var209 >= 0 && var209 < var45.wid && var222 >= 0 && var222 < var45.hei) {
                                                var368 = var45.collisions;
                                                var369 = var45.wid;
                                                var371 = var209 + var222 * var369;
                                                var373 = var368[var371];
                                                if (var373 & 8 != 0) {
                                                    if (var209 < 0 || var209 >= var45.wid || var222 + 1 < 0 || var222 + 1 >= var45.hei || var45.collisions[var209 + (var222 + 1) * var45.wid] & 1 != 0) {
                                                        var54 = var209 >= 0 && var209 < var45.wid && var222 - 1 >= 0 && var222 - 1 < var45.hei && var45.collisions[var209 + (var222 - 1) * var45.wid] & 512 != 0;
                                                    } else {
                                                        var54 = true;
                                                    }
                                                } else {
                                                    var54 = false;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = true;
                                    }
                                } else {
                                    var54 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner7._level == null) {
                                        var45 = null;
                                    } else {
                                        var45 = owner7._level.map;
                                    }
                                    if (var209 >= 0 && var209 < var45.wid && var222 >= 0 && var222 < var45.hei) {
                                        var368 = var45.collisions;
                                        var369 = var45.wid;
                                        var371 = var209 + var222 * var369;
                                        var373 = var368[var371];
                                        if (var373 & 8 != 0) {
                                            if (var209 < 0 || var209 >= var45.wid || var222 + 1 < 0 || var222 + 1 >= var45.hei || var45.collisions[var209 + (var222 + 1) * var45.wid] & 1 != 0) {
                                                var54 = var209 >= 0 && var209 < var45.wid && var222 - 1 >= 0 && var222 - 1 < var45.hei && var45.collisions[var209 + (var222 - 1) * var45.wid] & 512 != 0;
                                            } else {
                                                var54 = true;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            }
                            if (!var54) {
                                if (owner7._level == null) {
                                    var418 = null;
                                } else {
                                    var418 = owner7._level.map;
                                }
                                var420 = cast(null, Int);
                                wid9 = var418.wid;
                                var423 = var209 + var222 * var418.wid;
                                if (var423 >= var418.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    fastSpots3 = cast var418.fastSpots;
                                    var428 = var418.fastSpots[var423];
                                    if (var428 != null) {
                                        if (var420 > 31) {
                                            var432 = var428.high;
                                        } else {
                                            var432 = var428.low;
                                        }
                                        var55 = var432 & 1 << var420 != 0;
                                    } else {
                                        var55 = false;
                                    }
                                }
                            } else {
                                var55 = true;
                            }
                            var437 = !var55;
                        } else {
                            var437 = true;
                        }
                        if (var437) {
                            var178 = false;
                        } else {
                            var440 = var222 - var200;
                            var441 = var209 - var187;
                            var443 = (var440 < 0 ? -var440 : var440);
                            var445 = (var441 < 0 ? -var441 : var441);
                            var446 = var443 > var445;
                            if (var443 > var445) {
                                var223 = var200;
                                var39 = var187;
                                var40 = var222;
                                var41 = var209;
                            }
                            if (var40 < var223) {
                                var447 = var223;
                                var223 = var40;
                                var40 = var447;
                                var448 = var39;
                                var39 = var41;
                                var41 = var448;
                            }
                            var449 = var40 - var223;
                            var450 = var41 - var39;
                            var452 = Math.floor((var41 - var39 < 0 ? -var450 : var450));
                            var456 = Math.floor(var449 / 2.0);
                            var59 = var39;
                            var60 = (var39 < var41 ? 1 : -1);
                            var457 = true;
                            if (var446) {
                                var62 = var40 + 1;
                                for (var458 in var223...var62) {
                                    if (owner7._level == null) {
                                        var460 = null;
                                    } else {
                                        var460 = owner7._level.map;
                                    }
                                    if (var59 >= 0 && var59 < var460.wid && var458 >= 0 && var458 < var460.hei) {
                                        if (var59 >= 0 && var59 < var460.wid && var458 >= 0 && var458 < var460.hei) {
                                            wid4 = var460.wid;
                                            var479 = var460.collisions[var59 + var458 * var460.wid] & 1 != 0;
                                        } else {
                                            var479 = true;
                                        }
                                        if (var479) {
                                            wid10 = var460.wid;
                                            if (var460.collisions[var59 + var458 * var460.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner7._level == null) {
                                                        var493 = null;
                                                    } else {
                                                        var493 = owner7._level.map;
                                                    }
                                                    if (var59 >= 0 && var59 < var493.wid && var458 >= 0 && var458 < var493.hei) {
                                                        var499 = var493.collisions;
                                                        var500 = var493.wid;
                                                        var502 = var59 + var458 * var500;
                                                        var504 = var499[var502];
                                                        if (var504 & 8 != 0) {
                                                            if (var59 < 0 || var59 >= var493.wid || var458 + 1 < 0 || var458 + 1 >= var493.hei || var493.collisions[var59 + (var458 + 1) * var493.wid] & 1 != 0) {
                                                                var68 = var59 >= 0 && var59 < var493.wid && var458 - 1 >= 0 && var458 - 1 < var493.hei && var493.collisions[var59 + (var458 - 1) * var493.wid] & 512 != 0;
                                                            } else {
                                                                var68 = true;
                                                            }
                                                        } else {
                                                            var68 = false;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var493 = null;
                                            } else {
                                                var493 = owner7._level.map;
                                            }
                                            if (var59 >= 0 && var59 < var493.wid && var458 >= 0 && var458 < var493.hei) {
                                                var499 = var493.collisions;
                                                var500 = var493.wid;
                                                var502 = var59 + var458 * var500;
                                                var504 = var499[var502];
                                                if (var504 & 8 != 0) {
                                                    if (var59 < 0 || var59 >= var493.wid || var458 + 1 < 0 || var458 + 1 >= var493.hei || var493.collisions[var59 + (var458 + 1) * var493.wid] & 1 != 0) {
                                                        var68 = var59 >= 0 && var59 < var493.wid && var458 - 1 >= 0 && var458 - 1 < var493.hei && var493.collisions[var59 + (var458 - 1) * var493.wid] & 512 != 0;
                                                    } else {
                                                        var68 = true;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                    if (!var68) {
                                        if (owner7._level == null) {
                                            var547 = null;
                                        } else {
                                            var547 = owner7._level.map;
                                        }
                                        var549 = cast(null, Int);
                                        wid11 = var547.wid;
                                        var552 = var59 + var458 * var547.wid;
                                        if (var552 >= var547.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            fastSpots4 = cast var547.fastSpots;
                                            var557 = var547.fastSpots[var552];
                                            if (var557 != null) {
                                                if (var549 > 31) {
                                                    var561 = var557.high;
                                                } else {
                                                    var561 = var557.low;
                                                }
                                                var70 = var561 & 1 << var549 != 0;
                                            } else {
                                                var70 = false;
                                            }
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var457 = false;
                                        break;
                                    }
                                    var567 = var456 - var452;
                                    var456 = var567;
                                    if (var567 < 0) {
                                        var59 += var60;
                                        var456 += var449;
                                    }
                                }
                            } else {
                                var573 = var40 + 1;
                                for (var574 in var223...var573) {
                                    if (owner7._level == null) {
                                        var576 = null;
                                    } else {
                                        var576 = owner7._level.map;
                                    }
                                    if (var574 >= 0 && var574 < var576.wid && var59 >= 0 && var59 < var576.hei) {
                                        if (var574 >= 0 && var574 < var576.wid && var59 >= 0 && var59 < var576.hei) {
                                            wid12 = var576.wid;
                                            var598 = var576.collisions[var574 + var59 * var576.wid] & 1 != 0;
                                        } else {
                                            var598 = true;
                                        }
                                        if (var598) {
                                            wid13 = var576.wid;
                                            if (var576.collisions[var574 + var59 * var576.wid] & 4 == 0) {
                                                if (false) {
                                                    if (owner7._level == null) {
                                                        var612 = null;
                                                    } else {
                                                        var612 = owner7._level.map;
                                                    }
                                                    if (var574 >= 0 && var574 < var612.wid && var59 >= 0 && var59 < var612.hei) {
                                                        var618 = var612.collisions;
                                                        var619 = var612.wid;
                                                        var621 = var574 + var59 * var619;
                                                        var623 = var618[var621];
                                                        if (var623 & 8 != 0) {
                                                            if (var574 < 0 || var574 >= var612.wid || var59 + 1 < 0 || var59 + 1 >= var612.hei || var612.collisions[var574 + (var59 + 1) * var612.wid] & 1 != 0) {
                                                                var667 = var574 >= 0 && var574 < var612.wid && var59 - 1 >= 0 && var59 - 1 < var612.hei && var612.collisions[var574 + (var59 - 1) * var612.wid] & 512 != 0;
                                                            } else {
                                                                var667 = true;
                                                            }
                                                        } else {
                                                            var667 = false;
                                                        }
                                                    } else {
                                                        var667 = false;
                                                    }
                                                } else {
                                                    var667 = false;
                                                }
                                            } else {
                                                var667 = true;
                                            }
                                        } else {
                                            var667 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (owner7._level == null) {
                                                var612 = null;
                                            } else {
                                                var612 = owner7._level.map;
                                            }
                                            if (var574 >= 0 && var574 < var612.wid && var59 >= 0 && var59 < var612.hei) {
                                                var618 = var612.collisions;
                                                var619 = var612.wid;
                                                var621 = var574 + var59 * var619;
                                                var623 = var618[var621];
                                                if (var623 & 8 != 0) {
                                                    if (var574 < 0 || var574 >= var612.wid || var59 + 1 < 0 || var59 + 1 >= var612.hei || var612.collisions[var574 + (var59 + 1) * var612.wid] & 1 != 0) {
                                                        var667 = var574 >= 0 && var574 < var612.wid && var59 - 1 >= 0 && var59 - 1 < var612.hei && var612.collisions[var574 + (var59 - 1) * var612.wid] & 512 != 0;
                                                    } else {
                                                        var667 = true;
                                                    }
                                                } else {
                                                    var667 = false;
                                                }
                                            } else {
                                                var667 = false;
                                            }
                                        } else {
                                            var667 = false;
                                        }
                                    }
                                    if (!var667) {
                                        if (owner7._level == null) {
                                            var669 = null;
                                        } else {
                                            var669 = owner7._level.map;
                                        }
                                        var671 = cast(null, Int);
                                        wid14 = var669.wid;
                                        var674 = var574 + var59 * var669.wid;
                                        if (var674 >= var669.fastSpots.length) {
                                            var677 = false;
                                        } else {
                                            fastSpots5 = cast var669.fastSpots;
                                            var680 = var669.fastSpots[var674];
                                            if (var680 != null) {
                                                if (var671 > 31) {
                                                    var684 = var680.high;
                                                } else {
                                                    var684 = var680.low;
                                                }
                                                var677 = var684 & 1 << var671 != 0;
                                            } else {
                                                var677 = false;
                                            }
                                        }
                                    } else {
                                        var677 = true;
                                    }
                                    if (!var677) {
                                        var457 = false;
                                        break;
                                    }
                                    var690 = var456 - var452;
                                    var456 = var690;
                                    if (var690 < 0) {
                                        var59 += var60;
                                        var456 += var449;
                                    }
                                }
                            }
                            var178 = var457;
                        }
                    } else {
                        var694 = var187;
                        var695 = var200;
                        var696 = var209;
                        var697 = var222;
                        if (false) {
                            var71 = owner7.isPositionEmptyWithoutOneWay;
                        } else {
                            var71 = owner7.isPositionEmpty;
                        }
                        if (var71(var187, var200) && var71(var209, var222)) {
                            var701 = var222 - var200;
                            var702 = var209 - var187;
                            var704 = (var701 < 0 ? -var701 : var701);
                            var706 = (var702 < 0 ? -var702 : var702);
                            var707 = var704 > var706;
                            if (var704 > var706) {
                                var694 = var200;
                                var695 = var187;
                                var696 = var222;
                                var697 = var209;
                            }
                            if (var696 < var694) {
                                var708 = var694;
                                var694 = var696;
                                var696 = var708;
                                var709 = var695;
                                var695 = var697;
                                var697 = var709;
                            }
                            var710 = var696 - var694;
                            var711 = var697 - var695;
                            var715 = Math.floor((var697 - var695 < 0 ? -var711 : var711));
                            var719 = Math.floor(var710 / 2.0);
                            var720 = var695;
                            var721 = (var695 < var697 ? 1 : -1);
                            var722 = true;
                            if (var707) {
                                var725 = var696 + 1;
                                for (var726 in var694...var725) {
                                    var727 = var71(var720, var726);
                                    if (!var727) {
                                        var722 = false;
                                        break;
                                    }
                                    var729 = var719 - var715;
                                    var719 = var729;
                                    if (var729 < 0) {
                                        var720 += var721;
                                        var719 += var710;
                                    }
                                }
                            } else {
                                var735 = var696 + 1;
                                for (var736 in var694...var735) {
                                    var737 = var71(var736, var720);
                                    if (!var737) {
                                        var722 = false;
                                        break;
                                    }
                                    var739 = var719 - var715;
                                    var719 = var739;
                                    if (var739 < 0) {
                                        var720 += var721;
                                        var719 += var710;
                                    }
                                }
                            }
                            var178 = var722;
                        } else {
                            var178 = false;
                        }
                    }
                }
            } else {
                var178 = false;
            }
            if (var178) {
                var owner8: Entity = this.owner;
                var item3: tool.InventItem = this.item;
                if (this.item == null) {
                    var74 = null;
                } else {
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item4.kind;
                        switch (kind2) {
                            case Weapon(enumParam1269):
                                var79 = enumParam1269;
                            case Active(enumParam1270):
                                var79 = enumParam1270;
                            case Talisman(enumParam1271):
                                var79 = enumParam1271;
                            case BagItem(enumParam1272):
                                var79 = enumParam1272;
                            case __D_Passive:
                                var79 = null;
                            case Consumable(enumParam1273):
                                var79 = enumParam1273;
                            case PreciousLoot(enumParam1274):
                                var79 = enumParam1274;
                            case Meta(enumParam1275):
                                var79 = enumParam1275;
                            case Perk(enumParam1276):
                                var79 = enumParam1276;
                            case Skin(enumParam1277):
                                var79 = enumParam1277;
                            case Head(enumParam1278):
                                var79 = enumParam1278;
                            case Aspect(enumParam1279):
                                var79 = enumParam1279;
                            case BossRushStatueUnlock(enumParam1280):
                                var79 = enumParam1280;
                        }
                        byId2 = dataItem.byId;
                        item4._itemData = dataItem.byId.get(var79);
                    }
                    var74 = item4._itemData;
                }
                var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var74.props;
                var propsDps: Dynamic = var74.props.dps;
                if (propsDps == null) {
                    var765 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsDps);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var765 = cast(propsDps, Float);
                        case TBool:
                            var765 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(var86):
                            if (var86 != hl.types.ArrayBase) {
                                if (var86 != String) {
                                    var765 = 0.0;
                                } else {
                                    if (propsDps == null) {
                                        var885 = null;
                                    } else {
                                        var885 = Std.string(propsDps);
                                    }
                                    var79 = var885.substr(1, 999);
                                    var765 = cast(Std.parseInt("0x" + var79), Int);
                                }
                            } else {
                                var89 = propsDps;
                                if (var89.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var784 = var89[0];
                                        if (null == null) {
                                            var793 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            seed2 = null.seed;
                                            var798 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var798;
                                            var793 = 0.9 + ((Std.int(var798) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var811 = var784 * var793;
                                        typeof3 = Type.typeof(var89[0]);
                                        var91 = Type.ValueType.TInt;
                                        if (typeof3 == var91) {
                                            var824 = Std.int((var811 > 0.0 ? var811 + 0.5 : (var811 < 0.0 ? var811 - 0.5 : 0.0)));
                                        } else {
                                            var824 = var811;
                                        }
                                        var765 = var824;
                                    } else {
                                        var765 = var89[0];
                                    }
                                } else {
                                    if (false) {
                                        var765 = (var89[0] + var89[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var842 = var89[0];
                                            var765 = var842 + Math.random() * (var89[1] - var842);
                                        } else {
                                            var858 = var89[0];
                                            seed3 = null.seed;
                                            var866 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var866;
                                            var765 = var858 + ((Std.int(var866) & 1073741823) : Int) % 10007 / 10007.0 * (var89[1] - var858);
                                        }
                                    }
                                }
                            }
                        default:
                            var765 = 0.0;
                    }
                }
                if (this.item == null) {
                    var92 = null;
                } else {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item5.kind;
                        switch (kind3) {
                            case Weapon(enumParam1281):
                                var79 = enumParam1281;
                            case Active(enumParam1282):
                                var79 = enumParam1282;
                            case Talisman(enumParam1283):
                                var79 = enumParam1283;
                            case BagItem(enumParam1284):
                                var79 = enumParam1284;
                            case __D_Passive:
                                var79 = null;
                            case Consumable(enumParam1285):
                                var79 = enumParam1285;
                            case PreciousLoot(enumParam1286):
                                var79 = enumParam1286;
                            case Meta(enumParam1287):
                                var79 = enumParam1287;
                            case Perk(enumParam1288):
                                var79 = enumParam1288;
                            case Skin(enumParam1289):
                                var79 = enumParam1289;
                            case Head(enumParam1290):
                                var79 = enumParam1290;
                            case Aspect(enumParam1291):
                                var79 = enumParam1291;
                            case BossRushStatueUnlock(enumParam1292):
                                var79 = enumParam1292;
                        }
                        byId3 = dataItem2.byId;
                        item5._itemData = dataItem2.byId.get(var79);
                    }
                    var92 = item5._itemData;
                }
                var props3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var92.props;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner8, item3, var765 * cast(var92.props.tick, Float));
                a.addTag(14);
                a.addTag(5);
                a.breachBonus = -1.0;
                tool.atk.AttackUtils.hit(a, e1);
                var e1Cd2: tool.Cooldown = e1.cd;
                var e1Cd: tool.Cooldown = e1.cd;
                if (this.item == null) {
                    var96 = null;
                } else {
                    item6 = this.item;
                    if (item6._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item6.kind;
                        switch (kind4) {
                            case Weapon(enumParam1293):
                                var79 = enumParam1293;
                            case Active(enumParam1294):
                                var79 = enumParam1294;
                            case Talisman(enumParam1295):
                                var79 = enumParam1295;
                            case BagItem(enumParam1296):
                                var79 = enumParam1296;
                            case __D_Passive:
                                var79 = null;
                            case Consumable(enumParam1297):
                                var79 = enumParam1297;
                            case PreciousLoot(enumParam1298):
                                var79 = enumParam1298;
                            case Meta(enumParam1299):
                                var79 = enumParam1299;
                            case Perk(enumParam1300):
                                var79 = enumParam1300;
                            case Skin(enumParam1301):
                                var79 = enumParam1301;
                            case Head(enumParam1302):
                                var79 = enumParam1302;
                            case Aspect(enumParam1303):
                                var79 = enumParam1303;
                            case BossRushStatueUnlock(enumParam1304):
                                var79 = enumParam1304;
                        }
                        byId4 = dataItem3.byId;
                        item6._itemData = dataItem3.byId.get(var79);
                    }
                    var96 = item6._itemData;
                }
                var props4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = var96.props;
                var propsTick: Float = cast(var96.props.tick, Float);
                var baseFps2: Float = e1Cd.baseFps;
                var var954: Float = Math.ffloor(propsTick * e1Cd.baseFps * 1000.0);
                var var956: Float = var954 / 1000.0;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst> = e1Cd2.fastCheck;
                var get2: Dynamic = e1Cd2.fastCheck.get(-1986002944);
                var var97: tool.Cooldown.CdInst = get2;
                if (var97 != null && var956 < var97.frames && false) {
                    continue;
                }
                if (var956 <= 0.0 && var97 != null) {
                    if (var97 != null) {
                        cdList2 = cast e1Cd2.cdList;
                        e1Cd2.cdList.remove(var97);
                        var97.frames = 0.0;
                        e1Cd2.fastCheck.remove(var97.k);
                    }
                } else {
                    if (var97 != null) {
                        var97.frames = var956;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1986002944, var956);
                        fastCheck3 = e1Cd2.fastCheck;
                        e1Cd2.fastCheck.set(-1986002944, cdInst);
                        e1Cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        if (this.owner._level != null) {
            var var99: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var988 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var988 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var99 != null) {
                        var988 = infosFlagsProps.gameplayFlags & 1 << cast(var99, Int) != 0;
                    } else {
                        if (null != null) {
                            var988 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var988 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            var988 = false;
        }
        if (var988) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                owner3 = this.owner;
                if (entity == null) {
                    var1022 = 99999.0;
                } else {
                    cx6 = owner3.cx;
                    cx7 = owner3.cx;
                    xr4 = owner3.xr;
                    var1028 = (cx7 + owner3.xr) * 24.0;
                    cy6 = owner3.cy;
                    cy7 = owner3.cy;
                    yr4 = owner3.yr;
                    var1034 = (cy7 + owner3.yr) * 24.0;
                    hei4 = owner3.hei;
                    var1038 = var1034 - owner3.hei * 0.5;
                    entityCx = entity.cx;
                    entityCx2 = entity.cx;
                    entityXr = entity.xr;
                    var1044 = (entityCx2 + entity.xr) * 24.0;
                    entityCy = entity.cy;
                    entityCy2 = entity.cy;
                    entityYr = entity.yr;
                    var1050 = (entityCy2 + entity.yr) * 24.0;
                    entityHei = entity.hei;
                    var1053 = entity.hei * 0.5;
                    var1022 = Math.sqrt((var1028 - var1044) * (var1028 - var1044) + (var1038 - (var1050 - var1053)) * (var1038 - (var1050 - var1053)));
                }
                entityRadius = entity.radius;
                if (this.range + entity.radius * 0.8 >= var1022) {
                    owner9 = this.owner;
                    owner6 = (cast this.owner : en.Hero);
                    if (this.item == null) {
                        var1070 = null;
                    } else {
                        item7 = this.item;
                        if (item7._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = item7.kind;
                            switch (kind5) {
                                case Weapon(enumParam1305):
                                    var79 = enumParam1305;
                                case Active(enumParam1306):
                                    var79 = enumParam1306;
                                case Talisman(enumParam1307):
                                    var79 = enumParam1307;
                                case BagItem(enumParam1308):
                                    var79 = enumParam1308;
                                case __D_Passive:
                                    var79 = null;
                                case Consumable(enumParam1309):
                                    var79 = enumParam1309;
                                case PreciousLoot(enumParam1310):
                                    var79 = enumParam1310;
                                case Meta(enumParam1311):
                                    var79 = enumParam1311;
                                case Perk(enumParam1312):
                                    var79 = enumParam1312;
                                case Skin(enumParam1313):
                                    var79 = enumParam1313;
                                case Head(enumParam1314):
                                    var79 = enumParam1314;
                                case Aspect(enumParam1315):
                                    var79 = enumParam1315;
                                case BossRushStatueUnlock(enumParam1316):
                                    var79 = enumParam1316;
                            }
                            byId5 = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(var79);
                        }
                        var1070 = item7._itemData;
                    }
                    props5 = var1070.props;
                    propsDps2 = var1070.props.dps;
                    if (propsDps2 == null) {
                        var1098 = 0.0;
                    } else {
                        typeof4 = Type.typeof(propsDps2);
                        switch (typeof4) {
                            case TInt, TFloat:
                                var1098 = cast(propsDps2, Float);
                            case TBool:
                                var1098 = (cast(propsDps2, Bool) == true ? 1.0 : 0.0);
                            case TClass(var1106):
                                if (var1106 != hl.types.ArrayBase) {
                                    if (var1106 != String) {
                                        var1098 = 0.0;
                                    } else {
                                        if (propsDps2 == null) {
                                            var1227 = null;
                                        } else {
                                            var1227 = Std.string(propsDps2);
                                        }
                                        var79 = var1227.substr(1, 999);
                                        var1098 = cast(Std.parseInt("0x" + var79), Int);
                                    }
                                } else {
                                    var1110 = propsDps2;
                                    if (var1110.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var1123 = var1110[0];
                                            if (null == null) {
                                                var1132 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                seed4 = null.seed;
                                                var1137 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1137;
                                                var1132 = 0.9 + ((Std.int(var1137) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var1150 = var1123 * var1132;
                                            typeof5 = Type.typeof(var1110[0]);
                                            var1159 = Type.ValueType.TInt;
                                            if (typeof5 == var1159) {
                                                var1166 = Std.int((var1150 > 0.0 ? var1150 + 0.5 : (var1150 < 0.0 ? var1150 - 0.5 : 0.0)));
                                            } else {
                                                var1166 = var1150;
                                            }
                                            var1098 = var1166;
                                        } else {
                                            var1098 = var1110[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1098 = (var1110[0] + var1110[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var1184 = var1110[0];
                                                var1098 = var1184 + Math.random() * (var1110[1] - var1184);
                                            } else {
                                                var1200 = var1110[0];
                                                seed5 = null.seed;
                                                var1208 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1208;
                                                var1098 = var1200 + ((Std.int(var1208) & 1073741823) : Int) % 10007 / 10007.0 * (var1110[1] - var1200);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1098 = 0.0;
                        }
                    }
                    if (this.item == null) {
                        var1236 = null;
                    } else {
                        item8 = this.item;
                        if (item8._itemData == null) {
                            dataItem5 = Data.item;
                            kind6 = item8.kind;
                            switch (kind6) {
                                case Weapon(enumParam1317):
                                    var79 = enumParam1317;
                                case Active(enumParam1318):
                                    var79 = enumParam1318;
                                case Talisman(enumParam1319):
                                    var79 = enumParam1319;
                                case BagItem(enumParam1320):
                                    var79 = enumParam1320;
                                case __D_Passive:
                                    var79 = null;
                                case Consumable(enumParam1321):
                                    var79 = enumParam1321;
                                case PreciousLoot(enumParam1322):
                                    var79 = enumParam1322;
                                case Meta(enumParam1323):
                                    var79 = enumParam1323;
                                case Perk(enumParam1324):
                                    var79 = enumParam1324;
                                case Skin(enumParam1325):
                                    var79 = enumParam1325;
                                case Head(enumParam1326):
                                    var79 = enumParam1326;
                                case Aspect(enumParam1327):
                                    var79 = enumParam1327;
                                case BossRushStatueUnlock(enumParam1328):
                                    var79 = enumParam1328;
                            }
                            byId6 = dataItem5.byId;
                            item8._itemData = dataItem5.byId.get(var79);
                        }
                        var1236 = item8._itemData;
                    }
                    props6 = var1236.props;
                    tool.atk.AttackUtils.createFromHeroAndHit(owner6, var1098 * cast(var1236.props.tick, Float), null, entity);
                }
            }
        }
    }

    public override function onHeroLevelChanged(oldLevel: pr.Level): Void {
        super.onHeroLevelChanged(oldLevel);
        if (this.parts != null && this.shouldChangeLevelWithHero()) {
            for (part in this.parts) {
                this.owner._level.scroller.addChildAt(part, Const.DP_FOREGROUND);
            }
        }
    }

    public override function getCLID(): Int {
        return pow.DamageAura.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var ang2: Float = this.ang;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), ang2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, ang2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var distScale2: Float = this.distScale;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), distScale2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, distScale2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var range2: Float = this.range;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), range2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, range2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("distScale");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("range");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(pow.DamageAura.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.ang = 0.0;
        this.distScale = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.distScale = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.range = float3;
    }
}
