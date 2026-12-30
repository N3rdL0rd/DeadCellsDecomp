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
        var var45: String;
        var var8: tool.InventItem;
        var var192: tool.InventItem;
        var var480: Int;
        
        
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
        var zzSmooth0: Null<Bool> = null;
        var wrapper2: h2d.Object<Dynamic> = this.wrapper;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (wrapper2 != null) {
            wrapper2.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.line = hSprite;
        var layoutKey: String = "co_alphaLine";
        var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
        if (v02 == null) {
            throw "Castle - GUI : there is no float value for " + layoutKey;
        }
        this.line.alpha = cast(v02, Float);
        if (item._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item.kind) {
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
        var var161: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
        if (var161.group == 4 || var161.group == 5 || var161.group == 6) {
            var8 = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        } else {
            var8 = pr.Game.ME.hero.inventory.getActiveOn(1);
        }
        this.iiLeft = var8;
        if (item._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item.kind) {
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
        var var187: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
        if (var187.group == 4 || var187.group == 5 || var187.group == 6) {
            var192 = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        } else {
            var192 = pr.Game.ME.hero.inventory.getActiveOn(0);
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
        var zzSmooth1: Null<Bool> = null;
        var wrapper3: h2d.Object<Dynamic> = this.wrapper;
        if (var60 == null) {
            var60 = 0.0;
        }
        if (var44 == null) {
            var44 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(Assets.ui, "redCross", 0);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite6);
        }
        var pivot3: SpritePivot = hSprite6.pivot;
        pivot3.centerFactorX = cast(var44, Float);
        pivot3.centerFactorY = cast(var60, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite6.smooth = zzSmooth1;
        }
        this.redCross = hSprite6;
        var var242: Null<Float> = 0.5;
        var var66: Null<Float> = 0.5;
        var zzSmooth2: Null<Bool> = null;
        var wrapper4: h2d.Object<Dynamic> = this.wrapper;
        if (var66 == null) {
            var66 = 0.0;
        }
        if (var242 == null) {
            var242 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "redCross", 0);
        if (wrapper4 != null) {
            wrapper4.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var242, Float);
        pivot4.centerFactorY = cast(var66, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.redCrossBis = hSprite2;
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.wrapper.addChild(this.selection);
        var var267: Null<Float> = 0.5;
        var var76: Null<Float> = 0.5;
        var zzSmooth3: Null<Bool> = null;
        var wrapper5: h2d.Object<Dynamic> = this.wrapper;
        if (var76 == null) {
            var76 = 0.0;
        }
        if (var267 == null) {
            var267 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowDown", 0);
        if (wrapper5 != null) {
            wrapper5.addChild(hSprite3);
        }
        var pivot5: SpritePivot = hSprite3.pivot;
        pivot5.centerFactorX = cast(var267, Float);
        pivot5.centerFactorY = cast(var76, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        if (zzSmooth3 != null) {
            hSprite3.smooth = zzSmooth3;
        }
        this.arrowDown = hSprite3;
        var var283: Null<Float> = 0.5;
        var var81: Null<Float> = 0.5;
        var zzSmooth4: Null<Bool> = null;
        var wrapper6: h2d.Object<Dynamic> = this.wrapper;
        if (var81 == null) {
            var81 = 0.0;
        }
        if (var283 == null) {
            var283 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (wrapper6 != null) {
            wrapper6.addChild(hSprite4);
        }
        var pivot6: SpritePivot = hSprite4.pivot;
        pivot6.centerFactorX = cast(var283, Float);
        pivot6.centerFactorY = cast(var81, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        if (zzSmooth4 != null) {
            hSprite4.smooth = zzSmooth4;
        }
        this.arrowLeft = hSprite4;
        var var299: Null<Float> = 0.5;
        var var86: Null<Float> = 0.5;
        var zzSmooth5: Null<Bool> = null;
        var wrapper7: h2d.Object<Dynamic> = this.wrapper;
        if (var86 == null) {
            var86 = 0.0;
        }
        if (var299 == null) {
            var299 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "arrowLight", 0);
        if (wrapper7 != null) {
            wrapper7.addChild(hSprite5);
        }
        var pivot7: SpritePivot = hSprite5.pivot;
        pivot7.centerFactorX = cast(var299, Float);
        pivot7.centerFactorY = cast(var86, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        if (zzSmooth5 != null) {
            hSprite5.smooth = zzSmooth5;
        }
        this.arrowRight = hSprite5;
        this.backpackIco = Assets.ui.getTile("btnBackpack");
        var backpackIco2: h2d.Tile = this.backpackIco;
        backpackIco2.dx = -Std.int(0.0 * backpackIco2.width);
        backpackIco2.dy = -Std.int(0.0 * backpackIco2.height);
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_select.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack");
        backpackTile.dx = -Std.int(0.0 * backpackTile.width);
        backpackTile.dy = -Std.int(0.0 * backpackTile.height);
        var var100: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = { acts: [10, 12, 26, 27], label: Lang.t.get("Défiler", null), cond: function(): Bool {
        var var8: Bool;
        var arg0LiDesc: NewItemDesc = this.liDesc;
        if (!((arg0LiDesc.scrollableMask == null ? false : arg0LiDesc.scrollableContentHeight > arg0LiDesc.scrollableMask.height))) {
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
        var var7: String;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item.kind) {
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
        var var29: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
        return (var29.group == 4 || var29.group == 5 || var29.group == 6) && pr.Game.ME.hero.inventory.canPutInBackpack(item);
    }, onAdd: (cLbl) -> cLbl.addCustomIconAt(1, this.backpackIco) };
        if (item._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (item.kind) {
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
        var var412: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item._itemData);
        
        super.createControlLabel(cast ([(cast var100 : { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }), var108, { acts: [(var412.group != 4 && var412.group != 5 && var412.group != 6 ? 21 : 20)], label: Lang.t.get("Inverser", null), cond: (null : (Void -> Bool)) }, { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curDesc != null }, { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) }] : Array<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; @:optional var onAdd: ((ControlLabel) -> Void); }>));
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
        
        
        

        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.fb.y; }, function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    }, null, this.fb.y + (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0);
        _tween.onEnd = function() {
        
        
        
        

        var _tween: Tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.fControlLabel.alpha; }, function(_setV: Dynamic): Void { this.fControlLabel.alpha = cast(_setV, Float); }, null, 1.0, 100.0);
    };
    }

    public function onValidate(): Void {
        this.cd._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        this.select(this.curDesc, true);
        this.item.posID = this.curDesc.ii.posID;
        var i: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(this.curDesc.ii);
        (new en.inter.ItemDrop(this.source._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, false, false)).init();
        this.endCb(true);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        SynergyUIHandler.resetIncludedAndExcluded();
        this.closing = true;
        this.cd._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        this.tw.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(cd2: Dynamic): Void { this.fControlLabel.alpha = cast(cd2, Float); }, null, 0.0, null, 100.0);
        this.tw.create_(function(): Dynamic { return this.fb.y; }, function(cd2: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(cd2, Float);
    }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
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
        var layoutKey: String;
        var var19: String;
        var var135: NewItemDesc;
        var cd2: Cooldown = this.cd;
        cd2._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
        var leftIsSelected: Bool = this.curDesc == this.liDesc;
        var xLeft: Float = this.liDesc.x;
        var xRight: Float = this.riDesc.x;
        var t: NewItemDesc = this.liDesc;
        this.liDesc = this.riDesc;
        this.riDesc = t;
        var _tween: Tween = this.tw.create_(function(): Dynamic { return this.liDesc.x; }, function(_setV: Dynamic) {
        var arg0LiDesc: NewItemDesc = this.liDesc;
        arg0LiDesc.posChanged = true;
        arg0LiDesc.x = cast(_setV, Float);
    }, null, xLeft, null, 200.0);
        _tween = this.tw.create_(function(): Dynamic { return this.riDesc.x; }, function(_setV: Dynamic) {
        var arg0RiDesc: NewItemDesc = this.riDesc;
        arg0RiDesc.posChanged = true;
        arg0RiDesc.x = cast(_setV, Float);
    }, null, xRight, null, 200.0);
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
        var var122: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast item3._itemData);
        heroInventory.swapItems(var122.group == 4 || var122.group == 5 || var122.group == 6);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_switch_weapon.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
        if (this.curDesc != null) {
            if (leftIsSelected) {
                var135 = this.liDesc;
            } else {
                var135 = this.riDesc;
            }
            this.curDesc = var135;
            var tw4: Tweenie = this.tw;
            var var138: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            layoutKey = "ts_speedCursor";
            var v02: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            _tween = Tweenie.inlineL357(tw4, function(): Dynamic { return this.liDesc.alpha; }, function(_setV: Dynamic): Void { this.liDesc.alpha = cast(_setV, Float); }, null, var138, cast(v02, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var var158: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            layoutKey = "ts_speedCursor";
            var v03: Null<Float> = (cast Data.gui.byId.get(layoutKey) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + layoutKey;
            }
            _tween = Tweenie.inlineL357(tw5, function(): Dynamic { return this.riDesc.alpha; }, function(_setV: Dynamic): Void { this.riDesc.alpha = cast(_setV, Float); }, null, var158, cast(v03, Float) * 1000.0);
        }
    }

    public function select(newDesc: NewItemDesc, instant: Bool): Void {
                var var46: String;
        var var253: (Void -> Float);
        var offDesc: NewItemDesc;
        var prevDesc: NewItemDesc = this.curDesc;
        this.curDesc = newDesc;
        if (this.curDesc != null) {
            SynergyUIHandler.setExcludedItems([this.curDesc.ii]);
            this.resizeDescs();
        }
        if (this.curDesc != null && prevDesc != this.curDesc) {
            Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        if (this.curDesc == null) {
            var nextSelX: Float = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).x;
            var nextSelY: Float = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).y;
            var selection3: h2d.TileGroup.ScaleGrid = this.selection;
            var selX: Float = (nextSelX - Std.int(this.get_pixelScale() * 4.0));
            var selY: Float = (nextSelY - Std.int(this.get_pixelScale() * 4.0));
            selection3.posChanged = true;
            selection3.x = selX;
            selection3.posChanged = true;
            selection3.y = selY;
            this.selection.set_width(Std.int((this.niDesc.wid + (Std.int(this.get_pixelScale() * 7.0))) / this.get_pixelScale()));
            this.selection.set_height(Std.int((this.niDesc.hei + (Std.int(this.get_pixelScale() * 7.0))) / this.get_pixelScale()));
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
        var nextSelX: Float = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).x;
        var nextSelY: Float = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).y;
        var selection5: h2d.TileGroup.ScaleGrid = this.selection;
        var selX2: Float = (nextSelX - Std.int(this.get_pixelScale() * 4.0));
        var selY2: Float = (nextSelY - Std.int(this.get_pixelScale() * 4.0));
        selection5.posChanged = true;
        selection5.x = selX2;
        selection5.posChanged = true;
        selection5.y = selY2;
        this.selection.set_width(Std.int((this.curDesc.wid + (Std.int(this.get_pixelScale() * 7.0))) / this.get_pixelScale()));
        this.selection.set_height(Std.int((this.curDesc.hei + (Std.int(this.get_pixelScale() * 7.0))) / this.get_pixelScale()));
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
            var tw1 = this.tw;
            var to1: Float = this.curDesc.x;
            var key: String;
            key = "ts_speedCursor";
            var v1: Null<Float> = (cast Data.gui.byId.get(key) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v1 == null) {
                throw "Castle - GUI : there is no float value for " + key;
            }
            tw1.create_(function(): Dynamic { return this.niDesc.x; }, function(_setV: Dynamic): Void {
                var nd: NewItemDesc = this.niDesc;
                nd.posChanged = true;
                nd.x = cast(_setV, Float);
            }, null, to1, null, v1 * 1000.0);
            var tw2 = this.tw;
            var to2: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            key = "ts_speedCursor";
            var v2: Null<Float> = (cast Data.gui.byId.get(key) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v2 == null) {
                throw "Castle - GUI : there is no float value for " + key;
            }
            tw2.create_(function(): Dynamic { return this.liDesc.alpha; }, function(_setV: Dynamic): Void { this.liDesc.alpha = cast(_setV, Float); }, null, to2, null, v2 * 1000.0);
            var tw3 = this.tw;
            var to3: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            key = "ts_speedCursor";
            var v3: Null<Float> = (cast Data.gui.byId.get(key) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v3 == null) {
                throw "Castle - GUI : there is no float value for " + key;
            }
            tw3.create_(function(): Dynamic { return this.riDesc.alpha; }, function(_setV: Dynamic): Void { this.riDesc.alpha = cast(_setV, Float); }, null, to3, null, v3 * 1000.0);
            }
        var redCross2: HSprite = this.redCross;
        redCross2.posChanged = true;
        redCross2.x = this.curDesc.x + (this.curDesc.wid >> 1);
        redCross2.posChanged = true;
        redCross2.y = this.curDesc.y + (this.curDesc.hei >> 1);
        var curDescIi: tool.InventItem = this.curDesc.ii;
        if (curDescIi._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            switch (curDescIi.kind) {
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
        var var302: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast curDescIi._itemData);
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
        if (this.curDesc == null) {
            return;
        }
        var cd2: Cooldown = this.cd;
        cd2._setCd(197132288, ReplaceItem.tArrow * this.cd.baseFps, false, null);
        var m: Int = 15;
        var arrowDown2: HSprite = this.arrowDown;
        arrowDown2.posChanged = true;
        arrowDown2.x = this.curDesc.x + this.curDesc.wid * 0.5;
        var tw2: Tweenie = this.tw;
        var var86: Int = (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m);
        var var89: Int = this.fb.get_innerHeight() >> 1;
        var _tween: Tween = tw2.create_(function(): Dynamic { return this.arrowDown.y; }, function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.posChanged = true;
        arg0ArrowDown.y = cast(_setV, Float);
    }, (var86 : Float), var89 + Std.int(this.get_pixelScale() * m), TType.TLinear, ReplaceItem.tArrow * 1000.0);
        var tw3: Tweenie = this.tw;
        _tween = tw3.create_(function(): Dynamic { return this.arrowDown.alpha; }, function(_setV: Dynamic) {
        this.arrowDown.alpha = cast(_setV, Float);
    }, cast 0, 1.0, TType.TLinear, ReplaceItem.tArrow * 1000.0);
    }

    public function noValidationFeedback(): Void {
        var self = this;
        var cd2: Cooldown = this.cd;
        var var26: Float = 0.5 * this.cd.baseFps;
        var var10: Bool;
        if (cd2.fastCheck.exists(201326592)) {
            var10 = true;
        } else {
            cd2._setCd(201326592, var26, false, null);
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
        var circleLeft: HSprite = new HSprite(Assets.fx, "fxHalo", 0);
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
        var arg0Wrapper: h2d.Layers = self.wrapper;
        arg0Wrapper.addChildAt(circleLeft, (self.wrapper.getChildIndex(self.arrowLeft) - 1));
        var arrowLeftX: Float = self.arrowLeft.x;
        var arrowLeftY: Float = self.arrowLeft.y;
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
        var circleRight: HSprite = new HSprite(Assets.fx, "fxHalo", 0);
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
        var arg0Wrapper2: h2d.Layers = self.wrapper;
        arg0Wrapper2.addChildAt(circleRight, (self.wrapper.getChildIndex(self.arrowLeft) - 1));
        var arrowRightX: Float = self.arrowRight.x;
        var arrowRightY: Float = self.arrowRight.y;
        circleRight.posChanged = true;
        circleRight.x = arrowRightX;
        circleRight.posChanged = true;
        circleRight.y = arrowRightY;
        self.createChildProcess(function(__lam0: Pkg_libs_Process): Void {
            var var2: HSprite = circleLeft;
            var2.alpha -= 0.075 * self.tmod;
            var var11: HSprite = circleRight;
            var11.alpha -= 0.075 * self.tmod;
            var var18: HSprite = circleLeft;
            var var24: Float = var18.scaleX + 0.1 * self.tmod;
            var18.posChanged = true;
            var18.scaleX = var24;
            var var25: HSprite = circleLeft;
            var var31: Float = var25.scaleY + 0.1 * self.tmod;
            var25.posChanged = true;
            var25.scaleY = var31;
            var var33: HSprite = circleRight;
            var var39: Float = var33.scaleX + 0.1 * self.tmod;
            var33.posChanged = true;
            var33.scaleX = var39;
            var var41: HSprite = circleRight;
            var var47: Float = var41.scaleY + 0.1 * self.tmod;
            var41.posChanged = true;
            var41.scaleY = var47;
            var alpha2: Float = circleLeft.alpha;
            if (!(0.0 >= alpha2)) {
                var alpha3: Float = circleRight.alpha;
                if (alpha3 <= 0.0) {
                    __lam0.destroyed = true;
                }
            } else {
                __lam0.destroyed = true;
            }
        }, function(__lam0: Pkg_libs_Process): Void {
            if (circleLeft != null && circleLeft.parent != null) {
                circleLeft.parent.removeChild(circleLeft);
            }
            if (circleRight != null && circleRight.parent != null) {
                circleRight.parent.removeChild(circleRight);
            }
        }, null);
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
        inline function setPos(o: h2d.Object<Dynamic>, x: Float, y: Float): Void {
            o.posChanged = true;
            o.x = x;
            o.posChanged = true;
            o.y = y;
        }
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
        var var27: h2d.col.IPoint;
        if (!line3.destroyed && line3.lib != null && line3.groupName != null && line3.frameData != null) {
            var frameData2: FrameData = line3.frameData;
            line3.rawTile.setPosition(frameData2.x, frameData2.y);
            line3.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var27 = new h2d.col.IPoint();
            if (line3.pivot.isUsingCoord()) {
                var27.x = -Std.int(line3.pivot.coordX + realX2);
                var27.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    var27.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var27.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var27 = new h2d.col.IPoint();
            if (line3.pivot.isUsingCoord()) {
                var27.x = -Std.int(line3.pivot.coordX);
                var27.y = -Std.int(line3.pivot.coordY);
            } else {
                if (line3.pivot.isUsingFactor()) {
                    var27.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var27.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var27.x;
        line3.rawTile.dy = var27.y;
                setPos(line5, 0.0, Std.int(hei - line3.rawTile.height * this.line.scaleY) >> 1);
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
        var var344: Float = Std.int(((Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width())) - wid) >> 1;
        var var351: Int = Std.int(this.fControlLabel.y - hei) >> 1;
        fb2.posChanged = true;
        fb2.x = var344;
        fb2.posChanged = true;
        fb2.y = var351;
    }

    public override function update(): Void {
        var var1628: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var1729: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var98: (Void -> Dynamic);
        var var99: (Void -> Float);
        var var100: ((Dynamic) -> Void);
        var var101: ((Float) -> Void);
        var var1853: (Void -> Dynamic);
        var var1854: (Void -> Float);
        var var1855: ((Dynamic) -> Void);
        var var1856: ((Float) -> Void);
        var parent6: tool.Controller;
        var var1950: Int;
        var var1960: Bool;
        var var1964: Int;
        var var114: Bool;
        var var1977: Int;
        var var115: Bool;
        var var2052: (Void -> Dynamic);
        var var2053: (Void -> Float);
        var var2054: ((Dynamic) -> Void);
        var var2055: ((Float) -> Void);
        var var2064: (Void -> Dynamic);
        var var2065: (Void -> Float);
        var var2066: ((Dynamic) -> Void);
        var var2067: ((Float) -> Void);
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            var var181: Bool = controller7.isDown(27);
            var var261: Bool;
            if (!var181) {
                var controller2: tool.Controller.ControllerAccess = this.controller;
                var261 = controller2.isDown(12);
            } else {
                var261 = true;
            }
            var var452: Bool;
            if (!var261) {
                var controller8: tool.Controller.ControllerAccess = this.controller;
                var var268: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks: Array<Int> = controller8.getCameraSticks(true);
                var rightDeadZone2: Null<Float> = controller8.rightDeadZone;
                var var284: Float = controller8.axisValue(31, 29, cameraSticks, rightDeadZone2, var268);
                var452 = var284 < 0.0;
            } else {
                var452 = true;
            }
            if (var452) {
                var niDesc2: NewItemDesc = this.niDesc;
                if ((((niDesc2.scrollableMask == null ? false : niDesc2.scrollableContentHeight > niDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent2: h2d.Layers = niDesc2.scrollableContent;
                    var var464: Float = scrollableContent2.y - Std.int(niDesc2.get_pixelScale() * 5.0);
                    scrollableContent2.posChanged = true;
                    scrollableContent2.y = var464;
                    var scrollableContentY: Float = niDesc2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        var scrollableContent3: h2d.Layers = niDesc2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    if (((niDesc2.scrollableContent.y + niDesc2.scrollableContentHeight) : Float) < niDesc2.scrollableMask.height) {
                        var scrollableContent4: h2d.Layers = niDesc2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = niDesc2.scrollableMask.height - niDesc2.scrollableContentHeight;
                    }
                }
                var liDesc2: NewItemDesc = this.liDesc;
                if ((((liDesc2.scrollableMask == null ? false : liDesc2.scrollableContentHeight > liDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent5: h2d.Layers = liDesc2.scrollableContent;
                    var var500: Float = scrollableContent5.y - Std.int(liDesc2.get_pixelScale() * 5.0);
                    scrollableContent5.posChanged = true;
                    scrollableContent5.y = var500;
                    var scrollableContentY2: Float = liDesc2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        var scrollableContent6: h2d.Layers = liDesc2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    if (((liDesc2.scrollableContent.y + liDesc2.scrollableContentHeight) : Float) < liDesc2.scrollableMask.height) {
                        var scrollableContent7: h2d.Layers = liDesc2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = liDesc2.scrollableMask.height - liDesc2.scrollableContentHeight;
                    }
                }
                var riDesc2: NewItemDesc = this.riDesc;
                if ((((riDesc2.scrollableMask == null ? false : riDesc2.scrollableContentHeight > riDesc2.scrollableMask.height)) : Bool)) {
                    var scrollableContent8: h2d.Layers = riDesc2.scrollableContent;
                    var var536: Float = scrollableContent8.y - Std.int(riDesc2.get_pixelScale() * 5.0);
                    scrollableContent8.posChanged = true;
                    scrollableContent8.y = var536;
                    var scrollableContentY3: Float = riDesc2.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        var scrollableContent9: h2d.Layers = riDesc2.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    if (((riDesc2.scrollableContent.y + riDesc2.scrollableContentHeight) : Float) < riDesc2.scrollableMask.height) {
                        var scrollableContent10: h2d.Layers = riDesc2.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = riDesc2.scrollableMask.height - riDesc2.scrollableContentHeight;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var var637: Bool = controller9.isDown(26);
            var var719: Bool;
            if (!var637) {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var719 = controller3.isDown(10);
            } else {
                var719 = true;
            }
            var var932: Bool;
            if (!var719) {
                var controller10: tool.Controller.ControllerAccess = this.controller;
                var var729: Int = (Main.ME.options.invertCameraMovements ? -1 : 1);
                var cameraSticks2: Array<Int> = controller10.getCameraSticks(true);
                var rightDeadZone3: Null<Float> = controller10.rightDeadZone;
                var var747: Float = controller10.axisValue(31, 29, cameraSticks2, rightDeadZone3, var729);
                var932 = var747 > 0.0;
            } else {
                var932 = true;
            }
            if (var932) {
                var niDesc3: NewItemDesc = this.niDesc;
                if ((((niDesc3.scrollableMask == null ? false : niDesc3.scrollableContentHeight > niDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent11: h2d.Layers = niDesc3.scrollableContent;
                    var var947: Float = scrollableContent11.y + Std.int(niDesc3.get_pixelScale() * 5.0);
                    scrollableContent11.posChanged = true;
                    scrollableContent11.y = var947;
                    var scrollableContentY4: Float = niDesc3.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        var scrollableContent12: h2d.Layers = niDesc3.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    if (((niDesc3.scrollableContent.y + niDesc3.scrollableContentHeight) : Float) < niDesc3.scrollableMask.height) {
                        var scrollableContent13: h2d.Layers = niDesc3.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = niDesc3.scrollableMask.height - niDesc3.scrollableContentHeight;
                    }
                }
                var liDesc3: NewItemDesc = this.liDesc;
                if ((((liDesc3.scrollableMask == null ? false : liDesc3.scrollableContentHeight > liDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent14: h2d.Layers = liDesc3.scrollableContent;
                    var var983: Float = scrollableContent14.y + Std.int(liDesc3.get_pixelScale() * 5.0);
                    scrollableContent14.posChanged = true;
                    scrollableContent14.y = var983;
                    var scrollableContentY5: Float = liDesc3.scrollableContent.y;
                    if (scrollableContentY5 > 0.0) {
                        var scrollableContent15: h2d.Layers = liDesc3.scrollableContent;
                        scrollableContent15.posChanged = true;
                        scrollableContent15.y = 0.0;
                    }
                    if (((liDesc3.scrollableContent.y + liDesc3.scrollableContentHeight) : Float) < liDesc3.scrollableMask.height) {
                        var scrollableContent16: h2d.Layers = liDesc3.scrollableContent;
                        scrollableContent16.posChanged = true;
                        scrollableContent16.y = liDesc3.scrollableMask.height - liDesc3.scrollableContentHeight;
                    }
                }
                var riDesc3: NewItemDesc = this.riDesc;
                if ((((riDesc3.scrollableMask == null ? false : riDesc3.scrollableContentHeight > riDesc3.scrollableMask.height)) : Bool)) {
                    var scrollableContent17: h2d.Layers = riDesc3.scrollableContent;
                    var var1019: Float = scrollableContent17.y + Std.int(riDesc3.get_pixelScale() * 5.0);
                    scrollableContent17.posChanged = true;
                    scrollableContent17.y = var1019;
                    var scrollableContentY6: Float = riDesc3.scrollableContent.y;
                    if (scrollableContentY6 > 0.0) {
                        var scrollableContent18: h2d.Layers = riDesc3.scrollableContent;
                        scrollableContent18.posChanged = true;
                        scrollableContent18.y = 0.0;
                    }
                    if (((riDesc3.scrollableContent.y + riDesc3.scrollableContentHeight) : Float) < riDesc3.scrollableMask.height) {
                        var scrollableContent19: h2d.Layers = riDesc3.scrollableContent;
                        scrollableContent19.posChanged = true;
                        scrollableContent19.y = riDesc3.scrollableMask.height - riDesc3.scrollableContentHeight;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            var var1135: Bool = controller11.isPressedDir(11);
            var var1233: Bool;
            if (!var1135) {
                var controller4: tool.Controller.ControllerAccess = this.controller;
                var1233 = controller4.isPressedDir(13);
            } else {
                var1233 = true;
            }
            if (var1233) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), 0.5);
                if (this.curDesc == null) {
                    var controller12: tool.Controller.ControllerAccess = this.controller;
                    var var1331: NewItemDesc = (controller12.isPressedDir(11) ? this.liDesc : this.riDesc);
                    this.select(var1331, false);
                } else {
                    if (this.curDesc == this.liDesc && this.controller.isPressedDir(13)) {
                        this.select(this.riDesc, false);
                    } else {
                        var var1532: Bool;
                        if (this.curDesc == this.riDesc) {
                            var controller14: tool.Controller.ControllerAccess = this.controller;
                            var1532 = controller14.isPressedDir(11);
                        } else {
                            var1532 = false;
                        }
                        if (var1532) {
                            this.select(this.liDesc, false);
                        }
                    }
                }
            } else {
                var controller15: tool.Controller.ControllerAccess = this.controller;
                if (controller15.isPressed(14)) {
                    if (this.curDesc != null) {
                        this.onValidate();
                    } else {
                        this.noValidationFeedback();
                    }
                } else {
                    var controller5: tool.Controller.ControllerAccess = this.controller;
                    var item3: tool.InventItem = this.item;
                    if (item3._itemData == null) {
                        var var10:String;
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = item3.kind;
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
                    var1628 = (cast item3._itemData);
                    if (controller5.isPressed((var1628.group != 4 && var1628.group != 5 && var1628.group != 6 ? 21 : 20))) {
                        this.onSwap();
                    } else {
                        var item4: tool.InventItem = this.item;
                        if (item4._itemData == null) {
                            var var10:String;
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind3: tool.InventItemKind = item4.kind;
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
                        var1729 = (cast item4._itemData);
                        var var1808: Bool;
                        if (var1729.group == 4 || var1729.group == 5 || var1729.group == 6) {
                            var controller6: tool.Controller.ControllerAccess = this.controller;
                            var1808 = controller6.isPressed(21);
                        } else {
                            var1808 = false;
                        }
                        if (var1808) {
                            if (pr.Game.ME.hero.inventory.canPutInBackpack(this.item)) {
                                this.showUIonDispose = false;
                                SynergyUIHandler.resetIncludedAndExcluded();
                                this.closing = true;
                                var cd2: Cooldown = this.cd;
                                cd2._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                                var tw2: Tweenie = this.tw;
                                tw2.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(var1: Dynamic): Void { this.fControlLabel.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                                var tw3: Tweenie = this.tw;
                                tw3.create_(function(): Dynamic { return this.fb.y; }, function(var1: Dynamic) {
                                    var arg0Fb: FlowBox = this.fb;
                                    arg0Fb.posChanged = true;
                                    arg0Fb.y = cast(var1, Float);
                                }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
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
                            var controller16: tool.Controller.ControllerAccess = this.controller;
                            if (((controller16.isPressed(16)) : Bool)) {
                                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                                SynergyUIHandler.resetIncludedAndExcluded();
                                this.closing = true;
                                var cd3: Cooldown = this.cd;
                                cd3._setCd(33554432, 0.3 * this.cd.baseFps, false, null);
                                var tw4: Tweenie = this.tw;
                                tw4.create_(function(): Dynamic { return this.fControlLabel.alpha; }, function(var1: Dynamic): Void { this.fControlLabel.alpha = cast(var1, Float); }, null, 0.0, null, 100.0);
                                var tw5: Tweenie = this.tw;
                                tw5.create_(function(): Dynamic { return this.fb.y; }, function(var1: Dynamic) {
                                    var arg0Fb: FlowBox = this.fb;
                                    arg0Fb.posChanged = true;
                                    arg0Fb.y = cast(var1, Float);
                                }, null, this.fb.y - (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height()), TType.TBurnIn, 150.0).onEnd = function(): Void { this.destroyed = true; };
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
