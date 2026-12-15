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
import libs.Cooldown.__ClosureCtx_24242;
import libs.Cooldown.__ClosureCtx_24252;
class ReplaceItemWithDual extends Process {
    public static var tArrow: Float = 1.0;

    public var controller: tool.Controller.ControllerAccess;
    public var wrapper: h2d.Layers;
    public var fb: FlowBox;
    public var selection: h2d.TileGroup.ScaleGrid;
    public var source: Entity;
    public var item: tool.InventItem;
    public var iiBis: tool.InventItem;
    public var iiLeft: tool.InventItem;
    public var iiRight: tool.InventItem;
    public var endCb: ((Bool) -> Void);
    public var niDesc: NewItemDesc;
    public var niBisDesc: NewItemDesc;
    public var liDesc: NewItemDesc;
    public var riDesc: NewItemDesc;
    public var curDesc: NewItemDesc;
    public var liInter: h2d.Interactive;
    public var riInter: h2d.Interactive;
    public var line: HSprite;
    public var redCross: HSprite;
    public var redCrossBis: HSprite;
    public var arrowDown: HSprite;
    public var arrowDownBis: HSprite;
    public var arrowLeft: HSprite;
    public var arrowRight: HSprite;
    public var showUIonDispose: Bool;
    public var closing: Bool;

