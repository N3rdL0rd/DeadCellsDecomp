// This file has been completely decompiled.
package ui;

import libs.Process as Pkg_libs_Process;
import libs.heaps.GamePad;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import ui.ControlLabel;
import ui.FlowBox;
import ui.NewItemDesc;
import ui.Process;
import ui.SynergyUIHandler;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Cooldown.__ClosureCtx_24240;
import libs.Cooldown.__ClosureCtx_24242;
class ReplaceItem extends Process {
    public static var tArrow: Float = 1.0;

    public var controller: tool.Controller.ControllerAccess;
    public var wrapper: h2d.Layers;
    public var fb: FlowBox;
    public var selection: h2d.TileGroup.ScaleGrid;
    public var source: Entity;
    public var item: tool.InventItem;
    public var iiLeft: tool.InventItem;
    public var iiRight: tool.InventItem;
    public var endCb: ((Bool) -> Void);
    public var niDesc: NewItemDesc;
    public var liDesc: NewItemDesc;
    public var riDesc: NewItemDesc;
    public var curDesc: NewItemDesc;
    public var liInter: h2d.Interactive;
    public var riInter: h2d.Interactive;
    public var line: HSprite;
    public var redCross: HSprite;
    public var redCrossBis: HSprite;
    public var arrowDown: HSprite;
    public var arrowLeft: HSprite;
    public var arrowRight: HSprite;
    public var backpackIco: h2d.Tile;
    public var showUIonDispose: Bool;
    public var closing: Bool;

