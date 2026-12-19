// This file has been completely decompiled.
package pow;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class KnivesCircle extends Power {
    public static var __clid: Int = hxbit.Serializer.registerClass(pow.KnivesCircle);

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        this.owner._level.fx.radiusExplosion((owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 72.0, 16711680);
        if (Std.is(owner, en.Hero)) {
            (cast this.owner : en.Hero).airControl();
        }
        var hitLimit: haxe.ds.IntMap<Dynamic> = new haxe.ds.IntMap<Dynamic>();
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var24: String;
        if (this.item == null) {
            var19 = null;
        } else {
            var item6: tool.InventItem = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem3 = Data.item;
                var kind4: tool.InventItemKind;
                kind4 = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam253):
                        var24 = enumParam253;
                    case Active(enumParam254):
                        var24 = enumParam254;
                    case Talisman(enumParam255):
                        var24 = enumParam255;
                    case BagItem(enumParam256):
                        var24 = enumParam256;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam257):
                        var24 = enumParam257;
                    case PreciousLoot(enumParam258):
                        var24 = enumParam258;
                    case Meta(enumParam259):
                        var24 = enumParam259;
                    case Perk(enumParam260):
                        var24 = enumParam260;
                    case Skin(enumParam261):
                        var24 = enumParam261;
                    case Head(enumParam262):
                        var24 = enumParam262;
                    case Aspect(enumParam263):
                        var24 = enumParam263;
                    case BossRushStatueUnlock(enumParam264):
                        var24 = enumParam264;
                }
                item6._itemData = dataItem3.byId.get(var24);
            }
            var19 = item6._itemData;
        }
        var n: Null<Int> = var19.props.count;
        for (i1 in 0...cast(n, Int)) {
            var ang: Float;
            ang = 6.28 * i1 / cast(n, Int);
            var var34: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
            if (this.item == null) {
                var34 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                if (item7._itemData == null) {
                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem4 = Data.item;
                    var kind5: tool.InventItemKind;
                    kind5 = item7.kind;
                    switch (kind5) {
                        case Weapon(enumParam265):
                            var24 = enumParam265;
                        case Active(enumParam266):
                            var24 = enumParam266;
                        case Talisman(enumParam267):
                            var24 = enumParam267;
                        case BagItem(enumParam268):
                            var24 = enumParam268;
                        case __D_Passive:
                            var24 = null;
                        case Consumable(enumParam269):
                            var24 = enumParam269;
                        case PreciousLoot(enumParam270):
                            var24 = enumParam270;
                        case Meta(enumParam271):
                            var24 = enumParam271;
                        case Perk(enumParam272):
                            var24 = enumParam272;
                        case Skin(enumParam273):
                            var24 = enumParam273;
                        case Head(enumParam274):
                            var24 = enumParam274;
                        case Aspect(enumParam275):
                            var24 = enumParam275;
                        case BossRushStatueUnlock(enumParam276):
                            var24 = enumParam276;
                    }
                    item7._itemData = dataItem4.byId.get(var24);
                }
                var34 = item7._itemData;
            }
            var a: tool.atk.AttackData;
            a = tool.atk.AttackUtils.createFromHero(owner, var34.props.power, owner.getRelevantTierFor(this.item));
            a.useItemAffixes(this.item);
            var var36: Null<Float>;
            var36 = 0.8;
            if (var36 == null) {
                var36 = 1.0;
            }
            var b: en.Bullet;
            b = new en.Bullet(owner, a, ang, var36, "smallArrow");
            b.init();
            b.maxDist = (cast 11) * 0.8 * 24.0;
            b.canStickInWall = true;
            b.tail = en.BulletTail.Line(16711680, 0.3, null);
            var bSpr: HSprite;
            bSpr = b.spr;
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr.allocated && bSpr.lib != null) {
                    bSpr.lib.removeChild(bSpr);
                }
                bSpr.lib = null;
                if (bSpr.allocated) {
                    bSpr.lib.addChild(bSpr);
                }
                if (bSpr.pivot.isUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = bSpr.pivot;
                    pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            var24 = bSpr.groupName;
            if (var24 != "kunai") {
                bSpr.groupName = "kunai";
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                var lib3: SpriteLib;
                lib3 = bSpr.lib;
                var groupName2: String;
                groupName2 = bSpr.groupName;
                var var48: LibGroup;
                if (groupName2 == null) {
                    var48 = lib3.currentGroup;
                } else {
                    var48 = lib3.groups.get(groupName2);
                }
                bSpr.group = var48;
                var lib2: SpriteLib;
                lib2 = bSpr.lib;
                var24 = bSpr.groupName;
                var var177: LibGroup;
                if (var24 == null) {
                    var177 = lib2.currentGroup;
                } else {
                    var177 = lib2.groups.get(var24);
                }
                var var51: FrameData;
                if (var177 == null) {
                    var51 = null;
                } else {
                    var51 = var177.frames[0];
                }
                bSpr.frameData = var51;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}(${0})';
                }
                if (bSpr.rawTile == null) {
                    bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
                } else {
                    bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
                }
                if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                    bSpr.onPageChange();
                }
                bSpr.lastPage = bSpr.frameData.page;
                bSpr.setFrame(0);
            } else {
                bSpr.setEmptyTexture();
            }
            var var215: Null<Float>;
            var215 = 0.7;
            if (var215 == null) {
                var215 = 1.0;
            }
            b.removeAllLights(true);
            b.createLight(16719904, 1.2 * cast(var215, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
            b.canHit = (e) -> !hitLimit.exists(e.__uid) || cast(hitLimit.get(e.__uid), Int) < 3;
            b.onBulletHit = (this_, e) -> {
        var var33: Int;
        var var36: Int;
        var var16: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var21: String;
        var var26: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (e.isSuccess()) {
            if (hitLimit.exists(this_.__uid)) {
                var33 = this_.__uid;
                var36 = cast(hitLimit.get(this_.__uid), Int) + 1;
                hitLimit.set(var33, var36);
            } else {
                hitLimit.set(this_.__uid, 1);
            }
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var item3: tool.InventItem = this.item;
            if (this.item == null) {
                var16 = null;
            } else {
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item4.kind;
                    switch (kind2) {
                        case Weapon(enumParam92):
                            var21 = enumParam92;
                        case Active(enumParam93):
                            var21 = enumParam93;
                        case Talisman(enumParam94):
                            var21 = enumParam94;
                        case BagItem(enumParam95):
                            var21 = enumParam95;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam96):
                            var21 = enumParam96;
                        case PreciousLoot(enumParam97):
                            var21 = enumParam97;
                        case Meta(enumParam98):
                            var21 = enumParam98;
                        case Perk(enumParam99):
                            var21 = enumParam99;
                        case Skin(enumParam100):
                            var21 = enumParam100;
                        case Head(enumParam101):
                            var21 = enumParam101;
                        case Aspect(enumParam102):
                            var21 = enumParam102;
                        case BossRushStatueUnlock(enumParam103):
                            var21 = enumParam103;
                    }
                    item4._itemData = dataItem.byId.get(var21);
                }
                var16 = item4._itemData;
            }
            var dotDmg: Float = owner2.getDoTValue(item3, var16.props.dps, this_, null);
            if (this.item == null) {
                var26 = null;
            } else {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item5.kind;
                    switch (kind3) {
                        case Weapon(enumParam104):
                            var21 = enumParam104;
                        case Active(enumParam105):
                            var21 = enumParam105;
                        case Talisman(enumParam106):
                            var21 = enumParam106;
                        case BagItem(enumParam107):
                            var21 = enumParam107;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam108):
                            var21 = enumParam108;
                        case PreciousLoot(enumParam109):
                            var21 = enumParam109;
                        case Meta(enumParam110):
                            var21 = enumParam110;
                        case Perk(enumParam111):
                            var21 = enumParam111;
                        case Skin(enumParam112):
                            var21 = enumParam112;
                        case Head(enumParam113):
                            var21 = enumParam113;
                        case Aspect(enumParam114):
                            var21 = enumParam114;
                        case BossRushStatueUnlock(enumParam115):
                            var21 = enumParam115;
                    }
                    item5._itemData = dataItem2.byId.get(var21);
                }
                var26 = item5._itemData;
            }
            this_.setAffectS(89, cast(var26.props.duration, Float), dotDmg, null);
        }
        return;
    };
            this.owner._level.fx.shoot(owner.get_shootX(), owner.get_shootY(), ang, b.getTailColor());
        }
        FlashLight.create(owner._level, owner.get_shootX(), owner.get_shootY(), 16711680, 48.0, 0.8, null, null);
        var audioTmp1 = this.owner._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/active/active_knives.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getCLID(): Int {
        return pow.KnivesCircle.__clid;
    }
}