    public function new(source: Entity, firstItem: tool.InventItem, secondItem: tool.InventItem, cb: ((Bool) -> Void)) {
        var var46: String = "";
        var var48: tool.InventItem;
        var var55: tool.InventItem;
        var var516: Int;
        var var132: (Void -> Float);
        var var134: ((Float) -> Void);
        var var529: Int;
        this.showUIonDispose = true;
        super(Main.ME);
        this.source = source;
        this.item = firstItem;
        this.iiBis = secondItem;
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
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam537):
                    var46 = enumParam537;
                case Active(enumParam538):
                    var46 = enumParam538;
                case Talisman(enumParam539):
                    var46 = enumParam539;
                case BagItem(enumParam540):
                    var46 = enumParam540;
                case __D_Passive:
                    var46 = null;
                case Consumable(enumParam541):
                    var46 = enumParam541;
                case PreciousLoot(enumParam542):
                    var46 = enumParam542;
                case Meta(enumParam543):
                    var46 = enumParam543;
                case Perk(enumParam544):
                    var46 = enumParam544;
                case Skin(enumParam545):
                    var46 = enumParam545;
                case Head(enumParam546):
                    var46 = enumParam546;
                case Aspect(enumParam547):
                    var46 = enumParam547;
                case BossRushStatueUnlock(enumParam548):
                    var46 = enumParam548;
            }
            item3._itemData = dataItem.byId.get(var46);
        }
        var var172: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        if (var172.group != 4 && var172.group != 5 && var172.group != 6) {
            var48 = pr.Game.ME.hero.inventory.getActiveOn(1);
        } else {
            var48 = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        }
        this.iiLeft = var48;
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam549):
                    var46 = enumParam549;
                case Active(enumParam550):
                    var46 = enumParam550;
                case Talisman(enumParam551):
                    var46 = enumParam551;
                case BagItem(enumParam552):
                    var46 = enumParam552;
                case __D_Passive:
                    var46 = null;
                case Consumable(enumParam553):
                    var46 = enumParam553;
                case PreciousLoot(enumParam554):
                    var46 = enumParam554;
                case Meta(enumParam555):
                    var46 = enumParam555;
                case Perk(enumParam556):
                    var46 = enumParam556;
                case Skin(enumParam557):
                    var46 = enumParam557;
                case Head(enumParam558):
                    var46 = enumParam558;
                case Aspect(enumParam559):
                    var46 = enumParam559;
                case BossRushStatueUnlock(enumParam560):
                    var46 = enumParam560;
            }
            item4._itemData = dataItem2.byId.get(var46);
        }
        var var199: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item4._itemData;
        if (var199.group != 4 && var199.group != 5 && var199.group != 6) {
            var55 = pr.Game.ME.hero.inventory.getActiveOn(0);
        } else {
            var55 = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        }
        this.iiRight = var55;
        this.niDesc = new NewItemDesc(this, this.item, this.wrapper, true);
        this.niBisDesc = new NewItemDesc(this, this.iiBis, this.wrapper, true);
        this.liDesc = new NewItemDesc(this, this.iiLeft, this.wrapper);
        this.riDesc = new NewItemDesc(this, this.iiRight, this.wrapper);
        SynergyUIHandler.setExcludedItems([this.iiLeft, this.iiRight]);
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
        var var45: Null<Float> = 0.5;
        var var67: Null<Float> = 0.5;
        var wrapper3: h2d.Layers = this.wrapper;
        if (var67 == null) {
            var67 = 0.0;
        }
        if (var45 == null) {
            var45 = 0.0;
        }
        var hSprite7: HSprite = new HSprite(Assets.ui, "redCross", 0, null);
        if (wrapper3 != null) {
            wrapper3.addChild(hSprite7);
        }
        var pivot3: SpritePivot = hSprite7.pivot;
        pivot3.centerFactorX = cast(var45, Float);
        pivot3.centerFactorY = cast(var67, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite7.smooth = zzSmooth1;
        }
        this.redCross = hSprite7;
        var var262: Null<Float> = 0.5;
        var var73: Null<Float> = 0.5;
        var wrapper4: h2d.Layers = this.wrapper;
        if (var73 == null) {
            var73 = 0.0;
        }
        if (var262 == null) {
            var262 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "redCross", 0, null);
        if (wrapper4 != null) {
            wrapper4.addChild(hSprite2);
        }
        var pivot4: SpritePivot = hSprite2.pivot;
        pivot4.centerFactorX = cast(var262, Float);
        pivot4.centerFactorY = cast(var73, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite2.smooth = zzSmooth2;
        }
        this.redCrossBis = hSprite2;
        this.selection = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect", 0, (null : libs.heaps.slib.TileFlipMode)), 8, 8, null);
        this.wrapper.addChild(this.selection);
        var var287: Null<Float> = 0.5;
        var var83: Null<Float> = 0.5;
        var wrapper5: h2d.Layers = this.wrapper;
        if (var83 == null) {
            var83 = 0.0;
        }
        if (var287 == null) {
            var287 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowDown", 0, null);
        if (wrapper5 != null) {
            wrapper5.addChild(hSprite3);
        }
        var pivot5: SpritePivot = hSprite3.pivot;
        pivot5.centerFactorX = cast(var287, Float);
        pivot5.centerFactorY = cast(var83, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite3.smooth = zzSmooth3;
        }
        this.arrowDown = hSprite3;
        var var303: Null<Float> = 0.5;
        var var88: Null<Float> = 0.5;
        var wrapper6: h2d.Layers = this.wrapper;
        if (var88 == null) {
            var88 = 0.0;
        }
        if (var303 == null) {
            var303 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrowDownEmpty", 0, null);
        if (wrapper6 != null) {
            wrapper6.addChild(hSprite4);
        }
        var pivot6: SpritePivot = hSprite4.pivot;
        pivot6.centerFactorX = cast(var303, Float);
        pivot6.centerFactorY = cast(var88, Float);
        pivot6.usingFactor = true;
        pivot6.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            hSprite4.smooth = zzSmooth4;
        }
        this.arrowDownBis = hSprite4;
        var var319: Null<Float> = 0.5;
        var var93: Null<Float> = 0.5;
        var wrapper7: h2d.Layers = this.wrapper;
        if (var93 == null) {
            var93 = 0.0;
        }
        if (var319 == null) {
            var319 = 0.0;
        }
        var hSprite5: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        if (wrapper7 != null) {
            wrapper7.addChild(hSprite5);
        }
        var pivot7: SpritePivot = hSprite5.pivot;
        pivot7.centerFactorX = cast(var319, Float);
        pivot7.centerFactorY = cast(var93, Float);
        pivot7.usingFactor = true;
        pivot7.isUndefined = false;
        var zzSmooth5: Null<Bool> = null;
        if (zzSmooth5 != null) {
            hSprite5.smooth = zzSmooth5;
        }
        this.arrowLeft = hSprite5;
        var var335: Null<Float> = 0.5;
        var var99: Null<Float> = 0.5;
        var wrapper8: h2d.Layers = this.wrapper;
        if (var99 == null) {
            var99 = 0.0;
        }
        if (var335 == null) {
            var335 = 0.0;
        }
        var hSprite6: HSprite = new HSprite(Assets.ui, "arrowLight", 0, null);
        if (wrapper8 != null) {
            wrapper8.addChild(hSprite6);
        }
        var pivot8: SpritePivot = hSprite6.pivot;
        pivot8.centerFactorX = cast(var335, Float);
        pivot8.centerFactorY = cast(var99, Float);
        pivot8.usingFactor = true;
        pivot8.isUndefined = false;
        var zzSmooth6: Null<Bool> = null;
        if (zzSmooth6 != null) {
            hSprite6.smooth = zzSmooth6;
        }
        this.arrowRight = hSprite6;
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_select.wav", hxd.res.Sound) : hxd.res.Sound), null);
        pr.Game.ME.hero.activeSkillsManager.saveItemCooldowns();
        var backpackTile: h2d.Tile = Assets.ui.getTile("btnBackpack", 0, (null : libs.heaps.slib.TileFlipMode));
        backpackTile.dx = -Std.int(0.0 * backpackTile.width);
        backpackTile.dy = -Std.int(0.0 * backpackTile.height);
        var var115: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; } = { acts: [10, 12, 26, 27], label: Lang.t.get("Défiler", null), cond: function(): Bool {
        var var2: Bool;
        var var8: Bool;
        var item3: Bool;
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
                item3 = false;
            } else {
                item3 = arg0NiDesc.scrollableContentHeight > arg0NiDesc.scrollableMask.height;
            }
        } else {
            item3 = true;
        }
        if (!item3) {
            var arg0NiBisDesc: NewItemDesc = this.niBisDesc;
            if (arg0NiBisDesc.scrollableMask == null) {
                return false;
            }
            return arg0NiBisDesc.scrollableContentHeight > arg0NiBisDesc.scrollableMask.height;
        }
        return true;
    } };
        var var121: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); } = { acts: [11], label: Lang.t.get("Garder en réserve", null), cond: () -> pr.Game.ME.hero.inventory.canPutInBackpack(this.item) && this.curDesc == this.liDesc, onAdd: (cLbl) -> cLbl.addCustomIconAt(1, backpackTile) };
        var var123: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); } = { acts: [13], label: Lang.t.get("Garder en réserve", null), cond: () -> pr.Game.ME.hero.inventory.canPutInBackpack(this.item) && this.curDesc == this.riDesc, onAdd: (cLbl) -> cLbl.addCustomIconAt(0, backpackTile) };
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item5.kind;
            switch (kind4) {
                case Weapon(enumParam561):
                    var46 = enumParam561;
                case Active(enumParam562):
                    var46 = enumParam562;
                case Talisman(enumParam563):
                    var46 = enumParam563;
                case BagItem(enumParam564):
                    var46 = enumParam564;
                case __D_Passive:
                    var46 = null;
                case Consumable(enumParam565):
                    var46 = enumParam565;
                case PreciousLoot(enumParam566):
                    var46 = enumParam566;
                case Meta(enumParam567):
                    var46 = enumParam567;
                case Perk(enumParam568):
                    var46 = enumParam568;
                case Skin(enumParam569):
                    var46 = enumParam569;
                case Head(enumParam570):
                    var46 = enumParam570;
                case Aspect(enumParam571):
                    var46 = enumParam571;
                case BossRushStatueUnlock(enumParam572):
                    var46 = enumParam572;
            }
            item5._itemData = dataItem3.byId.get(var46);
        }
        var var444: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item5._itemData;
        var var447: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(6);
        var447[0] = cast var115;
        var447[1] = var121;
        var447[2] = var123;
        var var452: hl.Bytes = new hl.Bytes(4);
        var452.setI32(0 << 2, (var444.group != 4 && var444.group != 5 && var444.group != 6 ? 21 : 20));
        var447[3] = cast { acts: cast hl.types.ArrayBase.allocI32(var452, 1), label: Lang.t.get("Inverser", null), cond: null };
        var447[4] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: () -> this.curDesc != null };
        var447[5] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: null };
        super.createControlLabel(cast hl.types.ArrayObj.alloc(var447));
        this.curDesc = null;
        this.onResize();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var516 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var516 = hxd.Window.getInstance().get_height();
        }
        fb2.posChanged = true;
        fb2.y -= var516;
        this.fControlLabel.alpha = 0.0;
        var tw2: Tweenie = this.tw;
        var var131: (Void -> Dynamic) = () -> this.fb.y;
        if (var131 == null) {
            var132 = null;
        } else {
            var132 = () -> cast(var131(), Float);
        }
        var var133: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(_setV, Float);
    };
        var134 = var133;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var529 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var529 = hxd.Window.getInstance().get_height();
        }
        var _tween: Tween = tw2.create_(var132, var134, null, fbY + var529, TType.TBurnIn, 150.0);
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
        var var84: CdInst;
        var offDesc: NewItemDesc;
        var var38: Bool;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var ioffKind: tool.InventItemKind;
        var var19: String = "";
        var var143: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var154: Bool;
        var curDescIi: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var180: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var191: Bool;
        var var53: (Void -> Float);
        var var55: ((Float) -> Void);
        var var215: (Void -> Float);
        var var217: ((Float) -> Void);
        var var223: Int;
        var cd2: Cooldown = this.cd;
        var var68: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = cd2._getCdObject(33554432);
        if (var8 == null || !(var68 < var8.frames) || !false) {
            if (var68 <= 0.0) {
                if (var8 != null) {
                    cd2.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    cd2.fastCheck.remove(var8.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var8 != null) {
                    var8.frames = var68;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var68));
                }
            }
            var zzCb0: (Void -> Dynamic) = null;
            if (zzCb0 != null) {
                if (var68 <= 0.0) {
                    (zzCb0 : () -> Dynamic)();
                } else {
                    var84 = cd2._getCdObject(33554432);
                    if (var84 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var84.cb = null;
                }
            }
        }
        this.select(this.curDesc, true);
        this.item.posID = (this.curDesc == this.liDesc ? 0 : 1);
        if (this.curDesc.ii != null) {
            var i: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(this.curDesc.ii);
            (new en.inter.ItemDrop(this.source._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, i, false, false)).init();
        }
        if (this.curDesc == this.riDesc) {
            offDesc = this.liDesc;
        } else {
            offDesc = this.riDesc;
        }
        if (offDesc.ii != null) {
            var offDescIi: tool.InventItem = offDesc.ii;
            var var119: Int = -1;
            var var120: Int = -1;
            for (var30 in pr.Game.ME.hero.inventory.items) {
                var120++;
                if (var30 == offDescIi) {
                    var119 = var120;
                    break;
                }
            }
            var38 = var119 >= 0;
        } else {
            var38 = false;
        }
        if (var38) {
            var ioff: tool.InventItem = pr.Game.ME.hero.dropAndUpdateItem(offDesc.ii);
            if (ioff != null) {
                if (ioff._itemData == null) {
                    dataItem = Data.item;
                    ioffKind = ioff.kind;
                    switch (ioffKind) {
                        case Weapon(enumParam244):
                            var19 = enumParam244;
                        case Active(enumParam245):
                            var19 = enumParam245;
                        case Talisman(enumParam246):
                            var19 = enumParam246;
                        case BagItem(enumParam247):
                            var19 = enumParam247;
                        case __D_Passive:
                            var19 = null;
                        case Consumable(enumParam248):
                            var19 = enumParam248;
                        case PreciousLoot(enumParam249):
                            var19 = enumParam249;
                        case Meta(enumParam250):
                            var19 = enumParam250;
                        case Perk(enumParam251):
                            var19 = enumParam251;
                        case Skin(enumParam252):
                            var19 = enumParam252;
                        case Head(enumParam253):
                            var19 = enumParam253;
                        case Aspect(enumParam254):
                            var19 = enumParam254;
                        case BossRushStatueUnlock(enumParam255):
                            var19 = enumParam255;
                    }
                    ioff._itemData = dataItem.byId.get(var19);
                }
                var143 = ioff._itemData;
                var154 = !((var143.group == 4 || var143.group == 5 || var143.group == 6) && (ioff.hasTag("DualWeaponBase") || ioff.hasTag("DualWeaponOffhand")));
            } else {
                var154 = false;
            }
            if (var154) {
                if (this.curDesc.ii != null) {
                    curDescIi = this.curDesc.ii;
                    if (curDescIi._itemData == null) {
                        dataItem2 = Data.item;
                        kind2 = curDescIi.kind;
                        switch (kind2) {
                            case Weapon(enumParam256):
                                var19 = enumParam256;
                            case Active(enumParam257):
                                var19 = enumParam257;
                            case Talisman(enumParam258):
                                var19 = enumParam258;
                            case BagItem(enumParam259):
                                var19 = enumParam259;
                            case __D_Passive:
                                var19 = null;
                            case Consumable(enumParam260):
                                var19 = enumParam260;
                            case PreciousLoot(enumParam261):
                                var19 = enumParam261;
                            case Meta(enumParam262):
                                var19 = enumParam262;
                            case Perk(enumParam263):
                                var19 = enumParam263;
                            case Skin(enumParam264):
                                var19 = enumParam264;
                            case Head(enumParam265):
                                var19 = enumParam265;
                            case Aspect(enumParam266):
                                var19 = enumParam266;
                            case BossRushStatueUnlock(enumParam267):
                                var19 = enumParam267;
                        }
                        curDescIi._itemData = dataItem2.byId.get(var19);
                    }
                    var180 = curDescIi._itemData;
                    var191 = !((var180.group == 4 || var180.group == 5 || var180.group == 6) && (curDescIi.hasTag("DualWeaponBase") || curDescIi.hasTag("DualWeaponOffhand")));
                } else {
                    var191 = true;
                }
            } else {
                var191 = false;
            }
            if (var191) {
                (new en.inter.ItemDrop(this.source._level, pr.Game.ME.hero.cx, pr.Game.ME.hero.cy, ioff, false, false)).init();
            }
        }
        this.endCb(true);
        pr.Game.ME.hero.onEquipedItemsChange(true);
        SynergyUIHandler.resetIncludedAndExcluded();
        this.closing = true;
        var tw2: Tweenie = this.tw;
        var var52: (Void -> Dynamic) = () -> this.fControlLabel.alpha;
        if (var52 == null) {
            var53 = null;
        } else {
            var53 = () -> cast(var52(), Float);
        }
        var var54: ((Dynamic) -> Void) = (cd2) -> this.fControlLabel.alpha = cast(cd2, Float);
        var55 = var54;
        tw2.create_(var53, var55, null, 0.0, null, 100.0);
        var tw3: Tweenie = this.tw;
        var var214: (Void -> Dynamic) = () -> this.fb.y;
        if (var214 == null) {
            var215 = null;
        } else {
            var215 = () -> cast(var214(), Float);
        }
        var var216: ((Dynamic) -> Void) = function(cd2: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(cd2, Float);
    };
        var217 = var216;
        var fbY: Float = this.fb.y;
        if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
            var223 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
        } else {
            var223 = hxd.Window.getInstance().get_height();
        }
        tw3.create_(var215, var217, null, fbY - var223, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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
        var var85: CdInst;
        var var25: (Void -> Float);
        var var27: ((Float) -> Void);
        var var102: (Void -> Float);
        var var104: ((Float) -> Void);
        var var19: String = "";
        var itemLeft: tool.InventItem;
        var itemRight: tool.InventItem;
        var var184: NewItemDesc;
        var var197: (Void -> Float);
        var var199: ((Float) -> Void);
        var var218: (Void -> Float);
        var var220: ((Float) -> Void);
        var cd2: Cooldown = this.cd;
        var var69: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var var8: CdInst = cd2._getCdObject(33554432);
        if (var8 == null || !(var69 < var8.frames) || !false) {
            if (var69 <= 0.0) {
                if (var8 != null) {
                    cd2.cdList.remove(var8);
                    var8.frames = 0.0;
                    var8.cb = null;
                    cd2.fastCheck.remove(var8.k);
                }
            } else {
                cd2.fastCheck.set(33554432, true);
                if (var8 != null) {
                    var8.frames = var69;
                } else {
                    cd2.cdList.push(new CdInst(33554432, var69));
                }
            }
            var zzCb1: (Void -> Dynamic) = null;
            if (zzCb1 != null) {
                if (var69 <= 0.0) {
                    (zzCb1 : () -> Dynamic)();
                } else {
                    var85 = cd2._getCdObject(33554432);
                    if (var85 == null) {
                        throw 'cannot bind onComplete(${33554432}): cooldown ${33554432} isn\'t running';
                    }
                    var85.cb = null;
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
        var var101: (Void -> Dynamic) = () -> this.riDesc.x;
        if (var101 == null) {
            var102 = null;
        } else {
            var102 = () -> cast(var101(), Float);
        }
        var var103: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0RiDesc: NewItemDesc = this.riDesc;
        arg0RiDesc.posChanged = true;
        arg0RiDesc.x = cast(_setV, Float);
    };
        var104 = var103;
        _tween = Tweenie.inlineL357(tw3, var102, var104, null, xRight, 200.0);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam231):
                    var19 = enumParam231;
                case Active(enumParam232):
                    var19 = enumParam232;
                case Talisman(enumParam233):
                    var19 = enumParam233;
                case BagItem(enumParam234):
                    var19 = enumParam234;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam235):
                    var19 = enumParam235;
                case PreciousLoot(enumParam236):
                    var19 = enumParam236;
                case Meta(enumParam237):
                    var19 = enumParam237;
                case Perk(enumParam238):
                    var19 = enumParam238;
                case Skin(enumParam239):
                    var19 = enumParam239;
                case Head(enumParam240):
                    var19 = enumParam240;
                case Aspect(enumParam241):
                    var19 = enumParam241;
                case BossRushStatueUnlock(enumParam242):
                    var19 = enumParam242;
            }
            item3._itemData = dataItem.byId.get(var19);
        }
        var var126: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        if (var126.group != 4 && var126.group != 5 && var126.group != 6) {
            itemLeft = pr.Game.ME.hero.inventory.getActiveOn(1);
        } else {
            itemLeft = pr.Game.ME.hero.inventory.getEquippedWeaponOn(0);
        }
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item4.kind;
            switch (kind3) {
                case Weapon(enumParam243):
                    var19 = enumParam243;
                case Active(enumParam244):
                    var19 = enumParam244;
                case Talisman(enumParam245):
                    var19 = enumParam245;
                case BagItem(enumParam246):
                    var19 = enumParam246;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam247):
                    var19 = enumParam247;
                case PreciousLoot(enumParam248):
                    var19 = enumParam248;
                case Meta(enumParam249):
                    var19 = enumParam249;
                case Perk(enumParam250):
                    var19 = enumParam250;
                case Skin(enumParam251):
                    var19 = enumParam251;
                case Head(enumParam252):
                    var19 = enumParam252;
                case Aspect(enumParam253):
                    var19 = enumParam253;
                case BossRushStatueUnlock(enumParam254):
                    var19 = enumParam254;
            }
            item4._itemData = dataItem2.byId.get(var19);
        }
        var var158: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item4._itemData;
        if (var158.group != 4 && var158.group != 5 && var158.group != 6) {
            itemRight = pr.Game.ME.hero.inventory.getActiveOn(0);
        } else {
            itemRight = pr.Game.ME.hero.inventory.getEquippedWeaponOn(1);
        }
        if (itemLeft != null) {
            itemLeft.posID = 1;
        }
        if (itemRight != null) {
            itemRight.posID = 0;
        }
        pr.Game.ME.hero.onEquipedItemsChange(true);
        Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_switch_weapon.wav", hxd.res.Sound) : hxd.res.Sound), null);
        if (this.curDesc != null) {
            if (leftIsSelected) {
                var184 = this.liDesc;
            } else {
                var184 = this.riDesc;
            }
            this.curDesc = var184;
            var tw4: Tweenie = this.tw;
            var var187: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            var v02: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var196: (Void -> Dynamic) = () -> this.liDesc.alpha;
            if (var196 == null) {
                var197 = null;
            } else {
                var197 = () -> cast(var196(), Float);
            }
            var var198: ((Dynamic) -> Void) = (_setV) -> this.liDesc.alpha = cast(_setV, Float);
            var199 = var198;
            _tween = Tweenie.inlineL357(tw4, var197, var199, null, var187, cast(v02, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var var207: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            var v03: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var217: (Void -> Dynamic) = () -> this.riDesc.alpha;
            if (var217 == null) {
                var218 = null;
            } else {
                var218 = () -> cast(var217(), Float);
            }
            var var219: ((Dynamic) -> Void) = (_setV) -> this.riDesc.alpha = cast(_setV, Float);
            var220 = var219;
            _tween = Tweenie.inlineL357(tw5, var218, var220, null, var207, cast(v03, Float) * 1000.0);
        }
    }

    public function select(newDesc: NewItemDesc, instant: Bool): Void {
        var nextSelX: Float;
        var nextSelY: Float;
        var offDesc: NewItemDesc;
        var var220: (Void -> Float);
        var var49: ((Float) -> Void);
        var var234: (Void -> Float);
        var var236: ((Float) -> Void);
        var var258: (Void -> Float);
        var var260: ((Float) -> Void);
        var var282: (Void -> Float);
        var var284: ((Float) -> Void);
        var prevDesc: NewItemDesc = this.curDesc;
        this.curDesc = newDesc;
        if (this.curDesc != null && prevDesc != this.curDesc) {
            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
        }
        this.tw.completeAll();
        if (this.curDesc == null) {
            nextSelX = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).x;
            nextSelY = this.selection.parent.globalToLocal(this.niDesc.localToGlobal(null)).y;
            var selection3: h2d.TileGroup.ScaleGrid = this.selection;
            var var68: Float = nextSelX - Std.int(this.get_pixelScale() * 4.0);
            var var73: Float = nextSelY - Std.int(this.get_pixelScale() * 4.0);
            selection3.posChanged = true;
            selection3.x = var68;
            selection3.posChanged = true;
            selection3.y = var73;
            var selection4: h2d.TileGroup.ScaleGrid = this.selection;
            var niDescWid: Int = this.niDesc.wid;
            var var32: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale: Float = this.get_pixelScale();
            selection4.set_width(Std.int((niDescWid + var32) / pixelScale));
            var selection2: h2d.TileGroup.ScaleGrid = this.selection;
            var niDescHei: Int = this.niDesc.hei;
            var var33: Int = Std.int(this.get_pixelScale() * 7.0);
            var pixelScale2: Float = this.get_pixelScale();
            selection2.set_height(Std.int((niDescHei + var33) / pixelScale2));
            this.redCross.set_visible(false);
            this.redCrossBis.set_visible(false);
            this.arrowDown.set_visible(false);
            this.arrowDownBis.set_visible(false);
            this.riDesc.alpha = this.liDesc.alpha = 1.0;
            return;
        }
        this.arrowLeft.set_visible(this.arrowRight.set_visible(false));
        this.fControlLabel.reflow();
        this.selection.set_visible(true);
        this.redCross.set_visible(true);
        this.redCrossBis.set_visible(true);
        this.arrowDown.set_visible(true);
        this.arrowDownBis.set_visible(true);
        this.niBisDesc.set_visible(true);
        nextSelX = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).x;
        nextSelY = this.selection.parent.globalToLocal(this.curDesc.localToGlobal(null)).y;
        var selection5: h2d.TileGroup.ScaleGrid = this.selection;
        var var156: Float = nextSelX - Std.int(this.get_pixelScale() * 4.0);
        var var163: Float = nextSelY - Std.int(this.get_pixelScale() * 4.0);
        selection5.posChanged = true;
        selection5.x = var156;
        selection5.posChanged = true;
        selection5.y = var163;
        var selection6: h2d.TileGroup.ScaleGrid = this.selection;
        var curDescWid: Int = this.curDesc.wid;
        var var173: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale3: Float = this.get_pixelScale();
        selection6.set_width(Std.int((curDescWid + var173) / pixelScale3));
        var selection7: h2d.TileGroup.ScaleGrid = this.selection;
        var curDescHei: Int = this.curDesc.hei;
        var var188: Int = Std.int(this.get_pixelScale() * 7.0);
        var pixelScale4: Float = this.get_pixelScale();
        selection7.set_height(Std.int((curDescHei + var188) / pixelScale4));
        if (this.curDesc == this.liDesc) {
            offDesc = this.riDesc;
        } else {
            offDesc = this.liDesc;
        }
        if (instant) {
            var niDesc2: NewItemDesc = this.niDesc;
            niDesc2.posChanged = true;
            niDesc2.x = this.curDesc.x;
            var niBisDesc2: NewItemDesc = this.niBisDesc;
            niBisDesc2.posChanged = true;
            niBisDesc2.x = offDesc.x;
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
            var var47: (Void -> Dynamic) = () -> this.niDesc.x;
            if (var47 == null) {
                var220 = null;
            } else {
                var220 = () -> cast(var47(), Float);
            }
            var var48: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0NiDesc: NewItemDesc = this.niDesc;
        arg0NiDesc.posChanged = true;
        arg0NiDesc.x = cast(_setV, Float);
    };
            var49 = var48;
            var _tween: Tween = Tweenie.inlineL357(tw2, var220, var49, null, curDescX, cast(v02, Float) * 1000.0);
            var tw3: Tweenie = this.tw;
            var offDescX: Float = offDesc.x;
            var v03: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v03 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var233: (Void -> Dynamic) = () -> this.niBisDesc.x;
            if (var233 == null) {
                var234 = null;
            } else {
                var234 = () -> cast(var233(), Float);
            }
            var var235: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0NiBisDesc: NewItemDesc = this.niBisDesc;
        arg0NiBisDesc.posChanged = true;
        arg0NiBisDesc.x = cast(_setV, Float);
    };
            var236 = var235;
            _tween = Tweenie.inlineL357(tw3, var234, var236, null, offDescX, cast(v03, Float) * 1000.0);
            var tw4: Tweenie = this.tw;
            var var247: Float = (this.liDesc == this.curDesc ? 0.5 : 1.0);
            var v04: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v04 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var257: (Void -> Dynamic) = () -> this.liDesc.alpha;
            if (var257 == null) {
                var258 = null;
            } else {
                var258 = () -> cast(var257(), Float);
            }
            var var259: ((Dynamic) -> Void) = (_setV) -> this.liDesc.alpha = cast(_setV, Float);
            var260 = var259;
            _tween = Tweenie.inlineL357(tw4, var258, var260, null, var247, cast(v04, Float) * 1000.0);
            var tw5: Tweenie = this.tw;
            var var271: Float = (this.riDesc == this.curDesc ? 0.5 : 1.0);
            var v05: Null<Float> = (cast Data.gui.byId.get("ts_speedCursor") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v05 == null) {
                throw "Castle - GUI : there is no float value for " + "ts_speedCursor";
            }
            var var281: (Void -> Dynamic) = () -> this.riDesc.alpha;
            if (var281 == null) {
                var282 = null;
            } else {
                var282 = () -> cast(var281(), Float);
            }
            var var283: ((Dynamic) -> Void) = (_setV) -> this.riDesc.alpha = cast(_setV, Float);
            var284 = var283;
            _tween = Tweenie.inlineL357(tw5, var282, var284, null, var271, cast(v05, Float) * 1000.0);
        }
        var redCross2: HSprite = this.redCross;
        redCross2.posChanged = true;
        redCross2.x = this.curDesc.x + (this.curDesc.wid >> 1);
        redCross2.posChanged = true;
        redCross2.y = this.curDesc.y + (this.curDesc.hei >> 1);
        var redCrossBis2: HSprite = this.redCrossBis;
        redCrossBis2.posChanged = true;
        redCrossBis2.x = offDesc.x + (offDesc.wid >> 1);
        redCrossBis2.posChanged = true;
        redCrossBis2.y = offDesc.y + (offDesc.hei >> 1);
        this.showArrow();
    }

    public function showArrow(): Void {
        var var63: CdInst;
        var var96: (Void -> Float);
        var var33: ((Float) -> Void);
        var var104: (Void -> Float);
        var var106: ((Float) -> Void);
        var offDesc: NewItemDesc;
        var var147: (Void -> Float);
        var var149: ((Float) -> Void);
        var var164: (Void -> Float);
        var var166: ((Float) -> Void);
        if (this.curDesc == null) {
            return;
        }
        var cd2: Cooldown = this.cd;
        var var47: Float = Math.ffloor(ReplaceItemWithDual.tArrow * this.cd.baseFps * 1000.0) / 1000.0;
        var var11: CdInst = cd2._getCdObject(197132288);
        if (var11 == null || !(var47 < var11.frames) || !false) {
            if (var47 <= 0.0) {
                if (var11 != null) {
                    cd2.cdList.remove(var11);
                    var11.frames = 0.0;
                    var11.cb = null;
                    cd2.fastCheck.remove(var11.k);
                }
            } else {
                cd2.fastCheck.set(197132288, true);
                if (var11 != null) {
                    var11.frames = var47;
                } else {
                    cd2.cdList.push(new CdInst(197132288, var47));
                }
            }
            var zzCb2: (Void -> Dynamic) = null;
            if (zzCb2 != null) {
                if (var47 <= 0.0) {
                    (zzCb2 : () -> Dynamic)();
                } else {
                    var63 = cd2._getCdObject(197132288);
                    if (var63 == null) {
                        throw 'cannot bind onComplete(${197132288}): cooldown ${197132288} isn\'t running';
                    }
                    var63.cb = null;
                }
            }
        }
        var m: Int = 15;
        var arrowDown2: HSprite = this.arrowDown;
        arrowDown2.posChanged = true;
        arrowDown2.x = this.curDesc.x + this.curDesc.wid * 0.5;
        var tw2: Tweenie = this.tw;
        var var88: Int = (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m);
        var var91: Int = this.fb.get_innerHeight() >> 1;
        var var95: Float = this.get_pixelScale() * m;
        var var31: (Void -> Dynamic) = () -> this.arrowDown.y;
        if (var31 == null) {
            var96 = null;
        } else {
            var96 = () -> cast(var31(), Float);
        }
        var var32: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0ArrowDown: HSprite = this.arrowDown;
        arg0ArrowDown.posChanged = true;
        arg0ArrowDown.y = cast(_setV, Float);
    };
        var33 = var32;
        var var34: Null<Float> = (var88 : Float);
        var var35: Int = Std.int(var95);
        var var36: TType = TType.TLinear;
        var _tween: Tween = tw2.create_(var96, var33, var34, var91 + var35, var36, ReplaceItemWithDual.tArrow * 1000.0);
        var tw3: Tweenie = this.tw;
        var var103: (Void -> Dynamic) = () -> this.arrowDown.alpha;
        if (var103 == null) {
            var104 = null;
        } else {
            var104 = () -> cast(var103(), Float);
        }
        var var105: ((Dynamic) -> Void) = (_setV) -> this.arrowDown.alpha = cast(_setV, Float);
        var106 = var105;
        _tween = tw3.create_(var104, var106, cast 0, 1.0, TType.TLinear, ReplaceItemWithDual.tArrow * 1000.0);
        if (this.curDesc == this.liDesc) {
            offDesc = this.riDesc;
        } else {
            offDesc = this.liDesc;
        }
        var arrowDownBis2: HSprite = this.arrowDownBis;
        arrowDownBis2.posChanged = true;
        arrowDownBis2.x = offDesc.x + offDesc.wid * 0.5;
        var tw4: Tweenie = this.tw;
        var var137: Int = (this.fb.get_innerHeight() >> 1) - Std.int(this.get_pixelScale() * m);
        var var141: Int = this.fb.get_innerHeight() >> 1;
        var var145: Float = this.get_pixelScale() * m;
        var var146: (Void -> Dynamic) = () -> this.arrowDownBis.y;
        if (var146 == null) {
            var147 = null;
        } else {
            var147 = () -> cast(var146(), Float);
        }
        var var148: ((Dynamic) -> Void) = function(_setV: Dynamic) {
        var arg0ArrowDownBis: HSprite = this.arrowDownBis;
        arg0ArrowDownBis.posChanged = true;
        arg0ArrowDownBis.y = cast(_setV, Float);
    };
        var149 = var148;
        var var151: Null<Float> = (var137 : Float);
        var var152: Int = Std.int(var145);
        var var155: TType = TType.TLinear;
        _tween = tw4.create_(var147, var149, var151, var141 + var152, var155, ReplaceItemWithDual.tArrow * 1000.0);
        var tw5: Tweenie = this.tw;
        var var163: (Void -> Dynamic) = () -> this.arrowDownBis.alpha;
        if (var163 == null) {
            var164 = null;
        } else {
            var164 = () -> cast(var163(), Float);
        }
        var var165: ((Dynamic) -> Void) = (_setV) -> this.arrowDownBis.alpha = cast(_setV, Float);
        var166 = var165;
        _tween = tw5.create_(var164, var166, cast 0, 1.0, TType.TLinear, ReplaceItemWithDual.tArrow * 1000.0);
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
                var zzCb3: (Void -> Dynamic) = null;
                if (zzCb3 != null) {
                    if (var29 <= 0.0) {
                        (zzCb3 : () -> Dynamic)();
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
        var zzSmooth7: Null<Bool> = null;
        if (zzSmooth7 != null) {
            circleLeft.smooth = zzSmooth7;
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
        var zzSmooth8: Null<Bool> = null;
        if (zzSmooth8 != null) {
            circleRight.smooth = zzSmooth8;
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
        this.createChildProcess((__lam0: Pkg_libs_Process) -> __anon_37456(__ClosureCtx_24252.Ctx(this, circleLeft, circleRight), __lam0), (__lam0: Pkg_libs_Process) -> __anon_37457(__ClosureCtx_24242.Ctx(circleLeft, circleRight), __lam0), null);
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

    public override function onResize(): Void {
        var var29: h2d.col.IPoint;
        var var379: Int;
        super.onResize();
        this.fControlLabel.reflow();
        this.niDesc.onResize();
        this.niBisDesc.onResize();
        this.riDesc.onResize();
        this.liDesc.onResize();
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
            var29 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var29.x = -Std.int(line3.pivot.coordX + realX2);
                var29.y = -Std.int(line3.pivot.coordY + realY2);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var29.x = -Std.int(realWid2 * line3.pivot.centerFactorX + realX2);
                    var29.y = -Std.int(realHei2 * line3.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = line3.rawTile.width;
            var rawTileHeight: Float = line3.rawTile.height;
            var29 = new h2d.col.IPoint();
            if (!line3.pivot.isUndefined && !line3.pivot.usingFactor) {
                var29.x = -Std.int(line3.pivot.coordX);
                var29.y = -Std.int(line3.pivot.coordY);
            } else {
                if (!line3.pivot.isUndefined && line3.pivot.usingFactor) {
                    var29.x = -Std.int(rawTileWidth * line3.pivot.centerFactorX);
                    var29.y = -Std.int(rawTileHeight * line3.pivot.centerFactorY);
                }
            }
        }
        line3.rawTile.dx = var29.x;
        line3.rawTile.dy = var29.y;
        var var153: Int = Std.int(hei - line3.rawTile.height * this.line.scaleY) >> 1;
        line5.posChanged = true;
        line5.x = 0.0;
        line5.posChanged = true;
        line5.y = var153;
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
        var arrowDownBis2: HSprite = this.arrowDownBis;
        var pixelScale5: Float = this.get_pixelScale();
        arrowDownBis2.posChanged = true;
        arrowDownBis2.scaleX = pixelScale5;
        arrowDownBis2.posChanged = true;
        arrowDownBis2.scaleY = pixelScale5;
        var arrowLeft2: HSprite = this.arrowLeft;
        var pixelScale6: Float = this.get_pixelScale();
        arrowLeft2.posChanged = true;
        arrowLeft2.scaleX = pixelScale6;
        arrowLeft2.posChanged = true;
        arrowLeft2.scaleY = pixelScale6;
        var arrowRight2: HSprite = this.arrowRight;
        var pixelScale7: Float = this.get_pixelScale();
        arrowRight2.posChanged = true;
        arrowRight2.scaleX = pixelScale7;
        arrowRight2.posChanged = true;
        arrowRight2.scaleY = pixelScale7;
        var arrowRight3: HSprite = this.arrowRight;
        arrowRight3.posChanged = true;
        arrowRight3.scaleX *= -1.0;
        var liDesc2: NewItemDesc = this.liDesc;
        var var203: Float = (wid >> 1) - this.liDesc.wid - Std.int(this.get_pixelScale() * 2.0);
        var var210: Int = Std.int(this.get_pixelScale() * 3.0);
        liDesc2.posChanged = true;
        liDesc2.x = var203;
        liDesc2.posChanged = true;
        liDesc2.y = (hei >> 1) + var210;
        var riDesc2: NewItemDesc = this.riDesc;
        var var222: Int = Std.int(this.get_pixelScale() * 2.0);
        riDesc2.posChanged = true;
        riDesc2.x = (wid >> 1) + var222;
        riDesc2.posChanged = true;
        riDesc2.y = this.liDesc.y;
        var niDesc2: NewItemDesc = this.niDesc;
        var var234: Float = wid - this.niDesc.wid >> 1;
        var var239: Int = (hei >> 1) - this.niDesc.hei;
        var var244: Int = Std.int(this.get_pixelScale() * 3.0);
        niDesc2.posChanged = true;
        niDesc2.x = var234;
        niDesc2.posChanged = true;
        niDesc2.y = var239 - var244;
        var niBisDesc2: NewItemDesc = this.niBisDesc;
        var var255: Float = wid - this.niDesc.wid >> 1;
        var var260: Int = (hei >> 1) - this.niDesc.hei;
        var var265: Int = Std.int(this.get_pixelScale() * 3.0);
        niBisDesc2.posChanged = true;
        niBisDesc2.x = var255;
        niBisDesc2.posChanged = true;
        niBisDesc2.y = var260 - var265;
        this.niBisDesc.set_visible(false);
        var arrowLeft3: HSprite = this.arrowLeft;
        var var293: Float = this.niDesc.x - Std.int(this.get_pixelScale() * 30.0) + Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowLeft3.posChanged = true;
        arrowLeft3.x = var293;
        arrowLeft3.posChanged = true;
        arrowLeft3.y = this.niDesc.y + (this.niDesc.hei >> 1);
        var arrowRight4: HSprite = this.arrowRight;
        var var329: Float = this.niDesc.x + this.niDesc.wid + Std.int(this.get_pixelScale() * 30.0) - Math.cos(this.ftime * 0.1) * Std.int(this.get_pixelScale() * 5.0);
        arrowRight4.posChanged = true;
        arrowRight4.x = var329;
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
        var pixelScale8: Float = this.get_pixelScale();
        selection2.posChanged = true;
        selection2.scaleX = pixelScale8;
        selection2.posChanged = true;
        selection2.scaleY = pixelScale8;
        this.select(this.curDesc, true);
        this.fb.reflow();
        var fb2: FlowBox = this.fb;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var379 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var379 = hxd.Window.getInstance().get_width();
        }
        var var385: Float = Std.int(var379 - wid) >> 1;
        var var392: Int = Std.int(this.fControlLabel.y - hei) >> 1;
        fb2.posChanged = true;
        fb2.x = var385;
        fb2.posChanged = true;
        fb2.y = var392;
    }

    public override function update(): Void {
        var var114: tool.Controller;
        var var137: Int;
        var var145: Bool;
        var var149: Int;
        var var22: Bool;
        var var161: Int;
        var var24: Bool;
        var var171: Bool;
        var controller2: tool.Controller.ControllerAccess;
        var var186: tool.Controller;
        var var214: Int;
        var var224: Bool;
        var var228: Int;
        var var237: Bool;
        var var241: Int;
        var var27: Bool;
        var var251: Bool;
        var controller8: tool.Controller.ControllerAccess;
        var var258: Int;
        var cameraSticks: Array<Int>;
        var rightDeadZone2: Null<Float>;
        var var274: Float;
        var var275: tool.Controller;
        var var278: Int;
        var var287: Bool;
        var var291: Int;
        var var300: Bool;
        var var304: Int;
        var var36: Bool;
        var var13: tool.Controller;
        var var343: Int;
        var var353: Bool;
        var var357: Int;
        var var38: Bool;
        var var369: Int;
        var var40: Bool;
        var var407: Float;
        var var415: tool.Controller;
        var var416: GamePad;
        var var417: Float;
        var var418: Float;
        var var420: Array<Int>;
        var var421: Int;
        var var430: Float;
        var var435: Float;
        var var436: Float;
        var device2: hxd.Pad;
        var var442: Bool;
        var niDesc2: NewItemDesc;
        var var443: Bool;
        var scrollableContent2: h2d.Layers;
        var var454: Float;
        var scrollableContentY: Float;
        var scrollableContent3: h2d.Layers;
        var var465: Float;
        var scrollableContent4: h2d.Layers;
        var niBisDesc2: NewItemDesc;
        var var478: Bool;
        var scrollableContent5: h2d.Layers;
        var var490: Float;
        var scrollableContentY2: Float;
        var scrollableContent6: h2d.Layers;
        var var501: Float;
        var scrollableContent7: h2d.Layers;
        var liDesc2: NewItemDesc;
        var var514: Bool;
        var scrollableContent8: h2d.Layers;
        var var526: Float;
        var scrollableContentY3: Float;
        var scrollableContent9: h2d.Layers;
        var var537: Float;
        var scrollableContent10: h2d.Layers;
        var riDesc2: NewItemDesc;
        var var550: Bool;
        var scrollableContent11: h2d.Layers;
        var var562: Float;
        var scrollableContentY4: Float;
        var scrollableContent12: h2d.Layers;
        var var573: Float;
        var scrollableContent13: h2d.Layers;
        var var596: tool.Controller;
        var var624: Int;
        var var634: Bool;
        var var638: Int;
        var var648: Bool;
        var var652: Int;
        var var662: Bool;
        var var663: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var var678: tool.Controller;
        var var706: Int;
        var var716: Bool;
        var var720: Int;
        var var730: Bool;
        var var734: Int;
        var var744: Bool;
        var var745: Bool;
        var controller10: tool.Controller.ControllerAccess;
        var var755: Int;
        var cameraSticks2: Array<Int>;
        var rightDeadZone3: Null<Float>;
        var var773: Float;
        var var774: tool.Controller;
        var var778: Int;
        var var788: Bool;
        var var792: Int;
        var var802: Bool;
        var var806: Int;
        var var58: Bool;
        var var843: tool.Controller;
        var var847: Int;
        var var857: Bool;
        var var861: Int;
        var var59: Bool;
        var var874: Int;
        var var60: Bool;
        var var914: Float;
        var var922: tool.Controller;
        var var923: GamePad;
        var var925: Float;
        var var926: Float;
        var var932: Array<Int>;
        var var934: Int;
        var var944: Float;
        var var949: Float;
        var var952: Float;
        var device3: hxd.Pad;
        var var958: Bool;
        var niDesc3: NewItemDesc;
        var var961: Bool;
        var scrollableContent14: h2d.Layers;
        var var973: Float;
        var scrollableContentY5: Float;
        var scrollableContent15: h2d.Layers;
        var var984: Float;
        var scrollableContent16: h2d.Layers;
        var niBisDesc3: NewItemDesc;
        var var997: Bool;
        var scrollableContent17: h2d.Layers;
        var var1009: Float;
        var scrollableContentY6: Float;
        var scrollableContent18: h2d.Layers;
        var var1020: Float;
        var scrollableContent19: h2d.Layers;
        var liDesc3: NewItemDesc;
        var var1033: Bool;
        var scrollableContent20: h2d.Layers;
        var var1045: Float;
        var scrollableContentY7: Float;
        var scrollableContent21: h2d.Layers;
        var var1056: Float;
        var scrollableContent22: h2d.Layers;
        var riDesc3: NewItemDesc;
        var var1069: Bool;
        var scrollableContent23: h2d.Layers;
        var var1081: Float;
        var scrollableContentY8: Float;
        var scrollableContent24: h2d.Layers;
        var var1092: Float;
        var scrollableContent25: h2d.Layers;
        var var1115: tool.Controller;
        var var1143: Int;
        var var1153: Bool;
        var var1157: Int;
        var var1167: Bool;
        var var1171: Int;
        var var1181: Bool;
        var var1182: Bool;
        var var1202: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var var1215: tool.Controller;
        var var1243: Int;
        var var1253: Bool;
        var var1257: Int;
        var var1267: Bool;
        var var1271: Int;
        var var1281: Bool;
        var var1282: Bool;
        var var1302: Bool;
        var controller12: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var1350: Int;
        var var1360: Bool;
        var var1364: Int;
        var var1374: Bool;
        var var1378: Int;
        var var70: Bool;
        var var1388: Bool;
        var var1404: Bool;
        var var1406: NewItemDesc;
        var controller13: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var1450: Int;
        var var1460: Bool;
        var var1464: Int;
        var var1474: Bool;
        var var1478: Int;
        var var1488: Bool;
        var var1504: Bool;
        var controller14: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var1552: Int;
        var var1562: Bool;
        var var1566: Int;
        var var1579: Int;
        var var71: Bool;
        var var1608: Bool;
        var tw2: Tweenie;
        var var79: (Void -> Dynamic);
        var var80: (Void -> Float);
        var var81: ((Dynamic) -> Void);
        var var82: ((Float) -> Void);
        var tw3: Tweenie;
        var var1614: (Void -> Dynamic);
        var var1615: (Void -> Float);
        var var1616: ((Dynamic) -> Void);
        var var1617: ((Float) -> Void);
        var fbY: Float;
        var var1623: Int;
        var controller15: tool.Controller.ControllerAccess;
        var var1681: tool.Controller;
        var var1709: Int;
        var var1719: Bool;
        var var1723: Int;
        var var1733: Bool;
        var var1737: Int;
        var var1747: Bool;
        var var1748: Bool;
        var controller5: tool.Controller.ControllerAccess;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var10: String = "";
        var var1769: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var var1776: Int;
        var parent5: tool.Controller;
        var var1816: Int;
        var var1826: Bool;
        var var1830: Int;
        var var1840: Bool;
        var var1844: Int;
        var var103: Bool;
        var var1854: Bool;
        var controller6: tool.Controller.ControllerAccess;
        var parent6: tool.Controller;
        var var1898: Int;
        var var1908: Bool;
        var var1912: Int;
        var var1922: Bool;
        var var1926: Int;
        var var105: Bool;
        var var1936: Bool;
        var tw4: Tweenie;
        var var1951: (Void -> Dynamic);
        var var1952: (Void -> Float);
        var var1953: ((Dynamic) -> Void);
        var var1954: ((Float) -> Void);
        var tw5: Tweenie;
        var var1963: (Void -> Dynamic);
        var var1964: (Void -> Float);
        var var1965: ((Dynamic) -> Void);
        var var1966: ((Float) -> Void);
        var fbY2: Float;
        var var1974: Int;
        super.update();
        if (!this.cd.fastCheck.exists(33554432) && this.controller != null) {
            var controller7: tool.Controller.ControllerAccess = this.controller;
            if (!controller7.manualLock && !controller7.parent.isLocked) {
                if (controller7.parent.exclusiveId != null) {
                    if (controller7.parent.exclusiveId == controller7.id && !(Sys.time() < controller7.parent.suspendTimer)) {
                        var114 = controller7.parent;
                        if (!var114.padIsDown(var114.get_bindings().padA[27]) && !var114.padIsDown(var114.get_bindings().padB[27]) && !var114.padIsDown(var114.get_bindings().padC[27])) {
                            var137 = var114.get_bindings().primary[27];
                            if (var114.mode & tool.Controller.ENABLE_KEY != 0 && var137 >= 0) {
                                var145 = hxd.Key.isDown(var137);
                            } else {
                                var145 = false;
                            }
                            if (!var145) {
                                var149 = var114.get_bindings().secondary[27];
                                if (var114.mode & tool.Controller.ENABLE_KEY != 0 && var149 >= 0) {
                                    var22 = hxd.Key.isDown(var149);
                                } else {
                                    var22 = false;
                                }
                            } else {
                                var22 = true;
                            }
                            if (!var22) {
                                var161 = var114.get_bindings().third[27];
                                if (var114.mode & tool.Controller.ENABLE_KEY != 0 && var161 >= 0) {
                                    var24 = hxd.Key.isDown(var161);
                                } else {
                                    var24 = false;
                                }
                                var171 = var24;
                            } else {
                                var171 = true;
                            }
                        } else {
                            var171 = true;
                        }
                    } else {
                        var171 = false;
                    }
                } else {
                    if (!(Sys.time() < controller7.parent.suspendTimer)) {
                        var114 = controller7.parent;
                        if (!var114.padIsDown(var114.get_bindings().padA[27]) && !var114.padIsDown(var114.get_bindings().padB[27]) && !var114.padIsDown(var114.get_bindings().padC[27])) {
                            var137 = var114.get_bindings().primary[27];
                            if (var114.mode & tool.Controller.ENABLE_KEY != 0 && var137 >= 0) {
                                var145 = hxd.Key.isDown(var137);
                            } else {
                                var145 = false;
                            }
                            if (!var145) {
                                var149 = var114.get_bindings().secondary[27];
                                if (var114.mode & tool.Controller.ENABLE_KEY != 0 && var149 >= 0) {
                                    var22 = hxd.Key.isDown(var149);
                                } else {
                                    var22 = false;
                                }
                            } else {
                                var22 = true;
                            }
                            if (!var22) {
                                var161 = var114.get_bindings().third[27];
                                if (var114.mode & tool.Controller.ENABLE_KEY != 0 && var161 >= 0) {
                                    var24 = hxd.Key.isDown(var161);
                                } else {
                                    var24 = false;
                                }
                                var171 = var24;
                            } else {
                                var171 = true;
                            }
                        } else {
                            var171 = true;
                        }
                    } else {
                        var171 = false;
                    }
                }
            } else {
                var171 = false;
            }
            if (!var171) {
                controller2 = this.controller;
                if (!controller2.manualLock && !controller2.parent.isLocked) {
                    if (controller2.parent.exclusiveId != null) {
                        if (controller2.parent.exclusiveId == controller2.id && !(Sys.time() < controller2.parent.suspendTimer)) {
                            var186 = controller2.parent;
                            if (!var186.padIsDown(var186.get_bindings().padA[12]) && !var186.padIsDown(var186.get_bindings().padB[12]) && !var186.padIsDown(var186.get_bindings().padC[12])) {
                                var214 = var186.get_bindings().primary[12];
                                if (var186.mode & tool.Controller.ENABLE_KEY != 0 && var214 >= 0) {
                                    var224 = hxd.Key.isDown(var214);
                                } else {
                                    var224 = false;
                                }
                                if (!var224) {
                                    var228 = var186.get_bindings().secondary[12];
                                    if (var186.mode & tool.Controller.ENABLE_KEY != 0 && var228 >= 0) {
                                        var237 = hxd.Key.isDown(var228);
                                    } else {
                                        var237 = false;
                                    }
                                } else {
                                    var237 = true;
                                }
                                if (!var237) {
                                    var241 = var186.get_bindings().third[12];
                                    if (var186.mode & tool.Controller.ENABLE_KEY != 0 && var241 >= 0) {
                                        var27 = hxd.Key.isDown(var241);
                                    } else {
                                        var27 = false;
                                    }
                                    var251 = var27;
                                } else {
                                    var251 = true;
                                }
                            } else {
                                var251 = true;
                            }
                        } else {
                            var251 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller2.parent.suspendTimer)) {
                            var186 = controller2.parent;
                            if (!var186.padIsDown(var186.get_bindings().padA[12]) && !var186.padIsDown(var186.get_bindings().padB[12]) && !var186.padIsDown(var186.get_bindings().padC[12])) {
                                var214 = var186.get_bindings().primary[12];
                                if (var186.mode & tool.Controller.ENABLE_KEY != 0 && var214 >= 0) {
                                    var224 = hxd.Key.isDown(var214);
                                } else {
                                    var224 = false;
                                }
                                if (!var224) {
                                    var228 = var186.get_bindings().secondary[12];
                                    if (var186.mode & tool.Controller.ENABLE_KEY != 0 && var228 >= 0) {
                                        var237 = hxd.Key.isDown(var228);
                                    } else {
                                        var237 = false;
                                    }
                                } else {
                                    var237 = true;
                                }
                                if (!var237) {
                                    var241 = var186.get_bindings().third[12];
                                    if (var186.mode & tool.Controller.ENABLE_KEY != 0 && var241 >= 0) {
                                        var27 = hxd.Key.isDown(var241);
                                    } else {
                                        var27 = false;
                                    }
                                    var251 = var27;
                                } else {
                                    var251 = true;
                                }
                            } else {
                                var251 = true;
                            }
                        } else {
                            var251 = false;
                        }
                    }
                } else {
                    var251 = false;
                }
            } else {
                var251 = true;
            }
            if (!var251) {
                controller8 = this.controller;
                var258 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks = controller8.getCameraSticks(true);
                rightDeadZone2 = controller8.rightDeadZone;
                if (!controller8.manualLock && !controller8.parent.isLocked) {
                    if (controller8.parent.exclusiveId != null) {
                        if (controller8.parent.exclusiveId != controller8.id || Sys.time() < controller8.parent.suspendTimer) {
                            var274 = 0.0;
                        } else {
                            var275 = controller8.parent;
                            var278 = var275.get_bindings().primary[31];
                            if (var275.mode & tool.Controller.ENABLE_KEY != 0 && var278 >= 0) {
                                var287 = hxd.Key.isDown(var278);
                            } else {
                                var287 = false;
                            }
                            if (!var287) {
                                var291 = var275.get_bindings().secondary[31];
                                if (var275.mode & tool.Controller.ENABLE_KEY != 0 && var291 >= 0) {
                                    var300 = hxd.Key.isDown(var291);
                                } else {
                                    var300 = false;
                                }
                            } else {
                                var300 = true;
                            }
                            if (!var300) {
                                var304 = var275.get_bindings().third[31];
                                if (var275.mode & tool.Controller.ENABLE_KEY != 0 && var304 >= 0) {
                                    var36 = hxd.Key.isDown(var304);
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = true;
                            }
                            if (!(!var36 && !var275.padIsDown(var275.get_bindings().padA[31]) && !var275.padIsDown(var275.get_bindings().padB[31])) || var275.padIsDown(var275.get_bindings().padC[31])) {
                                var274 = -1.0 * var258;
                            } else {
                                var13 = controller8.parent;
                                var343 = var13.get_bindings().primary[29];
                                if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var343 >= 0) {
                                    var353 = hxd.Key.isDown(var343);
                                } else {
                                    var353 = false;
                                }
                                if (!var353) {
                                    var357 = var13.get_bindings().secondary[29];
                                    if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var357 >= 0) {
                                        var38 = hxd.Key.isDown(var357);
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = true;
                                }
                                if (!var38) {
                                    var369 = var13.get_bindings().third[29];
                                    if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var369 >= 0) {
                                        var40 = hxd.Key.isDown(var369);
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = true;
                                }
                                if (!(!var40 && !var13.padIsDown(var13.get_bindings().padA[29]) && !var13.padIsDown(var13.get_bindings().padB[29])) || var13.padIsDown(var13.get_bindings().padC[29])) {
                                    var274 = 1.0 * var258;
                                } else {
                                    if (controller8.parent.gc == null) {
                                        var274 = 0.0;
                                    } else {
                                        var407 = 0.0;
                                        for (var411 in cameraSticks) {
                                            var415 = controller8.parent;
                                            var416 = var415.gc;
                                            if (rightDeadZone2 == null) {
                                                var417 = -1.0;
                                            } else {
                                                var418 = cast(rightDeadZone2, Float);
                                                var417 = (var418 < 0.0 ? 0.0 : (var418 > 1.0 ? 1.0 : var418));
                                            }
                                            if (var416.device != null) {
                                                var420 = GamePad.MAPPING;
                                                var421 = var420[var411];
                                                if (var421 > -1 && var421 < var416.device.values.length) {
                                                    var430 = var416.device.values[var421];
                                                } else {
                                                    var430 = 0.0;
                                                }
                                                if (var417 < 0.0) {
                                                    var435 = var416.deadZone;
                                                } else {
                                                    var435 = var417;
                                                }
                                                var436 = (-var435 < var430 && var430 < var435 ? 0.0 : var430);
                                            } else {
                                                var436 = 0.0;
                                            }
                                            var407 += var436;
                                        }
                                        var274 = var407 * var258;
                                    }
                                }
                            }
                        }
                    } else {
                        if (Sys.time() < controller8.parent.suspendTimer) {
                            var274 = 0.0;
                        } else {
                            var275 = controller8.parent;
                            var278 = var275.get_bindings().primary[31];
                            if (var275.mode & tool.Controller.ENABLE_KEY != 0 && var278 >= 0) {
                                var287 = hxd.Key.isDown(var278);
                            } else {
                                var287 = false;
                            }
                            if (!var287) {
                                var291 = var275.get_bindings().secondary[31];
                                if (var275.mode & tool.Controller.ENABLE_KEY != 0 && var291 >= 0) {
                                    var300 = hxd.Key.isDown(var291);
                                } else {
                                    var300 = false;
                                }
                            } else {
                                var300 = true;
                            }
                            if (!var300) {
                                var304 = var275.get_bindings().third[31];
                                if (var275.mode & tool.Controller.ENABLE_KEY != 0 && var304 >= 0) {
                                    var36 = hxd.Key.isDown(var304);
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = true;
                            }
                            if (!(!var36 && !var275.padIsDown(var275.get_bindings().padA[31]) && !var275.padIsDown(var275.get_bindings().padB[31])) || var275.padIsDown(var275.get_bindings().padC[31])) {
                                var274 = -1.0 * var258;
                            } else {
                                var13 = controller8.parent;
                                var343 = var13.get_bindings().primary[29];
                                if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var343 >= 0) {
                                    var353 = hxd.Key.isDown(var343);
                                } else {
                                    var353 = false;
                                }
                                if (!var353) {
                                    var357 = var13.get_bindings().secondary[29];
                                    if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var357 >= 0) {
                                        var38 = hxd.Key.isDown(var357);
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = true;
                                }
                                if (!var38) {
                                    var369 = var13.get_bindings().third[29];
                                    if (var13.mode & tool.Controller.ENABLE_KEY != 0 && var369 >= 0) {
                                        var40 = hxd.Key.isDown(var369);
                                    } else {
                                        var40 = false;
                                    }
                                } else {
                                    var40 = true;
                                }
                                if (!(!var40 && !var13.padIsDown(var13.get_bindings().padA[29]) && !var13.padIsDown(var13.get_bindings().padB[29])) || var13.padIsDown(var13.get_bindings().padC[29])) {
                                    var274 = 1.0 * var258;
                                } else {
                                    if (controller8.parent.gc == null) {
                                        var274 = 0.0;
                                    } else {
                                        var407 = 0.0;
                                        for (var411 in cameraSticks) {
                                            var415 = controller8.parent;
                                            var416 = var415.gc;
                                            if (rightDeadZone2 == null) {
                                                var417 = -1.0;
                                            } else {
                                                var418 = cast(rightDeadZone2, Float);
                                                var417 = (var418 < 0.0 ? 0.0 : (var418 > 1.0 ? 1.0 : var418));
                                            }
                                            if (var416.device != null) {
                                                var420 = GamePad.MAPPING;
                                                var421 = var420[var411];
                                                if (var421 > -1 && var421 < var416.device.values.length) {
                                                    device2 = var416.device;
                                                    var430 = var416.device.values[var421];
                                                } else {
                                                    var430 = 0.0;
                                                }
                                                if (var417 < 0.0) {
                                                    var435 = var416.deadZone;
                                                } else {
                                                    var435 = var417;
                                                }
                                                var436 = (-var435 < var430 && var430 < var435 ? 0.0 : var430);
                                            } else {
                                                var436 = 0.0;
                                            }
                                            var407 += var436;
                                        }
                                        var274 = var407 * var258;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    var274 = 0.0;
                }
                var442 = var274 < 0.0;
            } else {
                var442 = true;
            }
            if (var442) {
                niDesc2 = this.niDesc;
                if (niDesc2.scrollableMask == null) {
                    var443 = false;
                } else {
                    var443 = niDesc2.scrollableContentHeight > niDesc2.scrollableMask.height;
                }
                if (var443) {
                    scrollableContent2 = niDesc2.scrollableContent;
                    var454 = scrollableContent2.y - Std.int(niDesc2.get_pixelScale() * 5.0);
                    scrollableContent2.posChanged = true;
                    scrollableContent2.y = var454;
                    scrollableContentY = niDesc2.scrollableContent.y;
                    if (scrollableContentY > 0.0) {
                        scrollableContent3 = niDesc2.scrollableContent;
                        scrollableContent3.posChanged = true;
                        scrollableContent3.y = 0.0;
                    }
                    var465 = niDesc2.scrollableContent.y + niDesc2.scrollableContentHeight;
                    if (var465 < niDesc2.scrollableMask.height) {
                        scrollableContent4 = niDesc2.scrollableContent;
                        scrollableContent4.posChanged = true;
                        scrollableContent4.y = niDesc2.scrollableMask.height - niDesc2.scrollableContentHeight;
                    }
                }
                niBisDesc2 = this.niBisDesc;
                if (niBisDesc2.scrollableMask == null) {
                    var478 = false;
                } else {
                    var478 = niBisDesc2.scrollableContentHeight > niBisDesc2.scrollableMask.height;
                }
                if (var478) {
                    scrollableContent5 = niBisDesc2.scrollableContent;
                    var490 = scrollableContent5.y - Std.int(niBisDesc2.get_pixelScale() * 5.0);
                    scrollableContent5.posChanged = true;
                    scrollableContent5.y = var490;
                    scrollableContentY2 = niBisDesc2.scrollableContent.y;
                    if (scrollableContentY2 > 0.0) {
                        scrollableContent6 = niBisDesc2.scrollableContent;
                        scrollableContent6.posChanged = true;
                        scrollableContent6.y = 0.0;
                    }
                    var501 = niBisDesc2.scrollableContent.y + niBisDesc2.scrollableContentHeight;
                    if (var501 < niBisDesc2.scrollableMask.height) {
                        scrollableContent7 = niBisDesc2.scrollableContent;
                        scrollableContent7.posChanged = true;
                        scrollableContent7.y = niBisDesc2.scrollableMask.height - niBisDesc2.scrollableContentHeight;
                    }
                }
                liDesc2 = this.liDesc;
                if (liDesc2.scrollableMask == null) {
                    var514 = false;
                } else {
                    var514 = liDesc2.scrollableContentHeight > liDesc2.scrollableMask.height;
                }
                if (var514) {
                    scrollableContent8 = liDesc2.scrollableContent;
                    var526 = scrollableContent8.y - Std.int(liDesc2.get_pixelScale() * 5.0);
                    scrollableContent8.posChanged = true;
                    scrollableContent8.y = var526;
                    scrollableContentY3 = liDesc2.scrollableContent.y;
                    if (scrollableContentY3 > 0.0) {
                        scrollableContent9 = liDesc2.scrollableContent;
                        scrollableContent9.posChanged = true;
                        scrollableContent9.y = 0.0;
                    }
                    var537 = liDesc2.scrollableContent.y + liDesc2.scrollableContentHeight;
                    if (var537 < liDesc2.scrollableMask.height) {
                        scrollableContent10 = liDesc2.scrollableContent;
                        scrollableContent10.posChanged = true;
                        scrollableContent10.y = liDesc2.scrollableMask.height - liDesc2.scrollableContentHeight;
                    }
                }
                riDesc2 = this.riDesc;
                if (riDesc2.scrollableMask == null) {
                    var550 = false;
                } else {
                    var550 = riDesc2.scrollableContentHeight > riDesc2.scrollableMask.height;
                }
                if (var550) {
                    scrollableContent11 = riDesc2.scrollableContent;
                    var562 = scrollableContent11.y - Std.int(riDesc2.get_pixelScale() * 5.0);
                    scrollableContent11.posChanged = true;
                    scrollableContent11.y = var562;
                    scrollableContentY4 = riDesc2.scrollableContent.y;
                    if (scrollableContentY4 > 0.0) {
                        scrollableContent12 = riDesc2.scrollableContent;
                        scrollableContent12.posChanged = true;
                        scrollableContent12.y = 0.0;
                    }
                    var573 = riDesc2.scrollableContent.y + riDesc2.scrollableContentHeight;
                    if (var573 < riDesc2.scrollableMask.height) {
                        scrollableContent13 = riDesc2.scrollableContent;
                        scrollableContent13.posChanged = true;
                        scrollableContent13.y = riDesc2.scrollableMask.height - riDesc2.scrollableContentHeight;
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked) {
                if (controller9.parent.exclusiveId != null) {
                    if (controller9.parent.exclusiveId == controller9.id && !(Sys.time() < controller9.parent.suspendTimer)) {
                        var596 = controller9.parent;
                        if (!var596.padIsDown(var596.get_bindings().padA[26]) && !var596.padIsDown(var596.get_bindings().padB[26]) && !var596.padIsDown(var596.get_bindings().padC[26])) {
                            var624 = var596.get_bindings().primary[26];
                            if (var596.mode & tool.Controller.ENABLE_KEY != 0 && var624 >= 0) {
                                var634 = hxd.Key.isDown(var624);
                            } else {
                                var634 = false;
                            }
                            if (!var634) {
                                var638 = var596.get_bindings().secondary[26];
                                if (var596.mode & tool.Controller.ENABLE_KEY != 0 && var638 >= 0) {
                                    var648 = hxd.Key.isDown(var638);
                                } else {
                                    var648 = false;
                                }
                            } else {
                                var648 = true;
                            }
                            if (!var648) {
                                var652 = var596.get_bindings().third[26];
                                if (var596.mode & tool.Controller.ENABLE_KEY != 0 && var652 >= 0) {
                                    var662 = hxd.Key.isDown(var652);
                                } else {
                                    var662 = false;
                                }
                                var663 = var662;
                            } else {
                                var663 = true;
                            }
                        } else {
                            var663 = true;
                        }
                    } else {
                        var663 = false;
                    }
                } else {
                    if (!(Sys.time() < controller9.parent.suspendTimer)) {
                        var596 = controller9.parent;
                        if (!var596.padIsDown(var596.get_bindings().padA[26]) && !var596.padIsDown(var596.get_bindings().padB[26]) && !var596.padIsDown(var596.get_bindings().padC[26])) {
                            var624 = var596.get_bindings().primary[26];
                            if (var596.mode & tool.Controller.ENABLE_KEY != 0 && var624 >= 0) {
                                var634 = hxd.Key.isDown(var624);
                            } else {
                                var634 = false;
                            }
                            if (!var634) {
                                var638 = var596.get_bindings().secondary[26];
                                if (var596.mode & tool.Controller.ENABLE_KEY != 0 && var638 >= 0) {
                                    var648 = hxd.Key.isDown(var638);
                                } else {
                                    var648 = false;
                                }
                            } else {
                                var648 = true;
                            }
                            if (!var648) {
                                var652 = var596.get_bindings().third[26];
                                if (var596.mode & tool.Controller.ENABLE_KEY != 0 && var652 >= 0) {
                                    var662 = hxd.Key.isDown(var652);
                                } else {
                                    var662 = false;
                                }
                                var663 = var662;
                            } else {
                                var663 = true;
                            }
                        } else {
                            var663 = true;
                        }
                    } else {
                        var663 = false;
                    }
                }
            } else {
                var663 = false;
            }
            if (!var663) {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked) {
                    if (controller3.parent.exclusiveId != null) {
                        if (controller3.parent.exclusiveId == controller3.id && !(Sys.time() < controller3.parent.suspendTimer)) {
                            var678 = controller3.parent;
                            if (!var678.padIsDown(var678.get_bindings().padA[10]) && !var678.padIsDown(var678.get_bindings().padB[10]) && !var678.padIsDown(var678.get_bindings().padC[10])) {
                                var706 = var678.get_bindings().primary[10];
                                if (var678.mode & tool.Controller.ENABLE_KEY != 0 && var706 >= 0) {
                                    var716 = hxd.Key.isDown(var706);
                                } else {
                                    var716 = false;
                                }
                                if (!var716) {
                                    var720 = var678.get_bindings().secondary[10];
                                    if (var678.mode & tool.Controller.ENABLE_KEY != 0 && var720 >= 0) {
                                        var730 = hxd.Key.isDown(var720);
                                    } else {
                                        var730 = false;
                                    }
                                } else {
                                    var730 = true;
                                }
                                if (!var730) {
                                    var734 = var678.get_bindings().third[10];
                                    if (var678.mode & tool.Controller.ENABLE_KEY != 0 && var734 >= 0) {
                                        var744 = hxd.Key.isDown(var734);
                                    } else {
                                        var744 = false;
                                    }
                                    var745 = var744;
                                } else {
                                    var745 = true;
                                }
                            } else {
                                var745 = true;
                            }
                        } else {
                            var745 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller3.parent.suspendTimer)) {
                            var678 = controller3.parent;
                            if (!var678.padIsDown(var678.get_bindings().padA[10]) && !var678.padIsDown(var678.get_bindings().padB[10]) && !var678.padIsDown(var678.get_bindings().padC[10])) {
                                var706 = var678.get_bindings().primary[10];
                                if (var678.mode & tool.Controller.ENABLE_KEY != 0 && var706 >= 0) {
                                    var716 = hxd.Key.isDown(var706);
                                } else {
                                    var716 = false;
                                }
                                if (!var716) {
                                    var720 = var678.get_bindings().secondary[10];
                                    if (var678.mode & tool.Controller.ENABLE_KEY != 0 && var720 >= 0) {
                                        var730 = hxd.Key.isDown(var720);
                                    } else {
                                        var730 = false;
                                    }
                                } else {
                                    var730 = true;
                                }
                                if (!var730) {
                                    var734 = var678.get_bindings().third[10];
                                    if (var678.mode & tool.Controller.ENABLE_KEY != 0 && var734 >= 0) {
                                        var744 = hxd.Key.isDown(var734);
                                    } else {
                                        var744 = false;
                                    }
                                    var745 = var744;
                                } else {
                                    var745 = true;
                                }
                            } else {
                                var745 = true;
                            }
                        } else {
                            var745 = false;
                        }
                    }
                } else {
                    var745 = false;
                }
            } else {
                var745 = true;
            }
            if (!var745) {
                controller10 = this.controller;
                var755 = (Main.ME.options.invertCameraMovements ? -1 : 1);
                cameraSticks2 = controller10.getCameraSticks(true);
                rightDeadZone3 = controller10.rightDeadZone;
                if (!controller10.manualLock && !controller10.parent.isLocked) {
                    if (controller10.parent.exclusiveId != null) {
                        if (controller10.parent.exclusiveId != controller10.id || Sys.time() < controller10.parent.suspendTimer) {
                            var773 = 0.0;
                        } else {
                            var774 = controller10.parent;
                            var778 = var774.get_bindings().primary[31];
                            if (var774.mode & tool.Controller.ENABLE_KEY != 0 && var778 >= 0) {
                                var788 = hxd.Key.isDown(var778);
                            } else {
                                var788 = false;
                            }
                            if (!var788) {
                                var792 = var774.get_bindings().secondary[31];
                                if (var774.mode & tool.Controller.ENABLE_KEY != 0 && var792 >= 0) {
                                    var802 = hxd.Key.isDown(var792);
                                } else {
                                    var802 = false;
                                }
                            } else {
                                var802 = true;
                            }
                            if (!var802) {
                                var806 = var774.get_bindings().third[31];
                                if (var774.mode & tool.Controller.ENABLE_KEY != 0 && var806 >= 0) {
                                    var58 = hxd.Key.isDown(var806);
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                            if (!(!var58 && !var774.padIsDown(var774.get_bindings().padA[31]) && !var774.padIsDown(var774.get_bindings().padB[31])) || var774.padIsDown(var774.get_bindings().padC[31])) {
                                var773 = -1.0 * var755;
                            } else {
                                var843 = controller10.parent;
                                var847 = var843.get_bindings().primary[29];
                                if (var843.mode & tool.Controller.ENABLE_KEY != 0 && var847 >= 0) {
                                    var857 = hxd.Key.isDown(var847);
                                } else {
                                    var857 = false;
                                }
                                if (!var857) {
                                    var861 = var843.get_bindings().secondary[29];
                                    if (var843.mode & tool.Controller.ENABLE_KEY != 0 && var861 >= 0) {
                                        var59 = hxd.Key.isDown(var861);
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var874 = var843.get_bindings().third[29];
                                    if (var843.mode & tool.Controller.ENABLE_KEY != 0 && var874 >= 0) {
                                        var60 = hxd.Key.isDown(var874);
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = true;
                                }
                                if (!(!var60 && !var843.padIsDown(var843.get_bindings().padA[29]) && !var843.padIsDown(var843.get_bindings().padB[29])) || var843.padIsDown(var843.get_bindings().padC[29])) {
                                    var773 = 1.0 * var755;
                                } else {
                                    if (controller10.parent.gc == null) {
                                        var773 = 0.0;
                                    } else {
                                        var914 = 0.0;
                                        for (var918 in cameraSticks2) {
                                            var922 = controller10.parent;
                                            var923 = var922.gc;
                                            if (rightDeadZone3 == null) {
                                                var925 = -1.0;
                                            } else {
                                                var926 = cast(rightDeadZone3, Float);
                                                var925 = (var926 < 0.0 ? 0.0 : (var926 > 1.0 ? 1.0 : var926));
                                            }
                                            if (var923.device != null) {
                                                var932 = GamePad.MAPPING;
                                                var934 = var932[var918];
                                                if (var934 > -1 && var934 < var923.device.values.length) {
                                                    var944 = var923.device.values[var934];
                                                } else {
                                                    var944 = 0.0;
                                                }
                                                if (var925 < 0.0) {
                                                    var949 = var923.deadZone;
                                                } else {
                                                    var949 = var925;
                                                }
                                                var952 = (-var949 < var944 && var944 < var949 ? 0.0 : var944);
                                            } else {
                                                var952 = 0.0;
                                            }
                                            var914 += var952;
                                        }
                                        var773 = var914 * var755;
                                    }
                                }
                            }
                        }
                    } else {
                        if (Sys.time() < controller10.parent.suspendTimer) {
                            var773 = 0.0;
                        } else {
                            var774 = controller10.parent;
                            var778 = var774.get_bindings().primary[31];
                            if (var774.mode & tool.Controller.ENABLE_KEY != 0 && var778 >= 0) {
                                var788 = hxd.Key.isDown(var778);
                            } else {
                                var788 = false;
                            }
                            if (!var788) {
                                var792 = var774.get_bindings().secondary[31];
                                if (var774.mode & tool.Controller.ENABLE_KEY != 0 && var792 >= 0) {
                                    var802 = hxd.Key.isDown(var792);
                                } else {
                                    var802 = false;
                                }
                            } else {
                                var802 = true;
                            }
                            if (!var802) {
                                var806 = var774.get_bindings().third[31];
                                if (var774.mode & tool.Controller.ENABLE_KEY != 0 && var806 >= 0) {
                                    var58 = hxd.Key.isDown(var806);
                                } else {
                                    var58 = false;
                                }
                            } else {
                                var58 = true;
                            }
                            if (!(!var58 && !var774.padIsDown(var774.get_bindings().padA[31]) && !var774.padIsDown(var774.get_bindings().padB[31])) || var774.padIsDown(var774.get_bindings().padC[31])) {
                                var773 = -1.0 * var755;
                            } else {
                                var843 = controller10.parent;
                                var847 = var843.get_bindings().primary[29];
                                if (var843.mode & tool.Controller.ENABLE_KEY != 0 && var847 >= 0) {
                                    var857 = hxd.Key.isDown(var847);
                                } else {
                                    var857 = false;
                                }
                                if (!var857) {
                                    var861 = var843.get_bindings().secondary[29];
                                    if (var843.mode & tool.Controller.ENABLE_KEY != 0 && var861 >= 0) {
                                        var59 = hxd.Key.isDown(var861);
                                    } else {
                                        var59 = false;
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var874 = var843.get_bindings().third[29];
                                    if (var843.mode & tool.Controller.ENABLE_KEY != 0 && var874 >= 0) {
                                        var60 = hxd.Key.isDown(var874);
                                    } else {
                                        var60 = false;
                                    }
                                } else {
                                    var60 = true;
                                }
                                if (!(!var60 && !var843.padIsDown(var843.get_bindings().padA[29]) && !var843.padIsDown(var843.get_bindings().padB[29])) || var843.padIsDown(var843.get_bindings().padC[29])) {
                                    var773 = 1.0 * var755;
                                } else {
                                    if (controller10.parent.gc == null) {
                                        var773 = 0.0;
                                    } else {
                                        var914 = 0.0;
                                        for (var918 in cameraSticks2) {
                                            var922 = controller10.parent;
                                            var923 = var922.gc;
                                            if (rightDeadZone3 == null) {
                                                var925 = -1.0;
                                            } else {
                                                var926 = cast(rightDeadZone3, Float);
                                                var925 = (var926 < 0.0 ? 0.0 : (var926 > 1.0 ? 1.0 : var926));
                                            }
                                            if (var923.device != null) {
                                                var932 = GamePad.MAPPING;
                                                var934 = var932[var918];
                                                if (var934 > -1 && var934 < var923.device.values.length) {
                                                    device3 = var923.device;
                                                    var944 = var923.device.values[var934];
                                                } else {
                                                    var944 = 0.0;
                                                }
                                                if (var925 < 0.0) {
                                                    var949 = var923.deadZone;
                                                } else {
                                                    var949 = var925;
                                                }
                                                var952 = (-var949 < var944 && var944 < var949 ? 0.0 : var944);
                                            } else {
                                                var952 = 0.0;
                                            }
                                            var914 += var952;
                                        }
                                        var773 = var914 * var755;
                                    }
                                }
                            }
                        }
                    }
                } else {
                    var773 = 0.0;
                }
                var958 = var773 > 0.0;
            } else {
                var958 = true;
            }
            if (var958) {
                niDesc3 = this.niDesc;
                if (niDesc3.scrollableMask == null) {
                    var961 = false;
                } else {
                    var961 = niDesc3.scrollableContentHeight > niDesc3.scrollableMask.height;
                }
                if (var961) {
                    scrollableContent14 = niDesc3.scrollableContent;
                    var973 = scrollableContent14.y + Std.int(niDesc3.get_pixelScale() * 5.0);
                    scrollableContent14.posChanged = true;
                    scrollableContent14.y = var973;
                    scrollableContentY5 = niDesc3.scrollableContent.y;
                    if (scrollableContentY5 > 0.0) {
                        scrollableContent15 = niDesc3.scrollableContent;
                        scrollableContent15.posChanged = true;
                        scrollableContent15.y = 0.0;
                    }
                    var984 = niDesc3.scrollableContent.y + niDesc3.scrollableContentHeight;
                    if (var984 < niDesc3.scrollableMask.height) {
                        scrollableContent16 = niDesc3.scrollableContent;
                        scrollableContent16.posChanged = true;
                        scrollableContent16.y = niDesc3.scrollableMask.height - niDesc3.scrollableContentHeight;
                    }
                }
                niBisDesc3 = this.niBisDesc;
                if (niBisDesc3.scrollableMask == null) {
                    var997 = false;
                } else {
                    var997 = niBisDesc3.scrollableContentHeight > niBisDesc3.scrollableMask.height;
                }
                if (var997) {
                    scrollableContent17 = niBisDesc3.scrollableContent;
                    var1009 = scrollableContent17.y + Std.int(niBisDesc3.get_pixelScale() * 5.0);
                    scrollableContent17.posChanged = true;
                    scrollableContent17.y = var1009;
                    scrollableContentY6 = niBisDesc3.scrollableContent.y;
                    if (scrollableContentY6 > 0.0) {
                        scrollableContent18 = niBisDesc3.scrollableContent;
                        scrollableContent18.posChanged = true;
                        scrollableContent18.y = 0.0;
                    }
                    var1020 = niBisDesc3.scrollableContent.y + niBisDesc3.scrollableContentHeight;
                    if (var1020 < niBisDesc3.scrollableMask.height) {
                        scrollableContent19 = niBisDesc3.scrollableContent;
                        scrollableContent19.posChanged = true;
                        scrollableContent19.y = niBisDesc3.scrollableMask.height - niBisDesc3.scrollableContentHeight;
                    }
                }
                liDesc3 = this.liDesc;
                if (liDesc3.scrollableMask == null) {
                    var1033 = false;
                } else {
                    var1033 = liDesc3.scrollableContentHeight > liDesc3.scrollableMask.height;
                }
                if (var1033) {
                    scrollableContent20 = liDesc3.scrollableContent;
                    var1045 = scrollableContent20.y + Std.int(liDesc3.get_pixelScale() * 5.0);
                    scrollableContent20.posChanged = true;
                    scrollableContent20.y = var1045;
                    scrollableContentY7 = liDesc3.scrollableContent.y;
                    if (scrollableContentY7 > 0.0) {
                        scrollableContent21 = liDesc3.scrollableContent;
                        scrollableContent21.posChanged = true;
                        scrollableContent21.y = 0.0;
                    }
                    var1056 = liDesc3.scrollableContent.y + liDesc3.scrollableContentHeight;
                    if (var1056 < liDesc3.scrollableMask.height) {
                        scrollableContent22 = liDesc3.scrollableContent;
                        scrollableContent22.posChanged = true;
                        scrollableContent22.y = liDesc3.scrollableMask.height - liDesc3.scrollableContentHeight;
                    }
                }
                riDesc3 = this.riDesc;
                if (riDesc3.scrollableMask == null) {
                    var1069 = false;
                } else {
                    var1069 = riDesc3.scrollableContentHeight > riDesc3.scrollableMask.height;
                }
                if (var1069) {
                    scrollableContent23 = riDesc3.scrollableContent;
                    var1081 = scrollableContent23.y + Std.int(riDesc3.get_pixelScale() * 5.0);
                    scrollableContent23.posChanged = true;
                    scrollableContent23.y = var1081;
                    scrollableContentY8 = riDesc3.scrollableContent.y;
                    if (scrollableContentY8 > 0.0) {
                        scrollableContent24 = riDesc3.scrollableContent;
                        scrollableContent24.posChanged = true;
                        scrollableContent24.y = 0.0;
                    }
                    var1092 = riDesc3.scrollableContent.y + riDesc3.scrollableContentHeight;
                    if (var1092 < riDesc3.scrollableMask.height) {
                        scrollableContent25 = riDesc3.scrollableContent;
                        scrollableContent25.posChanged = true;
                        scrollableContent25.y = riDesc3.scrollableMask.height - riDesc3.scrollableContentHeight;
                    }
                }
            }
            var controller11: tool.Controller.ControllerAccess = this.controller;
            if (!controller11.manualLock && !controller11.parent.isLocked) {
                if (controller11.parent.exclusiveId != null) {
                    if (controller11.parent.exclusiveId == controller11.id && !(Sys.time() < controller11.parent.suspendTimer)) {
                        var1115 = controller11.parent;
                        if (!var1115.padIsPressed(var1115.get_bindings().padA[11]) && !var1115.padIsPressed(var1115.get_bindings().padB[11]) && !var1115.padIsPressed(var1115.get_bindings().padC[11])) {
                            var1143 = var1115.get_bindings().primary[11];
                            if (var1115.mode & tool.Controller.ENABLE_KEY != 0 && var1143 >= 0) {
                                var1153 = hxd.Key.isPressed(var1143);
                            } else {
                                var1153 = false;
                            }
                            if (!var1153) {
                                var1157 = var1115.get_bindings().secondary[11];
                                if (var1115.mode & tool.Controller.ENABLE_KEY != 0 && var1157 >= 0) {
                                    var1167 = hxd.Key.isPressed(var1157);
                                } else {
                                    var1167 = false;
                                }
                            } else {
                                var1167 = true;
                            }
                            if (!var1167) {
                                var1171 = var1115.get_bindings().third[11];
                                if (var1115.mode & tool.Controller.ENABLE_KEY != 0 && var1171 >= 0) {
                                    var1181 = hxd.Key.isPressed(var1171);
                                } else {
                                    var1181 = false;
                                }
                                var1182 = var1181;
                            } else {
                                var1182 = true;
                            }
                        } else {
                            var1182 = true;
                        }
                        var1202 = var1182 || var1115.padIsPressed(var1115.defaultInputsForDir(11)[0]) || var1115.padIsPressed(var1115.defaultInputsForDir(11)[1]);
                    } else {
                        var1202 = false;
                    }
                } else {
                    if (!(Sys.time() < controller11.parent.suspendTimer)) {
                        var1115 = controller11.parent;
                        if (!var1115.padIsPressed(var1115.get_bindings().padA[11]) && !var1115.padIsPressed(var1115.get_bindings().padB[11]) && !var1115.padIsPressed(var1115.get_bindings().padC[11])) {
                            var1143 = var1115.get_bindings().primary[11];
                            if (var1115.mode & tool.Controller.ENABLE_KEY != 0 && var1143 >= 0) {
                                var1153 = hxd.Key.isPressed(var1143);
                            } else {
                                var1153 = false;
                            }
                            if (!var1153) {
                                var1157 = var1115.get_bindings().secondary[11];
                                if (var1115.mode & tool.Controller.ENABLE_KEY != 0 && var1157 >= 0) {
                                    var1167 = hxd.Key.isPressed(var1157);
                                } else {
                                    var1167 = false;
                                }
                            } else {
                                var1167 = true;
                            }
                            if (!var1167) {
                                var1171 = var1115.get_bindings().third[11];
                                if (var1115.mode & tool.Controller.ENABLE_KEY != 0 && var1171 >= 0) {
                                    var1181 = hxd.Key.isPressed(var1171);
                                } else {
                                    var1181 = false;
                                }
                                var1182 = var1181;
                            } else {
                                var1182 = true;
                            }
                        } else {
                            var1182 = true;
                        }
                        var1202 = var1182 || var1115.padIsPressed(var1115.defaultInputsForDir(11)[0]) || var1115.padIsPressed(var1115.defaultInputsForDir(11)[1]);
                    } else {
                        var1202 = false;
                    }
                }
            } else {
                var1202 = false;
            }
            if (!var1202) {
                controller4 = this.controller;
                if (!controller4.manualLock && !controller4.parent.isLocked) {
                    if (controller4.parent.exclusiveId != null) {
                        if (controller4.parent.exclusiveId == controller4.id && !(Sys.time() < controller4.parent.suspendTimer)) {
                            var1215 = controller4.parent;
                            if (!var1215.padIsPressed(var1215.get_bindings().padA[13]) && !var1215.padIsPressed(var1215.get_bindings().padB[13]) && !var1215.padIsPressed(var1215.get_bindings().padC[13])) {
                                var1243 = var1215.get_bindings().primary[13];
                                if (var1215.mode & tool.Controller.ENABLE_KEY != 0 && var1243 >= 0) {
                                    var1253 = hxd.Key.isPressed(var1243);
                                } else {
                                    var1253 = false;
                                }
                                if (!var1253) {
                                    var1257 = var1215.get_bindings().secondary[13];
                                    if (var1215.mode & tool.Controller.ENABLE_KEY != 0 && var1257 >= 0) {
                                        var1267 = hxd.Key.isPressed(var1257);
                                    } else {
                                        var1267 = false;
                                    }
                                } else {
                                    var1267 = true;
                                }
                                if (!var1267) {
                                    var1271 = var1215.get_bindings().third[13];
                                    if (var1215.mode & tool.Controller.ENABLE_KEY != 0 && var1271 >= 0) {
                                        var1281 = hxd.Key.isPressed(var1271);
                                    } else {
                                        var1281 = false;
                                    }
                                    var1282 = var1281;
                                } else {
                                    var1282 = true;
                                }
                            } else {
                                var1282 = true;
                            }
                            var1302 = var1282 || var1215.padIsPressed(var1215.defaultInputsForDir(13)[0]) || var1215.padIsPressed(var1215.defaultInputsForDir(13)[1]);
                        } else {
                            var1302 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller4.parent.suspendTimer)) {
                            var1215 = controller4.parent;
                            if (!var1215.padIsPressed(var1215.get_bindings().padA[13]) && !var1215.padIsPressed(var1215.get_bindings().padB[13]) && !var1215.padIsPressed(var1215.get_bindings().padC[13])) {
                                var1243 = var1215.get_bindings().primary[13];
                                if (var1215.mode & tool.Controller.ENABLE_KEY != 0 && var1243 >= 0) {
                                    var1253 = hxd.Key.isPressed(var1243);
                                } else {
                                    var1253 = false;
                                }
                                if (!var1253) {
                                    var1257 = var1215.get_bindings().secondary[13];
                                    if (var1215.mode & tool.Controller.ENABLE_KEY != 0 && var1257 >= 0) {
                                        var1267 = hxd.Key.isPressed(var1257);
                                    } else {
                                        var1267 = false;
                                    }
                                } else {
                                    var1267 = true;
                                }
                                if (!var1267) {
                                    var1271 = var1215.get_bindings().third[13];
                                    if (var1215.mode & tool.Controller.ENABLE_KEY != 0 && var1271 >= 0) {
                                        var1281 = hxd.Key.isPressed(var1271);
                                    } else {
                                        var1281 = false;
                                    }
                                    var1282 = var1281;
                                } else {
                                    var1282 = true;
                                }
                            } else {
                                var1282 = true;
                            }
                            var1302 = var1282 || var1215.padIsPressed(var1215.defaultInputsForDir(13)[0]) || var1215.padIsPressed(var1215.defaultInputsForDir(13)[1]);
                        } else {
                            var1302 = false;
                        }
                    }
                } else {
                    var1302 = false;
                }
            } else {
                var1302 = true;
            }
            if (var1302) {
                Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound) : hxd.res.Sound), 0.5);
                if (this.curDesc == null) {
                    controller12 = this.controller;
                    if (!controller12.manualLock && !controller12.parent.isLocked && (controller12.parent.exclusiveId == null || controller12.parent.exclusiveId == controller12.id) && !(Sys.time() < controller12.parent.suspendTimer)) {
                        parent2 = controller12.parent;
                        if (!parent2.padIsPressed(parent2.get_bindings().padA[11]) && !parent2.padIsPressed(parent2.get_bindings().padB[11]) && !parent2.padIsPressed(parent2.get_bindings().padC[11])) {
                            var1350 = parent2.get_bindings().primary[11];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1350 >= 0) {
                                var1360 = hxd.Key.isPressed(var1350);
                            } else {
                                var1360 = false;
                            }
                            if (!var1360) {
                                var1364 = parent2.get_bindings().secondary[11];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1364 >= 0) {
                                    var1374 = hxd.Key.isPressed(var1364);
                                } else {
                                    var1374 = false;
                                }
                            } else {
                                var1374 = true;
                            }
                            if (!var1374) {
                                var1378 = parent2.get_bindings().third[11];
                                if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1378 >= 0) {
                                    var70 = hxd.Key.isPressed(var1378);
                                } else {
                                    var70 = false;
                                }
                                var1388 = var70;
                            } else {
                                var1388 = true;
                            }
                        } else {
                            var1388 = true;
                        }
                        if (!var1388) {
                            var70 = parent2.padIsPressed(parent2.defaultInputsForDir(11)[0]);
                            if (!var70) {
                                var70 = parent2.padIsPressed(parent2.defaultInputsForDir(11)[1]);
                            } else {
                                var70 = true;
                            }
                        } else {
                            var70 = true;
                        }
                        var1404 = var70;
                    } else {
                        var1404 = false;
                    }
                    if (var1404) {
                        var1406 = this.liDesc;
                    } else {
                        var1406 = this.riDesc;
                    }
                    this.select(var1406, false);
                } else {
                    if (this.curDesc == this.liDesc) {
                        controller13 = this.controller;
                        if (!controller13.manualLock && !controller13.parent.isLocked && (controller13.parent.exclusiveId == null || controller13.parent.exclusiveId == controller13.id) && !(Sys.time() < controller13.parent.suspendTimer)) {
                            parent3 = controller13.parent;
                            if (!parent3.padIsPressed(parent3.get_bindings().padA[13]) && !parent3.padIsPressed(parent3.get_bindings().padB[13]) && !parent3.padIsPressed(parent3.get_bindings().padC[13])) {
                                var1450 = parent3.get_bindings().primary[13];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1450 >= 0) {
                                    var1460 = hxd.Key.isPressed(var1450);
                                } else {
                                    var1460 = false;
                                }
                                if (!var1460) {
                                    var1464 = parent3.get_bindings().secondary[13];
                                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1464 >= 0) {
                                        var1474 = hxd.Key.isPressed(var1464);
                                    } else {
                                        var1474 = false;
                                    }
                                } else {
                                    var1474 = true;
                                }
                                if (!var1474) {
                                    var1478 = parent3.get_bindings().third[13];
                                    if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1478 >= 0) {
                                        var70 = hxd.Key.isPressed(var1478);
                                    } else {
                                        var70 = false;
                                    }
                                    var1488 = var70;
                                } else {
                                    var1488 = true;
                                }
                            } else {
                                var1488 = true;
                            }
                            if (!var1488) {
                                var70 = parent3.padIsPressed(parent3.defaultInputsForDir(13)[0]);
                                if (!var70) {
                                    var70 = parent3.padIsPressed(parent3.defaultInputsForDir(13)[1]);
                                } else {
                                    var70 = true;
                                }
                            } else {
                                var70 = true;
                            }
                            var1504 = var70;
                        } else {
                            var1504 = false;
                        }
                    } else {
                        var1504 = false;
                    }
                    if (var1504) {
                        this.select(this.riDesc, false);
                    } else {
                        if (this.curDesc == this.riDesc) {
                            controller14 = this.controller;
                            if (!controller14.manualLock && !controller14.parent.isLocked && (controller14.parent.exclusiveId == null || controller14.parent.exclusiveId == controller14.id) && !(Sys.time() < controller14.parent.suspendTimer)) {
                                parent4 = controller14.parent;
                                if (!parent4.padIsPressed(parent4.get_bindings().padA[11]) && !parent4.padIsPressed(parent4.get_bindings().padB[11]) && !parent4.padIsPressed(parent4.get_bindings().padC[11])) {
                                    var1552 = parent4.get_bindings().primary[11];
                                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1552 >= 0) {
                                        var1562 = hxd.Key.isPressed(var1552);
                                    } else {
                                        var1562 = false;
                                    }
                                    if (!var1562) {
                                        var1566 = parent4.get_bindings().secondary[11];
                                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1566 >= 0) {
                                            var70 = hxd.Key.isPressed(var1566);
                                        } else {
                                            var70 = false;
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var1579 = parent4.get_bindings().third[11];
                                        if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1579 >= 0) {
                                            var71 = hxd.Key.isPressed(var1579);
                                        } else {
                                            var71 = false;
                                        }
                                        var70 = var71;
                                    } else {
                                        var70 = true;
                                    }
                                } else {
                                    var70 = true;
                                }
                                var1608 = var70 || parent4.padIsPressed(parent4.defaultInputsForDir(11)[0]) || parent4.padIsPressed(parent4.defaultInputsForDir(11)[1]);
                            } else {
                                var1608 = false;
                            }
                        } else {
                            var1608 = false;
                        }
                        if (var1608) {
                            this.select(this.liDesc, false);
                        } else {
                            if (pr.Game.ME.hero.inventory.canPutInBackpack(this.item)) {
                                this.showUIonDispose = false;
                                SynergyUIHandler.resetIncludedAndExcluded();
                                this.closing = true;
                                tw2 = this.tw;
                                var79 = () -> this.fControlLabel.alpha;
                                if (var79 == null) {
                                    var80 = null;
                                } else {
                                    var80 = () -> cast(var79(), Float);
                                }
                                var81 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                                var82 = var81;
                                tw2.create_(var80, var82, null, 0.0, null, 100.0);
                                tw3 = this.tw;
                                var1614 = () -> this.fb.y;
                                if (var1614 == null) {
                                    var1615 = null;
                                } else {
                                    var1615 = () -> cast(var1614(), Float);
                                }
                                var1616 = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
                                var1617 = var1616;
                                fbY = this.fb.y;
                                if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                                    var1623 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                                } else {
                                    var1623 = hxd.Window.getInstance().get_height();
                                }
                                tw3.create_(var1615, var1617, null, fbY - var1623, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
                                if (pr.Game.ME != null) {
                                    pr.Game.ME.resume();
                                }
                                if (this.controller != null) {
                                    this.controller.dispose();
                                }
                                this.controller = null;
                                this.endCb(false);
                                tool.log.LogUtils.logInformation('Call ReplaceSingleItem, from:{${Std.string(this.source)}}, i:{${Std.string(this.item)}}, old:{${Std.string(pr.Game.ME.hero.inventory.getBackpackWeapon())}}', cast { fileName: "src/ui/ReplaceItemWithDual.hx", lineNumber: 444, className: "ui.ReplaceItemWithDual", methodName: "update" });
                                new ReplaceSingleItem(this.source, this.item, pr.Game.ME.hero.inventory.getBackpackWeapon(), this.endCb, true);
                                return;
                            }
                        }
                    }
                }
            } else {
                controller15 = this.controller;
                if (!controller15.manualLock && !controller15.parent.isLocked) {
                    if (controller15.parent.exclusiveId != null) {
                        if (controller15.parent.exclusiveId == controller15.id && !(Sys.time() < controller15.parent.suspendTimer)) {
                            var1681 = controller15.parent;
                            if (!var1681.padIsPressed(var1681.get_bindings().padA[14]) && !var1681.padIsPressed(var1681.get_bindings().padB[14]) && !var1681.padIsPressed(var1681.get_bindings().padC[14])) {
                                var1709 = var1681.get_bindings().primary[14];
                                if (var1681.mode & tool.Controller.ENABLE_KEY != 0 && var1709 >= 0) {
                                    var1719 = hxd.Key.isPressed(var1709);
                                } else {
                                    var1719 = false;
                                }
                                if (!var1719) {
                                    var1723 = var1681.get_bindings().secondary[14];
                                    if (var1681.mode & tool.Controller.ENABLE_KEY != 0 && var1723 >= 0) {
                                        var1733 = hxd.Key.isPressed(var1723);
                                    } else {
                                        var1733 = false;
                                    }
                                } else {
                                    var1733 = true;
                                }
                                if (!var1733) {
                                    var1737 = var1681.get_bindings().third[14];
                                    if (var1681.mode & tool.Controller.ENABLE_KEY != 0 && var1737 >= 0) {
                                        var1747 = hxd.Key.isPressed(var1737);
                                    } else {
                                        var1747 = false;
                                    }
                                    var1748 = var1747;
                                } else {
                                    var1748 = true;
                                }
                            } else {
                                var1748 = true;
                            }
                        } else {
                            var1748 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller15.parent.suspendTimer)) {
                            var1681 = controller15.parent;
                            if (!var1681.padIsPressed(var1681.get_bindings().padA[14]) && !var1681.padIsPressed(var1681.get_bindings().padB[14]) && !var1681.padIsPressed(var1681.get_bindings().padC[14])) {
                                var1709 = var1681.get_bindings().primary[14];
                                if (var1681.mode & tool.Controller.ENABLE_KEY != 0 && var1709 >= 0) {
                                    var1719 = hxd.Key.isPressed(var1709);
                                } else {
                                    var1719 = false;
                                }
                                if (!var1719) {
                                    var1723 = var1681.get_bindings().secondary[14];
                                    if (var1681.mode & tool.Controller.ENABLE_KEY != 0 && var1723 >= 0) {
                                        var1733 = hxd.Key.isPressed(var1723);
                                    } else {
                                        var1733 = false;
                                    }
                                } else {
                                    var1733 = true;
                                }
                                if (!var1733) {
                                    var1737 = var1681.get_bindings().third[14];
                                    if (var1681.mode & tool.Controller.ENABLE_KEY != 0 && var1737 >= 0) {
                                        var1747 = hxd.Key.isPressed(var1737);
                                    } else {
                                        var1747 = false;
                                    }
                                    var1748 = var1747;
                                } else {
                                    var1748 = true;
                                }
                            } else {
                                var1748 = true;
                            }
                        } else {
                            var1748 = false;
                        }
                    }
                } else {
                    var1748 = false;
                }
                if (var1748) {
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
                            case Weapon(enumParam1998):
                                var10 = enumParam1998;
                            case Active(enumParam1999):
                                var10 = enumParam1999;
                            case Talisman(enumParam2000):
                                var10 = enumParam2000;
                            case BagItem(enumParam2001):
                                var10 = enumParam2001;
                            case __D_Passive:
                                var10 = null;
                            case Consumable(enumParam2002):
                                var10 = enumParam2002;
                            case PreciousLoot(enumParam2003):
                                var10 = enumParam2003;
                            case Meta(enumParam2004):
                                var10 = enumParam2004;
                            case Perk(enumParam2005):
                                var10 = enumParam2005;
                            case Skin(enumParam2006):
                                var10 = enumParam2006;
                            case Head(enumParam2007):
                                var10 = enumParam2007;
                            case Aspect(enumParam2008):
                                var10 = enumParam2008;
                            case BossRushStatueUnlock(enumParam2009):
                                var10 = enumParam2009;
                        }
                        item3._itemData = dataItem.byId.get(var10);
                    }
                    var1769 = item3._itemData;
                    var1776 = (var1769.group != 4 && var1769.group != 5 && var1769.group != 6 ? 21 : 20);
                    if (!controller5.manualLock && !controller5.parent.isLocked && (controller5.parent.exclusiveId == null || controller5.parent.exclusiveId == controller5.id) && !(Sys.time() < controller5.parent.suspendTimer)) {
                        parent5 = controller5.parent;
                        if (!parent5.padIsPressed(parent5.get_bindings().padA[var1776]) && !parent5.padIsPressed(parent5.get_bindings().padB[var1776]) && !parent5.padIsPressed(parent5.get_bindings().padC[var1776])) {
                            var1816 = parent5.get_bindings().primary[var1776];
                            if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1816 >= 0) {
                                var1826 = hxd.Key.isPressed(var1816);
                            } else {
                                var1826 = false;
                            }
                            if (!var1826) {
                                var1830 = parent5.get_bindings().secondary[var1776];
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1830 >= 0) {
                                    var1840 = hxd.Key.isPressed(var1830);
                                } else {
                                    var1840 = false;
                                }
                            } else {
                                var1840 = true;
                            }
                            if (!var1840) {
                                var1844 = parent5.get_bindings().third[var1776];
                                if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1844 >= 0) {
                                    var103 = hxd.Key.isPressed(var1844);
                                } else {
                                    var103 = false;
                                }
                                var1854 = var103;
                            } else {
                                var1854 = true;
                            }
                        } else {
                            var1854 = true;
                        }
                    } else {
                        var1854 = false;
                    }
                    if (var1854) {
                        this.onSwap();
                    } else {
                        controller6 = this.controller;
                        if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                            parent6 = controller6.parent;
                            if (!parent6.padIsPressed(parent6.get_bindings().padA[16]) && !parent6.padIsPressed(parent6.get_bindings().padB[16]) && !parent6.padIsPressed(parent6.get_bindings().padC[16])) {
                                var1898 = parent6.get_bindings().primary[16];
                                if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1898 >= 0) {
                                    var1908 = hxd.Key.isPressed(var1898);
                                } else {
                                    var1908 = false;
                                }
                                if (!var1908) {
                                    var1912 = parent6.get_bindings().secondary[16];
                                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1912 >= 0) {
                                        var1922 = hxd.Key.isPressed(var1912);
                                    } else {
                                        var1922 = false;
                                    }
                                } else {
                                    var1922 = true;
                                }
                                if (!var1922) {
                                    var1926 = parent6.get_bindings().third[16];
                                    if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var1926 >= 0) {
                                        var105 = hxd.Key.isPressed(var1926);
                                    } else {
                                        var105 = false;
                                    }
                                    var1936 = var105;
                                } else {
                                    var1936 = true;
                                }
                            } else {
                                var1936 = true;
                            }
                        } else {
                            var1936 = false;
                        }
                        if (var1936) {
                            Audio.ME.playUIEvent((cast hxd.Res.get_loader().loadCache("sfx/ui/menu_back.wav", hxd.res.Sound) : hxd.res.Sound), null);
                            SynergyUIHandler.resetIncludedAndExcluded();
                            this.closing = true;
                            tw4 = this.tw;
                            var1951 = () -> this.fControlLabel.alpha;
                            if (var1951 == null) {
                                var1952 = null;
                            } else {
                                var1952 = () -> cast(var1951(), Float);
                            }
                            var1953 = (var1) -> this.fControlLabel.alpha = cast(var1, Float);
                            var1954 = var1953;
                            tw4.create_(var1952, var1954, null, 0.0, null, 100.0);
                            tw5 = this.tw;
                            var1963 = () -> this.fb.y;
                            if (var1963 == null) {
                                var1964 = null;
                            } else {
                                var1964 = () -> cast(var1963(), Float);
                            }
                            var1965 = function(var1: Dynamic) {
        var arg0Fb: FlowBox = this.fb;
        arg0Fb.posChanged = true;
        arg0Fb.y = cast(var1, Float);
    };
                            var1966 = var1965;
                            fbY2 = this.fb.y;
                            if (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0) {
                                var1974 = Pkg_libs_Process.CUSTOM_STAGE_HEIGHT;
                            } else {
                                var1974 = hxd.Window.getInstance().get_height();
                            }
                            tw5.create_(var1964, var1966, null, fbY2 - var1974, TType.TBurnIn, 150.0).onEnd = () -> this.destroyed = true;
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

    public static function __anon_37456(arg0: __ClosureCtx_24252, circleLeft: Pkg_libs_Process): Void {
        var var2: HSprite = (switch (arg0) { case __ClosureCtx_24252.Ctx(_, __param, _): __param; });
        var2.alpha -= 0.075 * (switch (arg0) { case __ClosureCtx_24252.Ctx(__param, _, _): __param; }).tmod;
        var var11: HSprite = (switch (arg0) { case __ClosureCtx_24252.Ctx(_, _, __param): __param; });
        var11.alpha -= 0.075 * (switch (arg0) { case __ClosureCtx_24252.Ctx(__param, _, _): __param; }).tmod;
        var var18: HSprite = (switch (arg0) { case __ClosureCtx_24252.Ctx(_, __param, _): __param; });
        var var24: Float = var18.scaleX + 0.1 * (switch (arg0) { case __ClosureCtx_24252.Ctx(__param, _, _): __param; }).tmod;
        var18.posChanged = true;
        var18.scaleX = var24;
        var var25: HSprite = (switch (arg0) { case __ClosureCtx_24252.Ctx(_, __param, _): __param; });
        var var31: Float = var25.scaleY + 0.1 * (switch (arg0) { case __ClosureCtx_24252.Ctx(__param, _, _): __param; }).tmod;
        var25.posChanged = true;
        var25.scaleY = var31;
        var var33: HSprite = (switch (arg0) { case __ClosureCtx_24252.Ctx(_, _, __param): __param; });
        var var39: Float = var33.scaleX + 0.1 * (switch (arg0) { case __ClosureCtx_24252.Ctx(__param, _, _): __param; }).tmod;
        var33.posChanged = true;
        var33.scaleX = var39;
        var var41: HSprite = (switch (arg0) { case __ClosureCtx_24252.Ctx(_, _, __param): __param; });
        var var47: Float = var41.scaleY + 0.1 * (switch (arg0) { case __ClosureCtx_24252.Ctx(__param, _, _): __param; }).tmod;
        var41.posChanged = true;
        var41.scaleY = var47;
        var alpha2: Float = (switch (arg0) { case __ClosureCtx_24252.Ctx(_, __param, _): __param; }).alpha;
        if (!(0.0 >= alpha2)) {
            var alpha3: Float = (switch (arg0) { case __ClosureCtx_24252.Ctx(_, _, __param): __param; }).alpha;
            if (alpha3 <= 0.0) {
                circleLeft.destroyed = true;
            }
        } else {
            circleLeft.destroyed = true;
        }
    }

    public static function __anon_37457(cp: __ClosureCtx_24242, circleLeft: Pkg_libs_Process): Void {
        if ((switch (cp) { case __ClosureCtx_24242.Ctx(__param, _): __param; }) != null && (switch (cp) { case __ClosureCtx_24242.Ctx(__param, _): __param; }).parent != null) {
            (switch (cp) { case __ClosureCtx_24242.Ctx(__param, _): __param; }).parent.removeChild((switch (cp) { case __ClosureCtx_24242.Ctx(__param, _): __param; }));
        }
        if ((switch (cp) { case __ClosureCtx_24242.Ctx(_, __param): __param; }) != null && (switch (cp) { case __ClosureCtx_24242.Ctx(_, __param): __param; }).parent != null) {
            (switch (cp) { case __ClosureCtx_24242.Ctx(_, __param): __param; }).parent.removeChild((switch (cp) { case __ClosureCtx_24242.Ctx(_, __param): __param; }));
        }
    }
}