    public function new(source: Entity, item: tool.InventItem, cb: ((Bool) -> Void)) {
        var var45: String = "";
        var var8: tool.InventItem;
        var var192: tool.InventItem;
        var var480: Int;
        var var121: (Void -> Float);
        var var123: ((Float) -> Void);
        var var493: Int;
        this.showUIonDispose = true;
        super(Main.ME);
        this.source = source;
        this.item = item;
        this.endCb = cb;
        this.closing = false;
        super.createRootInLayers(Main.ME.root, Const.ROOT_DP_MENU);
        pr.Game.ME.hud.hide(null);
        pr.Game.ME.modalPause();
        this.controller = Boot.ME.controller.createAccess("replaceItem", true);
        this.fb = FlowBox.createBoxValidationWithBiomeParam(null, cast 2, cast 2);
        this.root.addChild(this.fb);
        this.wrapper = new h2d.Layers(this.fb);
        var wrapper2: h2d.Layers = this.wrapper;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0, null);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        var zzSmooth0: Null<Bool> = null;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_alphaLine") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_alphaLine";
        }
        this.line.alpha = cast(v02, Float);
        if (item._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind2: tool.InventItemKind = item.kind;
            switch (itemKind2) {
                case Weapon(enumParam501):
                    var45 = enumParam501;
                case Active(enumParam502):
                    var45 = enumParam502;
                case Talisman(enumParam503):
                    var45 = enumParam503;
                case BagItem(enumParam504):
                    var45 = enumParam504;
                case __D_Passive:
                    var45 = null;
                case Consumable(enumParam505):
                    var45 = enumParam505;
                case PreciousLoot(enumParam506):
                    var45 = enumParam506;
                case Meta(enumParam507):
                    var45 = enumParam507;
                case Perk(enumParam508):
                    var45 = enumParam508;
                case Skin(enumParam509):
                    var45 = enumParam509;
                case Head(enumParam510):
                    var45 = enumParam510;
                case Aspect(enumParam511):
                    var45 = enumParam511;
                case BossRushStatueUnlock(enumParam512):
                    var45 = enumParam512;
            }
            item._itemData = dataItem2.byId.get(var45);
        }
        var var161: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
        if (var161.group != 4 && var161.group != 5 && var161.group != 6) {
            var8 = pr.Game.ME.hero.inventory.getActiveOn(1);
        } else {
            var8 = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        }
        this.iiLeft = var8;
        if (item._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind3: tool.InventItemKind = item.kind;
            switch (itemKind3) {
                case Weapon(enumParam513):
                    var45 = enumParam513;
                case Active(enumParam514):
                    var45 = enumParam514;
                case Talisman(enumParam515):
                    var45 = enumParam515;
                case BagItem(enumParam516):
                    var45 = enumParam516;
                case __D_Passive:
                    var45 = null;
                case Consumable(enumParam517):
                    var45 = enumParam517;
                case PreciousLoot(enumParam518):
                    var45 = enumParam518;
                case Meta(enumParam519):
                    var45 = enumParam519;
                case Perk(enumParam520):
                    var45 = enumParam520;
                case Skin(enumParam521):
                    var45 = enumParam521;
                case Head(enumParam522):
                    var45 = enumParam522;
                case Aspect(enumParam523):
                    var45 = enumParam523;
                case BossRushStatueUnlock(enumParam524):
                    var45 = enumParam524;
            }
            item._itemData = dataItem3.byId.get(var45);
        }
        var var187: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
        if (var187.group != 4 && var187.group != 5 && var187.group != 6) {
            var192 = pr.Game.ME.hero.inventory.getActiveOn(0);
        } else {
            var192 = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        }
        this.iiRight = var192;
        this.niDesc = new NewItemDesc(this, item, this.wrapper, true);
        this.liDesc = new NewItemDesc(this, this.iiLeft, this.wrapper);
        this.riDesc = new NewItemDesc(this, this.iiRight, this.wrapper);
        this.liInter = new h2d.Interactive(0.0, 0.0, this.wrapper, null);
        this.liInter.onMove = function(e: hxd.Event) {
        if (this.curDesc != this.liDesc) {
            this.select(this.liDesc, false);
        }
    };
        this.liInter.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.select(this.liDesc, true);
            if (!this.cd.fastCheck.exists(33554432)) {
                this.onValidate();
            }
        }
    };
        this.riInter = new h2d.Interactive(0.0, 0.0, this.wrapper, null);
        this.riInter.onMove = function(e: hxd.Event) {
        if (this.curDesc != this.riDesc) {
            this.select(this.riDesc, false);
        }
    };
        this.riInter.onClick = function(e: hxd.Event) {
        if (!this.closing) {
            this.select(this.riDesc, true);
            if (!this.cd.fastCheck.exists(33554432)) {
                this.onValidate();
            }
        }
    };
        var var44: Null<Float> = 0.5;
        var var60: Null<Float> = 0.5;
        var wrapper3: h2d.Layers = this.wrapper;
        if (var60 == null) {
            var60 = 0.0;
        }
        if (var44 == null) {
            var44 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(Assets.ui, "redCross", 0, null);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite6);
        }
        var pivot3: SpritePivot = hSprite6.pivot;
        pivot3.centerFactorX = cast(var44, Float);
        pivot3.centerFactorY = cast(var60, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite6.smooth = zzSmooth1;
        }
        this.redCross = hSprite6;
        var var242: Null<Float> = 0.5;
        var var66: Null<Float> = 0.5;
        var wrapper4: h2d.Layers = this.wrapper;
        if (var66 == null) {
            var66 = 0.0;
        }
        if (var242 == null) {
            var242 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "redCross", 0, null);
        if (wrapper4 != null) {
            wrapper4.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var242, Float);
        pivot4.centerFactorY = cast(var66, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.redCrossBis = hSprite2;
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        this.wrapper.addChild(this.selection);
        var var267: Null<Float> = 0.5;
        var var76: Null<Float> = 0.5;
        var wrapper5: h2d.Layers = this.wrapper;
        if (var76 == null) {
            var76 = 0.0;
        }
        if (var267 == null) {
            var267 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowDown", 0, null);
        if (wrapper5 != null) {
            wrapper5.addChild(hSprite3);
        }
        var pivot5: SpritePivot = hSprite3.pivot;
        pivot5.centerFactorX = cast(var267, Float);
        pivot5.centerFactorY = cast(var76, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite3.smooth = zzSmooth3;
        }
        this.arrowDown = hSprite3;
        var var283: Null<Float> = 0.5;
        var var81: Null<Float> = 0.5;
        var wrapper6: h2d.Layers = this.wrapper;
        if (var81 == null) {
            var81 = 0.0;
        }
        if (var283 == null) {
            var283 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        if (wrapper6 != null) {
            wrapper6.addChild(hSprite4);
        }
        var pivot6: SpritePivot = hSprite4.pivot;
        pivot6.centerFactorX = cast(var283, Float);
        pivot6.centerFactorY = cast(var81, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite4.smooth = zzSmooth4;
        }
        this.arrowLeft = hSprite4;
        var var299: Null<Float> = 0.5;
        var var86: Null<Float> = 0.5;
        var wrapper7: h2d.Layers = this.wrapper;
        if (var86 == null) {
            var86 = 0.0;
        }
        if (var299 == null) {
            var299 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        if (wrapper7 != null) {
            wrapper7.addChild(hSprite5);
        }
        var pivot7: SpritePivot = hSprite5.pivot;
        pivot7.centerFactorX = cast(var299, Float);
        pivot7.centerFactorY = cast(var86, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            hSprite5.smooth = zzSmooth5;
        }
        this.arrowRight = hSprite5;
        this.backpackIco = Assets.ui.getTile("btnBackpack", 0, (null : libs.heaps.slib.TileFlipMode));
        var backpackIco2: h2d.Tile = this.backpackIco;
        backpackIco2.dx = -Std.int(0.0 * backpackIco2.width);
        backpackIco2.dy = -Std.int(0.0 * backpackIco2.height);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack", 0, (null : libs.heaps.slib.TileFlipMode));
        backpackTile.dx = -Std.int(0.0 * backpackTile.width);
        backpackTile.dy = -Std.int(0.0 * backpackTile.height);
        var var100: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = { acts: [10, 12, 26, 27], label: Lang.t.get("Défiler", null), cond: function(): Bool {
        var var2: Bool;
        var var8: Bool;
        var arg0LiDesc: NewItemDesc = this.liDesc;
        if (arg0LiDesc.scrollableMask == null) {
            var2 = false;
        } else {
            var2 = arg0LiDesc.scrollableContentHeight > arg0LiDesc.scrollableMask.height;
        }
        if (!var2) {
            var arg0RiDesc: NewItemDesc = this.riDesc;
            if (arg0RiDesc.scrollableMask == null) {
                var8 = false;
            } else {
                var8 = arg0RiDesc.scrollableContentHeight > arg0RiDesc.scrollableMask.height;
            }
        } else {
            var8 = true;
        }
        if (!var8) {
            var arg0NiDesc: NewItemDesc = this.niDesc;
            if (arg0NiDesc.scrollableMask == null) {
                return false;
            }
            return arg0NiDesc.scrollableContentHeight > arg0NiDesc.scrollableMask.height;
        }
        return true;
    } };
        var var108: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); } = { acts: [21], label: Lang.t.get("Garder en réserve", null), cond: function(): Bool {
        var var7: String = "";
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind: tool.InventItemKind = item.kind;
            switch (itemKind) {
                case Weapon(enumParam36):
                    var7 = enumParam36;
                case Active(enumParam37):
                    var7 = enumParam37;
                case Talisman(enumParam38):
                    var7 = enumParam38;
                case BagItem(enumParam39):
                    var7 = enumParam39;
                case __D_Passive:
                    var7 = null;
                case Consumable(enumParam40):
                    var7 = enumParam40;
                case PreciousLoot(enumParam41):
                    var7 = enumParam41;
                case Meta(enumParam42):
                    var7 = enumParam42;
                case Perk(enumParam43):
                    var7 = enumParam43;
                case Skin(enumParam44):
                    var7 = enumParam44;
                case Head(enumParam45):
                    var7 = enumParam45;
                case Aspect(enumParam46):
                    var7 = enumParam46;
                case BossRushStatueUnlock(enumParam47):
                    var7 = enumParam47;
            }
            item._itemData = dataItem.byId.get(var7);
        }
        var var29: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
        return (var29.group == 4 || var29.group == 5 || var29.group == 6) && pr.Game.ME.hero.inventory.canPutInBackpack(item);
    }, onAdd: (cLbl) -> cLbl.addCustomIconAt(1, this.backpackIco) };
        if (item._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var itemKind4: tool.InventItemKind = item.kind;
            switch (itemKind4) {
                case Weapon(enumParam525):
                    var45 = enumParam525;
                case Active(enumParam526):
                    var45 = enumParam526;
                case Talisman(enumParam527):
                    var45 = enumParam527;
                case BagItem(enumParam528):
                    var45 = enumParam528;
                case __D_Passive:
                    var45 = null;
                case Consumable(enumParam529):
                    var45 = enumParam529;
                case PreciousLoot(enumParam530):
                    var45 = enumParam530;
                case Meta(enumParam531):
                    var45 = enumParam531;
                case Perk(enumParam532):
                    var45 = enumParam532;
                case Skin(enumParam533):
                    var45 = enumParam533;
                case Head(enumParam534):
                    var45 = enumParam534;
                case Aspect(enumParam535):
                    var45 = enumParam535;
                case BossRushStatueUnlock(enumParam536):
                    var45 = enumParam536;
            }
            item._itemData = dataItem4.byId.get(var45);
        }
        var var412: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item._itemData;
        var var111: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
        var111[0] = cast var100;
        var111[1] = var108;
        var var417: hl.Bytes = new hl.Bytes(4);
        var417.setI32(0 << 2, (var412.group != 4 && var412.group != 5 && var412.group != 6 ? 21 : 20));
        var111[2] = cast { acts: cast hl.types.ArrayBase.allocI32(var417, 1), label: Lang.t.get("Inverser", null), cond: null };
        var111[3] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curDesc != null };
        var111[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var111));
        this.curDesc = null;
        this.onResize();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var480 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var480 = hxd.Window.getInstance().get_height();
        }
        fb2.posChanged = true;
        fb2.y -= var480;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var120: (Void -> Dynamic) = () -> this.fb.y;
        if (var120 == null) {
            var121 = null;
        } else {
            var121 = () -> cast(var120(), Float);
        }
        var var122: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var123 = var122;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var493 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var493 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var121, var123, null, fbY + var493, TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        var var4: (Void -> Float);
        var var6: ((Float) -> Void);
        var arg0Tw: Tweenie = this.tw;
        var var3: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var3 == null) {
            var4 = null;
        } else {
            var4 = () -> cast(var3(), Float);
        }
        var var5: ((Dynamic) -> Void) = (_setV) -> this.fControlLabel.alpha = cast(_setV, Float);
        var6 = var5;
        var _tween: Tween = Tweenie.inlineL357(arg0Tw, var4, var6, null, 1.0, 100.0);
    };
    }

    public function onValidate(): Void {
        var var67: CdInst;
        var var128: CdInst;
        var var39: (Void -> Float);
        var var41: ((Float) -> Void);
        var var149: (Void -> Float);
        var var151: ((Float) -> Void);
        var var157: Int;
        var cd2: Cooldown = this.cd;
        var var54: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = cd2._getCdObject(33554432);
        if (var8 == null || !(var54 < var8.frames) || !false) {
            if (var54 <= 0.0) {
                if (var8 != null) {
                    cd2.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    cd2.fastCheck.remove(var8.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var8 != null) {
                    var8.frames = var54;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var54));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var54 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var67 = cd2._getCdObject(33554432);
                    if (var67 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var67.cb = null;
                }
            }
        }
        this.select(this.curDesc, true);
        this.item.posID = this.curDesc.ii.posID;
        var i: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(this.curDesc.ii);
        (new en.inter.ItemDrop(this.source._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, false, false)).init();
        this.endCb(true);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        SynergyUIHandler.resetIncludedAndExcluded();
        this.closing = true;
        var cd3: Cooldown = this.cd;
        var var104: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var107: CdInst = cd3._getCdObject(33554432);
        if (var107 == null || !(var104 < var107.frames) || !false) {
            if (var104 <= 0.0) {
                if (var107 != null) {
                    cd3.cdList.remove(var107);
                    var107.frames = 0.0;
                    var107.cb = null;
                    cd3.fastCheck.remove(var107.k);
                }
            } else {
                cd3.fastCheck.set(33554432, true);
                if (var107 != null) {
                    var107.frames = var104;
                } else {
                    cd3.cdList.push(new CdInst(33554432, var104));
                }
            }
            var zzCb1: (Void -> Dynamic) = null;
            if (zzCb1 != null) {
                if (var104 <= 0.0) {
                    (zzCb1 : () -> Dynamic)();
                } else {
                    var128 = cd3._getCdObject(33554432);
                    if (var128 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var128.cb = null;
                }
            }
        }
        var tw2: Tweenie = this.tw;
        var var38: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var38 == null) {
            var39 = null;
        } else {
            var39 = () -> cast(var38(), Float);
        }
        var var40: ((Dynamic) -> Void) = (cd2) -> this.fControlLabel.alpha = cast(cd2, Float);
        var41 = var40;
        tw2.create_(var39, var41, null, 0.0, null, 100.0);
        var tw3: Tweenie = this.tw;
        var var148: (Void -> Dynamic) = () -> this.fb.y;
        if (var148 == null) {
            var149 = null;
        } else {
            var149 = () -> cast(var148(), Float);
        }
        var var150: ((Dynamic) -> Void) = function(cd2: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(cd2, Float);
    };
        var151 = var150;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var157 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var157 = hxd.Window.getInstance().get_height();
        }
        tw3.create_(var149, var151, null, fbY - var157, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
        if (pr.Game.ME != null) {
            pr.Game.ME.resume();
        }
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        this.endCb(false);
    }

    public function onSwap(): Void {
        var var81: CdInst;
        var var25: (Void -> Float);
        var var27: ((Float) -> Void);
        var var98: (Void -> Float);
        var var100: ((Float) -> Void);
        var var19: String = "";
        var var135: NewItemDesc;
        var var148: (Void -> Float);
        var var150: ((Float) -> Void);
        var var169: (Void -> Float);
        var var171: ((Float) -> Void);
        var cd2: Cooldown = this.cd;
        var var65: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = cd2._getCdObject(33554432);
        if (var8 == null || !(var65 < var8.frames) || !false) {
            if (var65 <= 0.0) {
                if (var8 != null) {
                    cd2.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    cd2.fastCheck.remove(var8.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var8 != null) {
                    var8.frames = var65;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var65));
                }
            }
            var zzCb2: (Void -> Dynamic) = null;
            if (zzCb2 != null) {
                if (var65 <= 0.0) {
                    (zzCb2 : () -> Dynamic)();
                } else {
                    var81 = cd2._getCdObject(33554432);
                    if (var81 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var81.cb = null;
                }
            }
        }
        var leftIsSelected: Bool = this.curDesc == this.liDesc;
        var xLeft: Float = this.liDesc.x;
        var xRight: Float = this.riDesc.x;
        var t: NewItemDesc = this.liDesc;
        this.liDesc = this.riDesc;
        this.riDesc = t;
        var tw2: Tweenie = this.tw;
        var var24: (Void -> Dynamic) = () -> this.liDesc.x;
        if (var24 == null) {
            var25 = null;
        } else {
            var25 = () -> cast(var24(), Float);
        }
        var var26: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0LiDesc: NewItemDesc = this.liDesc;
        arg0LiDesc.posChanged = true;
        arg0LiDesc.x = cast(_setV, Float);
    };
        var27 = var26;
        var _tween: Tween = Tweenie.inlineL357(tw2, var25, var27, null, xLeft, 200.0);
        var tw3: Tweenie = this.tw;
        var var97: (Void -> Dynamic) = () -> this.riDesc.x;
        if (var97 == null) {
            var98 = null;
        } else {
            var98 = () -> cast(var97(), Float);
        }
        var var99: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0RiDesc: NewItemDesc = this.riDesc;
        arg0RiDesc.posChanged = true;
        arg0RiDesc.x = cast(_setV, Float);
    };
        var100 = var99;
        _tween = Tweenie.inlineL357(tw3, var98, var100, null, xRight, 200.0);
        var heroInventory: tool.Inventory = pr.Game.ME.hero.inventory;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam182):
                    var19 = enumParam182;
                case Active(enumParam183):
                    var19 = enumParam183;
                case Talisman(enumParam184):
                    var19 = enumParam184;
                case BagItem(enumParam185):
                    var19 = enumParam185;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam186):
                    var19 = enumParam186;
                case PreciousLoot(enumParam187):
                    var19 = enumParam187;
                case Meta(enumParam188):
                    var19 = enumParam188;
                case Perk(enumParam189):
                    var19 = enumParam189;
                case Skin(enumParam190):
                    var19 = enumParam190;
                case Head(enumParam191):
                    var19 = enumParam191;
                case Aspect(enumParam192):
                    var19 = enumParam192;
                case BossRushStatueUnlock(enumParam193):
                    var19 = enumParam193;
            }
            item3._itemData = dataItem.byId.get(var19);
        }
        var var122: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        heroInventory.swapItems(var122.group == 4 || var122.group == 5 || var122.group == 6);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_switch_weapon.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (this.curDesc != null) {
            if (leftIsSelected) {
                var135 = this.liDesc;
            } else {
                var135 = this.riDesc;
            }
            this.curDesc = var135;
            var tw4: Tweenie = this.tw;
            var var138: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var147: (Void -> Dynamic) = () -> this.liDesc.alpha;
            if (var147 == null) {
                var148 = null;
            } else {
                var148 = () -> cast(var147(), Float);
            }
            var var149: ((Dynamic) -> Void) = (_setV) -> this.liDesc.alpha = cast(_setV, Float);
            var150 = var149;
            _tween = Tweenie.inlineL357(tw4, var148, var150, null, var138, cast(v02, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var var158: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            var v03: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var168: (Void -> Dynamic) = () -> this.riDesc.alpha;
            if (var168 == null) {
                var169 = null;
            } else {
                var169 = () -> cast(var168(), Float);
            }
            var var170: ((Dynamic) -> Void) = (_setV) -> this.riDesc.alpha = cast(_setV, Float);
            var171 = var170;
            _tween = Tweenie.inlineL357(tw5, var169, var171, null, var158, cast(v03, Float) * 1000.0);
        }
    }

    public function select(newDesc: NewItemDesc, instant: Bool): Void {
        var nextSelX: Float;
        var nextSelY: Float;
        var var214: (Void -> Float);
        var var52: ((Float) -> Void);
        var var230: (Void -> Float);
        var var232: ((Float) -> Void);
        var var46: String = "";
        var var253: (Void -> Float);
        var var255: ((Float) -> Void);
        var offDesc: NewItemDesc;
        var prevDesc: NewItemDesc = this.curDesc;
        this.curDesc = newDesc;
        if (this.curDesc != null) {
            SynergyUIHandler.setExcludedItems([this.curDesc.ii]);
            this.resizeDescs();
        }
        if (this.curDesc != null && prevDesc != this.curDesc) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        if (this.curDesc == null) {
            nextSelX = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).x;
            nextSelY = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).y;
            var selection3: h2d.TileGroup.ScaleGrid = this.selection;
            var var77: Float = nextSelX - Std.int(this.get_pixelScale() * 4.0);
            var var82: Float = nextSelY - Std.int(this.get_pixelScale() * 4.0);
            selection3.posChanged = true;
            selection3.x = var77;
            selection3.posChanged = true;
            selection3.y = var82;
            var selection4: h2d.TileGroup.ScaleGrid = this.selection;
            var niDescWid: Int = this.niDesc.wid;
            var var36: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale: Float = this.get_pixelScale();
            selection4.set_width(Std.int((niDescWid + var36) / pixelScale));
            var selection2: h2d.TileGroup.ScaleGrid = this.selection;
            var niDescHei: Int = this.niDesc.hei;
            var var37: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale2: Float = this.get_pixelScale();
            selection2.set_height(Std.int((niDescHei + var37) / pixelScale2));
            this.redCross.set_visible(false);
            this.redCrossBis.set_visible(false);
            this.arrowDown.set_visible(false);
            this.riDesc.alpha = this.liDesc.alpha = 1.0;
            return;
        }
        this.arrowLeft.set_visible(this.arrowRight.set_visible(false));
        this.fControlLabel.reflow();
        this.selection.set_visible(true);
        this.redCross.set_visible(true);
        this.arrowDown.set_visible(true);
        nextSelX = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).x;
        nextSelY = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).y;
        var selection5: h2d.TileGroup.ScaleGrid = this.selection;
        var var153: Float = nextSelX - Std.int(this.get_pixelScale() * 4.0);
        var var160: Float = nextSelY - Std.int(this.get_pixelScale() * 4.0);
        selection5.posChanged = true;
        selection5.x = var153;
        selection5.posChanged = true;
        selection5.y = var160;
        var selection6: h2d.TileGroup.ScaleGrid = this.selection;
        var curDescWid: Int = this.curDesc.wid;
        var var170: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale3: Float = this.get_pixelScale();
        selection6.set_width(Std.int((curDescWid + var170) / pixelScale3));
        var selection7: h2d.TileGroup.ScaleGrid = this.selection;
        var curDescHei: Int = this.curDesc.hei;
        var var185: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale4: Float = this.get_pixelScale();
        selection7.set_height(Std.int((curDescHei + var185) / pixelScale4));
        if (instant) {
            var niDesc2: NewItemDesc = this.niDesc;
            niDesc2.posChanged = true;
            niDesc2.x = this.curDesc.x;
            this.riDesc.alpha = this.liDesc.alpha = 0.5;
            if (this.riDesc != this.curDesc) {
                this.riDesc.alpha = 1.0;
            }
            if (this.liDesc != this.curDesc) {
                this.liDesc.alpha = 1.0;
            }
        } else {
            var tw2: Tweenie = this.tw;
            var curDescX: Float = this.curDesc.x;
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var50: (Void -> Dynamic) = () -> this.niDesc.x;
            if (var50 == null) {
                var214 = null;
            } else {
                var214 = () -> cast(var50(), Float);
            }
            var var51: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0NiDesc: NewItemDesc = this.niDesc;
        arg0NiDesc.posChanged = true;
        arg0NiDesc.x = cast(_setV, Float);
    };
            var52 = var51;
            var _tween: Tween = Tweenie.inlineL357(tw2, var214, var52, null, curDescX, cast(v02, Float) * 1000.0);
            var tw3: Tweenie = this.tw;
            var var219: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            var v03: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var229: (Void -> Dynamic) = () -> this.liDesc.alpha;
            if (var229 == null) {
                var230 = null;
            } else {
                var230 = () -> cast(var229(), Float);
            }
            var var231: ((Dynamic) -> Void) = (_setV) -> this.liDesc.alpha = cast(_setV, Float);
            var232 = var231;
            _tween = Tweenie.inlineL357(tw3, var230, var232, null, var219, cast(v03, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var var243: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            var guiById: haxe.ds.StringMap<Dynamic> = Data.gui.byId;
            var46 = "ts_speedCursor";
            var v04: Null<Float> = (cast guiById.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var252: (Void -> Dynamic) = () -> this.riDesc.alpha;
            if (var252 == null) {
                var253 = null;
            } else {
                var253 = () -> cast(var252(), Float);
            }
            var var254: ((Dynamic) -> Void) = (_setV) -> this.riDesc.alpha = cast(_setV, Float);
            var255 = var254;
            _tween = Tweenie.inlineL357(tw4, var253, var255, null, var243, cast(v04, Float) * 1000.0);
        }
        var redCross2: HSprite = this.redCross;
        redCross2.posChanged = true;
        redCross2.x = this.curDesc.x + (this.curDesc.wid >> 1);
        redCross2.posChanged = true;
        redCross2.y = this.curDesc.y + (this.curDesc.hei >> 1);
        var curDescIi: tool.InventItem = this.curDesc.ii;
        if (curDescIi._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = curDescIi.kind;
            switch (kind2) {
                case Weapon(enumParam336):
                    var46 = enumParam336;
                case Active(enumParam337):
                    var46 = enumParam337;
                case Talisman(enumParam338):
                    var46 = enumParam338;
                case BagItem(enumParam339):
                    var46 = enumParam339;
                case __D_Passive:
                    var46 = null;
                case Consumable(enumParam340):
                    var46 = enumParam340;
                case PreciousLoot(enumParam341):
                    var46 = enumParam341;
                case Meta(enumParam342):
                    var46 = enumParam342;
                case Perk(enumParam343):
                    var46 = enumParam343;
                case Skin(enumParam344):
                    var46 = enumParam344;
                case Head(enumParam345):
                    var46 = enumParam345;
                case Aspect(enumParam346):
                    var46 = enumParam346;
                case BossRushStatueUnlock(enumParam347):
                    var46 = enumParam347;
            }
            curDescIi._itemData = dataItem.byId.get(var46);
        }
        var var302: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = curDescIi._itemData;
        if ((var302.group == 4 || var302.group == 5 || var302.group == 6) && (curDescIi.hasTag("DualWeaponBase") || curDescIi.hasTag("DualWeaponOffhand"))) {
            this.redCrossBis.set_visible(true);
            if (this.curDesc == this.liDesc) {
                offDesc = this.riDesc;
            } else {
                offDesc = this.liDesc;
            }
            var redCrossBis2: HSprite = this.redCrossBis;
            redCrossBis2.posChanged = true;
            redCrossBis2.x = offDesc.x + (offDesc.wid >> 1);
            redCrossBis2.posChanged = true;
            redCrossBis2.y = offDesc.y + (offDesc.hei >> 1);
        }
        this.showArrow();
    }

    public function showArrow(): Void {
        var var61: CdInst;
        var var94: (Void -> Float);
        var var33: ((Float) -> Void);
        var var102: (Void -> Float);
        var var104: ((Float) -> Void);
        if (this.curDesc == null) {
            return;
        }
        var cd2: Cooldown = this.cd;
        var var45: Float = Math.ffloor(ReplaceItem.tArrow * this.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(197132288);
        if (var11 == null || !(var45 < var11.frames) || !false) {
            if (var45 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(197132288, true);
                if (var11 != null) {
                    var11.frames = var45;
                } else {
                    cd2.cdList.push(new CdInst(197132288, var45));
                }
            }
            var zzCb3: (Void -> Dynamic) = null;
            if (zzCb3 != null) {
                if (var45 <= 0.0) {
                    (zzCb3 : () -> Dynamic)();
                } else {
                    var61 = cd2._getCdObject(197132288);
                    if (var61 == null) {
                        throw 'cannot bind onComplete(${197132288}): cooldown ${197132288} isn\'t running';
                    }
                    var61.cb = null;
                }
            }
        }
        var m: Int = 15;
        var arrowDown2: HSprite = this.arrowDown;
        arrowDown2.posChanged = true;
        arrowDown2.x = this.curDesc.x + this.curDesc.wid * 0.5;
        var tw2: Tweenie = this.tw;
        var var86: Int = (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m);
        var var89: Int = this.fb.get_innerHeight() >> 1;
        var var93: Float = this.get_pixelScale() * m;
        var var31: (Void -> Dynamic) = () -> this.arrowDown.y;
        if (var31 == null) {
            var94 = null;
        } else {
            var94 = () -> cast(var31(), Float);
        }
        var var32: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.posChanged = true;
        arg0ArrowDown.y = cast(_setV, Float);
    };
        var33 = var32;
        var var34: Null<Float> = (var86 : Float);
        var var35: Int = Std.int(var93);
        var var36: TType = TType.TLinear;
        var _tween: Tween = tw2.create_(var94, var33, var34, var89 + var35, var36, ReplaceItem.tArrow * 1000.0);
        var tw3: Tweenie = this.tw;
        var var101: (Void -> Dynamic) = () -> this.arrowDown.alpha;
        if (var101 == null) {
            var102 = null;
        } else {
            var102 = () -> cast(var101(), Float);
        }
        var var103: ((Dynamic) -> Void) = (_setV) -> this.arrowDown.alpha = cast(_setV, Float);
        var104 = var103;
        _tween = tw3.create_(var102, var104, cast 0, 1.0, TType.TLinear, ReplaceItem.tArrow * 1000.0);
    }

    public function noValidationFeedback(): Void {
        var var10: Bool;
        var var48: CdInst;
        var cd2: Cooldown = this.cd;
        var var26: Float = 0.5 * this.cd.baseFps;
        if (cd2.fastCheck.exists(201326592)) {
            var10 = true;
        } else {
            var var29: Float = Math.ffloor(var26 * 1000.0) / 1000.0;
            var var14: CdInst = cd2._getCdObject(201326592);
            if (var14 == null || !(var29 < var14.frames) || !false) {
                if (var29 <= 0.0) {
                    if (var14 != null) {
                        cd2.cdList.remove(var14);
                        var14.frames = 0.0;
                        var14.cb = null;
                        cd2.fastCheck.remove(var14.k);
                    }
                } else {
                    cd2.fastCheck.set(201326592, true);
                    if (var14 != null) {
                        var14.frames = var29;
                    } else {
                        cd2.cdList.push(new CdInst(201326592, var29));
                    }
                }
                var zzCb4: (Void -> Dynamic) = null;
                if (zzCb4 != null) {
                    if (var29 <= 0.0) {
                        (zzCb4 : () -> Dynamic)();
                    } else {
                        var48 = cd2._getCdObject(201326592);
                        if (var48 == null) {
                            throw 'cannot bind onComplete(${201326592}): cooldown ${201326592} isn\'t running';
                        }
                        var48.cb = null;
                    }
                }
            }
            var10 = false;
        }
        if (var10) {
            return;
        }
        for (i in 0...3) {
            this.delayer.addS(null, function() {
        var var2: Null<Float> = 0.5;
        var var4: Null<Float> = 0.5;
        if (var4 == null) {
            var4 = 0.0;
        }
        if (var2 == null) {
            var2 = 0.0;
        }
        var circleLeft: HSprite = new HSprite(Assets.fx, "fxHalo", 0, null);
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(circleLeft);
        }
        var circleLeftPivot: SpritePivot = circleLeft.pivot;
        circleLeftPivot.centerFactorX = cast(var2, Float);
        circleLeftPivot.centerFactorY = cast(var4, Float);
        circleLeftPivot.usingFactor = true;
        circleLeftPivot.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            circleLeft.smooth = zzSmooth6;
        }
        circleLeft.posChanged = true;
        circleLeft.scaleX = 0.0;
        circleLeft.posChanged = true;
        circleLeft.scaleY = 0.0;
        var arg0Wrapper: h2d.Layers = this.wrapper;
        var var20: Int = this.wrapper.getChildIndex(this.arrowLeft) - 1;
        arg0Wrapper.addChildAt(circleLeft, var20);
        var arrowLeftX: Float = this.arrowLeft.x;
        var arrowLeftY: Float = this.arrowLeft.y;
        circleLeft.posChanged = true;
        circleLeft.x = arrowLeftX;
        circleLeft.posChanged = true;
        circleLeft.y = arrowLeftY;
        var var52: Null<Float> = 0.5;
        var var24: Null<Float> = 0.5;
        if (var24 == null) {
            var24 = 0.0;
        }
        if (var52 == null) {
            var52 = 0.0;
        }
        var circleRight: HSprite = new HSprite(Assets.fx, "fxHalo", 0, null);
        var zzParent1: h2d.Object<Dynamic> = null;
        if (zzParent1 != null) {
            zzParent1.addChild(circleRight);
        }
        var circleRightPivot: SpritePivot = circleRight.pivot;
        circleRightPivot.centerFactorX = cast(var52, Float);
        circleRightPivot.centerFactorY = cast(var24, Float);
        circleRightPivot.usingFactor = true;
        circleRightPivot.isUndefined = false;
        var zzSmooth7: Null<Bool> = null;
        if (zzSmooth7 != null) {
            circleRight.smooth = zzSmooth7;
        }
        circleRight.posChanged = true;
        circleRight.scaleX = 0.0;
        circleRight.posChanged = true;
        circleRight.scaleY = 0.0;
        var arg0Wrapper2: h2d.Layers = this.wrapper;
        var var74: Int = this.wrapper.getChildIndex(this.arrowLeft) - 1;
        arg0Wrapper2.addChildAt(circleRight, var74);
        var arrowRightX: Float = this.arrowRight.x;
        var arrowRightY: Float = this.arrowRight.y;
        circleRight.posChanged = true;
        circleRight.x = arrowRightX;
        circleRight.posChanged = true;
        circleRight.y = arrowRightY;
        this.createChildProcess((__lam0: Pkg_libs_Process) -> __anon_37399(__ClosureCtx_24240.Ctx(this, circleLeft, circleRight), __lam0), (__lam0: Pkg_libs_Process) -> __anon_37400(__ClosureCtx_24242.Ctx(circleLeft, circleRight), __lam0), null);
    }, i * 0.15);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.controller != null) {
            this.controller.dispose();
        }
        this.controller = null;
        if (pr.Game.ME != null && this.showUIonDispose) {
            pr.Game.ME.hud.show(null);
        }
    }

    public function resizeDescs(): Void {
        this.niDesc.onResize();
        this.riDesc.onResize();
        this.liDesc.onResize();
    }

    public override function onResize(): Void {
        var var27: h2d.col.IPoint;
        var var338: Int;
        super.onResize();
        this.fControlLabel.reflow();
        var wid: Int = Std.int(this.liDesc.wid + this.riDesc.wid + Std.int(this.get_pixelScale() * 10.0));
        var hei: Int = Std.int(this.riDesc.hei + this.niDesc.hei + Std.int(this.get_pixelScale() * 10.0));
        var line2: HSprite = this.line;
        line2.posChanged = true;
        line2.scaleX = wid;
        var line4: HSprite = this.line;
        var pixelScale: Float = this.get_pixelScale();
        line4.posChanged = true;
        line4.scaleY = pixelScale;
        var line5: HSprite = this.line;
        var line3: HSprite = this.line;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var27 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var27.x = -Std.int(line3.pivot.coordX + realX2);
                var27.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var27.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var27.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var27 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var27.x = -Std.int(line3.pivot.coordX);
                var27.y = -Std.int(line3.pivot.coordY);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var27.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var27.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var27.x;
        line3.rawTile.dy = var27.y;
        var var141: Int = Std.int(hei - line3.rawTile.height * this.line.scaleY) >> 1;
        line5.posChanged = true;
        line5.x = 0.0;
        line5.posChanged = true;
        line5.y = var141;
        var redCross2: HSprite = this.redCross;
        var pixelScale2: Float = this.get_pixelScale();
        redCross2.posChanged = true;
        redCross2.scaleX = pixelScale2;
        redCross2.posChanged = true;
        redCross2.scaleY = pixelScale2;
        var redCrossBis2: HSprite = this.redCrossBis;
        var pixelScale3: Float = this.get_pixelScale();
        redCrossBis2.posChanged = true;
        redCrossBis2.scaleX = pixelScale3;
        redCrossBis2.posChanged = true;
        redCrossBis2.scaleY = pixelScale3;
        var arrowDown2: HSprite = this.arrowDown;
        var pixelScale4: Float = this.get_pixelScale();
        arrowDown2.posChanged = true;
        arrowDown2.scaleX = pixelScale4;
        arrowDown2.posChanged = true;
        arrowDown2.scaleY = pixelScale4;
        var arrowLeft2: HSprite = this.arrowLeft;
        var pixelScale5: Float = this.get_pixelScale();
        arrowLeft2.posChanged = true;
        arrowLeft2.scaleX = pixelScale5;
        arrowLeft2.posChanged = true;
        arrowLeft2.scaleY = pixelScale5;
        var arrowRight2: HSprite = this.arrowRight;
        var pixelScale6: Float = this.get_pixelScale();
        arrowRight2.posChanged = true;
        arrowRight2.scaleX = pixelScale6;
        arrowRight2.posChanged = true;
        arrowRight2.scaleY = pixelScale6;
        var arrowRight3: HSprite = this.arrowRight;
        arrowRight3.posChanged = true;
        arrowRight3.scaleX *= -1.0;
        var liDesc2: NewItemDesc = this.liDesc;
        var var186: Float = (wid >> 1) - this.liDesc.wid - Std.int(this.get_pixelScale() * 2.0);
        var var193: Int = Std.int(this.get_pixelScale() * 3.0);
        liDesc2.posChanged = true;
        liDesc2.x = var186;
        liDesc2.posChanged = true;
        liDesc2.y = (hei >> 1) + var193;
        var riDesc2: NewItemDesc = this.riDesc;
        var var205: Int = Std.int(this.get_pixelScale() * 2.0);
        riDesc2.posChanged = true;
        riDesc2.x = (wid >> 1) + var205;
        riDesc2.posChanged = true;
        riDesc2.y = this.liDesc.y;
        var niDesc2: NewItemDesc = this.niDesc;
        var var217: Float = wid - this.niDesc.wid >> 1;
        var var222: Int = (hei >> 1) - this.niDesc.hei;
        var var227: Int = Std.int(this.get_pixelScale() * 3.0);
        niDesc2.posChanged = true;
        niDesc2.x = var217;
        niDesc2.posChanged = true;
        niDesc2.y = var222 - var227;
        var arrowLeft3: HSprite = this.arrowLeft;
        var var252: Float = this.niDesc.x - Std.int(this.get_pixelScale() * 30.0) + Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowLeft3.posChanged = true;
        arrowLeft3.x = var252;
        arrowLeft3.posChanged = true;
        arrowLeft3.y = this.niDesc.y + (this.niDesc.hei >> 1);
        var arrowRight4: HSprite = this.arrowRight;
        var var288: Float = this.niDesc.x + this.niDesc.wid + Std.int(this.get_pixelScale() * 30.0) - Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowRight4.posChanged = true;
        arrowRight4.x = var288;
        arrowRight4.posChanged = true;
        arrowRight4.y = this.niDesc.y + (this.niDesc.hei >> 1);
        var liInter2: h2d.Interactive = this.liInter;
        liInter2.posChanged = true;
        liInter2.x = this.liDesc.x;
        liInter2.posChanged = true;
        liInter2.y = this.liDesc.y;
        this.liInter.width = this.liDesc.wid;
        this.liInter.height = this.liDesc.hei;
        var riInter2: h2d.Interactive = this.riInter;
        riInter2.posChanged = true;
        riInter2.x = this.riDesc.x;
        riInter2.posChanged = true;
        riInter2.y = this.riDesc.y;
        this.riInter.width = this.riDesc.wid;
        this.riInter.height = this.riDesc.hei;
        var selection2: h2d.TileGroup.ScaleGrid = this.selection;
        var pixelScale7: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale7;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale7;
        this.select(this.curDesc, true);
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var338 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var338 = hxd.Window.getInstance().get_width();
        }
        var var344: Float = Std.int(var338 - wid) >> 1;
        var var351: Int = Std.int(this.fControlLabel.y - hei) >> 1;
        fb2.posChanged = true;
        fb2.x = var344;
        fb2.posChanged = true;
        fb2.y = var351;
    }

    public override function update(): Void {
        var var124: tool.Controller;
        var var147: Int;
        var var155: Bool;
        var var159: Int;
        var var22: Bool;
        var var171: Int;
        var var24: Bool;
        var var181: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var var196: tool.Controller;
        var var224: Int;
        var var234: Bool;
        var var238: Int;
        var var247: Bool;
        var var251: Int;
        var var27: Bool;
        var var261: Bool;
        var controller8: tool.Controller.ControllerAccess;
        var var268: Int;
        var cameraSticks: Array<Int>;
        var rightDeadZone2: Null<Float>;
        var var284: Float;
        var var285: tool.Controller;
        var var288: Int;
        var var297: Bool;
        var var301: Int;
        var var310: Bool;
        var var314: Int;
        var var36: Bool;
        var var13: tool.Controller;
        var var353: Int;
        var var363: Bool;
        var var367: Int;
        var var38: Bool;
        var var379: Int;
        var var40: Bool;
        var var417: Float;
        var var425: tool.Controller;
        var var426: GamePad;
        var var427: Float;
        var var428: Float;
        var var430: Array<Int>;
        var var431: Int;
        var var440: Float;
        var var445: Float;
        var var446: Float;
        var device2: hxd.Pad;
        var var452: Bool;
        var niDesc2: NewItemDesc;
        var var453: Bool;
        var scrollableContent2: h2d.Layers;
        var var464: Float;
        var scrollableContentY: Float;
        var scrollableContent3: h2d.Layers;
        var var475: Float;
        var scrollableContent4: h2d.Layers;
        var liDesc2: NewItemDesc;
        var var488: Bool;
        var scrollableContent5: h2d.Layers;
        var var500: Float;
        var scrollableContentY2: Float;
        var scrollableContent6: h2d.Layers;
        var var511: Float;
        var scrollableContent7: h2d.Layers;
        var riDesc2: NewItemDesc;
        var var524: Bool;
        var scrollableContent8: h2d.Layers;
        var var536: Float;
        var scrollableContentY3: Float;
        var scrollableContent9: h2d.Layers;
        var var547: Float;
        var scrollableContent10: h2d.Layers;
        var var570: tool.Controller;
        var var598: Int;
        var var608: Bool;
        var var612: Int;
        var var622: Bool;
        var var626: Int;
        var var636: Bool;
        var var637: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var var652: tool.Controller;
        var var680: Int;
        var var690: Bool;
        var var694: Int;
        var var704: Bool;
        var var708: Int;
        var var718: Bool;
        var var719: Bool;
        var controller10: tool.Controller.ControllerAccess;
        var var729: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone3: Null<Float>;
        var var747: Float;
        var var748: tool.Controller;
        var var752: Int;
        var var762: Bool;
        var var766: Int;
        var var776: Bool;
        var var780: Int;
        var var58: Bool;
        var var817: tool.Controller;
        var var821: Int;
        var var831: Bool;
        var var835: Int;
        var var59: Bool;
        var var848: Int;
        var var60: Bool;
        var var888: Float;
        var var896: tool.Controller;
        var var897: GamePad;
        var var899: Float;
        var var900: Float;
        var var906: Array<Int>;
        var var908: Int;
        var var918: Float;
        var var923: Float;
        var var926: Float;
        var device3: hxd.Pad;
        var var932: Bool;
        var niDesc3: NewItemDesc;
        var var935: Bool;
        var scrollableContent11: h2d.Layers;
        var var947: Float;
        var scrollableContentY4: Float;
        var scrollableContent12: h2d.Layers;
        var var958: Float;
        var scrollableContent13: h2d.Layers;
        var liDesc3: NewItemDesc;
        var var971: Bool;
        var scrollableContent14: h2d.Layers;
        var var983: Float;
        var scrollableContentY5: Float;
        var scrollableContent15: h2d.Layers;
        var var994: Float;
        var scrollableContent16: h2d.Layers;
        var riDesc3: NewItemDesc;
        var var1007: Bool;
        var scrollableContent17: h2d.Layers;
        var var1019: Float;
        var scrollableContentY6: Float;
        var scrollableContent18: h2d.Layers;
        var var1030: Float;
        var scrollableContent19: h2d.Layers;
        var var1053: tool.Controller;
        var var1081: Int;
        var var1091: Bool;
        var var1095: Int;
        var var1105: Bool;
        var var1109: Int;
        var var1119: Bool;
        var var1135: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var var1148: tool.Controller;
        var var1176: Int;
        var var1186: Bool;
        var var1190: Int;
        var var1203: Int;
        var var1213: Bool;
        var var1233: Bool;
        var controller12: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var1274: Int;
        var var1287: Int;
        var var1297: Bool;
        var var1301: Int;
        var var70: Bool;
        var var1311: Bool;
        var var1331: NewItemDesc;
        var controller13: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var1370: Int;
        var var1383: Int;
        var var1393: Bool;
        var var1397: Int;
        var var1407: Bool;
        var var1408: Bool;
        var controller14: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var1474: Int;
        var var1484: Bool;
        var var1488: Int;
        var var1498: Bool;
        var var1502: Int;
        var var71: Bool;
        var var1512: Bool;
        var var1532: Bool;
        var controller15: tool.Controller.ControllerAccess;
        var var1547: tool.Controller;
        var var1572: Int;
        var var1585: Int;
        var var1595: Bool;
        var var1599: Int;
        var var1609: Bool;
        var var1610: Bool;
        var controller5: tool.Controller.ControllerAccess;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var10: String = "";
        var var1628: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var1635: Int;
        var var1644: tool.Controller;
        var var1669: Int;
        var var1682: Int;
        var var1692: Bool;
        var var1696: Int;
        var var1706: Bool;
        var var1707: Bool;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var1729: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var1808: Bool;
        var controller6: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var1771: Int;
        var var1784: Int;
        var var1794: Bool;
        var var1798: Int;
        var var84: Bool;
        var cd2: Cooldown;
        var var1818: Float;
        var var91: CdInst;
        var var1834: CdInst;
        var tw2: Tweenie;
        var var98: (Void -> Dynamic);
        var var99: (Void -> Float);
        var var100: ((Dynamic) -> Void);
        var var101: ((Float) -> Void);
        var tw3: Tweenie;
        var var1853: (Void -> Dynamic);
        var var1854: (Void -> Float);
        var var1855: ((Dynamic) -> Void);
        var var1856: ((Float) -> Void);
        var fbY: Float;
        var var1862: Int;
        var controller16: tool.Controller.ControllerAccess;
        var parent6: tool.Controller;
        var var1950: Int;
        var var1960: Bool;
        var var1964: Int;
        var var114: Bool;
        var var1977: Int;
        var var115: Bool;
        var var1987: Bool;
        var cd3: Cooldown;
        var var2011: Float;
        var var2014: CdInst;
        var var2035: CdInst;
        var tw4: Tweenie;
        var var2052: (Void -> Dynamic);
        var var2053: (Void -> Float);
        var var2054: ((Dynamic) -> Void);
        var var2055: ((Float) -> Void);
        var tw5: Tweenie;
        var var2064: (Void -> Dynamic);
        var var2065: (Void -> Float);
        var var2066: ((Dynamic) -> Void);
        var var2067: ((Float) -> Void);
        var fbY2: Float;
        var var2075: Int;
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            if (!controller7.manualLock && !controller7.parent.isLocked) {
                if (controller7.parent.exclusiveId != null) {
                    if (controller7.parent.exclusiveId == controller7.id && !(Sys.time() < controller7.parent.suspendTimer)) {
                        var124 = controller7.parent;
                        if (!var124.padIsDown(var124.get_bindings().padA[27]) && !var124.padIsDown(var124.get_bindings().padB[27]) && !var124.padIsDown(var124.get_bindings().padC[27])) {
                            var147 = var124.get_bindings().primary[27];
                            if (var124.mode & tool.Controller.ENABLE_KEY != 0 && var147 >= 0) {
                                var155 = hxd.Key.isDown(var147);
                            } else {
                                var155 = false;
                            }
                            if (!var155) {
                                var159 = var124.get_bindings().secondary[27];
                                if (var124.mode & tool.Controller.ENABLE_KEY != 0 && var159 >= 0) {
                                    var22 = hxd.Key.isDown(var159);
                                } else {
                                    var22 = false;
                                }
                            } else {
                                var22 = true;
                            }
                            if (!var22) {
                                var171 = var124.get_bindings().third[27];
                                if (var124.mode & tool.Controller.ENABLE_KEY != 0 && var171 >= 0) {
                                    var24 = hxd.Key.isDown(var171);
                                } else {
                                    var24 = false;
                                }
                                var181 = var24;
                            } else {
                                var181 = true;
                            }
                        } else {
                            var181 = true;
                        }
                    } else {
                        var181 = false;
                    }
                } else {
                    if (!(Sys.time() < controller7.parent.suspendTimer)) {
                        var124 = controller7.parent;
                        if (!var124.padIsDown(var124.get_bindings().padA[27]) && !var124.padIsDown(var124.get_bindings().padB[27]) && !var124.padIsDown(var124.get_bindings().padC[27])) {
                            var147 = var124.get_bindings().primary[27];
                            if (var124.mode & tool.Controller.ENABLE_KEY != 0 && var147 >= 0) {
                                var155 = hxd.Key.isDown(var147);
                            } else {
                                var155 = false;
                            }
                            if (!var155) {
                                var159 = var124.get_bindings().secondary[27];
                                if (var124.mode & tool.Controller.ENABLE_KEY != 0 && var159 >= 0) {
                                    var22 = hxd.Key.isDown(var159);
                                } else {
                                    var22 = false;
                                }
                            } else {
                                var22 = true;
                            }
                            if (!var22) {
                                var171 = var124.get_bindings().third[27];
                                if (var124.mode & tool.Controller.ENABLE_KEY != 0 && var171 >= 0) {
                                    var24 = hxd.Key.isDown(var171);
                                } else {
                                    var24 = false;
                                }
                                var181 = var24;
                            } else {
                                var181 = true;
                            }
                        } else {
                            var181 = true;
                        }
                    } else {
                        var181 = false;
                    }
                }
            } else {
                var181 = false;
            }
            if (!var181) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked) {
                    if (controller2.parent.exclusiveId != null) {
                        if (controller2.parent.exclusiveId == controller2.id && !(Sys.time() < controller2.parent.suspendTimer)) {
                            var196 = controller2.parent;
                            if (!var196.padIsDown(var196.get_bindings().padA[12]) && !var196.padIsDown(var196.get_bindings().padB[12]) && !var196.padIsDown(var196.get_bindings().padC[12])) {
                                var224 = var196.get_bindings().primary[12];
                                if (var196.mode & tool.Controller.ENABLE_KEY != 0 && var224 >= 0) {
                                    var234 = hxd.Key.isDown(var224);
                                } else {
                                    var234 = false;
                                }
                                if (!var234) {
                                    var238 = var196.get_bindings().secondary[12];
                                    if (var196.mode & tool.Controller.ENABLE_KEY != 0 && var238 >= 0) {
                                        var247 = hxd.Key.isDown(var238);
                                    } else {
                                        var247 = false;
                                    }
                                } else {
                                    var247 = true;
                                }
                                if (!var247) {
                                    var251 = var196.get_bindings().third[12];
                                    if (var196.mode & tool.Controller.ENABLE_KEY != 0 && var251 >= 0) {
                                        var27 = hxd.Key.isDown(var251);
                                    } else {
                                        var27 = false;
                                    }
                                    var261 = var27;
                                } else {
                                    var261 = true;
                                }
                            } else {
                                var261 = true;
                            }
                        } else {
                            var261 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller2.parent.suspendTimer)) {
                            var196 = controller2.parent;
                            if (!var196.padIsDown(var196.get_bindings().padA[12]) && !var196.padIsDown(var196.get_bindings().padB[12]) && !var196.padIsDown(var196.get_bindings().padC[12])) {
                                var224 = var196.get_bindings().primary[12];
                                if (var196.mode & tool.Controller.ENABLE_KEY != 0 && var224 >= 0) {
                                    var234 = hxd.Key.isDown(var224);
                                } else {
                                    var234 = false;
                                }
                                if (!var234) {
                                    var238 = var196.get_bindings().secondary[12];
                                    if (var196.mode & tool.Controller.ENABLE_KEY != 0 && var238 >= 0) {
                                        var247 = hxd.Key.isDown(var238);
                                    } else {
                                        var247 = false;
                                    }
                                } else {
                                    var247 = true;
                                }
                                if (!var247) {
                                    var251 = var196.get_bindings().third[12];
                                    if (var196.mode & tool.Controller.ENABLE_KEY != 0 && var251 >= 0) {
                                        var27 = hxd.Key.isDown(var251);
                                    } else {
                                        var27 = false;
                                    }
                                    var261 = var27;
                                } else {
                                    var261 = true;
                                }
                            } else {
                                var261 = true;
                            }
                        } else {
                            var261 = false;
                        }
                    }
                } else {
                    var261 = false;
                }
            } else {
                var261 = true;
            }
            if (!var261) {
                controller8 = this.controller;
                var268 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks = controller8.getCameraSticks(true);
                rightDeadZone2 = controller8.rightDeadZone;
                if (!controller8.manualLock && !controller8.parent.isLocked) {
                    if (controller8.parent.exclusiveId != null) {
                        if (controller8.parent.exclusiveId != controller8.id || Sys.time() < controller8.parent.suspendTimer) {
                            var284 = 0.0;
                        } else {
                            var285 = controller8.parent;
                            var288 = var285.get_bindings().primary[31];
                            if (var285.mode & tool.Controller.ENABLE_KEY != 0 && var288 >= 0) {
                                var297 = hxd.Key.isDown(var288);
                            } else {
                                var297 = false;
                            }
                            if (!var297) {
                                var301 = var285.get_bindings().secondary[31];
                                if (var285.mode & tool.Controller.ENABLE_KEY != 0 && var301 >= 0) {
                                    var310 = hxd.Key.isDown(var301);
                                } else {
                                    var310 = false;
                                }
                            } else {
                                var310 = true;
                            }
                            if (!var310) {
                                var314 = var285.get_bindings().third[31];
                                if (var285.mode & tool.Controller.ENABLE_KEY != 0 && var314 >= 0) {
                                    var36 = hxd.Key.isDown(var314);
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = true;
                            }
                            if (!(!var36 && !var285.padIsDown(var285.get_bindings().padA[31]) && !var285.padIsDown(var285.get_bindings().padB[31])) || var285.padIsDown(var285.get_bindings().padC[31])) {
                                var284 = -1.0 * var268;
                            } else {
                                var13 = controller8.parent;
                                var353 = var13.get_bindings().primary[29];
                                if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var353 >= 0) {
                                    var363 = hxd.Key.isDown(var353);
                                } else {
                                    var363 = false;
                                }
                                if (!var363) {
                                    var367 = var13.get_bindings().secondary[29];
                                    if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var367 >= 0) {
                                        var38 = hxd.Key.isDown(var367);
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = true;
                                }
                                if (!var38) {
                                    var379 = var13.get_bindings().third[29];
                                    if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var379 >= 0) {
                                        var40 = hxd.Key.isDown(var379);
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = true;
                                }
                                if (!(!var40 && !var13.padIsDown(var13.get_bindings().padA[29]) && !var13.padIsDown(var13.get_bindings().padB[29])) || var13.padIsDown(var13.get_bindings().padC[29])) {
                                    var284 = 1.0 * var268;
                                } else {
                                    if (controller8.parent.gc == null) {
                                        var284 = 0.0;
                                    } else {
                                        var417 = 0.0;
                                        for (var421 in cameraSticks) {
                                            var425 = controller8.parent;
                                            var426 = var425.gc;
                                            if (rightDeadZone2 == null) {
                                                var427 = -1.0;
                                            } else {
                                                var428 = cast(rightDeadZone2, Float);
                                                var427 = (var428 < 0.0 ? 0.0 : (var428 > 1.0 ? 1.0 : var428));
                                            }
                                            if (var426.device != null) {
                                                var430 = GamePad.MAPPING;
                                                var431 = var430[var421];
                                                if (var431 > -1 && var431 < var426.device.values.length) {
                                                    var440 = var426.device.values[var431];
                                                } else {
                                                    var440 = 0.0;
                                                }
                                                if (var427 < 0.0) {
                                                    var445 = var426.deadZone;
                                                } else {
                                                    var445 = var427;
                                                }
                                                var446 = (-var445 < var440 && var440 < var445 ? 0.0 : var440);
                                            } else {
                                                var446 = 0.0;
                                            }
                                            var417 += var446;
                                        }
                                        var284 = var417 * var268;
                                    }
                                }
                            }
                        }
                    } else {
                        if (Sys.time() < controller8.parent.suspendTimer) {
                            var284 = 0.0;
                        } else {
                            var285 = controller8.parent;
                            var288 = var285.get_bindings().primary[31];
                            if (var285.mode & tool.Controller.ENABLE_KEY != 0 && var288 >= 0) {
                                var297 = hxd.Key.isDown(var288);
                            } else {
                                var297 = false;
                            }
                            if (!var297) {
                                var301 = var285.get_bindings().secondary[31];
                                if (var285.mode & tool.Controller.ENABLE_KEY != 0 && var301 >= 0) {
                                    var310 = hxd.Key.isDown(var301);
                                } else {
                                    var310 = false;
                                }
                            } else {
                                var310 = true;
                            }
                            if (!var310) {
                                var314 = var285.get_bindings().third[31];
                                if (var285.mode & tool.Controller.ENABLE_KEY != 0 && var314 >= 0) {
                                    var36 = hxd.Key.isDown(var314);
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = true;
                            }
                            if (!(!var36 && !var285.padIsDown(var285.get_bindings().padA[31]) && !var285.padIsDown(var285.get_bindings().padB[31])) || var285.padIsDown(var285.get_bindings().padC[31])) {
                                var284 = -1.0 * var268;
                            } else {
                                var13 = controller8.parent;
                                var353 = var13.get_bindings().primary[29];
                                if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var353 >= 0) {
                                    var363 = hxd.Key.isDown(var353);
                                } else {
                                    var363 = false;
                                }
                                if (!var363) {
                                    var367 = var13.get_bindings().secondary[29];
                                    if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var367 >= 0) {
                                        var38 = hxd.Key.isDown(var367);
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = true;
                                }
                                if (!var38) {
                                    var379 = var13.get_bindings().third[29];
                                    if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var379 >= 0) {
                                        var40 = hxd.Key.isDown(var379);
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = true;
                                }
                                if (!(!var40 && !var13.padIsDown(var13.get_bindings().padA[29]) && !var13.padIsDown(var13.get_bindings().padB[29])) || var13.padIsDown(var13.get_bindings().padC[29])) {
                                    var284 = 1.0 * var268;
                                } else {
                                    if (controller8.parent.gc == null) {
                                        var284 = 0.0;
                                    } else {
                                        var417 = 0.0;
                                        for (var421 in cameraSticks) {
                                            var425 = controller8.parent;
                                            var426 = var425.gc;
                                            if (rightDeadZone2 == null) {
                                                var427 = -1.0;
                                            } else {
                                                var428 = cast(rightDeadZone2, Float);
                                                var427 = (var428 < 0.0 ? 0.0 : (var428 > 1.0 ? 1.0 : var428));
                                            }
                                            if (var426.device != null) {
                                                var430 = GamePad.MAPPING;
                                                var431 = var430[var421];
                                                if (var431 > -1 && var431 < var426.device.values.length) {
                                                    device2 = var426.device;
                                                    var440 = var426.device.values[var431];
                                                } else {
                                                    var440 = 0.0;
                                                }
                                                if (var427 < 0.0) {
                                                    var445 = var426.deadZone;
                                                } else {
                                                    var445 = var427;
                                                }
                                                var446 = (-var445 < var440 && var440 < var445 ? 0.0 : var440);
                                            } else {
                                                var446 = 0.0;
                                            }
                                            var417 += var446;
                                        }
                                        var284 = var417 * var268;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    var284 = 0.0;
                }
                var452 = var284 < 0.0;
            } else {
                var452 = true;
            }
            if (var452) {
                niDesc2 = this.niDesc;
                if (niDesc2.scrollableMask == null) {
                    var453 = false;
                } else {
                    var453 = niDesc2.scrollableContentHeight > niDesc2.scrollableMask.height;
                }
                if (var453) {
                    scrollableContent2 = niDesc2.scrollableContent;
                    var464 = scrollableContent2.y - Std.int(niDesc2.get_pixelScale() * 5.0);
                    scrollableContent2.posChanged = true;
                    scrollableContent2.y = var464;
                    scrollableContentY = niDesc2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        scrollableContent3 = niDesc2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    var475 = niDesc2.scrollableContent.y + niDesc2.scrollableContentHeight;
                    if (var475 < niDesc2.scrollableMask.height) {
                        scrollableContent4 = niDesc2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = niDesc2.scrollableMask.height - niDesc2.scrollableContentHeight;
                    }
                }
                liDesc2 = this.liDesc;
                if (liDesc2.scrollableMask == null) {
                    var488 = false;
                } else {
                    var488 = liDesc2.scrollableContentHeight > liDesc2.scrollableMask.height;
                }
                if (var488) {
                    scrollableContent5 = liDesc2.scrollableContent;
                    var500 = scrollableContent5.y - Std.int(liDesc2.get_pixelScale() * 5.0);
                    scrollableContent5.posChanged = true;
                    scrollableContent5.y = var500;
                    scrollableContentY2 = liDesc2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        scrollableContent6 = liDesc2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    var511 = liDesc2.scrollableContent.y + liDesc2.scrollableContentHeight;
                    if (var511 < liDesc2.scrollableMask.height) {
                        scrollableContent7 = liDesc2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = liDesc2.scrollableMask.height - liDesc2.scrollableContentHeight;
                    }
                }
                riDesc2 = this.riDesc;
                if (riDesc2.scrollableMask == null) {
                    var524 = false;
                } else {
                    var524 = riDesc2.scrollableContentHeight > riDesc2.scrollableMask.height;
                }
                if (var524) {
                    scrollableContent8 = riDesc2.scrollableContent;
                    var536 = scrollableContent8.y - Std.int(riDesc2.get_pixelScale() * 5.0);
                    scrollableContent8.posChanged = true;
                    scrollableContent8.y = var536;
                    scrollableContentY3 = riDesc2.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        scrollableContent9 = riDesc2.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    var547 = riDesc2.scrollableContent.y + riDesc2.scrollableContentHeight;
                    if (var547 < riDesc2.scrollableMask.height) {
                        scrollableContent10 = riDesc2.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = riDesc2.scrollableMask.height - riDesc2.scrollableContentHeight;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked) {
                if (controller9.parent.exclusiveId != null) {
                    if (controller9.parent.exclusiveId == controller9.id && !(Sys.time() < controller9.parent.suspendTimer)) {
                        var570 = controller9.parent;
                        if (!var570.padIsDown(var570.get_bindings().padA[26]) && !var570.padIsDown(var570.get_bindings().padB[26]) && !var570.padIsDown(var570.get_bindings().padC[26])) {
                            var598 = var570.get_bindings().primary[26];
                            if (var570.mode & tool.Controller.ENABLE_KEY != 0 && var598 >= 0) {
                                var608 = hxd.Key.isDown(var598);
                            } else {
                                var608 = false;
                            }
                            if (!var608) {
                                var612 = var570.get_bindings().secondary[26];
                                if (var570.mode & tool.Controller.ENABLE_KEY != 0 && var612 >= 0) {
                                    var622 = hxd.Key.isDown(var612);
                                } else {
                                    var622 = false;
                                }
                            } else {
                                var622 = true;
                            }
                            if (!var622) {
                                var626 = var570.get_bindings().third[26];
                                if (var570.mode & tool.Controller.ENABLE_KEY != 0 && var626 >= 0) {
                                    var636 = hxd.Key.isDown(var626);
                                } else {
                                    var636 = false;
                                }
                                var637 = var636;
                            } else {
                                var637 = true;
                            }
                        } else {
                            var637 = true;
                        }
                    } else {
                        var637 = false;
                    }
                } else {
                    if (!(Sys.time() < controller9.parent.suspendTimer)) {
                        var570 = controller9.parent;
                        if (!var570.padIsDown(var570.get_bindings().padA[26]) && !var570.padIsDown(var570.get_bindings().padB[26]) && !var570.padIsDown(var570.get_bindings().padC[26])) {
                            var598 = var570.get_bindings().primary[26];
                            if (var570.mode & tool.Controller.ENABLE_KEY != 0 && var598 >= 0) {
                                var608 = hxd.Key.isDown(var598);
                            } else {
                                var608 = false;
                            }
                            if (!var608) {
                                var612 = var570.get_bindings().secondary[26];
                                if (var570.mode & tool.Controller.ENABLE_KEY != 0 && var612 >= 0) {
                                    var622 = hxd.Key.isDown(var612);
                                } else {
                                    var622 = false;
                                }
                            } else {
                                var622 = true;
                            }
                            if (!var622) {
                                var626 = var570.get_bindings().third[26];
                                if (var570.mode & tool.Controller.ENABLE_KEY != 0 && var626 >= 0) {
                                    var636 = hxd.Key.isDown(var626);
                                } else {
                                    var636 = false;
                                }
                                var637 = var636;
                            } else {
                                var637 = true;
                            }
                        } else {
                            var637 = true;
                        }
                    } else {
                        var637 = false;
                    }
                }
            } else {
                var637 = false;
            }
            if (!var637) {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked) {
                    if (controller3.parent.exclusiveId != null) {
                        if (controller3.parent.exclusiveId == controller3.id && !(Sys.time() < controller3.parent.suspendTimer)) {
                            var652 = controller3.parent;
                            if (!var652.padIsDown(var652.get_bindings().padA[10]) && !var652.padIsDown(var652.get_bindings().padB[10]) && !var652.padIsDown(var652.get_bindings().padC[10])) {
                                var680 = var652.get_bindings().primary[10];
                                if (var652.mode & tool.Controller.ENABLE_KEY != 0 && var680 >= 0) {
                                    var690 = hxd.Key.isDown(var680);
                                } else {
                                    var690 = false;
                                }
                                if (!var690) {
                                    var694 = var652.get_bindings().secondary[10];
                                    if (var652.mode & tool.Controller.ENABLE_KEY != 0 && var694 >= 0) {
                                        var704 = hxd.Key.isDown(var694);
                                    } else {
                                        var704 = false;
                                    }
                                } else {
                                    var704 = true;
                                }
                                if (!var704) {
                                    var708 = var652.get_bindings().third[10];
                                    if (var652.mode & tool.Controller.ENABLE_KEY != 0 && var708 >= 0) {
                                        var718 = hxd.Key.isDown(var708);
                                    } else {
                                        var718 = false;
                                    }
                                    var719 = var718;
                                } else {
                                    var719 = true;
                                }
                            } else {
                                var719 = true;
                            }
                        } else {
                            var719 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller3.parent.suspendTimer)) {
                            var652 = controller3.parent;
                            if (!var652.padIsDown(var652.get_bindings().padA[10]) && !var652.padIsDown(var652.get_bindings().padB[10]) && !var652.padIsDown(var652.get_bindings().padC[10])) {
                                var680 = var652.get_bindings().primary[10];
                                if (var652.mode & tool.Controller.ENABLE_KEY != 0 && var680 >= 0) {
                                    var690 = hxd.Key.isDown(var680);
                                } else {
                                    var690 = false;
                                }
                                if (!var690) {
                                    var694 = var652.get_bindings().secondary[10];
                                    if (var652.mode & tool.Controller.ENABLE_KEY != 0 && var694 >= 0) {
                                        var704 = hxd.Key.isDown(var694);
                                    } else {
                                        var704 = false;
                                    }
                                } else {
                                    var704 = true;
                                }
                                if (!var704) {
                                    var708 = var652.get_bindings().third[10];
                                    if (var652.mode & tool.Controller.ENABLE_KEY != 0 && var708 >= 0) {
                                        var718 = hxd.Key.isDown(var708);
                                    } else {
                                        var718 = false;
                                    }
                                    var719 = var718;
                                } else {
                                    var719 = true;
                                }
                            } else {
                                var719 = true;
                            }
                        } else {
                            var719 = false;
                        }
                    }
                } else {
                    var719 = false;
                }
            } else {
                var719 = true;
            }
            if (!var719) {
                controller10 = this.controller;
                var729 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks2 = controller10.getCameraSticks(true);
                rightDeadZone3 = controller10.rightDeadZone;
                if (!controller10.manualLock && !controller10.parent.isLocked) {
                    if (controller10.parent.exclusiveId != null) {
                        if (controller10.parent.exclusiveId != controller10.id || Sys.time() < controller10.parent.suspendTimer) {
                            var747 = 0.0;
                        } else {
                            var748 = controller10.parent;
                            var752 = var748.get_bindings().primary[31];
                            if (var748.mode & tool.Controller.ENABLE_KEY != 0 && var752 >= 0) {
                                var762 = hxd.Key.isDown(var752);
                            } else {
                                var762 = false;
                            }
                            if (!var762) {
                                var766 = var748.get_bindings().secondary[31];
                                if (var748.mode & tool.Controller.ENABLE_KEY != 0 && var766 >= 0) {
                                    var776 = hxd.Key.isDown(var766);
                                } else {
                                    var776 = false;
                                }
                            } else {
                                var776 = true;
                            }
                            if (!var776) {
                                var780 = var748.get_bindings().third[31];
                                if (var748.mode & tool.Controller.ENABLE_KEY != 0 && var780 >= 0) {
                                    var58 = hxd.Key.isDown(var780);
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                            if (!(!var58 && !var748.padIsDown(var748.get_bindings().padA[31]) && !var748.padIsDown(var748.get_bindings().padB[31])) || var748.padIsDown(var748.get_bindings().padC[31])) {
                                var747 = -1.0 * var729;
                            } else {
                                var817 = controller10.parent;
                                var821 = var817.get_bindings().primary[29];
                                if (var817.mode & tool.Controller.ENABLE_KEY != 0 && var821 >= 0) {
                                    var831 = hxd.Key.isDown(var821);
                                } else {
                                    var831 = false;
                                }
                                if (!var831) {
                                    var835 = var817.get_bindings().secondary[29];
                                    if (var817.mode & tool.Controller.ENABLE_KEY != 0 && var835 >= 0) {
                                        var59 = hxd.Key.isDown(var835);
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var848 = var817.get_bindings().third[29];
                                    if (var817.mode & tool.Controller.ENABLE_KEY != 0 && var848 >= 0) {
                                        var60 = hxd.Key.isDown(var848);
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = true;
                                }
                                if (!(!var60 && !var817.padIsDown(var817.get_bindings().padA[29]) && !var817.padIsDown(var817.get_bindings().padB[29])) || var817.padIsDown(var817.get_bindings().padC[29])) {
                                    var747 = 1.0 * var729;
                                } else {
                                    if (controller10.parent.gc == null) {
                                        var747 = 0.0;
                                    } else {
                                        var888 = 0.0;
                                        for (var892 in cameraSticks2) {
                                            var896 = controller10.parent;
                                            var897 = var896.gc;
                                            if (rightDeadZone3 == null) {
                                                var899 = -1.0;
                                            } else {
                                                var900 = cast(rightDeadZone3, Float);
                                                var899 = (var900 < 0.0 ? 0.0 : (var900 > 1.0 ? 1.0 : var900));
                                            }
                                            if (var897.device != null) {
                                                var906 = GamePad.MAPPING;
                                                var908 = var906[var892];
                                                if (var908 > -1 && var908 < var897.device.values.length) {
                                                    var918 = var897.device.values[var908];
                                                } else {
                                                    var918 = 0.0;
                                                }
                                                if (var899 < 0.0) {
                                                    var923 = var897.deadZone;
                                                } else {
                                                    var923 = var899;
                                                }
                                                var926 = (-var923 < var918 && var918 < var923 ? 0.0 : var918);
                                            } else {
                                                var926 = 0.0;
                                            }
                                            var888 += var926;
                                        }
                                        var747 = var888 * var729;
                                    }
                                }
                            }
                        }
                    } else {
                        if (Sys.time() < controller10.parent.suspendTimer) {
                            var747 = 0.0;
                        } else {
                            var748 = controller10.parent;
                            var752 = var748.get_bindings().primary[31];
                            if (var748.mode & tool.Controller.ENABLE_KEY != 0 && var752 >= 0) {
                                var762 = hxd.Key.isDown(var752);
                            } else {
                                var762 = false;
                            }
                            if (!var762) {
                                var766 = var748.get_bindings().secondary[31];
                                if (var748.mode & tool.Controller.ENABLE_KEY != 0 && var766 >= 0) {
                                    var776 = hxd.Key.isDown(var766);
                                } else {
                                    var776 = false;
                                }
                            } else {
                                var776 = true;
                            }
                            if (!var776) {
                                var780 = var748.get_bindings().third[31];
                                if (var748.mode & tool.Controller.ENABLE_KEY != 0 && var780 >= 0) {
                                    var58 = hxd.Key.isDown(var780);
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                            if (!(!var58 && !var748.padIsDown(var748.get_bindings().padA[31]) && !var748.padIsDown(var748.get_bindings().padB[31])) || var748.padIsDown(var748.get_bindings().padC[31])) {
                                var747 = -1.0 * var729;
                            } else {
                                var817 = controller10.parent;
                                var821 = var817.get_bindings().primary[29];
                                if (var817.mode & tool.Controller.ENABLE_KEY != 0 && var821 >= 0) {
                                    var831 = hxd.Key.isDown(var821);
                                } else {
                                    var831 = false;
                                }
                                if (!var831) {
                                    var835 = var817.get_bindings().secondary[29];
                                    if (var817.mode & tool.Controller.ENABLE_KEY != 0 && var835 >= 0) {
                                        var59 = hxd.Key.isDown(var835);
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var848 = var817.get_bindings().third[29];
                                    if (var817.mode & tool.Controller.ENABLE_KEY != 0 && var848 >= 0) {
                                        var60 = hxd.Key.isDown(var848);
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = true;
                                }
                                if (!(!var60 && !var817.padIsDown(var817.get_bindings().padA[29]) && !var817.padIsDown(var817.get_bindings().padB[29])) || var817.padIsDown(var817.get_bindings().padC[29])) {
                                    var747 = 1.0 * var729;
                                } else {
                                    if (controller10.parent.gc == null) {
                                        var747 = 0.0;
                                    } else {
                                        var888 = 0.0;
                                        for (var892 in cameraSticks2) {
                                            var896 = controller10.parent;
                                            var897 = var896.gc;
                                            if (rightDeadZone3 == null) {
                                                var899 = -1.0;
                                            } else {
                                                var900 = cast(rightDeadZone3, Float);
                                                var899 = (var900 < 0.0 ? 0.0 : (var900 > 1.0 ? 1.0 : var900));
                                            }
                                            if (var897.device != null) {
                                                var906 = GamePad.MAPPING;
                                                var908 = var906[var892];
                                                if (var908 > -1 && var908 < var897.device.values.length) {
                                                    device3 = var897.device;
                                                    var918 = var897.device.values[var908];
                                                } else {
                                                    var918 = 0.0;
                                                }
                                                if (var899 < 0.0) {
                                                    var923 = var897.deadZone;
                                                } else {
                                                    var923 = var899;
                                                }
                                                var926 = (-var923 < var918 && var918 < var923 ? 0.0 : var918);
                                            } else {
                                                var926 = 0.0;
                                            }
                                            var888 += var926;
                                        }
                                        var747 = var888 * var729;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    var747 = 0.0;
                }
                var932 = var747 > 0.0;
            } else {
                var932 = true;
            }
            if (var932) {
                niDesc3 = this.niDesc;
                if (niDesc3.scrollableMask == null) {
                    var935 = false;
                } else {
                    var935 = niDesc3.scrollableContentHeight > niDesc3.scrollableMask.height;
                }
                if (var935) {
                    scrollableContent11 = niDesc3.scrollableContent;
                    var947 = scrollableContent11.y + Std.int(niDesc3.get_pixelScale() * 5.0);
                    scrollableContent11.posChanged = true;
                    scrollableContent11.y = var947;
                    scrollableContentY4 = niDesc3.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        scrollableContent12 = niDesc3.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    var958 = niDesc3.scrollableContent.y + niDesc3.scrollableContentHeight;
                    if (var958 < niDesc3.scrollableMask.height) {
                        scrollableContent13 = niDesc3.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = niDesc3.scrollableMask.height - niDesc3.scrollableContentHeight;
                    }
                }
                liDesc3 = this.liDesc;
                if (liDesc3.scrollableMask == null) {
                    var971 = false;
                } else {
                    var971 = liDesc3.scrollableContentHeight > liDesc3.scrollableMask.height;
                }
                if (var971) {
                    scrollableContent14 = liDesc3.scrollableContent;
                    var983 = scrollableContent14.y + Std.int(liDesc3.get_pixelScale() * 5.0);
                    scrollableContent14.posChanged = true;
                    scrollableContent14.y = var983;
                    scrollableContentY5 = liDesc3.scrollableContent.y;
                    if (scrollableContentY5 > 0.0) {
                        scrollableContent15 = liDesc3.scrollableContent;
                        scrollableContent15.posChanged = true;
                        scrollableContent15.y = 0.0;
                    }
                    var994 = liDesc3.scrollableContent.y + liDesc3.scrollableContentHeight;
                    if (var994 < liDesc3.scrollableMask.height) {
                        scrollableContent16 = liDesc3.scrollableContent;
                        scrollableContent16.posChanged = true;
                        scrollableContent16.y = liDesc3.scrollableMask.height - liDesc3.scrollableContentHeight;
                    }
                }
                riDesc3 = this.riDesc;
                if (riDesc3.scrollableMask == null) {
                    var1007 = false;
                } else {
                    var1007 = riDesc3.scrollableContentHeight > riDesc3.scrollableMask.height;
                }
                if (var1007) {
                    scrollableContent17 = riDesc3.scrollableContent;
                    var1019 = scrollableContent17.y + Std.int(riDesc3.get_pixelScale() * 5.0);
                    scrollableContent17.posChanged = true;
                    scrollableContent17.y = var1019;
                    scrollableContentY6 = riDesc3.scrollableContent.y;
                    if (scrollableContentY6 > 0.0) {
                        scrollableContent18 = riDesc3.scrollableContent;
                        scrollableContent18.posChanged = true;
                        scrollableContent18.y = 0.0;
                    }
                    var1030 = riDesc3.scrollableContent.y + riDesc3.scrollableContentHeight;
                    if (var1030 < riDesc3.scrollableMask.height) {
                        scrollableContent19 = riDesc3.scrollableContent;
                        scrollableContent19.posChanged = true;
                        scrollableContent19.y = riDesc3.scrollableMask.height - riDesc3.scrollableContentHeight;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            if (!controller11.manualLock && !controller11.parent.isLocked) {
                if (controller11.parent.exclusiveId != null) {
                    if (controller11.parent.exclusiveId == controller11.id && !(Sys.time() < controller11.parent.suspendTimer)) {
                        var1053 = controller11.parent;
                        if (!var1053.padIsPressed(var1053.get_bindings().padA[11]) && !var1053.padIsPressed(var1053.get_bindings().padB[11]) && !var1053.padIsPressed(var1053.get_bindings().padC[11])) {
                            var1081 = var1053.get_bindings().primary[11];
                            if (var1053.mode & tool.Controller.ENABLE_KEY != 0 && var1081 >= 0) {
                                var1091 = hxd.Key.isPressed(var1081);
                            } else {
                                var1091 = false;
                            }
                            if (!var1091) {
                                var1095 = var1053.get_bindings().secondary[11];
                                if (var1053.mode & tool.Controller.ENABLE_KEY != 0 && var1095 >= 0) {
                                    var1105 = hxd.Key.isPressed(var1095);
                                } else {
                                    var1105 = false;
                                }
                            } else {
                                var1105 = true;
                            }
                            if (!var1105) {
                                var1109 = var1053.get_bindings().third[11];
                                if (var1053.mode & tool.Controller.ENABLE_KEY != 0 && var1109 >= 0) {
                                    var59 = hxd.Key.isPressed(var1109);
                                } else {
                                    var59 = false;
                                }
                                var1119 = var59;
                            } else {
                                var1119 = true;
                            }
                        } else {
                            var1119 = true;
                        }
                        if (!var1119) {
                            var59 = var1053.padIsPressed(var1053.defaultInputsForDir(11)[0]);
                            if (!var59) {
                                var59 = var1053.padIsPressed(var1053.defaultInputsForDir(11)[1]);
                            } else {
                                var59 = true;
                            }
                        } else {
                            var59 = true;
                        }
                        var1135 = var59;
                    } else {
                        var1135 = false;
                    }
                } else {
                    if (!(Sys.time() < controller11.parent.suspendTimer)) {
                        var1053 = controller11.parent;
                        if (!var1053.padIsPressed(var1053.get_bindings().padA[11]) && !var1053.padIsPressed(var1053.get_bindings().padB[11]) && !var1053.padIsPressed(var1053.get_bindings().padC[11])) {
                            var1081 = var1053.get_bindings().primary[11];
                            if (var1053.mode & tool.Controller.ENABLE_KEY != 0 && var1081 >= 0) {
                                var1091 = hxd.Key.isPressed(var1081);
                            } else {
                                var1091 = false;
                            }
                            if (!var1091) {
                                var1095 = var1053.get_bindings().secondary[11];
                                if (var1053.mode & tool.Controller.ENABLE_KEY != 0 && var1095 >= 0) {
                                    var1105 = hxd.Key.isPressed(var1095);
                                } else {
                                    var1105 = false;
                                }
                            } else {
                                var1105 = true;
                            }
                            if (!var1105) {
                                var1109 = var1053.get_bindings().third[11];
                                if (var1053.mode & tool.Controller.ENABLE_KEY != 0 && var1109 >= 0) {
                                    var59 = hxd.Key.isPressed(var1109);
                                } else {
                                    var59 = false;
                                }
                                var1119 = var59;
                            } else {
                                var1119 = true;
                            }
                        } else {
                            var1119 = true;
                        }
                        if (!var1119) {
                            var59 = var1053.padIsPressed(var1053.defaultInputsForDir(11)[0]);
                            if (!var59) {
                                var59 = var1053.padIsPressed(var1053.defaultInputsForDir(11)[1]);
                            } else {
                                var59 = true;
                            }
                        } else {
                            var59 = true;
                        }
                        var1135 = var59;
                    } else {
                        var1135 = false;
                    }
                }
            } else {
                var1135 = false;
            }
            if (!var1135) {
                controller4 = this.controller;
                if (!controller4.manualLock && !controller4.parent.isLocked) {
                    if (controller4.parent.exclusiveId != null) {
                        if (controller4.parent.exclusiveId == controller4.id && !(Sys.time() < controller4.parent.suspendTimer)) {
                            var1148 = controller4.parent;
                            if (!var1148.padIsPressed(var1148.get_bindings().padA[13]) && !var1148.padIsPressed(var1148.get_bindings().padB[13]) && !var1148.padIsPressed(var1148.get_bindings().padC[13])) {
                                var1176 = var1148.get_bindings().primary[13];
                                if (var1148.mode & tool.Controller.ENABLE_KEY != 0 && var1176 >= 0) {
                                    var1186 = hxd.Key.isPressed(var1176);
                                } else {
                                    var1186 = false;
                                }
                                if (!var1186) {
                                    var1190 = var1148.get_bindings().secondary[13];
                                    if (var1148.mode & tool.Controller.ENABLE_KEY != 0 && var1190 >= 0) {
                                        var59 = hxd.Key.isPressed(var1190);
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var1203 = var1148.get_bindings().third[13];
                                    if (var1148.mode & tool.Controller.ENABLE_KEY != 0 && var1203 >= 0) {
                                        var1213 = hxd.Key.isPressed(var1203);
                                    } else {
                                        var1213 = false;
                                    }
                                    var59 = var1213;
                                } else {
                                    var59 = true;
                                }
                            } else {
                                var59 = true;
                            }
                            var1233 = var59 || var1148.padIsPressed(var1148.defaultInputsForDir(13)[0]) || var1148.padIsPressed(var1148.defaultInputsForDir(13)[1]);
                        } else {
                            var1233 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller4.parent.suspendTimer)) {
                            var1148 = controller4.parent;
                            if (!var1148.padIsPressed(var1148.get_bindings().padA[13]) && !var1148.padIsPressed(var1148.get_bindings().padB[13]) && !var1148.padIsPressed(var1148.get_bindings().padC[13])) {
                                var1176 = var1148.get_bindings().primary[13];
                                if (var1148.mode & tool.Controller.ENABLE_KEY != 0 && var1176 >= 0) {
                                    var1186 = hxd.Key.isPressed(var1176);
                                } else {
                                    var1186 = false;
                                }
                                if (!var1186) {
                                    var1190 = var1148.get_bindings().secondary[13];
                                    if (var1148.mode & tool.Controller.ENABLE_KEY != 0 && var1190 >= 0) {
                                        var59 = hxd.Key.isPressed(var1190);
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var1203 = var1148.get_bindings().third[13];
                                    if (var1148.mode & tool.Controller.ENABLE_KEY != 0 && var1203 >= 0) {
                                        var1213 = hxd.Key.isPressed(var1203);
                                    } else {
                                        var1213 = false;
                                    }
                                    var59 = var1213;
                                } else {
                                    var59 = true;
                                }
                            } else {
                                var59 = true;
                            }
                            var1233 = var59 || var1148.padIsPressed(var1148.defaultInputsForDir(13)[0]) || var1148.padIsPressed(var1148.defaultInputsForDir(13)[1]);
                        } else {
                            var1233 = false;
                        }
                    }
                } else {
                    var1233 = false;
                }
            } else {
                var1233 = true;
            }
            if (var1233) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                if (this.curDesc == null) {
                    controller12 = this.controller;
                    var59 = controller12.manualLock;
                    if (!var59 && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                        parent2 = controller12.parent;
                        var59 = parent2.padIsPressed(parent2.get_bindings().padA[11]);
                        if (!var59) {
                            var59 = parent2.padIsPressed(parent2.get_bindings().padB[11]);
                            if (!var59) {
                                var59 = parent2.padIsPressed(parent2.get_bindings().padC[11]);
                                if (!var59) {
                                    var1274 = parent2.get_bindings().primary[11];
                                    if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1274 >= 0) {
                                        var59 = hxd.Key.isPressed(var1274);
                                    } else {
                                        var59 = false;
                                    }
                                    if (!var59) {
                                        var1287 = parent2.get_bindings().secondary[11];
                                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1287 >= 0) {
                                            var1297 = hxd.Key.isPressed(var1287);
                                        } else {
                                            var1297 = false;
                                        }
                                    } else {
                                        var1297 = true;
                                    }
                                    if (!var1297) {
                                        var1301 = parent2.get_bindings().third[11];
                                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1301 >= 0) {
                                            var70 = hxd.Key.isPressed(var1301);
                                        } else {
                                            var70 = false;
                                        }
                                        var1311 = var70;
                                    } else {
                                        var1311 = true;
                                    }
                                } else {
                                    var1311 = true;
                                }
                            } else {
                                var1311 = true;
                            }
                        } else {
                            var1311 = true;
                        }
                        var59 = var1311 || parent2.padIsPressed(parent2.defaultInputsForDir(11)[0]) || parent2.padIsPressed(parent2.defaultInputsForDir(11)[1]);
                    } else {
                        var59 = false;
                    }
                    if (var59) {
                        var1331 = this.liDesc;
                    } else {
                        var1331 = this.riDesc;
                    }
                    this.select(var1331, false);
                } else {
                    if (this.curDesc == this.liDesc) {
                        controller13 = this.controller;
                        var59 = controller13.manualLock;
                        if (!var59 && !controller13.parent.isLocked && (controller13.parent.exclusiveId == null || controller13.parent.exclusiveId == controller13.id) && !(Sys.time() < controller13.parent.suspendTimer)) {
                            parent3 = controller13.parent;
                            var59 = parent3.padIsPressed(parent3.get_bindings().padA[13]);
                            if (!var59) {
                                var59 = parent3.padIsPressed(parent3.get_bindings().padB[13]);
                                if (!var59) {
                                    var59 = parent3.padIsPressed(parent3.get_bindings().padC[13]);
                                    if (!var59) {
                                        var1370 = parent3.get_bindings().primary[13];
                                        if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1370 >= 0) {
                                            var59 = hxd.Key.isPressed(var1370);
                                        } else {
                                            var59 = false;
                                        }
                                        if (!var59) {
                                            var1383 = parent3.get_bindings().secondary[13];
                                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1383 >= 0) {
                                                var1393 = hxd.Key.isPressed(var1383);
                                            } else {
                                                var1393 = false;
                                            }
                                        } else {
                                            var1393 = true;
                                        }
                                        if (!var1393) {
                                            var1397 = parent3.get_bindings().third[13];
                                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1397 >= 0) {
                                                var1407 = hxd.Key.isPressed(var1397);
                                            } else {
                                                var1407 = false;
                                            }
                                            var1408 = var1407;
                                        } else {
                                            var1408 = true;
                                        }
                                    } else {
                                        var1408 = true;
                                    }
                                } else {
                                    var1408 = true;
                                }
                            } else {
                                var1408 = true;
                            }
                            var59 = var1408 || parent3.padIsPressed(parent3.defaultInputsForDir(13)[0]) || parent3.padIsPressed(parent3.defaultInputsForDir(13)[1]);
                        } else {
                            var59 = false;
                        }
                    } else {
                        var59 = false;
                    }
                    if (var59) {
                        this.select(this.riDesc, false);
                    } else {
                        if (this.curDesc == this.riDesc) {
                            controller14 = this.controller;
                            if (!controller14.manualLock && !controller14.parent.isLocked && (controller14.parent.exclusiveId == null || controller14.parent.exclusiveId == controller14.id) && !(Sys.time() < controller14.parent.suspendTimer)) {
                                parent4 = controller14.parent;
                                if (!parent4.padIsPressed(parent4.get_bindings().padA[11]) && !parent4.padIsPressed(parent4.get_bindings().padB[11]) && !parent4.padIsPressed(parent4.get_bindings().padC[11])) {
                                    var1474 = parent4.get_bindings().primary[11];
                                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1474 >= 0) {
                                        var1484 = hxd.Key.isPressed(var1474);
                                    } else {
                                        var1484 = false;
                                    }
                                    if (!var1484) {
                                        var1488 = parent4.get_bindings().secondary[11];
                                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1488 >= 0) {
                                            var1498 = hxd.Key.isPressed(var1488);
                                        } else {
                                            var1498 = false;
                                        }
                                    } else {
                                        var1498 = true;
                                    }
                                    if (!var1498) {
                                        var1502 = parent4.get_bindings().third[11];
                                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1502 >= 0) {
                                            var71 = hxd.Key.isPressed(var1502);
                                        } else {
                                            var71 = false;
                                        }
                                        var1512 = var71;
                                    } else {
                                        var1512 = true;
                                    }
                                } else {
                                    var1512 = true;
                                }
                                var1532 = var1512 || parent4.padIsPressed(parent4.defaultInputsForDir(11)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(11)[1]);
                            } else {
                                var1532 = false;
                            }
                        } else {
                            var1532 = false;
                        }
                        if (var1532) {
                            this.select(this.liDesc, false);
                        }
                    }
                }
            } else {
                controller15 = this.controller;
                var59 = controller15.manualLock;
                if (!var59 && !controller15.parent.isLocked) {
                    if (controller15.parent.exclusiveId != null) {
                        if (controller15.parent.exclusiveId == controller15.id && !(Sys.time() < controller15.parent.suspendTimer)) {
                            var1547 = controller15.parent;
                            var59 = var1547.padIsPressed(var1547.get_bindings().padA[14]);
                            if (!var59) {
                                var59 = var1547.padIsPressed(var1547.get_bindings().padB[14]);
                                if (!var59) {
                                    var59 = var1547.padIsPressed(var1547.get_bindings().padC[14]);
                                    if (!var59) {
                                        var1572 = var1547.get_bindings().primary[14];
                                        if (var1547.mode & tool.Controller.ENABLE_KEY != 0 && var1572 >= 0) {
                                            var59 = hxd.Key.isPressed(var1572);
                                        } else {
                                            var59 = false;
                                        }
                                        if (!var59) {
                                            var1585 = var1547.get_bindings().secondary[14];
                                            if (var1547.mode & tool.Controller.ENABLE_KEY != 0 && var1585 >= 0) {
                                                var1595 = hxd.Key.isPressed(var1585);
                                            } else {
                                                var1595 = false;
                                            }
                                        } else {
                                            var1595 = true;
                                        }
                                        if (!var1595) {
                                            var1599 = var1547.get_bindings().third[14];
                                            if (var1547.mode & tool.Controller.ENABLE_KEY != 0 && var1599 >= 0) {
                                                var1609 = hxd.Key.isPressed(var1599);
                                            } else {
                                                var1609 = false;
                                            }
                                            var1610 = var1609;
                                        } else {
                                            var1610 = true;
                                        }
                                    } else {
                                        var1610 = true;
                                    }
                                } else {
                                    var1610 = true;
                                }
                            } else {
                                var1610 = true;
                            }
                        } else {
                            var1610 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller15.parent.suspendTimer)) {
                            var1547 = controller15.parent;
                            var59 = var1547.padIsPressed(var1547.get_bindings().padA[14]);
                            if (!var59) {
                                var59 = var1547.padIsPressed(var1547.get_bindings().padB[14]);
                                if (!var59) {
                                    var59 = var1547.padIsPressed(var1547.get_bindings().padC[14]);
                                    if (!var59) {
                                        var1572 = var1547.get_bindings().primary[14];
                                        if (var1547.mode & tool.Controller.ENABLE_KEY != 0 && var1572 >= 0) {
                                            var59 = hxd.Key.isPressed(var1572);
                                        } else {
                                            var59 = false;
                                        }
                                        if (!var59) {
                                            var1585 = var1547.get_bindings().secondary[14];
                                            if (var1547.mode & tool.Controller.ENABLE_KEY != 0 && var1585 >= 0) {
                                                var1595 = hxd.Key.isPressed(var1585);
                                            } else {
                                                var1595 = false;
                                            }
                                        } else {
                                            var1595 = true;
                                        }
                                        if (!var1595) {
                                            var1599 = var1547.get_bindings().third[14];
                                            if (var1547.mode & tool.Controller.ENABLE_KEY != 0 && var1599 >= 0) {
                                                var1609 = hxd.Key.isPressed(var1599);
                                            } else {
                                                var1609 = false;
                                            }
                                            var1610 = var1609;
                                        } else {
                                            var1610 = true;
                                        }
                                    } else {
                                        var1610 = true;
                                    }
                                } else {
                                    var1610 = true;
                                }
                            } else {
                                var1610 = true;
                            }
                        } else {
                            var1610 = false;
                        }
                    }
                } else {
                    var1610 = false;
                }
                if (var1610) {
                    if (this.curDesc != null) {
                        this.onValidate();
                    } else {
                        this.noValidationFeedback();
                    }
                } else {
                    controller5 = this.controller;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam2099):
                                var10 = enumParam2099;
                            case Active(enumParam2100):
                                var10 = enumParam2100;
                            case Talisman(enumParam2101):
                                var10 = enumParam2101;
                            case BagItem(enumParam2102):
                                var10 = enumParam2102;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam2103):
                                var10 = enumParam2103;
                            case PreciousLoot(enumParam2104):
                                var10 = enumParam2104;
                            case Meta(enumParam2105):
                                var10 = enumParam2105;
                            case Perk(enumParam2106):
                                var10 = enumParam2106;
                            case Skin(enumParam2107):
                                var10 = enumParam2107;
                            case Head(enumParam2108):
                                var10 = enumParam2108;
                            case Aspect(enumParam2109):
                                var10 = enumParam2109;
                            case BossRushStatueUnlock(enumParam2110):
                                var10 = enumParam2110;
                        }
                        item3._itemData = dataItem.byId.get(var10);
                    }
                    var1628 = item3._itemData;
                    var1635 = (var1628.group != 4 && var1628.group != 5 && var1628.group != 6 ? 21 : 20);
                    var59 = controller5.manualLock;
                    if (!var59 && !controller5.parent.isLocked) {
                        if (controller5.parent.exclusiveId != null) {
                            if (controller5.parent.exclusiveId == controller5.id && !(Sys.time() < controller5.parent.suspendTimer)) {
                                var1644 = controller5.parent;
                                var59 = var1644.padIsPressed(var1644.get_bindings().padA[var1635]);
                                if (!var59) {
                                    var59 = var1644.padIsPressed(var1644.get_bindings().padB[var1635]);
                                    if (!var59) {
                                        var59 = var1644.padIsPressed(var1644.get_bindings().padC[var1635]);
                                        if (!var59) {
                                            var1669 = var1644.get_bindings().primary[var1635];
                                            if (var1644.mode & tool.Controller.ENABLE_KEY != 0 && var1669 >= 0) {
                                                var59 = hxd.Key.isPressed(var1669);
                                            } else {
                                                var59 = false;
                                            }
                                            if (!var59) {
                                                var1682 = var1644.get_bindings().secondary[var1635];
                                                if (var1644.mode & tool.Controller.ENABLE_KEY != 0 && var1682 >= 0) {
                                                    var1692 = hxd.Key.isPressed(var1682);
                                                } else {
                                                    var1692 = false;
                                                }
                                            } else {
                                                var1692 = true;
                                            }
                                            if (!var1692) {
                                                var1696 = var1644.get_bindings().third[var1635];
                                                if (var1644.mode & tool.Controller.ENABLE_KEY != 0 && var1696 >= 0) {
                                                    var1706 = hxd.Key.isPressed(var1696);
                                                } else {
                                                    var1706 = false;
                                                }
                                                var1707 = var1706;
                                            } else {
                                                var1707 = true;
                                            }
                                        } else {
                                            var1707 = true;
                                        }
                                    } else {
                                        var1707 = true;
                                    }
                                } else {
                                    var1707 = true;
                                }
                            } else {
                                var1707 = false;
                            }
                        } else {
                            if (!(Sys.time() < controller5.parent.suspendTimer)) {
                                var1644 = controller5.parent;
                                var59 = var1644.padIsPressed(var1644.get_bindings().padA[var1635]);
                                if (!var59) {
                                    var59 = var1644.padIsPressed(var1644.get_bindings().padB[var1635]);
                                    if (!var59) {
                                        var59 = var1644.padIsPressed(var1644.get_bindings().padC[var1635]);
                                        if (!var59) {
                                            var1669 = var1644.get_bindings().primary[var1635];
                                            if (var1644.mode & tool.Controller.ENABLE_KEY != 0 && var1669 >= 0) {
                                                var59 = hxd.Key.isPressed(var1669);
                                            } else {
                                                var59 = false;
                                            }
                                            if (!var59) {
                                                var1682 = var1644.get_bindings().secondary[var1635];
                                                if (var1644.mode & tool.Controller.ENABLE_KEY != 0 && var1682 >= 0) {
                                                    var1692 = hxd.Key.isPressed(var1682);
                                                } else {
                                                    var1692 = false;
                                                }
                                            } else {
                                                var1692 = true;
                                            }
                                            if (!var1692) {
                                                var1696 = var1644.get_bindings().third[var1635];
                                                if (var1644.mode & tool.Controller.ENABLE_KEY != 0 && var1696 >= 0) {
                                                    var1706 = hxd.Key.isPressed(var1696);
                                                } else {
                                                    var1706 = false;
                                                }
                                                var1707 = var1706;
                                            } else {
                                                var1707 = true;
                                            }
                                        } else {
                                            var1707 = true;
                                        }
                                    } else {
                                        var1707 = true;
                                    }
                                } else {
                                    var1707 = true;
                                }
                            } else {
                                var1707 = false;
                            }
                        }
                    } else {
                        var1707 = false;
                    }
                    if (var1707) {
                        this.onSwap();
                    } else {
                        item4 = this.item;
                        if (item4._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = item4.kind;
                            switch (kind3) {
                                case Weapon(enumParam2111):
                                    var10 = enumParam2111;
                                case Active(enumParam2112):
                                    var10 = enumParam2112;
                                case Talisman(enumParam2113):
                                    var10 = enumParam2113;
                                case BagItem(enumParam2114):
                                    var10 = enumParam2114;
                                case __D_Passive:
                                    var10 = null;
                                case Consumable(enumParam2115):
                                    var10 = enumParam2115;
                                case PreciousLoot(enumParam2116):
                                    var10 = enumParam2116;
                                case Meta(enumParam2117):
                                    var10 = enumParam2117;
                                case Perk(enumParam2118):
                                    var10 = enumParam2118;
                                case Skin(enumParam2119):
                                    var10 = enumParam2119;
                                case Head(enumParam2120):
                                    var10 = enumParam2120;
                                case Aspect(enumParam2121):
                                    var10 = enumParam2121;
                                case BossRushStatueUnlock(enumParam2122):
                                    var10 = enumParam2122;
                            }
                            item4._itemData = dataItem2.byId.get(var10);
                        }
                        var1729 = item4._itemData;
                        if (var1729.group != 4 && var1729.group != 5 && var1729.group != 6) {
                            var1808 = false;
                        } else {
                            controller6 = this.controller;
                            var59 = controller6.manualLock;
                            if (!var59 && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                                parent5 = controller6.parent;
                                var59 = parent5.padIsPressed(parent5.get_bindings().padA[21]);
                                if (!var59) {
                                    var59 = parent5.padIsPressed(parent5.get_bindings().padB[21]);
                                    if (!var59) {
                                        var59 = parent5.padIsPressed(parent5.get_bindings().padC[21]);
                                        if (!var59) {
                                            var1771 = parent5.get_bindings().primary[21];
                                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1771 >= 0) {
                                                var59 = hxd.Key.isPressed(var1771);
                                            } else {
                                                var59 = false;
                                            }
                                            if (!var59) {
                                                var1784 = parent5.get_bindings().secondary[21];
                                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1784 >= 0) {
                                                    var1794 = hxd.Key.isPressed(var1784);
                                                } else {
                                                    var1794 = false;
                                                }
                                            } else {
                                                var1794 = true;
                                            }
                                            if (!var1794) {
                                                var1798 = parent5.get_bindings().third[21];
                                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1798 >= 0) {
                                                    var84 = hxd.Key.isPressed(var1798);
                                                } else {
                                                    var84 = false;
                                                }
                                                var1808 = var84;
                                            } else {
                                                var1808 = true;
                                            }
                                        } else {
                                            var1808 = true;
                                        }
                                    } else {
                                        var1808 = true;
                                    }
                                } else {
                                    var1808 = true;
                                }
                            } else {
                                var1808 = false;
                            }
                        }
                        if (var1808) {
                            if (pr.Game.ME.hero.inventory.canPutInBackpack(this.item)) {
                                this.showUIonDispose = false;
                                SynergyUIHandler.resetIncludedAndExcluded();
                                this.closing = true;
                                cd2 = this.cd;
                                var1818 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                                var91 = cd2._getCdObject(33554432);
                                if (var91 == null || !(var1818 < var91.frames) || !false) {
                                    if (var1818 <= 0.0) {
                                        if (var91 != null) {
                                            cd2.cdList.remove(var91);
                                            var91.frames = 0.0;
                                            var91.cb = null;
                                            cd2.fastCheck.remove(var91.k);
                                        }
                                    } else {
                                        cd2.fastCheck.set(33554432, true);
                                        if (var91 != null) {
                                            var91.frames = var1818;
                                        } else {
                                            cd2.cdList.push(new CdInst(33554432, var1818));
                                        }
                                    }
                                    var zzCb5: (Void -> Dynamic) = null;
                                    if (zzCb5 != null) {
                                        if (var1818 <= 0.0) {
                                            (zzCb5 : () -> Dynamic)();
                                        } else {
                                            var1834 = cd2._getCdObject(33554432);
                                            if (var1834 == null) {
                                                throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                                            }
                                            var1834.cb = null;
                                        }
                                    }
                                }
                                tw2 = this.tw;
                                var98 = () -> this.fControlLabel.alpha;
                                if (var98 == null) {
                                    var99 = null;
                                } else {
                                    var99 = () -> cast(var98(), Float);
                                }
                                var100 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                                var101 = var100;
                                tw2.create_(var99, var101, null, 0.0, null, 100.0);
                                tw3 = this.tw;
                                var1853 = () -> this.fb.y;
                                if (var1853 == null) {
                                    var1854 = null;
                                } else {
                                    var1854 = () -> cast(var1853(), Float);
                                }
                                var1855 = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
                                var1856 = var1855;
                                fbY = this.fb.y;
                                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                                    var1862 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                                } else {
                                    var1862 = hxd.Window.getInstance().get_height();
                                }
                                tw3.create_(var1854, var1856, null, fbY - var1862, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
                                if (pr.Game.ME != null) {
                                    pr.Game.ME.resume();
                                }
                                if (this.controller != null) {
                                    this.controller.dispose();
                                }
                                this.controller = null;
                                this.endCb(false);
                                tool.log.LogUtils.logInformation('Call ReplaceSingleItem, from:{${Std.string(this.source)}}, i:{${Std.string(this.item)}}, old:{${Std.string(pr.Game.ME.hero.inventory.getBackpackWeapon())}}', cast { fileName: "src/ui/ReplaceItem.hx", lineNumber: 433, className: "ui.ReplaceItem", methodName: "update" });
                                new ReplaceSingleItem(this.source, this.item, pr.Game.ME.hero.inventory.getBackpackWeapon(), this.endCb, true);
                                return;
                            }
                        } else {
                            controller16 = this.controller;
                            if (!controller16.manualLock && !controller16.parent.isLocked && (controller16.parent.exclusiveId == null || controller16.parent.exclusiveId == controller16.id) && !(Sys.time() < controller16.parent.suspendTimer)) {
                                parent6 = controller16.parent;
                                if (!parent6.padIsPressed(parent6.get_bindings().padA[16]) && !parent6.padIsPressed(parent6.get_bindings().padB[16]) && !parent6.padIsPressed(parent6.get_bindings().padC[16])) {
                                    var1950 = parent6.get_bindings().primary[16];
                                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1950 >= 0) {
                                        var1960 = hxd.Key.isPressed(var1950);
                                    } else {
                                        var1960 = false;
                                    }
                                    if (!var1960) {
                                        var1964 = parent6.get_bindings().secondary[16];
                                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1964 >= 0) {
                                            var114 = hxd.Key.isPressed(var1964);
                                        } else {
                                            var114 = false;
                                        }
                                    } else {
                                        var114 = true;
                                    }
                                    if (!var114) {
                                        var1977 = parent6.get_bindings().third[16];
                                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1977 >= 0) {
                                            var115 = hxd.Key.isPressed(var1977);
                                        } else {
                                            var115 = false;
                                        }
                                        var1987 = var115;
                                    } else {
                                        var1987 = true;
                                    }
                                } else {
                                    var1987 = true;
                                }
                            } else {
                                var1987 = false;
                            }
                            if (var1987) {
                                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                                SynergyUIHandler.resetIncludedAndExcluded();
                                this.closing = true;
                                cd3 = this.cd;
                                var2011 = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
                                var2014 = cd3._getCdObject(33554432);
                                if (var2014 == null || !(var2011 < var2014.frames) || !false) {
                                    if (var2011 <= 0.0) {
                                        if (var2014 != null) {
                                            cd3.cdList.remove(var2014);
                                            var2014.frames = 0.0;
                                            var2014.cb = null;
                                            cd3.fastCheck.remove(var2014.k);
                                        }
                                    } else {
                                        cd3.fastCheck.set(33554432, true);
                                        if (var2014 != null) {
                                            var2014.frames = var2011;
                                        } else {
                                            cd3.cdList.push(new CdInst(33554432, var2011));
                                        }
                                    }
                                    var zzCb6: (Void -> Dynamic) = null;
                                    if (zzCb6 != null) {
                                        if (var2011 <= 0.0) {
                                            (zzCb6 : () -> Dynamic)();
                                        } else {
                                            var2035 = cd3._getCdObject(33554432);
                                            if (var2035 == null) {
                                                throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                                            }
                                            var2035.cb = null;
                                        }
                                    }
                                }
                                tw4 = this.tw;
                                var2052 = () -> this.fControlLabel.alpha;
                                if (var2052 == null) {
                                    var2053 = null;
                                } else {
                                    var2053 = () -> cast(var2052(), Float);
                                }
                                var2054 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                                var2055 = var2054;
                                tw4.create_(var2053, var2055, null, 0.0, null, 100.0);
                                tw5 = this.tw;
                                var2064 = () -> this.fb.y;
                                if (var2064 == null) {
                                    var2065 = null;
                                } else {
                                    var2065 = () -> cast(var2064(), Float);
                                }
                                var2066 = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
                                var2067 = var2066;
                                fbY2 = this.fb.y;
                                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                                    var2075 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                                } else {
                                    var2075 = hxd.Window.getInstance().get_height();
                                }
                                tw5.create_(var2065, var2067, null, fbY2 - var2075, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
                                if (pr.Game.ME != null) {
                                    pr.Game.ME.resume();
                                }
                                if (this.controller != null) {
                                    this.controller.dispose();
                                }
                                this.controller = null;
                                this.endCb(false);
                            }
                        }
                    }
                }
            }
        }
        if (!this.cd.fastCheck.exists(197132288)) {
            this.showArrow();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var27: Float = this.ftime * 0.1;
        var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
        }
        var var31: Float = 0.2 * Math.cos(var27 * cast(v02, Float));
        this.selection.alpha = 0.8 + var31;
        var arrowLeft2: HSprite = this.arrowLeft;
        var var45: Float = this.niDesc.x - Std.int(this.get_pixelScale() * 50.0) + Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowLeft2.posChanged = true;
        arrowLeft2.x = var45;
        arrowLeft2.posChanged = true;
        arrowLeft2.y = this.niDesc.y + (this.niDesc.hei >> 1);
        var arrowRight2: HSprite = this.arrowRight;
        var var79: Float = this.niDesc.x + this.niDesc.wid + Std.int(this.get_pixelScale() * 50.0) - Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowRight2.posChanged = true;
        arrowRight2.x = var79;
        arrowRight2.posChanged = true;
        arrowRight2.y = this.niDesc.y + (this.niDesc.hei >> 1);
    }

    public static function __anon_37399(arg0: __ClosureCtx_24240, circleLeft: Pkg_libs_Process): Void {
        var var2: HSprite = (switch (arg0) { case __ClosureCtx_24240.Ctx(_, __param, _): __param; });
        var2.alpha -= 0.075 * (switch (arg0) { case __ClosureCtx_24240.Ctx(__param, _, _): __param; }).tmod;
        var var11: HSprite = (switch (arg0) { case __ClosureCtx_24240.Ctx(_, _, __param): __param; });
        var11.alpha -= 0.075 * (switch (arg0) { case __ClosureCtx_24240.Ctx(__param, _, _): __param; }).tmod;
        var var18: HSprite = (switch (arg0) { case __ClosureCtx_24240.Ctx(_, __param, _): __param; });
        var var24: Float = var18.scaleX + 0.1 * (switch (arg0) { case __ClosureCtx_24240.Ctx(__param, _, _): __param; }).tmod;
        var18.posChanged = true;
        var18.scaleX = var24;
        var var25: HSprite = (switch (arg0) { case __ClosureCtx_24240.Ctx(_, __param, _): __param; });
        var var31: Float = var25.scaleY + 0.1 * (switch (arg0) { case __ClosureCtx_24240.Ctx(__param, _, _): __param; }).tmod;
        var25.posChanged = true;
        var25.scaleY = var31;
        var var33: HSprite = (switch (arg0) { case __ClosureCtx_24240.Ctx(_, _, __param): __param; });
        var var39: Float = var33.scaleX + 0.1 * (switch (arg0) { case __ClosureCtx_24240.Ctx(__param, _, _): __param; }).tmod;
        var33.posChanged = true;
        var33.scaleX = var39;
        var var41: HSprite = (switch (arg0) { case __ClosureCtx_24240.Ctx(_, _, __param): __param; });
        var var47: Float = var41.scaleY + 0.1 * (switch (arg0) { case __ClosureCtx_24240.Ctx(__param, _, _): __param; }).tmod;
        var41.posChanged = true;
        var41.scaleY = var47;
        var alpha2: Float = (switch (arg0) { case __ClosureCtx_24240.Ctx(_, __param, _): __param; }).alpha;
        if (!(0.0 >= alpha2)) {
            var alpha3: Float = (switch (arg0) { case __ClosureCtx_24240.Ctx(_, _, __param): __param; }).alpha;
            if (alpha3 <= 0.0) {
                circleLeft.destroyed = true;
            }
        } else {
            circleLeft.destroyed = true;
        }
    }

    public static function __anon_37400(cp: __ClosureCtx_24242, circleLeft: Pkg_libs_Process): Void {
        if ((switch (cp) { case __ClosureCtx_24242.Ctx(__param, _): __param; }) != null && (switch (cp) { case __ClosureCtx_24242.Ctx(__param, _): __param; }).parent != null) {
            (switch (cp) { case __ClosureCtx_24242.Ctx(__param, _): __param; }).parent.removeChild((switch (cp) { case __ClosureCtx_24242.Ctx(__param, _): __param; }));
        }
        if ((switch (cp) { case __ClosureCtx_24242.Ctx(_, __param): __param; }) != null && (switch (cp) { case __ClosureCtx_24242.Ctx(_, __param): __param; }).parent != null) {
            (switch (cp) { case __ClosureCtx_24242.Ctx(_, __param): __param; }).parent.removeChild((switch (cp) { case __ClosureCtx_24242.Ctx(_, __param): __param; }));
        }
    }
}
