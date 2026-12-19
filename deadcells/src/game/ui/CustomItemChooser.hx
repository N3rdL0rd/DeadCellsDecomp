// This file has been completely decompiled.
package ui;

import ui.CustomGame;
import libs.Process as Pkg_libs_Process;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.ControlLabel;
import ui.FlowBox;
import ui.NewItemDesc;
import ui.Process;
import ui.Text;
import ui.UIBox;
import ui.hud.Skill;
import ui.icon.Icon;

enum __ClosureCtx_23891 {
    Ctx(arg0: CustomItemChooser, arg1: h2d.Drawable);
}

class CustomItemChooser extends Process {
    public var blackBG: HSprite;
    public var controller: tool.Controller.ControllerAccess;
    public var title: Text;
    public var wrapperItem: h2d.Object<Dynamic>;
    public var mask: h2d.Mask;
    public var inter: h2d.Interactive;
    public var boxScroller: UIBox;
    public var sliderScroller: HSprite;
    public var items: Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var ii: tool.InventItem; }>;
    public var fbItems: FlowBox;
    public var itemDesc: NewItemDesc;
    public var flowHelp: h2d.Flow;
    public var equipmentFlow: h2d.Flow;
    public var lWeapon: Skill;
    public var rWeapon: Skill;
    public var lSkill: Skill;
    public var rSkill: Skill;
    public var wid: Int;
    public var hei: Int;
    public var cg: CustomGame;
    public var arItemGroups: Array<Int>;
    public var curGroup: Int;
    public var curForgeLevel: Int;
    public var curX: Int;
    public var curY: Int;
    public var curSkillSelected: Skill;
    public var curSkillArrow: HSprite;
    public var dualSkillArrow: HSprite;
    public var selectionSG: h2d.TileGroup.ScaleGrid;

    public function new(cg: CustomGame) {
        this.arItemGroups = [4, 5, 6, 0, 1, 3];
        super(Main.ME);
        this.cg = cg;
        this.curGroup = this.arItemGroups[0];
        super.createRootInLayers(this.parent.root, Const.ROOT_DP_MENU);
        this.controller = Boot.ME.controller.createAccess("CustomItemChooser", true);
        this.curForgeLevel = 0;
        if (cg != null) {
            cg.blur();
        }
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite");
        var zzParent0: h2d.Object<Dynamic> = null;
        if (zzParent0 != null) {
            zzParent0.addChild(hSprite);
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
        this.blackBG = hSprite;
        var blackBGColor: h3d.Vector = this.blackBG.color;
        var var34: Null<Float> = 1.0;
        if (var34 == null) {
            var34 = 1.0;
        }
        var var5: Int = Std.int(cast(var34, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (var5 >> 16 & 255) / 255.0;
        blackBGColor.y = (var5 >> 8 & 255) / 255.0;
        blackBGColor.z = (var5 & 255) / 255.0;
        blackBGColor.w = (var5 >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.85;
        this.title = new Text(null, false, true);
        this.root.addChildAt(this.title, 1);
        this.fbItems = FlowBox.createBoxValidation(null, cast 5, cast 5, false, null);
        this.fbItems.set_verticalAlign(h2d.FlowAlign.Middle);
        this.fbItems.set_horizontalAlign(h2d.FlowAlign.Middle);
        this.root.addChildAt(this.fbItems, 1);
        this.selectionSG = new h2d.TileGroup.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.root.addChildAt(this.selectionSG, 2);
        var ii: tool.InventItem;
        this.items = ([] : Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var ii: tool.InventItem; }>);
        this.mask = new h2d.Mask(0, 0, null);
        this.root.addChildAt(this.mask, 3);
        this.wrapperItem = new h2d.Object<Dynamic>(null);
        this.mask.addChildAt(this.wrapperItem, 1);
        this.inter = new h2d.Interactive(this.mask.width, this.mask.height, this.mask, null);
        this.inter.propagateEvents = true;
        this.inter.onWheel = function(e: hxd.Event) {
        if (this.controller == null) {
            return;
        }
        var arg0Controller: tool.Controller.ControllerAccess = this.controller;
        if (arg0Controller.parent.exclusiveId != arg0Controller.id) {
            return;
        }
        if (e.wheelDelta < 0.0) {
            this.selectItem(0, -1);
        } else {
            if (e.wheelDelta > 0.0) {
                this.selectItem(0, 1);
            }
        }
    };
        this.boxScroller = UIBox.drawBoxMain(0.0, 0.0, 0, 0, 856613, null);
        this.mask.addChild(this.boxScroller);
        var var192: Null<Float> = 0.5;
        var var194: Null<Float> = 0.5;
        var mask2: h2d.Mask = this.mask;
        if (var194 == null) {
            var194 = 0.0;
        }
        if (var192 == null) {
            var192 = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "sliderButtonOff");
        if (mask2 != null) {
            mask2.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var192, Float);
        pivot3.centerFactorY = cast(var194, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        var zzSmooth1: Null<Bool> = null;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite2;
        this.showGroup();
        this.itemDesc = new NewItemDesc(this, null, -1.0, null);
        this.root.addChildAt(this.itemDesc, 1);
        this.equipmentFlow = new h2d.Flow(null);
        this.root.addChildAt(this.equipmentFlow, 1);
        this.lWeapon = new Skill(2, this.equipmentFlow);
        var i: Int;
        if (cg.cgData.forcedLeftWeapon != null) {
            ii = tool.InventItem.fromItem(cg.cgData.forcedLeftWeapon.id, null);
            i = 0;
            var forcedLeftWeaponForgeLevel: Int = cg.cgData.forcedLeftWeapon.forgeLevel;
            while (i < forcedLeftWeaponForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
            this.lWeapon.useItem(ii);
        }
        var lWeapon3: Skill = this.lWeapon;
        var var241: Float = Skill.ICONBG_SIZE + (lWeapon3.mainBg == null ? 0 : 2);
        var var244: Int = Std.int(lWeapon3.get_pixelScale() * var241);
        var lWeapon2: Skill = this.lWeapon;
        var var246: Int = Skill.ICONBG_SIZE;
        var var71: Int = (lWeapon2.mainBg == null ? 0 : 12);
        var var250: Float = lWeapon2.get_pixelScale() * (var246 + var71);
        var var251: Int = Std.int(var250);
        var inter: h2d.Interactive = new h2d.Interactive(var244, var251, this.lWeapon, null);
        inter.onMove = function(e: hxd.Event) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var var16: Bool;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam39):
                        var13 = enumParam39;
                    case Active(enumParam40):
                        var13 = enumParam40;
                    case Talisman(enumParam41):
                        var13 = enumParam41;
                    case BagItem(enumParam42):
                        var13 = enumParam42;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam43):
                        var13 = enumParam43;
                    case PreciousLoot(enumParam44):
                        var13 = enumParam44;
                    case Meta(enumParam45):
                        var13 = enumParam45;
                    case Perk(enumParam46):
                        var13 = enumParam46;
                    case Skin(enumParam47):
                        var13 = enumParam47;
                    case Head(enumParam48):
                        var13 = enumParam48;
                    case Aspect(enumParam49):
                        var13 = enumParam49;
                    case BossRushStatueUnlock(enumParam50):
                        var13 = enumParam50;
                }
                ii2._itemData = dataItem.byId.get(var13);
            }
            var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var16 = var31.group == 4 || var31.group == 5 || var31.group == 6;
        } else {
            var16 = false;
        }
        if (var16) {
            this.curSkillSelected = this.lWeapon;
        }
    };
        inter.onClick = function(e: hxd.Event) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        var var15: String = "";
        var var19: Bool;
        var ii3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var136: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var ii4: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var171: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var183: Skill;
        var var146: Skill;
        var curSkillSelectedIi: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var207: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var217: Bool;
        var arg0CurSkillSelected: Skill;
        var var34: Skill;
        var curSkillSelectedIi2: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var262: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var272: Bool;
        var arg0CurSkillSelected2: Skill;
        var rWeapon3: Skill;
        var curSkillSelectedIi3: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var lSkill3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var329: Bool;
        var arg0CurSkillSelected3: Skill;
        var var331: Skill;
        var var43: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var50: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var51: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var52: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get2: String;
        var var54: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var416: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var432: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get3: String;
        var var455: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var475: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var495: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var511: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var527: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get4: String;
        var var550: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var559: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var573: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var589: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get5: String;
        var var612: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var617: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var iiKind2: tool.InventItemKind;
        var upgradeLevel: Int;
        var iiKind3: tool.InventItemKind;
        var upgradeLevel2: Int;
        var iiKind4: tool.InventItemKind;
        var upgradeLevel3: Int;
        var iiKind5: tool.InventItemKind;
        var upgradeLevel4: Int;
        var ii5: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var777: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var790: Skill;
        var ii6: tool.InventItem;
        var ii7: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var clone2: tool.InventItem;
        var kind10: tool.InventItemKind;
        var upgradeLevel5: Int;
        var kind11: tool.InventItemKind;
        var upgradeLevel6: Int;
        var var865: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var885: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var901: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var917: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get6: String;
        var var940: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var963: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var979: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get7: String;
        var var1002: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(var14):
                        var16 = var14;
                        var15 = var14;
                    case Active(var61):
                        var16 = var61;
                        var15 = var61;
                    case Talisman(var62):
                        var16 = var62;
                        var15 = var62;
                    case BagItem(var63):
                        var16 = var63;
                        var15 = var63;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(var65):
                        var16 = var65;
                        var15 = var65;
                    case PreciousLoot(var66):
                        var16 = var66;
                        var15 = var66;
                    case Meta(var67):
                        var16 = var67;
                        var15 = var67;
                    case Perk(var68):
                        var16 = var68;
                        var15 = var68;
                    case Skin(var69):
                        var16 = var69;
                        var15 = var69;
                    case Head(var70):
                        var16 = var70;
                        var15 = var70;
                    case Aspect(var71):
                        var16 = var71;
                        var15 = var71;
                    case BossRushStatueUnlock(var72):
                        var16 = var72;
                        var15 = var72;
                }
                ii2._itemData = dataItem.byId.get(var15);
            }
            var var74: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var19 = var74.group == 4 || var74.group == 5 || var74.group == 6;
        } else {
            var19 = false;
        }
        if (var19) {
            var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
            var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
            switch (iiKind) {
                case Weapon(var87):
                    var16 = var87;
                    var15 = var87;
                case Active(var88):
                    var16 = var88;
                    var15 = var88;
                case Talisman(var89):
                    var16 = var89;
                    var15 = var89;
                case BagItem(var90):
                    var16 = var90;
                    var15 = var90;
                case __D_Passive:
                    var15 = null;
                case Consumable(var92):
                    var16 = var92;
                    var15 = var92;
                case PreciousLoot(lSkill2):
                    var16 = lSkill2;
                    var15 = lSkill2;
                case Meta(var94):
                    var16 = var94;
                    var15 = var94;
                case Perk(var95):
                    var16 = var95;
                    var15 = var95;
                case Skin(var96):
                    var16 = var96;
                    var15 = var96;
                case Head(var97):
                    var16 = var97;
                    var15 = var97;
                case Aspect(var98):
                    var16 = var98;
                    var15 = var98;
                case BossRushStatueUnlock(var99):
                    var16 = var99;
                    var15 = var99;
            }
            if (!userItemMeta.hasUnlockedItem(var15)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            } else {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                if (this.curSkillSelected == null) {
                    ii3 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii3._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii3.kind;
                        switch (kind3) {
                            case Weapon(enumParam1022):
                                var16 = enumParam1022;
                            case Active(enumParam1023):
                                var16 = enumParam1023;
                            case Talisman(enumParam1024):
                                var16 = enumParam1024;
                            case BagItem(enumParam1025):
                                var16 = enumParam1025;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1026):
                                var16 = enumParam1026;
                            case PreciousLoot(enumParam1027):
                                var16 = enumParam1027;
                            case Meta(enumParam1028):
                                var16 = enumParam1028;
                            case Perk(enumParam1029):
                                var16 = enumParam1029;
                            case Skin(enumParam1030):
                                var16 = enumParam1030;
                            case Head(enumParam1031):
                                var16 = enumParam1031;
                            case Aspect(enumParam1032):
                                var16 = enumParam1032;
                            case BossRushStatueUnlock(enumParam1033):
                                var16 = enumParam1033;
                        }
                        ii3._itemData = dataItem2.byId.get(var16);
                    }
                    var136 = (cast ii3._itemData);
                    if (var136.group != 4 && var136.group != 5 && var136.group != 6) {
                        ii4 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii4._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = ii4.kind;
                            switch (kind4) {
                                case Weapon(enumParam1034):
                                    var16 = enumParam1034;
                                case Active(enumParam1035):
                                    var16 = enumParam1035;
                                case Talisman(enumParam1036):
                                    var16 = enumParam1036;
                                case BagItem(enumParam1037):
                                    var16 = enumParam1037;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1038):
                                    var16 = enumParam1038;
                                case PreciousLoot(enumParam1039):
                                    var16 = enumParam1039;
                                case Meta(enumParam1040):
                                    var16 = enumParam1040;
                                case Perk(enumParam1041):
                                    var16 = enumParam1041;
                                case Skin(enumParam1042):
                                    var16 = enumParam1042;
                                case Head(enumParam1043):
                                    var16 = enumParam1043;
                                case Aspect(enumParam1044):
                                    var16 = enumParam1044;
                                case BossRushStatueUnlock(enumParam1045):
                                    var16 = enumParam1045;
                            }
                            ii4._itemData = dataItem3.byId.get(var16);
                        }
                        var171 = (cast ii4._itemData);
                        if (var171.group == 0 || var171.group == 1 || var171.group == 2 || var171.group == 3) {
                            if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                var183 = this.rSkill;
                            } else {
                                var183 = this.lSkill;
                            }
                            this.curSkillSelected = var183;
                        }
                    } else {
                        if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                            var146 = this.rWeapon;
                        } else {
                            var146 = this.lWeapon;
                        }
                        this.curSkillSelected = var146;
                    }
                } else {
                    curSkillSelectedIi = this.curSkillSelected.ii;
                    if (curSkillSelectedIi != null) {
                        if (curSkillSelectedIi._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = curSkillSelectedIi.kind;
                            switch (kind5) {
                                case Weapon(enumParam1046):
                                    var16 = enumParam1046;
                                case Active(enumParam1047):
                                    var16 = enumParam1047;
                                case Talisman(enumParam1048):
                                    var16 = enumParam1048;
                                case BagItem(enumParam1049):
                                    var16 = enumParam1049;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1050):
                                    var16 = enumParam1050;
                                case PreciousLoot(enumParam1051):
                                    var16 = enumParam1051;
                                case Meta(enumParam1052):
                                    var16 = enumParam1052;
                                case Perk(enumParam1053):
                                    var16 = enumParam1053;
                                case Skin(enumParam1054):
                                    var16 = enumParam1054;
                                case Head(enumParam1055):
                                    var16 = enumParam1055;
                                case Aspect(enumParam1056):
                                    var16 = enumParam1056;
                                case BossRushStatueUnlock(enumParam1057):
                                    var16 = enumParam1057;
                            }
                            curSkillSelectedIi._itemData = dataItem4.byId.get(var16);
                        }
                        var207 = (cast curSkillSelectedIi._itemData);
                        var217 = (var207.group == 4 || var207.group == 5 || var207.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                    } else {
                        var217 = false;
                    }
                    if (var217) {
                        arg0CurSkillSelected = this.curSkillSelected;
                        if (arg0CurSkillSelected == this.lWeapon) {
                            var34 = this.rWeapon;
                        } else {
                            var34 = this.lWeapon;
                        }
                        this.curSkillSelected = var34;
                        curSkillSelectedIi2 = this.curSkillSelected.ii;
                        this.curSkillSelected.useItem(null);
                        if (this.curSkillSelected == this.lWeapon) {
                            this.cg.cgData.forcedLeftWeapon = null;
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            this.cg.cgData.forcedRightWeapon = null;
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            this.cg.cgData.forcedLeftSkill = null;
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            this.cg.cgData.forcedRightSkill = null;
                        }
                        if (curSkillSelectedIi2 != null) {
                            if (curSkillSelectedIi2._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = curSkillSelectedIi2.kind;
                                switch (kind6) {
                                    case Weapon(enumParam1058):
                                        var16 = enumParam1058;
                                    case Active(enumParam1059):
                                        var16 = enumParam1059;
                                    case Talisman(enumParam1060):
                                        var16 = enumParam1060;
                                    case BagItem(enumParam1061):
                                        var16 = enumParam1061;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam1062):
                                        var16 = enumParam1062;
                                    case PreciousLoot(enumParam1063):
                                        var16 = enumParam1063;
                                    case Meta(enumParam1064):
                                        var16 = enumParam1064;
                                    case Perk(enumParam1065):
                                        var16 = enumParam1065;
                                    case Skin(enumParam1066):
                                        var16 = enumParam1066;
                                    case Head(enumParam1067):
                                        var16 = enumParam1067;
                                    case Aspect(enumParam1068):
                                        var16 = enumParam1068;
                                    case BossRushStatueUnlock(enumParam1069):
                                        var16 = enumParam1069;
                                }
                                curSkillSelectedIi2._itemData = dataItem5.byId.get(var16);
                            }
                            var262 = (cast curSkillSelectedIi2._itemData);
                            var272 = (var262.group == 4 || var262.group == 5 || var262.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                        } else {
                            var272 = false;
                        }
                        if (var272) {
                            arg0CurSkillSelected2 = this.curSkillSelected;
                            if (arg0CurSkillSelected2 == this.lWeapon) {
                                rWeapon3 = this.rWeapon;
                            } else {
                                rWeapon3 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon3;
                            curSkillSelectedIi3 = this.curSkillSelected.ii;
                            this.curSkillSelected.useItem(null);
                            if (this.curSkillSelected == this.lWeapon) {
                                this.cg.cgData.forcedLeftWeapon = null;
                            }
                            if (this.curSkillSelected == this.rWeapon) {
                                this.cg.cgData.forcedRightWeapon = null;
                            }
                            if (this.curSkillSelected == this.lSkill) {
                                this.cg.cgData.forcedLeftSkill = null;
                            }
                            if (this.curSkillSelected == this.rSkill) {
                                this.cg.cgData.forcedRightSkill = null;
                            }
                            if (curSkillSelectedIi3 != null) {
                                if (curSkillSelectedIi3._itemData == null) {
                                    dataItem6 = Data.item;
                                    kind7 = curSkillSelectedIi3.kind;
                                    switch (kind7) {
                                        case Weapon(enumParam1070):
                                            var16 = enumParam1070;
                                        case Active(enumParam1071):
                                            var16 = enumParam1071;
                                        case Talisman(enumParam1072):
                                            var16 = enumParam1072;
                                        case BagItem(enumParam1073):
                                            var16 = enumParam1073;
                                        case __D_Passive:
                                            var16 = null;
                                        case Consumable(enumParam1074):
                                            var16 = enumParam1074;
                                        case PreciousLoot(enumParam1075):
                                            var16 = enumParam1075;
                                        case Meta(enumParam1076):
                                            var16 = enumParam1076;
                                        case Perk(enumParam1077):
                                            var16 = enumParam1077;
                                        case Skin(enumParam1078):
                                            var16 = enumParam1078;
                                        case Head(enumParam1079):
                                            var16 = enumParam1079;
                                        case Aspect(enumParam1080):
                                            var16 = enumParam1080;
                                        case BossRushStatueUnlock(enumParam1081):
                                            var16 = enumParam1081;
                                    }
                                    curSkillSelectedIi3._itemData = dataItem6.byId.get(var16);
                                }
                                lSkill3 = (cast curSkillSelectedIi3._itemData);
                                var329 = (lSkill3.group == 4 || lSkill3.group == 5 || lSkill3.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                            } else {
                                var329 = false;
                            }
                            if (var329) {
                                arg0CurSkillSelected3 = this.curSkillSelected;
                                if (arg0CurSkillSelected3 == this.lWeapon) {
                                    var331 = this.rWeapon;
                                } else {
                                    var331 = this.lWeapon;
                                }
                                this.curSkillSelected = var331;
                                this.onReset();
                                this.curSkillSelected = arg0CurSkillSelected3;
                            }
                            if (this.curSkillSelected == null) {
                                var43 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                                var50 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                                var51 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                                var52 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                                get2 = Lang.t.get("Retour", null);
                                var54 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                var54[0] = cast var43;
                                var54[1] = cast var50;
                                var54[2] = cast var51;
                                var54[3] = cast var52;
                                var54[4] = cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var54));
                            } else {
                                var416 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                                var432 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                                get3 = Lang.t.get("Retour", null);
                                var455 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                var455[0] = cast var416;
                                var455[1] = cast var432;
                                var455[2] = cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var455));
                            }
                            this.curSkillSelected = arg0CurSkillSelected2;
                        }
                        if (this.curSkillSelected == null) {
                            var475 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                            var495 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                            var511 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                            var527 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                            get4 = Lang.t.get("Retour", null);
                            var550 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            var550[0] = cast var475;
                            var550[1] = cast var495;
                            var550[2] = cast var511;
                            var550[3] = cast var527;
                            var559 = cast {};
                            var559.acts = [16];
                            var16 = get4;
                            var559.label = get4;
                            var559.cond = null;
                            var550[4] = cast var559;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var550));
                        } else {
                            var573 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                            var589 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                            get5 = Lang.t.get("Retour", null);
                            var612 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            var612[0] = cast var573;
                            var612[1] = cast var589;
                            var617 = cast {};
                            var617.acts = [16];
                            var16 = get5;
                            var617.label = get5;
                            var617.cond = null;
                            var612[2] = cast var617;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var612));
                        }
                        this.curSkillSelected = arg0CurSkillSelected;
                    }
                    this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                    if (this.curSkillSelected == this.lWeapon) {
                        iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind2) {
                            case Weapon(enumParam1082):
                                var16 = enumParam1082;
                            case Active(enumParam1083):
                                var16 = enumParam1083;
                            case Talisman(enumParam1084):
                                var16 = enumParam1084;
                            case BagItem(enumParam1085):
                                var16 = enumParam1085;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1086):
                                var16 = enumParam1086;
                            case PreciousLoot(enumParam1087):
                                var16 = enumParam1087;
                            case Meta(enumParam1088):
                                var16 = enumParam1088;
                            case Perk(enumParam1089):
                                var16 = enumParam1089;
                            case Skin(enumParam1090):
                                var16 = enumParam1090;
                            case Head(enumParam1091):
                                var16 = enumParam1091;
                            case Aspect(enumParam1092):
                                var16 = enumParam1092;
                            case BossRushStatueUnlock(enumParam1093):
                                var16 = enumParam1093;
                        }
                        upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftWeapon = { id: var16, forgeLevel: upgradeLevel };
                    }
                    if (this.curSkillSelected == this.rWeapon) {
                        iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind3) {
                            case Weapon(enumParam1094):
                                var16 = enumParam1094;
                            case Active(enumParam1095):
                                var16 = enumParam1095;
                            case Talisman(enumParam1096):
                                var16 = enumParam1096;
                            case BagItem(enumParam1097):
                                var16 = enumParam1097;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1098):
                                var16 = enumParam1098;
                            case PreciousLoot(enumParam1099):
                                var16 = enumParam1099;
                            case Meta(enumParam1100):
                                var16 = enumParam1100;
                            case Perk(enumParam1101):
                                var16 = enumParam1101;
                            case Skin(enumParam1102):
                                var16 = enumParam1102;
                            case Head(enumParam1103):
                                var16 = enumParam1103;
                            case Aspect(enumParam1104):
                                var16 = enumParam1104;
                            case BossRushStatueUnlock(enumParam1105):
                                var16 = enumParam1105;
                        }
                        upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightWeapon = { id: var16, forgeLevel: upgradeLevel2 };
                    }
                    if (this.curSkillSelected == this.lSkill) {
                        iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind4) {
                            case Weapon(enumParam1106):
                                var16 = enumParam1106;
                            case Active(enumParam1107):
                                var16 = enumParam1107;
                            case Talisman(enumParam1108):
                                var16 = enumParam1108;
                            case BagItem(enumParam1109):
                                var16 = enumParam1109;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1110):
                                var16 = enumParam1110;
                            case PreciousLoot(enumParam1111):
                                var16 = enumParam1111;
                            case Meta(enumParam1112):
                                var16 = enumParam1112;
                            case Perk(enumParam1113):
                                var16 = enumParam1113;
                            case Skin(enumParam1114):
                                var16 = enumParam1114;
                            case Head(enumParam1115):
                                var16 = enumParam1115;
                            case Aspect(enumParam1116):
                                var16 = enumParam1116;
                            case BossRushStatueUnlock(enumParam1117):
                                var16 = enumParam1117;
                        }
                        upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftSkill = { id: var16, forgeLevel: upgradeLevel3 };
                    }
                    if (this.curSkillSelected == this.rSkill) {
                        iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind5) {
                            case Weapon(enumParam1118):
                                var16 = enumParam1118;
                            case Active(enumParam1119):
                                var16 = enumParam1119;
                            case Talisman(enumParam1120):
                                var16 = enumParam1120;
                            case BagItem(enumParam1121):
                                var16 = enumParam1121;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1122):
                                var16 = enumParam1122;
                            case PreciousLoot(enumParam1123):
                                var16 = enumParam1123;
                            case Meta(enumParam1124):
                                var16 = enumParam1124;
                            case Perk(enumParam1125):
                                var16 = enumParam1125;
                            case Skin(enumParam1126):
                                var16 = enumParam1126;
                            case Head(enumParam1127):
                                var16 = enumParam1127;
                            case Aspect(enumParam1128):
                                var16 = enumParam1128;
                            case BossRushStatueUnlock(enumParam1129):
                                var16 = enumParam1129;
                        }
                        upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightSkill = { id: var16, forgeLevel: upgradeLevel4 };
                    }
                    ii5 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii5._itemData == null) {
                        dataItem7 = Data.item;
                        kind8 = ii5.kind;
                        switch (kind8) {
                            case Weapon(enumParam1130):
                                var16 = enumParam1130;
                            case Active(enumParam1131):
                                var16 = enumParam1131;
                            case Talisman(enumParam1132):
                                var16 = enumParam1132;
                            case BagItem(enumParam1133):
                                var16 = enumParam1133;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1134):
                                var16 = enumParam1134;
                            case PreciousLoot(enumParam1135):
                                var16 = enumParam1135;
                            case Meta(enumParam1136):
                                var16 = enumParam1136;
                            case Perk(enumParam1137):
                                var16 = enumParam1137;
                            case Skin(enumParam1138):
                                var16 = enumParam1138;
                            case Head(enumParam1139):
                                var16 = enumParam1139;
                            case Aspect(enumParam1140):
                                var16 = enumParam1140;
                            case BossRushStatueUnlock(enumParam1141):
                                var16 = enumParam1141;
                        }
                        ii5._itemData = dataItem7.byId.get(var16);
                    }
                    var777 = (cast ii5._itemData);
                    if ((var777.group == 4 || var777.group == 5 || var777.group == 6) && (ii5.hasTag("DualWeaponBase") || ii5.hasTag("DualWeaponOffhand"))) {
                        if (this.curSkillSelected == this.rWeapon) {
                            var790 = this.lWeapon;
                        } else {
                            var790 = this.rWeapon;
                        }
                        ii6 = this.getItemAt(this.curX, this.curY).ii;
                        ii7 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii7._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = ii7.kind;
                            switch (kind9) {
                                case Weapon(enumParam1142):
                                    var16 = enumParam1142;
                                case Active(enumParam1143):
                                    var16 = enumParam1143;
                                case Talisman(enumParam1144):
                                    var16 = enumParam1144;
                                case BagItem(enumParam1145):
                                    var16 = enumParam1145;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1146):
                                    var16 = enumParam1146;
                                case PreciousLoot(enumParam1147):
                                    var16 = enumParam1147;
                                case Meta(enumParam1148):
                                    var16 = enumParam1148;
                                case Perk(enumParam1149):
                                    var16 = enumParam1149;
                                case Skin(enumParam1150):
                                    var16 = enumParam1150;
                                case Head(enumParam1151):
                                    var16 = enumParam1151;
                                case Aspect(enumParam1152):
                                    var16 = enumParam1152;
                                case BossRushStatueUnlock(enumParam1153):
                                    var16 = enumParam1153;
                            }
                            ii7._itemData = dataItem8.byId.get(var16);
                        }
                        clone2 = ii6.clone(false, ii7._itemData.commonProps.item);
                        var790.useItem(clone2);
                        if (var790 == this.lWeapon) {
                            kind10 = clone2.kind;
                            switch (kind10) {
                                case Weapon(enumParam1154):
                                    var16 = enumParam1154;
                                case Active(enumParam1155):
                                    var16 = enumParam1155;
                                case Talisman(enumParam1156):
                                    var16 = enumParam1156;
                                case BagItem(enumParam1157):
                                    var16 = enumParam1157;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1158):
                                    var16 = enumParam1158;
                                case PreciousLoot(enumParam1159):
                                    var16 = enumParam1159;
                                case Meta(enumParam1160):
                                    var16 = enumParam1160;
                                case Perk(enumParam1161):
                                    var16 = enumParam1161;
                                case Skin(enumParam1162):
                                    var16 = enumParam1162;
                                case Head(enumParam1163):
                                    var16 = enumParam1163;
                                case Aspect(enumParam1164):
                                    var16 = enumParam1164;
                                case BossRushStatueUnlock(enumParam1165):
                                    var16 = enumParam1165;
                            }
                            upgradeLevel5 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: var16, forgeLevel: upgradeLevel5 };
                        }
                        if (var790 == this.rWeapon) {
                            kind11 = clone2.kind;
                            switch (kind11) {
                                case Weapon(enumParam1166):
                                    var16 = enumParam1166;
                                case Active(enumParam1167):
                                    var16 = enumParam1167;
                                case Talisman(enumParam1168):
                                    var16 = enumParam1168;
                                case BagItem(enumParam1169):
                                    var16 = enumParam1169;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1170):
                                    var16 = enumParam1170;
                                case PreciousLoot(enumParam1171):
                                    var16 = enumParam1171;
                                case Meta(enumParam1172):
                                    var16 = enumParam1172;
                                case Perk(enumParam1173):
                                    var16 = enumParam1173;
                                case Skin(enumParam1174):
                                    var16 = enumParam1174;
                                case Head(enumParam1175):
                                    var16 = enumParam1175;
                                case Aspect(enumParam1176):
                                    var16 = enumParam1176;
                                case BossRushStatueUnlock(enumParam1177):
                                    var16 = enumParam1177;
                            }
                            upgradeLevel6 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: var16, forgeLevel: upgradeLevel6 };
                        }
                    }
                    this.curSkillSelected = null;
                }
                if (this.curSkillSelected == null) {
                    var865 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                    var885 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                    var901 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                    var917 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                    get6 = Lang.t.get("Retour", null);
                    var940 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                    var940[0] = cast var865;
                    var940[1] = cast var885;
                    var940[2] = cast var901;
                    var940[3] = cast var917;
                    var940[4] = cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var940));
                } else {
                    var963 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                    var979 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                    get7 = Lang.t.get("Retour", null);
                    var1002 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                    var1002[0] = cast var963;
                    var1002[1] = cast var979;
                    var1002[2] = cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var1002));
                }
            }
        }
    };
        this.rWeapon = new Skill(3, this.equipmentFlow);
        if (cg.cgData.forcedRightWeapon != null) {
            ii = tool.InventItem.fromItem(cg.cgData.forcedRightWeapon.id, null);
            i = 0;
            var forcedRightWeaponForgeLevel: Int = cg.cgData.forcedRightWeapon.forgeLevel;
            while (i < forcedRightWeaponForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
            this.rWeapon.useItem(ii);
        }
        var rWeapon3: Skill = this.rWeapon;
        var var280: Float = Skill.ICONBG_SIZE + (rWeapon3.mainBg == null ? 0 : 2);
        var var284: Int = Std.int(rWeapon3.get_pixelScale() * var280);
        var rWeapon2: Skill = this.rWeapon;
        var var286: Int = Skill.ICONBG_SIZE;
        var var72: Int = (rWeapon2.mainBg == null ? 0 : 12);
        var var290: Float = rWeapon2.get_pixelScale() * (var286 + var72);
        var var291: Int = Std.int(var290);
        inter = new h2d.Interactive(var284, var291, this.rWeapon, null);
        inter.onMove = function(e: hxd.Event) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var var16: Bool;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam39):
                        var13 = enumParam39;
                    case Active(enumParam40):
                        var13 = enumParam40;
                    case Talisman(enumParam41):
                        var13 = enumParam41;
                    case BagItem(enumParam42):
                        var13 = enumParam42;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam43):
                        var13 = enumParam43;
                    case PreciousLoot(enumParam44):
                        var13 = enumParam44;
                    case Meta(enumParam45):
                        var13 = enumParam45;
                    case Perk(enumParam46):
                        var13 = enumParam46;
                    case Skin(enumParam47):
                        var13 = enumParam47;
                    case Head(enumParam48):
                        var13 = enumParam48;
                    case Aspect(enumParam49):
                        var13 = enumParam49;
                    case BossRushStatueUnlock(enumParam50):
                        var13 = enumParam50;
                }
                ii2._itemData = dataItem.byId.get(var13);
            }
            var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var16 = var31.group == 4 || var31.group == 5 || var31.group == 6;
        } else {
            var16 = false;
        }
        if (var16) {
            this.curSkillSelected = this.rWeapon;
        }
    };
        inter.onClick = function(e: hxd.Event) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        var var15: String = "";
        var var19: Bool;
        var ii3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var136: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var ii4: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var171: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var183: Skill;
        var var146: Skill;
        var curSkillSelectedIi: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var207: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var217: Bool;
        var arg0CurSkillSelected: Skill;
        var var34: Skill;
        var curSkillSelectedIi2: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var262: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var272: Bool;
        var arg0CurSkillSelected2: Skill;
        var rWeapon3: Skill;
        var curSkillSelectedIi3: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var lSkill3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var329: Bool;
        var arg0CurSkillSelected3: Skill;
        var var331: Skill;
        var var43: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var50: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var51: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var52: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get2: String;
        var var54: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var416: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var432: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get3: String;
        var var455: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var475: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var495: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var511: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var527: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get4: String;
        var var550: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var559: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var573: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var589: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get5: String;
        var var612: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var617: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var iiKind2: tool.InventItemKind;
        var upgradeLevel: Int;
        var iiKind3: tool.InventItemKind;
        var upgradeLevel2: Int;
        var iiKind4: tool.InventItemKind;
        var upgradeLevel3: Int;
        var iiKind5: tool.InventItemKind;
        var upgradeLevel4: Int;
        var ii5: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var777: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var790: Skill;
        var ii6: tool.InventItem;
        var ii7: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var clone2: tool.InventItem;
        var kind10: tool.InventItemKind;
        var upgradeLevel5: Int;
        var kind11: tool.InventItemKind;
        var upgradeLevel6: Int;
        var var865: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var885: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var901: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var917: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get6: String;
        var var940: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var963: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var979: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get7: String;
        var var1002: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(var14):
                        var16 = var14;
                        var15 = var14;
                    case Active(var61):
                        var16 = var61;
                        var15 = var61;
                    case Talisman(var62):
                        var16 = var62;
                        var15 = var62;
                    case BagItem(var63):
                        var16 = var63;
                        var15 = var63;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(var65):
                        var16 = var65;
                        var15 = var65;
                    case PreciousLoot(var66):
                        var16 = var66;
                        var15 = var66;
                    case Meta(var67):
                        var16 = var67;
                        var15 = var67;
                    case Perk(var68):
                        var16 = var68;
                        var15 = var68;
                    case Skin(var69):
                        var16 = var69;
                        var15 = var69;
                    case Head(var70):
                        var16 = var70;
                        var15 = var70;
                    case Aspect(var71):
                        var16 = var71;
                        var15 = var71;
                    case BossRushStatueUnlock(var72):
                        var16 = var72;
                        var15 = var72;
                }
                ii2._itemData = dataItem.byId.get(var15);
            }
            var var74: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var19 = var74.group == 4 || var74.group == 5 || var74.group == 6;
        } else {
            var19 = false;
        }
        if (var19) {
            var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
            var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
            switch (iiKind) {
                case Weapon(var87):
                    var16 = var87;
                    var15 = var87;
                case Active(var88):
                    var16 = var88;
                    var15 = var88;
                case Talisman(var89):
                    var16 = var89;
                    var15 = var89;
                case BagItem(var90):
                    var16 = var90;
                    var15 = var90;
                case __D_Passive:
                    var15 = null;
                case Consumable(var92):
                    var16 = var92;
                    var15 = var92;
                case PreciousLoot(lSkill2):
                    var16 = lSkill2;
                    var15 = lSkill2;
                case Meta(var94):
                    var16 = var94;
                    var15 = var94;
                case Perk(var95):
                    var16 = var95;
                    var15 = var95;
                case Skin(var96):
                    var16 = var96;
                    var15 = var96;
                case Head(var97):
                    var16 = var97;
                    var15 = var97;
                case Aspect(var98):
                    var16 = var98;
                    var15 = var98;
                case BossRushStatueUnlock(var99):
                    var16 = var99;
                    var15 = var99;
            }
            if (!userItemMeta.hasUnlockedItem(var15)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            } else {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                if (this.curSkillSelected == null) {
                    ii3 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii3._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii3.kind;
                        switch (kind3) {
                            case Weapon(enumParam1022):
                                var16 = enumParam1022;
                            case Active(enumParam1023):
                                var16 = enumParam1023;
                            case Talisman(enumParam1024):
                                var16 = enumParam1024;
                            case BagItem(enumParam1025):
                                var16 = enumParam1025;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1026):
                                var16 = enumParam1026;
                            case PreciousLoot(enumParam1027):
                                var16 = enumParam1027;
                            case Meta(enumParam1028):
                                var16 = enumParam1028;
                            case Perk(enumParam1029):
                                var16 = enumParam1029;
                            case Skin(enumParam1030):
                                var16 = enumParam1030;
                            case Head(enumParam1031):
                                var16 = enumParam1031;
                            case Aspect(enumParam1032):
                                var16 = enumParam1032;
                            case BossRushStatueUnlock(enumParam1033):
                                var16 = enumParam1033;
                        }
                        ii3._itemData = dataItem2.byId.get(var16);
                    }
                    var136 = (cast ii3._itemData);
                    if (var136.group != 4 && var136.group != 5 && var136.group != 6) {
                        ii4 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii4._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = ii4.kind;
                            switch (kind4) {
                                case Weapon(enumParam1034):
                                    var16 = enumParam1034;
                                case Active(enumParam1035):
                                    var16 = enumParam1035;
                                case Talisman(enumParam1036):
                                    var16 = enumParam1036;
                                case BagItem(enumParam1037):
                                    var16 = enumParam1037;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1038):
                                    var16 = enumParam1038;
                                case PreciousLoot(enumParam1039):
                                    var16 = enumParam1039;
                                case Meta(enumParam1040):
                                    var16 = enumParam1040;
                                case Perk(enumParam1041):
                                    var16 = enumParam1041;
                                case Skin(enumParam1042):
                                    var16 = enumParam1042;
                                case Head(enumParam1043):
                                    var16 = enumParam1043;
                                case Aspect(enumParam1044):
                                    var16 = enumParam1044;
                                case BossRushStatueUnlock(enumParam1045):
                                    var16 = enumParam1045;
                            }
                            ii4._itemData = dataItem3.byId.get(var16);
                        }
                        var171 = (cast ii4._itemData);
                        if (var171.group == 0 || var171.group == 1 || var171.group == 2 || var171.group == 3) {
                            if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                var183 = this.rSkill;
                            } else {
                                var183 = this.lSkill;
                            }
                            this.curSkillSelected = var183;
                        }
                    } else {
                        if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                            var146 = this.rWeapon;
                        } else {
                            var146 = this.lWeapon;
                        }
                        this.curSkillSelected = var146;
                    }
                } else {
                    curSkillSelectedIi = this.curSkillSelected.ii;
                    if (curSkillSelectedIi != null) {
                        if (curSkillSelectedIi._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = curSkillSelectedIi.kind;
                            switch (kind5) {
                                case Weapon(enumParam1046):
                                    var16 = enumParam1046;
                                case Active(enumParam1047):
                                    var16 = enumParam1047;
                                case Talisman(enumParam1048):
                                    var16 = enumParam1048;
                                case BagItem(enumParam1049):
                                    var16 = enumParam1049;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1050):
                                    var16 = enumParam1050;
                                case PreciousLoot(enumParam1051):
                                    var16 = enumParam1051;
                                case Meta(enumParam1052):
                                    var16 = enumParam1052;
                                case Perk(enumParam1053):
                                    var16 = enumParam1053;
                                case Skin(enumParam1054):
                                    var16 = enumParam1054;
                                case Head(enumParam1055):
                                    var16 = enumParam1055;
                                case Aspect(enumParam1056):
                                    var16 = enumParam1056;
                                case BossRushStatueUnlock(enumParam1057):
                                    var16 = enumParam1057;
                            }
                            curSkillSelectedIi._itemData = dataItem4.byId.get(var16);
                        }
                        var207 = (cast curSkillSelectedIi._itemData);
                        var217 = (var207.group == 4 || var207.group == 5 || var207.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                    } else {
                        var217 = false;
                    }
                    if (var217) {
                        arg0CurSkillSelected = this.curSkillSelected;
                        if (arg0CurSkillSelected == this.lWeapon) {
                            var34 = this.rWeapon;
                        } else {
                            var34 = this.lWeapon;
                        }
                        this.curSkillSelected = var34;
                        curSkillSelectedIi2 = this.curSkillSelected.ii;
                        this.curSkillSelected.useItem(null);
                        if (this.curSkillSelected == this.lWeapon) {
                            this.cg.cgData.forcedLeftWeapon = null;
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            this.cg.cgData.forcedRightWeapon = null;
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            this.cg.cgData.forcedLeftSkill = null;
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            this.cg.cgData.forcedRightSkill = null;
                        }
                        if (curSkillSelectedIi2 != null) {
                            if (curSkillSelectedIi2._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = curSkillSelectedIi2.kind;
                                switch (kind6) {
                                    case Weapon(enumParam1058):
                                        var16 = enumParam1058;
                                    case Active(enumParam1059):
                                        var16 = enumParam1059;
                                    case Talisman(enumParam1060):
                                        var16 = enumParam1060;
                                    case BagItem(enumParam1061):
                                        var16 = enumParam1061;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam1062):
                                        var16 = enumParam1062;
                                    case PreciousLoot(enumParam1063):
                                        var16 = enumParam1063;
                                    case Meta(enumParam1064):
                                        var16 = enumParam1064;
                                    case Perk(enumParam1065):
                                        var16 = enumParam1065;
                                    case Skin(enumParam1066):
                                        var16 = enumParam1066;
                                    case Head(enumParam1067):
                                        var16 = enumParam1067;
                                    case Aspect(enumParam1068):
                                        var16 = enumParam1068;
                                    case BossRushStatueUnlock(enumParam1069):
                                        var16 = enumParam1069;
                                }
                                curSkillSelectedIi2._itemData = dataItem5.byId.get(var16);
                            }
                            var262 = (cast curSkillSelectedIi2._itemData);
                            var272 = (var262.group == 4 || var262.group == 5 || var262.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                        } else {
                            var272 = false;
                        }
                        if (var272) {
                            arg0CurSkillSelected2 = this.curSkillSelected;
                            if (arg0CurSkillSelected2 == this.lWeapon) {
                                rWeapon3 = this.rWeapon;
                            } else {
                                rWeapon3 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon3;
                            curSkillSelectedIi3 = this.curSkillSelected.ii;
                            this.curSkillSelected.useItem(null);
                            if (this.curSkillSelected == this.lWeapon) {
                                this.cg.cgData.forcedLeftWeapon = null;
                            }
                            if (this.curSkillSelected == this.rWeapon) {
                                this.cg.cgData.forcedRightWeapon = null;
                            }
                            if (this.curSkillSelected == this.lSkill) {
                                this.cg.cgData.forcedLeftSkill = null;
                            }
                            if (this.curSkillSelected == this.rSkill) {
                                this.cg.cgData.forcedRightSkill = null;
                            }
                            if (curSkillSelectedIi3 != null) {
                                if (curSkillSelectedIi3._itemData == null) {
                                    dataItem6 = Data.item;
                                    kind7 = curSkillSelectedIi3.kind;
                                    switch (kind7) {
                                        case Weapon(enumParam1070):
                                            var16 = enumParam1070;
                                        case Active(enumParam1071):
                                            var16 = enumParam1071;
                                        case Talisman(enumParam1072):
                                            var16 = enumParam1072;
                                        case BagItem(enumParam1073):
                                            var16 = enumParam1073;
                                        case __D_Passive:
                                            var16 = null;
                                        case Consumable(enumParam1074):
                                            var16 = enumParam1074;
                                        case PreciousLoot(enumParam1075):
                                            var16 = enumParam1075;
                                        case Meta(enumParam1076):
                                            var16 = enumParam1076;
                                        case Perk(enumParam1077):
                                            var16 = enumParam1077;
                                        case Skin(enumParam1078):
                                            var16 = enumParam1078;
                                        case Head(enumParam1079):
                                            var16 = enumParam1079;
                                        case Aspect(enumParam1080):
                                            var16 = enumParam1080;
                                        case BossRushStatueUnlock(enumParam1081):
                                            var16 = enumParam1081;
                                    }
                                    curSkillSelectedIi3._itemData = dataItem6.byId.get(var16);
                                }
                                lSkill3 = (cast curSkillSelectedIi3._itemData);
                                var329 = (lSkill3.group == 4 || lSkill3.group == 5 || lSkill3.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                            } else {
                                var329 = false;
                            }
                            if (var329) {
                                arg0CurSkillSelected3 = this.curSkillSelected;
                                if (arg0CurSkillSelected3 == this.lWeapon) {
                                    var331 = this.rWeapon;
                                } else {
                                    var331 = this.lWeapon;
                                }
                                this.curSkillSelected = var331;
                                this.onReset();
                                this.curSkillSelected = arg0CurSkillSelected3;
                            }
                            if (this.curSkillSelected == null) {
                                var43 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                                var50 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                                var51 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                                var52 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                                get2 = Lang.t.get("Retour", null);
                                var54 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                var54[0] = cast var43;
                                var54[1] = cast var50;
                                var54[2] = cast var51;
                                var54[3] = cast var52;
                                var54[4] = cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var54));
                            } else {
                                var416 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                                var432 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                                get3 = Lang.t.get("Retour", null);
                                var455 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                var455[0] = cast var416;
                                var455[1] = cast var432;
                                var455[2] = cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var455));
                            }
                            this.curSkillSelected = arg0CurSkillSelected2;
                        }
                        if (this.curSkillSelected == null) {
                            var475 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                            var495 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                            var511 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                            var527 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                            get4 = Lang.t.get("Retour", null);
                            var550 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            var550[0] = cast var475;
                            var550[1] = cast var495;
                            var550[2] = cast var511;
                            var550[3] = cast var527;
                            var559 = cast {};
                            var559.acts = [16];
                            var16 = get4;
                            var559.label = get4;
                            var559.cond = null;
                            var550[4] = cast var559;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var550));
                        } else {
                            var573 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                            var589 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                            get5 = Lang.t.get("Retour", null);
                            var612 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            var612[0] = cast var573;
                            var612[1] = cast var589;
                            var617 = cast {};
                            var617.acts = [16];
                            var16 = get5;
                            var617.label = get5;
                            var617.cond = null;
                            var612[2] = cast var617;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var612));
                        }
                        this.curSkillSelected = arg0CurSkillSelected;
                    }
                    this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                    if (this.curSkillSelected == this.lWeapon) {
                        iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind2) {
                            case Weapon(enumParam1082):
                                var16 = enumParam1082;
                            case Active(enumParam1083):
                                var16 = enumParam1083;
                            case Talisman(enumParam1084):
                                var16 = enumParam1084;
                            case BagItem(enumParam1085):
                                var16 = enumParam1085;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1086):
                                var16 = enumParam1086;
                            case PreciousLoot(enumParam1087):
                                var16 = enumParam1087;
                            case Meta(enumParam1088):
                                var16 = enumParam1088;
                            case Perk(enumParam1089):
                                var16 = enumParam1089;
                            case Skin(enumParam1090):
                                var16 = enumParam1090;
                            case Head(enumParam1091):
                                var16 = enumParam1091;
                            case Aspect(enumParam1092):
                                var16 = enumParam1092;
                            case BossRushStatueUnlock(enumParam1093):
                                var16 = enumParam1093;
                        }
                        upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftWeapon = { id: var16, forgeLevel: upgradeLevel };
                    }
                    if (this.curSkillSelected == this.rWeapon) {
                        iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind3) {
                            case Weapon(enumParam1094):
                                var16 = enumParam1094;
                            case Active(enumParam1095):
                                var16 = enumParam1095;
                            case Talisman(enumParam1096):
                                var16 = enumParam1096;
                            case BagItem(enumParam1097):
                                var16 = enumParam1097;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1098):
                                var16 = enumParam1098;
                            case PreciousLoot(enumParam1099):
                                var16 = enumParam1099;
                            case Meta(enumParam1100):
                                var16 = enumParam1100;
                            case Perk(enumParam1101):
                                var16 = enumParam1101;
                            case Skin(enumParam1102):
                                var16 = enumParam1102;
                            case Head(enumParam1103):
                                var16 = enumParam1103;
                            case Aspect(enumParam1104):
                                var16 = enumParam1104;
                            case BossRushStatueUnlock(enumParam1105):
                                var16 = enumParam1105;
                        }
                        upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightWeapon = { id: var16, forgeLevel: upgradeLevel2 };
                    }
                    if (this.curSkillSelected == this.lSkill) {
                        iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind4) {
                            case Weapon(enumParam1106):
                                var16 = enumParam1106;
                            case Active(enumParam1107):
                                var16 = enumParam1107;
                            case Talisman(enumParam1108):
                                var16 = enumParam1108;
                            case BagItem(enumParam1109):
                                var16 = enumParam1109;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1110):
                                var16 = enumParam1110;
                            case PreciousLoot(enumParam1111):
                                var16 = enumParam1111;
                            case Meta(enumParam1112):
                                var16 = enumParam1112;
                            case Perk(enumParam1113):
                                var16 = enumParam1113;
                            case Skin(enumParam1114):
                                var16 = enumParam1114;
                            case Head(enumParam1115):
                                var16 = enumParam1115;
                            case Aspect(enumParam1116):
                                var16 = enumParam1116;
                            case BossRushStatueUnlock(enumParam1117):
                                var16 = enumParam1117;
                        }
                        upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftSkill = { id: var16, forgeLevel: upgradeLevel3 };
                    }
                    if (this.curSkillSelected == this.rSkill) {
                        iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind5) {
                            case Weapon(enumParam1118):
                                var16 = enumParam1118;
                            case Active(enumParam1119):
                                var16 = enumParam1119;
                            case Talisman(enumParam1120):
                                var16 = enumParam1120;
                            case BagItem(enumParam1121):
                                var16 = enumParam1121;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1122):
                                var16 = enumParam1122;
                            case PreciousLoot(enumParam1123):
                                var16 = enumParam1123;
                            case Meta(enumParam1124):
                                var16 = enumParam1124;
                            case Perk(enumParam1125):
                                var16 = enumParam1125;
                            case Skin(enumParam1126):
                                var16 = enumParam1126;
                            case Head(enumParam1127):
                                var16 = enumParam1127;
                            case Aspect(enumParam1128):
                                var16 = enumParam1128;
                            case BossRushStatueUnlock(enumParam1129):
                                var16 = enumParam1129;
                        }
                        upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightSkill = { id: var16, forgeLevel: upgradeLevel4 };
                    }
                    ii5 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii5._itemData == null) {
                        dataItem7 = Data.item;
                        kind8 = ii5.kind;
                        switch (kind8) {
                            case Weapon(enumParam1130):
                                var16 = enumParam1130;
                            case Active(enumParam1131):
                                var16 = enumParam1131;
                            case Talisman(enumParam1132):
                                var16 = enumParam1132;
                            case BagItem(enumParam1133):
                                var16 = enumParam1133;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1134):
                                var16 = enumParam1134;
                            case PreciousLoot(enumParam1135):
                                var16 = enumParam1135;
                            case Meta(enumParam1136):
                                var16 = enumParam1136;
                            case Perk(enumParam1137):
                                var16 = enumParam1137;
                            case Skin(enumParam1138):
                                var16 = enumParam1138;
                            case Head(enumParam1139):
                                var16 = enumParam1139;
                            case Aspect(enumParam1140):
                                var16 = enumParam1140;
                            case BossRushStatueUnlock(enumParam1141):
                                var16 = enumParam1141;
                        }
                        ii5._itemData = dataItem7.byId.get(var16);
                    }
                    var777 = (cast ii5._itemData);
                    if ((var777.group == 4 || var777.group == 5 || var777.group == 6) && (ii5.hasTag("DualWeaponBase") || ii5.hasTag("DualWeaponOffhand"))) {
                        if (this.curSkillSelected == this.rWeapon) {
                            var790 = this.lWeapon;
                        } else {
                            var790 = this.rWeapon;
                        }
                        ii6 = this.getItemAt(this.curX, this.curY).ii;
                        ii7 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii7._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = ii7.kind;
                            switch (kind9) {
                                case Weapon(enumParam1142):
                                    var16 = enumParam1142;
                                case Active(enumParam1143):
                                    var16 = enumParam1143;
                                case Talisman(enumParam1144):
                                    var16 = enumParam1144;
                                case BagItem(enumParam1145):
                                    var16 = enumParam1145;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1146):
                                    var16 = enumParam1146;
                                case PreciousLoot(enumParam1147):
                                    var16 = enumParam1147;
                                case Meta(enumParam1148):
                                    var16 = enumParam1148;
                                case Perk(enumParam1149):
                                    var16 = enumParam1149;
                                case Skin(enumParam1150):
                                    var16 = enumParam1150;
                                case Head(enumParam1151):
                                    var16 = enumParam1151;
                                case Aspect(enumParam1152):
                                    var16 = enumParam1152;
                                case BossRushStatueUnlock(enumParam1153):
                                    var16 = enumParam1153;
                            }
                            ii7._itemData = dataItem8.byId.get(var16);
                        }
                        clone2 = ii6.clone(false, ii7._itemData.commonProps.item);
                        var790.useItem(clone2);
                        if (var790 == this.lWeapon) {
                            kind10 = clone2.kind;
                            switch (kind10) {
                                case Weapon(enumParam1154):
                                    var16 = enumParam1154;
                                case Active(enumParam1155):
                                    var16 = enumParam1155;
                                case Talisman(enumParam1156):
                                    var16 = enumParam1156;
                                case BagItem(enumParam1157):
                                    var16 = enumParam1157;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1158):
                                    var16 = enumParam1158;
                                case PreciousLoot(enumParam1159):
                                    var16 = enumParam1159;
                                case Meta(enumParam1160):
                                    var16 = enumParam1160;
                                case Perk(enumParam1161):
                                    var16 = enumParam1161;
                                case Skin(enumParam1162):
                                    var16 = enumParam1162;
                                case Head(enumParam1163):
                                    var16 = enumParam1163;
                                case Aspect(enumParam1164):
                                    var16 = enumParam1164;
                                case BossRushStatueUnlock(enumParam1165):
                                    var16 = enumParam1165;
                            }
                            upgradeLevel5 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: var16, forgeLevel: upgradeLevel5 };
                        }
                        if (var790 == this.rWeapon) {
                            kind11 = clone2.kind;
                            switch (kind11) {
                                case Weapon(enumParam1166):
                                    var16 = enumParam1166;
                                case Active(enumParam1167):
                                    var16 = enumParam1167;
                                case Talisman(enumParam1168):
                                    var16 = enumParam1168;
                                case BagItem(enumParam1169):
                                    var16 = enumParam1169;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1170):
                                    var16 = enumParam1170;
                                case PreciousLoot(enumParam1171):
                                    var16 = enumParam1171;
                                case Meta(enumParam1172):
                                    var16 = enumParam1172;
                                case Perk(enumParam1173):
                                    var16 = enumParam1173;
                                case Skin(enumParam1174):
                                    var16 = enumParam1174;
                                case Head(enumParam1175):
                                    var16 = enumParam1175;
                                case Aspect(enumParam1176):
                                    var16 = enumParam1176;
                                case BossRushStatueUnlock(enumParam1177):
                                    var16 = enumParam1177;
                            }
                            upgradeLevel6 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: var16, forgeLevel: upgradeLevel6 };
                        }
                    }
                    this.curSkillSelected = null;
                }
                if (this.curSkillSelected == null) {
                    var865 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                    var885 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                    var901 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                    var917 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                    get6 = Lang.t.get("Retour", null);
                    var940 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                    var940[0] = cast var865;
                    var940[1] = cast var885;
                    var940[2] = cast var901;
                    var940[3] = cast var917;
                    var940[4] = cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var940));
                } else {
                    var963 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                    var979 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                    get7 = Lang.t.get("Retour", null);
                    var1002 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                    var1002[0] = cast var963;
                    var1002[1] = cast var979;
                    var1002[2] = cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var1002));
                }
            }
        }
    };
        this.equipmentFlow.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        this.lSkill = new Skill(5, this.equipmentFlow);
        if (cg.cgData.forcedLeftSkill != null) {
            ii = tool.InventItem.fromItem(cg.cgData.forcedLeftSkill.id, null);
            i = 0;
            var forcedLeftSkillForgeLevel: Int = cg.cgData.forcedLeftSkill.forgeLevel;
            while (i < forcedLeftSkillForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
            this.lSkill.useItem(ii);
        }
        var lSkill3: Skill = this.lSkill;
        var var325: Float = Skill.ICONBG_SIZE + (lSkill3.mainBg == null ? 0 : 2);
        var var328: Int = Std.int(lSkill3.get_pixelScale() * var325);
        var lSkill2: Skill = this.lSkill;
        var var330: Int = Skill.ICONBG_SIZE;
        var var83: Int = (lSkill2.mainBg == null ? 0 : 12);
        var var334: Float = lSkill2.get_pixelScale() * (var330 + var83);
        var var335: Int = Std.int(var334);
        inter = new h2d.Interactive(var328, var335, this.lSkill, null);
        inter.onMove = function(e: hxd.Event) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var var16: Bool;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam41):
                        var13 = enumParam41;
                    case Active(enumParam42):
                        var13 = enumParam42;
                    case Talisman(enumParam43):
                        var13 = enumParam43;
                    case BagItem(enumParam44):
                        var13 = enumParam44;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam45):
                        var13 = enumParam45;
                    case PreciousLoot(enumParam46):
                        var13 = enumParam46;
                    case Meta(enumParam47):
                        var13 = enumParam47;
                    case Perk(enumParam48):
                        var13 = enumParam48;
                    case Skin(enumParam49):
                        var13 = enumParam49;
                    case Head(enumParam50):
                        var13 = enumParam50;
                    case Aspect(enumParam51):
                        var13 = enumParam51;
                    case BossRushStatueUnlock(enumParam52):
                        var13 = enumParam52;
                }
                ii2._itemData = dataItem.byId.get(var13);
            }
            var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var16 = var31.group == 0 || var31.group == 1 || var31.group == 2 || var31.group == 3;
        } else {
            var16 = false;
        }
        if (var16) {
            this.curSkillSelected = this.lSkill;
        }
    };
        inter.onClick = function(e: hxd.Event) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        var var15: String = "";
        var var19: Bool;
        var ii3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var138: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var ii4: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var173: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var185: Skill;
        var var148: Skill;
        var curSkillSelectedIi: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var209: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var219: Bool;
        var arg0CurSkillSelected: Skill;
        var var34: Skill;
        var curSkillSelectedIi2: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var264: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var rWeapon3: Bool;
        var arg0CurSkillSelected2: Skill;
        var var276: Skill;
        var curSkillSelectedIi3: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var321: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var331: Bool;
        var arg0CurSkillSelected3: Skill;
        var var333: Skill;
        var var43: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var50: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var51: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var52: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get2: String;
        var var54: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var418: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var434: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get3: String;
        var var457: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var477: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var497: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var513: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var529: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get4: String;
        var var552: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var561: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var575: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var591: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get5: String;
        var var614: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var619: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var iiKind2: tool.InventItemKind;
        var upgradeLevel: Int;
        var iiKind3: tool.InventItemKind;
        var upgradeLevel2: Int;
        var iiKind4: tool.InventItemKind;
        var upgradeLevel3: Int;
        var iiKind5: tool.InventItemKind;
        var upgradeLevel4: Int;
        var ii5: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var779: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var792: Skill;
        var ii6: tool.InventItem;
        var ii7: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var clone2: tool.InventItem;
        var kind10: tool.InventItemKind;
        var upgradeLevel5: Int;
        var kind11: tool.InventItemKind;
        var upgradeLevel6: Int;
        var var867: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var887: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var903: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var919: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get6: String;
        var var942: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var965: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var981: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get7: String;
        var var1004: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(var14):
                        var16 = var14;
                        var15 = var14;
                    case Active(var61):
                        var16 = var61;
                        var15 = var61;
                    case Talisman(var62):
                        var16 = var62;
                        var15 = var62;
                    case BagItem(var63):
                        var16 = var63;
                        var15 = var63;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(var65):
                        var16 = var65;
                        var15 = var65;
                    case PreciousLoot(var66):
                        var16 = var66;
                        var15 = var66;
                    case Meta(var67):
                        var16 = var67;
                        var15 = var67;
                    case Perk(var68):
                        var16 = var68;
                        var15 = var68;
                    case Skin(var69):
                        var16 = var69;
                        var15 = var69;
                    case Head(var70):
                        var16 = var70;
                        var15 = var70;
                    case Aspect(var71):
                        var16 = var71;
                        var15 = var71;
                    case BossRushStatueUnlock(var72):
                        var16 = var72;
                        var15 = var72;
                }
                ii2._itemData = dataItem.byId.get(var15);
            }
            var var74: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var19 = var74.group == 0 || var74.group == 1 || var74.group == 2 || var74.group == 3;
        } else {
            var19 = false;
        }
        if (var19) {
            var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
            var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
            switch (iiKind) {
                case Weapon(var89):
                    var16 = var89;
                    var15 = var89;
                case Active(var90):
                    var16 = var90;
                    var15 = var90;
                case Talisman(var91):
                    var16 = var91;
                    var15 = var91;
                case BagItem(var92):
                    var16 = var92;
                    var15 = var92;
                case __D_Passive:
                    var15 = null;
                case Consumable(var94):
                    var16 = var94;
                    var15 = var94;
                case PreciousLoot(var95):
                    var16 = var95;
                    var15 = var95;
                case Meta(var96):
                    var16 = var96;
                    var15 = var96;
                case Perk(var97):
                    var16 = var97;
                    var15 = var97;
                case Skin(var98):
                    var16 = var98;
                    var15 = var98;
                case Head(var99):
                    var16 = var99;
                    var15 = var99;
                case Aspect(var100):
                    var16 = var100;
                    var15 = var100;
                case BossRushStatueUnlock(rSkill2):
                    var16 = rSkill2;
                    var15 = rSkill2;
            }
            if (!userItemMeta.hasUnlockedItem(var15)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            } else {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                if (this.curSkillSelected == null) {
                    ii3 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii3._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii3.kind;
                        switch (kind3) {
                            case Weapon(enumParam1024):
                                var16 = enumParam1024;
                            case Active(enumParam1025):
                                var16 = enumParam1025;
                            case Talisman(enumParam1026):
                                var16 = enumParam1026;
                            case BagItem(enumParam1027):
                                var16 = enumParam1027;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1028):
                                var16 = enumParam1028;
                            case PreciousLoot(enumParam1029):
                                var16 = enumParam1029;
                            case Meta(enumParam1030):
                                var16 = enumParam1030;
                            case Perk(enumParam1031):
                                var16 = enumParam1031;
                            case Skin(enumParam1032):
                                var16 = enumParam1032;
                            case Head(enumParam1033):
                                var16 = enumParam1033;
                            case Aspect(enumParam1034):
                                var16 = enumParam1034;
                            case BossRushStatueUnlock(enumParam1035):
                                var16 = enumParam1035;
                        }
                        ii3._itemData = dataItem2.byId.get(var16);
                    }
                    var138 = (cast ii3._itemData);
                    if (var138.group != 4 && var138.group != 5 && var138.group != 6) {
                        ii4 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii4._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = ii4.kind;
                            switch (kind4) {
                                case Weapon(enumParam1036):
                                    var16 = enumParam1036;
                                case Active(enumParam1037):
                                    var16 = enumParam1037;
                                case Talisman(enumParam1038):
                                    var16 = enumParam1038;
                                case BagItem(enumParam1039):
                                    var16 = enumParam1039;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1040):
                                    var16 = enumParam1040;
                                case PreciousLoot(enumParam1041):
                                    var16 = enumParam1041;
                                case Meta(enumParam1042):
                                    var16 = enumParam1042;
                                case Perk(enumParam1043):
                                    var16 = enumParam1043;
                                case Skin(enumParam1044):
                                    var16 = enumParam1044;
                                case Head(enumParam1045):
                                    var16 = enumParam1045;
                                case Aspect(enumParam1046):
                                    var16 = enumParam1046;
                                case BossRushStatueUnlock(enumParam1047):
                                    var16 = enumParam1047;
                            }
                            ii4._itemData = dataItem3.byId.get(var16);
                        }
                        var173 = (cast ii4._itemData);
                        if (var173.group == 0 || var173.group == 1 || var173.group == 2 || var173.group == 3) {
                            if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                var185 = this.rSkill;
                            } else {
                                var185 = this.lSkill;
                            }
                            this.curSkillSelected = var185;
                        }
                    } else {
                        if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                            var148 = this.rWeapon;
                        } else {
                            var148 = this.lWeapon;
                        }
                        this.curSkillSelected = var148;
                    }
                } else {
                    curSkillSelectedIi = this.curSkillSelected.ii;
                    if (curSkillSelectedIi != null) {
                        if (curSkillSelectedIi._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = curSkillSelectedIi.kind;
                            switch (kind5) {
                                case Weapon(enumParam1048):
                                    var16 = enumParam1048;
                                case Active(enumParam1049):
                                    var16 = enumParam1049;
                                case Talisman(enumParam1050):
                                    var16 = enumParam1050;
                                case BagItem(enumParam1051):
                                    var16 = enumParam1051;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1052):
                                    var16 = enumParam1052;
                                case PreciousLoot(enumParam1053):
                                    var16 = enumParam1053;
                                case Meta(enumParam1054):
                                    var16 = enumParam1054;
                                case Perk(enumParam1055):
                                    var16 = enumParam1055;
                                case Skin(enumParam1056):
                                    var16 = enumParam1056;
                                case Head(enumParam1057):
                                    var16 = enumParam1057;
                                case Aspect(enumParam1058):
                                    var16 = enumParam1058;
                                case BossRushStatueUnlock(enumParam1059):
                                    var16 = enumParam1059;
                            }
                            curSkillSelectedIi._itemData = dataItem4.byId.get(var16);
                        }
                        var209 = (cast curSkillSelectedIi._itemData);
                        var219 = (var209.group == 4 || var209.group == 5 || var209.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                    } else {
                        var219 = false;
                    }
                    if (var219) {
                        arg0CurSkillSelected = this.curSkillSelected;
                        if (arg0CurSkillSelected == this.lWeapon) {
                            var34 = this.rWeapon;
                        } else {
                            var34 = this.lWeapon;
                        }
                        this.curSkillSelected = var34;
                        curSkillSelectedIi2 = this.curSkillSelected.ii;
                        this.curSkillSelected.useItem(null);
                        if (this.curSkillSelected == this.lWeapon) {
                            this.cg.cgData.forcedLeftWeapon = null;
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            this.cg.cgData.forcedRightWeapon = null;
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            this.cg.cgData.forcedLeftSkill = null;
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            this.cg.cgData.forcedRightSkill = null;
                        }
                        if (curSkillSelectedIi2 != null) {
                            if (curSkillSelectedIi2._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = curSkillSelectedIi2.kind;
                                switch (kind6) {
                                    case Weapon(enumParam1060):
                                        var16 = enumParam1060;
                                    case Active(enumParam1061):
                                        var16 = enumParam1061;
                                    case Talisman(enumParam1062):
                                        var16 = enumParam1062;
                                    case BagItem(enumParam1063):
                                        var16 = enumParam1063;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam1064):
                                        var16 = enumParam1064;
                                    case PreciousLoot(enumParam1065):
                                        var16 = enumParam1065;
                                    case Meta(enumParam1066):
                                        var16 = enumParam1066;
                                    case Perk(enumParam1067):
                                        var16 = enumParam1067;
                                    case Skin(enumParam1068):
                                        var16 = enumParam1068;
                                    case Head(enumParam1069):
                                        var16 = enumParam1069;
                                    case Aspect(enumParam1070):
                                        var16 = enumParam1070;
                                    case BossRushStatueUnlock(enumParam1071):
                                        var16 = enumParam1071;
                                }
                                curSkillSelectedIi2._itemData = dataItem5.byId.get(var16);
                            }
                            var264 = (cast curSkillSelectedIi2._itemData);
                            rWeapon3 = (var264.group == 4 || var264.group == 5 || var264.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                        } else {
                            rWeapon3 = false;
                        }
                        if (rWeapon3) {
                            arg0CurSkillSelected2 = this.curSkillSelected;
                            if (arg0CurSkillSelected2 == this.lWeapon) {
                                var276 = this.rWeapon;
                            } else {
                                var276 = this.lWeapon;
                            }
                            this.curSkillSelected = var276;
                            curSkillSelectedIi3 = this.curSkillSelected.ii;
                            this.curSkillSelected.useItem(null);
                            if (this.curSkillSelected == this.lWeapon) {
                                this.cg.cgData.forcedLeftWeapon = null;
                            }
                            if (this.curSkillSelected == this.rWeapon) {
                                this.cg.cgData.forcedRightWeapon = null;
                            }
                            if (this.curSkillSelected == this.lSkill) {
                                this.cg.cgData.forcedLeftSkill = null;
                            }
                            if (this.curSkillSelected == this.rSkill) {
                                this.cg.cgData.forcedRightSkill = null;
                            }
                            if (curSkillSelectedIi3 != null) {
                                if (curSkillSelectedIi3._itemData == null) {
                                    dataItem6 = Data.item;
                                    kind7 = curSkillSelectedIi3.kind;
                                    switch (kind7) {
                                        case Weapon(enumParam1072):
                                            var16 = enumParam1072;
                                        case Active(enumParam1073):
                                            var16 = enumParam1073;
                                        case Talisman(enumParam1074):
                                            var16 = enumParam1074;
                                        case BagItem(enumParam1075):
                                            var16 = enumParam1075;
                                        case __D_Passive:
                                            var16 = null;
                                        case Consumable(enumParam1076):
                                            var16 = enumParam1076;
                                        case PreciousLoot(enumParam1077):
                                            var16 = enumParam1077;
                                        case Meta(enumParam1078):
                                            var16 = enumParam1078;
                                        case Perk(enumParam1079):
                                            var16 = enumParam1079;
                                        case Skin(enumParam1080):
                                            var16 = enumParam1080;
                                        case Head(enumParam1081):
                                            var16 = enumParam1081;
                                        case Aspect(enumParam1082):
                                            var16 = enumParam1082;
                                        case BossRushStatueUnlock(enumParam1083):
                                            var16 = enumParam1083;
                                    }
                                    curSkillSelectedIi3._itemData = dataItem6.byId.get(var16);
                                }
                                var321 = (cast curSkillSelectedIi3._itemData);
                                var331 = (var321.group == 4 || var321.group == 5 || var321.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                            } else {
                                var331 = false;
                            }
                            if (var331) {
                                arg0CurSkillSelected3 = this.curSkillSelected;
                                if (arg0CurSkillSelected3 == this.lWeapon) {
                                    var333 = this.rWeapon;
                                } else {
                                    var333 = this.lWeapon;
                                }
                                this.curSkillSelected = var333;
                                this.onReset();
                                this.curSkillSelected = arg0CurSkillSelected3;
                            }
                            if (this.curSkillSelected == null) {
                                var43 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                                var50 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                                var51 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                                var52 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                                get2 = Lang.t.get("Retour", null);
                                var54 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                var54[0] = cast var43;
                                var54[1] = cast var50;
                                var54[2] = cast var51;
                                var54[3] = cast var52;
                                var54[4] = cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var54));
                            } else {
                                var418 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                                var434 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                                get3 = Lang.t.get("Retour", null);
                                var457 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                var457[0] = cast var418;
                                var457[1] = cast var434;
                                var457[2] = cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var457));
                            }
                            this.curSkillSelected = arg0CurSkillSelected2;
                        }
                        if (this.curSkillSelected == null) {
                            var477 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                            var497 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                            var513 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                            var529 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                            get4 = Lang.t.get("Retour", null);
                            var552 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            var552[0] = cast var477;
                            var552[1] = cast var497;
                            var552[2] = cast var513;
                            var552[3] = cast var529;
                            var561 = cast {};
                            var561.acts = [16];
                            var16 = get4;
                            var561.label = get4;
                            var561.cond = null;
                            var552[4] = cast var561;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var552));
                        } else {
                            var575 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                            var591 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                            get5 = Lang.t.get("Retour", null);
                            var614 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            var614[0] = cast var575;
                            var614[1] = cast var591;
                            var619 = cast {};
                            var619.acts = [16];
                            var16 = get5;
                            var619.label = get5;
                            var619.cond = null;
                            var614[2] = cast var619;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var614));
                        }
                        this.curSkillSelected = arg0CurSkillSelected;
                    }
                    this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                    if (this.curSkillSelected == this.lWeapon) {
                        iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind2) {
                            case Weapon(enumParam1084):
                                var16 = enumParam1084;
                            case Active(enumParam1085):
                                var16 = enumParam1085;
                            case Talisman(enumParam1086):
                                var16 = enumParam1086;
                            case BagItem(enumParam1087):
                                var16 = enumParam1087;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1088):
                                var16 = enumParam1088;
                            case PreciousLoot(enumParam1089):
                                var16 = enumParam1089;
                            case Meta(enumParam1090):
                                var16 = enumParam1090;
                            case Perk(enumParam1091):
                                var16 = enumParam1091;
                            case Skin(enumParam1092):
                                var16 = enumParam1092;
                            case Head(enumParam1093):
                                var16 = enumParam1093;
                            case Aspect(enumParam1094):
                                var16 = enumParam1094;
                            case BossRushStatueUnlock(enumParam1095):
                                var16 = enumParam1095;
                        }
                        upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftWeapon = { id: var16, forgeLevel: upgradeLevel };
                    }
                    if (this.curSkillSelected == this.rWeapon) {
                        iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind3) {
                            case Weapon(enumParam1096):
                                var16 = enumParam1096;
                            case Active(enumParam1097):
                                var16 = enumParam1097;
                            case Talisman(enumParam1098):
                                var16 = enumParam1098;
                            case BagItem(enumParam1099):
                                var16 = enumParam1099;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1100):
                                var16 = enumParam1100;
                            case PreciousLoot(enumParam1101):
                                var16 = enumParam1101;
                            case Meta(enumParam1102):
                                var16 = enumParam1102;
                            case Perk(enumParam1103):
                                var16 = enumParam1103;
                            case Skin(enumParam1104):
                                var16 = enumParam1104;
                            case Head(enumParam1105):
                                var16 = enumParam1105;
                            case Aspect(enumParam1106):
                                var16 = enumParam1106;
                            case BossRushStatueUnlock(enumParam1107):
                                var16 = enumParam1107;
                        }
                        upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightWeapon = { id: var16, forgeLevel: upgradeLevel2 };
                    }
                    if (this.curSkillSelected == this.lSkill) {
                        iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind4) {
                            case Weapon(enumParam1108):
                                var16 = enumParam1108;
                            case Active(enumParam1109):
                                var16 = enumParam1109;
                            case Talisman(enumParam1110):
                                var16 = enumParam1110;
                            case BagItem(enumParam1111):
                                var16 = enumParam1111;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1112):
                                var16 = enumParam1112;
                            case PreciousLoot(enumParam1113):
                                var16 = enumParam1113;
                            case Meta(enumParam1114):
                                var16 = enumParam1114;
                            case Perk(enumParam1115):
                                var16 = enumParam1115;
                            case Skin(enumParam1116):
                                var16 = enumParam1116;
                            case Head(enumParam1117):
                                var16 = enumParam1117;
                            case Aspect(enumParam1118):
                                var16 = enumParam1118;
                            case BossRushStatueUnlock(enumParam1119):
                                var16 = enumParam1119;
                        }
                        upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftSkill = { id: var16, forgeLevel: upgradeLevel3 };
                    }
                    if (this.curSkillSelected == this.rSkill) {
                        iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind5) {
                            case Weapon(enumParam1120):
                                var16 = enumParam1120;
                            case Active(enumParam1121):
                                var16 = enumParam1121;
                            case Talisman(enumParam1122):
                                var16 = enumParam1122;
                            case BagItem(enumParam1123):
                                var16 = enumParam1123;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1124):
                                var16 = enumParam1124;
                            case PreciousLoot(enumParam1125):
                                var16 = enumParam1125;
                            case Meta(enumParam1126):
                                var16 = enumParam1126;
                            case Perk(enumParam1127):
                                var16 = enumParam1127;
                            case Skin(enumParam1128):
                                var16 = enumParam1128;
                            case Head(enumParam1129):
                                var16 = enumParam1129;
                            case Aspect(enumParam1130):
                                var16 = enumParam1130;
                            case BossRushStatueUnlock(enumParam1131):
                                var16 = enumParam1131;
                        }
                        upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightSkill = { id: var16, forgeLevel: upgradeLevel4 };
                    }
                    ii5 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii5._itemData == null) {
                        dataItem7 = Data.item;
                        kind8 = ii5.kind;
                        switch (kind8) {
                            case Weapon(enumParam1132):
                                var16 = enumParam1132;
                            case Active(enumParam1133):
                                var16 = enumParam1133;
                            case Talisman(enumParam1134):
                                var16 = enumParam1134;
                            case BagItem(enumParam1135):
                                var16 = enumParam1135;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1136):
                                var16 = enumParam1136;
                            case PreciousLoot(enumParam1137):
                                var16 = enumParam1137;
                            case Meta(enumParam1138):
                                var16 = enumParam1138;
                            case Perk(enumParam1139):
                                var16 = enumParam1139;
                            case Skin(enumParam1140):
                                var16 = enumParam1140;
                            case Head(enumParam1141):
                                var16 = enumParam1141;
                            case Aspect(enumParam1142):
                                var16 = enumParam1142;
                            case BossRushStatueUnlock(enumParam1143):
                                var16 = enumParam1143;
                        }
                        ii5._itemData = dataItem7.byId.get(var16);
                    }
                    var779 = (cast ii5._itemData);
                    if ((var779.group == 4 || var779.group == 5 || var779.group == 6) && (ii5.hasTag("DualWeaponBase") || ii5.hasTag("DualWeaponOffhand"))) {
                        if (this.curSkillSelected == this.rWeapon) {
                            var792 = this.lWeapon;
                        } else {
                            var792 = this.rWeapon;
                        }
                        ii6 = this.getItemAt(this.curX, this.curY).ii;
                        ii7 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii7._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = ii7.kind;
                            switch (kind9) {
                                case Weapon(enumParam1144):
                                    var16 = enumParam1144;
                                case Active(enumParam1145):
                                    var16 = enumParam1145;
                                case Talisman(enumParam1146):
                                    var16 = enumParam1146;
                                case BagItem(enumParam1147):
                                    var16 = enumParam1147;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1148):
                                    var16 = enumParam1148;
                                case PreciousLoot(enumParam1149):
                                    var16 = enumParam1149;
                                case Meta(enumParam1150):
                                    var16 = enumParam1150;
                                case Perk(enumParam1151):
                                    var16 = enumParam1151;
                                case Skin(enumParam1152):
                                    var16 = enumParam1152;
                                case Head(enumParam1153):
                                    var16 = enumParam1153;
                                case Aspect(enumParam1154):
                                    var16 = enumParam1154;
                                case BossRushStatueUnlock(enumParam1155):
                                    var16 = enumParam1155;
                            }
                            ii7._itemData = dataItem8.byId.get(var16);
                        }
                        clone2 = ii6.clone(false, ii7._itemData.commonProps.item);
                        var792.useItem(clone2);
                        if (var792 == this.lWeapon) {
                            kind10 = clone2.kind;
                            switch (kind10) {
                                case Weapon(enumParam1156):
                                    var16 = enumParam1156;
                                case Active(enumParam1157):
                                    var16 = enumParam1157;
                                case Talisman(enumParam1158):
                                    var16 = enumParam1158;
                                case BagItem(enumParam1159):
                                    var16 = enumParam1159;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1160):
                                    var16 = enumParam1160;
                                case PreciousLoot(enumParam1161):
                                    var16 = enumParam1161;
                                case Meta(enumParam1162):
                                    var16 = enumParam1162;
                                case Perk(enumParam1163):
                                    var16 = enumParam1163;
                                case Skin(enumParam1164):
                                    var16 = enumParam1164;
                                case Head(enumParam1165):
                                    var16 = enumParam1165;
                                case Aspect(enumParam1166):
                                    var16 = enumParam1166;
                                case BossRushStatueUnlock(enumParam1167):
                                    var16 = enumParam1167;
                            }
                            upgradeLevel5 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: var16, forgeLevel: upgradeLevel5 };
                        }
                        if (var792 == this.rWeapon) {
                            kind11 = clone2.kind;
                            switch (kind11) {
                                case Weapon(enumParam1168):
                                    var16 = enumParam1168;
                                case Active(enumParam1169):
                                    var16 = enumParam1169;
                                case Talisman(enumParam1170):
                                    var16 = enumParam1170;
                                case BagItem(enumParam1171):
                                    var16 = enumParam1171;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1172):
                                    var16 = enumParam1172;
                                case PreciousLoot(enumParam1173):
                                    var16 = enumParam1173;
                                case Meta(enumParam1174):
                                    var16 = enumParam1174;
                                case Perk(enumParam1175):
                                    var16 = enumParam1175;
                                case Skin(enumParam1176):
                                    var16 = enumParam1176;
                                case Head(enumParam1177):
                                    var16 = enumParam1177;
                                case Aspect(enumParam1178):
                                    var16 = enumParam1178;
                                case BossRushStatueUnlock(enumParam1179):
                                    var16 = enumParam1179;
                            }
                            upgradeLevel6 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: var16, forgeLevel: upgradeLevel6 };
                        }
                    }
                    this.curSkillSelected = null;
                }
                if (this.curSkillSelected == null) {
                    var867 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                    var887 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                    var903 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                    var919 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                    get6 = Lang.t.get("Retour", null);
                    var942 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                    var942[0] = cast var867;
                    var942[1] = cast var887;
                    var942[2] = cast var903;
                    var942[3] = cast var919;
                    var942[4] = cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var942));
                } else {
                    var965 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                    var981 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                    get7 = Lang.t.get("Retour", null);
                    var1004 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                    var1004[0] = cast var965;
                    var1004[1] = cast var981;
                    var1004[2] = cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var1004));
                }
            }
        }
    };
        this.rSkill = new Skill(4, this.equipmentFlow);
        if (cg.cgData.forcedRightSkill != null) {
            ii = tool.InventItem.fromItem(cg.cgData.forcedRightSkill.id, null);
            i = 0;
            var83 = cg.cgData.forcedRightSkill.forgeLevel;
            while (i < var83) {
                i++;
                ii.addAffix("QualityUp");
            }
            this.rSkill.useItem(ii);
        }
        var rSkill3: Skill = this.rSkill;
        var var362: Float = Skill.ICONBG_SIZE + (rSkill3.mainBg == null ? 0 : 2);
        var var366: Int = Std.int(rSkill3.get_pixelScale() * var362);
        var rSkill2: Skill = this.rSkill;
        var83 = Skill.ICONBG_SIZE + (rSkill2.mainBg == null ? 0 : 12);
        var var370: Float = rSkill2.get_pixelScale() * var83;
        var83 = Std.int(var370);
        inter = new h2d.Interactive(var366, var83, this.rSkill, null);
        inter.onMove = function(e: hxd.Event) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        var var16: Bool;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam41):
                        var13 = enumParam41;
                    case Active(enumParam42):
                        var13 = enumParam42;
                    case Talisman(enumParam43):
                        var13 = enumParam43;
                    case BagItem(enumParam44):
                        var13 = enumParam44;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam45):
                        var13 = enumParam45;
                    case PreciousLoot(enumParam46):
                        var13 = enumParam46;
                    case Meta(enumParam47):
                        var13 = enumParam47;
                    case Perk(enumParam48):
                        var13 = enumParam48;
                    case Skin(enumParam49):
                        var13 = enumParam49;
                    case Head(enumParam50):
                        var13 = enumParam50;
                    case Aspect(enumParam51):
                        var13 = enumParam51;
                    case BossRushStatueUnlock(enumParam52):
                        var13 = enumParam52;
                }
                ii2._itemData = dataItem.byId.get(var13);
            }
            var var31: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var16 = var31.group == 0 || var31.group == 1 || var31.group == 2 || var31.group == 3;
        } else {
            var16 = false;
        }
        if (var16) {
            this.curSkillSelected = this.rSkill;
        }
    };
        inter.onClick = function(e: hxd.Event) {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var16: String = "";
        var var15: String = "";
        var var19: Bool;
        var ii3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var138: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var ii4: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var173: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var185: Skill;
        var var148: Skill;
        var curSkillSelectedIi: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var209: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var219: Bool;
        var arg0CurSkillSelected: Skill;
        var var34: Skill;
        var curSkillSelectedIi2: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var264: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var rWeapon3: Bool;
        var arg0CurSkillSelected2: Skill;
        var var276: Skill;
        var curSkillSelectedIi3: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var321: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var331: Bool;
        var arg0CurSkillSelected3: Skill;
        var var333: Skill;
        var var43: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var50: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var51: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var52: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get2: String;
        var var54: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var418: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var434: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get3: String;
        var var457: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var477: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var497: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var513: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var529: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get4: String;
        var var552: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var561: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var575: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var591: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get5: String;
        var var614: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var619: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var iiKind2: tool.InventItemKind;
        var upgradeLevel: Int;
        var iiKind3: tool.InventItemKind;
        var upgradeLevel2: Int;
        var iiKind4: tool.InventItemKind;
        var upgradeLevel3: Int;
        var iiKind5: tool.InventItemKind;
        var upgradeLevel4: Int;
        var ii5: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var var779: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var792: Skill;
        var ii6: tool.InventItem;
        var ii7: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind9: tool.InventItemKind;
        var clone2: tool.InventItem;
        var kind10: tool.InventItemKind;
        var upgradeLevel5: Int;
        var kind11: tool.InventItemKind;
        var upgradeLevel6: Int;
        var var867: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var887: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var903: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var919: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get6: String;
        var var942: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var965: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var981: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get7: String;
        var var1004: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(var14):
                        var16 = var14;
                        var15 = var14;
                    case Active(var61):
                        var16 = var61;
                        var15 = var61;
                    case Talisman(var62):
                        var16 = var62;
                        var15 = var62;
                    case BagItem(var63):
                        var16 = var63;
                        var15 = var63;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(var65):
                        var16 = var65;
                        var15 = var65;
                    case PreciousLoot(var66):
                        var16 = var66;
                        var15 = var66;
                    case Meta(var67):
                        var16 = var67;
                        var15 = var67;
                    case Perk(var68):
                        var16 = var68;
                        var15 = var68;
                    case Skin(var69):
                        var16 = var69;
                        var15 = var69;
                    case Head(var70):
                        var16 = var70;
                        var15 = var70;
                    case Aspect(var71):
                        var16 = var71;
                        var15 = var71;
                    case BossRushStatueUnlock(var72):
                        var16 = var72;
                        var15 = var72;
                }
                ii2._itemData = dataItem.byId.get(var15);
            }
            var var74: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var19 = var74.group == 0 || var74.group == 1 || var74.group == 2 || var74.group == 3;
        } else {
            var19 = false;
        }
        if (var19) {
            var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
            var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
            switch (iiKind) {
                case Weapon(var89):
                    var16 = var89;
                    var15 = var89;
                case Active(var90):
                    var16 = var90;
                    var15 = var90;
                case Talisman(var91):
                    var16 = var91;
                    var15 = var91;
                case BagItem(var92):
                    var16 = var92;
                    var15 = var92;
                case __D_Passive:
                    var15 = null;
                case Consumable(var94):
                    var16 = var94;
                    var15 = var94;
                case PreciousLoot(var95):
                    var16 = var95;
                    var15 = var95;
                case Meta(var96):
                    var16 = var96;
                    var15 = var96;
                case Perk(var97):
                    var16 = var97;
                    var15 = var97;
                case Skin(var98):
                    var16 = var98;
                    var15 = var98;
                case Head(var99):
                    var16 = var99;
                    var15 = var99;
                case Aspect(var100):
                    var16 = var100;
                    var15 = var100;
                case BossRushStatueUnlock(rSkill2):
                    var16 = rSkill2;
                    var15 = rSkill2;
            }
            if (!userItemMeta.hasUnlockedItem(var15)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            } else {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                if (this.curSkillSelected == null) {
                    ii3 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii3._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = ii3.kind;
                        switch (kind3) {
                            case Weapon(enumParam1024):
                                var16 = enumParam1024;
                            case Active(enumParam1025):
                                var16 = enumParam1025;
                            case Talisman(enumParam1026):
                                var16 = enumParam1026;
                            case BagItem(enumParam1027):
                                var16 = enumParam1027;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1028):
                                var16 = enumParam1028;
                            case PreciousLoot(enumParam1029):
                                var16 = enumParam1029;
                            case Meta(enumParam1030):
                                var16 = enumParam1030;
                            case Perk(enumParam1031):
                                var16 = enumParam1031;
                            case Skin(enumParam1032):
                                var16 = enumParam1032;
                            case Head(enumParam1033):
                                var16 = enumParam1033;
                            case Aspect(enumParam1034):
                                var16 = enumParam1034;
                            case BossRushStatueUnlock(enumParam1035):
                                var16 = enumParam1035;
                        }
                        ii3._itemData = dataItem2.byId.get(var16);
                    }
                    var138 = (cast ii3._itemData);
                    if (var138.group != 4 && var138.group != 5 && var138.group != 6) {
                        ii4 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii4._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = ii4.kind;
                            switch (kind4) {
                                case Weapon(enumParam1036):
                                    var16 = enumParam1036;
                                case Active(enumParam1037):
                                    var16 = enumParam1037;
                                case Talisman(enumParam1038):
                                    var16 = enumParam1038;
                                case BagItem(enumParam1039):
                                    var16 = enumParam1039;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1040):
                                    var16 = enumParam1040;
                                case PreciousLoot(enumParam1041):
                                    var16 = enumParam1041;
                                case Meta(enumParam1042):
                                    var16 = enumParam1042;
                                case Perk(enumParam1043):
                                    var16 = enumParam1043;
                                case Skin(enumParam1044):
                                    var16 = enumParam1044;
                                case Head(enumParam1045):
                                    var16 = enumParam1045;
                                case Aspect(enumParam1046):
                                    var16 = enumParam1046;
                                case BossRushStatueUnlock(enumParam1047):
                                    var16 = enumParam1047;
                            }
                            ii4._itemData = dataItem3.byId.get(var16);
                        }
                        var173 = (cast ii4._itemData);
                        if (var173.group == 0 || var173.group == 1 || var173.group == 2 || var173.group == 3) {
                            if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                var185 = this.rSkill;
                            } else {
                                var185 = this.lSkill;
                            }
                            this.curSkillSelected = var185;
                        }
                    } else {
                        if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                            var148 = this.rWeapon;
                        } else {
                            var148 = this.lWeapon;
                        }
                        this.curSkillSelected = var148;
                    }
                } else {
                    curSkillSelectedIi = this.curSkillSelected.ii;
                    if (curSkillSelectedIi != null) {
                        if (curSkillSelectedIi._itemData == null) {
                            dataItem4 = Data.item;
                            kind5 = curSkillSelectedIi.kind;
                            switch (kind5) {
                                case Weapon(enumParam1048):
                                    var16 = enumParam1048;
                                case Active(enumParam1049):
                                    var16 = enumParam1049;
                                case Talisman(enumParam1050):
                                    var16 = enumParam1050;
                                case BagItem(enumParam1051):
                                    var16 = enumParam1051;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1052):
                                    var16 = enumParam1052;
                                case PreciousLoot(enumParam1053):
                                    var16 = enumParam1053;
                                case Meta(enumParam1054):
                                    var16 = enumParam1054;
                                case Perk(enumParam1055):
                                    var16 = enumParam1055;
                                case Skin(enumParam1056):
                                    var16 = enumParam1056;
                                case Head(enumParam1057):
                                    var16 = enumParam1057;
                                case Aspect(enumParam1058):
                                    var16 = enumParam1058;
                                case BossRushStatueUnlock(enumParam1059):
                                    var16 = enumParam1059;
                            }
                            curSkillSelectedIi._itemData = dataItem4.byId.get(var16);
                        }
                        var209 = (cast curSkillSelectedIi._itemData);
                        var219 = (var209.group == 4 || var209.group == 5 || var209.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                    } else {
                        var219 = false;
                    }
                    if (var219) {
                        arg0CurSkillSelected = this.curSkillSelected;
                        if (arg0CurSkillSelected == this.lWeapon) {
                            var34 = this.rWeapon;
                        } else {
                            var34 = this.lWeapon;
                        }
                        this.curSkillSelected = var34;
                        curSkillSelectedIi2 = this.curSkillSelected.ii;
                        this.curSkillSelected.useItem(null);
                        if (this.curSkillSelected == this.lWeapon) {
                            this.cg.cgData.forcedLeftWeapon = null;
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            this.cg.cgData.forcedRightWeapon = null;
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            this.cg.cgData.forcedLeftSkill = null;
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            this.cg.cgData.forcedRightSkill = null;
                        }
                        if (curSkillSelectedIi2 != null) {
                            if (curSkillSelectedIi2._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = curSkillSelectedIi2.kind;
                                switch (kind6) {
                                    case Weapon(enumParam1060):
                                        var16 = enumParam1060;
                                    case Active(enumParam1061):
                                        var16 = enumParam1061;
                                    case Talisman(enumParam1062):
                                        var16 = enumParam1062;
                                    case BagItem(enumParam1063):
                                        var16 = enumParam1063;
                                    case __D_Passive:
                                        var16 = null;
                                    case Consumable(enumParam1064):
                                        var16 = enumParam1064;
                                    case PreciousLoot(enumParam1065):
                                        var16 = enumParam1065;
                                    case Meta(enumParam1066):
                                        var16 = enumParam1066;
                                    case Perk(enumParam1067):
                                        var16 = enumParam1067;
                                    case Skin(enumParam1068):
                                        var16 = enumParam1068;
                                    case Head(enumParam1069):
                                        var16 = enumParam1069;
                                    case Aspect(enumParam1070):
                                        var16 = enumParam1070;
                                    case BossRushStatueUnlock(enumParam1071):
                                        var16 = enumParam1071;
                                }
                                curSkillSelectedIi2._itemData = dataItem5.byId.get(var16);
                            }
                            var264 = (cast curSkillSelectedIi2._itemData);
                            rWeapon3 = (var264.group == 4 || var264.group == 5 || var264.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                        } else {
                            rWeapon3 = false;
                        }
                        if (rWeapon3) {
                            arg0CurSkillSelected2 = this.curSkillSelected;
                            if (arg0CurSkillSelected2 == this.lWeapon) {
                                var276 = this.rWeapon;
                            } else {
                                var276 = this.lWeapon;
                            }
                            this.curSkillSelected = var276;
                            curSkillSelectedIi3 = this.curSkillSelected.ii;
                            this.curSkillSelected.useItem(null);
                            if (this.curSkillSelected == this.lWeapon) {
                                this.cg.cgData.forcedLeftWeapon = null;
                            }
                            if (this.curSkillSelected == this.rWeapon) {
                                this.cg.cgData.forcedRightWeapon = null;
                            }
                            if (this.curSkillSelected == this.lSkill) {
                                this.cg.cgData.forcedLeftSkill = null;
                            }
                            if (this.curSkillSelected == this.rSkill) {
                                this.cg.cgData.forcedRightSkill = null;
                            }
                            if (curSkillSelectedIi3 != null) {
                                if (curSkillSelectedIi3._itemData == null) {
                                    dataItem6 = Data.item;
                                    kind7 = curSkillSelectedIi3.kind;
                                    switch (kind7) {
                                        case Weapon(enumParam1072):
                                            var16 = enumParam1072;
                                        case Active(enumParam1073):
                                            var16 = enumParam1073;
                                        case Talisman(enumParam1074):
                                            var16 = enumParam1074;
                                        case BagItem(enumParam1075):
                                            var16 = enumParam1075;
                                        case __D_Passive:
                                            var16 = null;
                                        case Consumable(enumParam1076):
                                            var16 = enumParam1076;
                                        case PreciousLoot(enumParam1077):
                                            var16 = enumParam1077;
                                        case Meta(enumParam1078):
                                            var16 = enumParam1078;
                                        case Perk(enumParam1079):
                                            var16 = enumParam1079;
                                        case Skin(enumParam1080):
                                            var16 = enumParam1080;
                                        case Head(enumParam1081):
                                            var16 = enumParam1081;
                                        case Aspect(enumParam1082):
                                            var16 = enumParam1082;
                                        case BossRushStatueUnlock(enumParam1083):
                                            var16 = enumParam1083;
                                    }
                                    curSkillSelectedIi3._itemData = dataItem6.byId.get(var16);
                                }
                                var321 = (cast curSkillSelectedIi3._itemData);
                                var331 = (var321.group == 4 || var321.group == 5 || var321.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                            } else {
                                var331 = false;
                            }
                            if (var331) {
                                arg0CurSkillSelected3 = this.curSkillSelected;
                                if (arg0CurSkillSelected3 == this.lWeapon) {
                                    var333 = this.rWeapon;
                                } else {
                                    var333 = this.lWeapon;
                                }
                                this.curSkillSelected = var333;
                                this.onReset();
                                this.curSkillSelected = arg0CurSkillSelected3;
                            }
                            if (this.curSkillSelected == null) {
                                var43 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                                var50 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                                var51 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                                var52 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                                get2 = Lang.t.get("Retour", null);
                                var54 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                var54[0] = cast var43;
                                var54[1] = cast var50;
                                var54[2] = cast var51;
                                var54[3] = cast var52;
                                var54[4] = cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var54));
                            } else {
                                var418 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                                var434 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                                get3 = Lang.t.get("Retour", null);
                                var457 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                var457[0] = cast var418;
                                var457[1] = cast var434;
                                var457[2] = cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var457));
                            }
                            this.curSkillSelected = arg0CurSkillSelected2;
                        }
                        if (this.curSkillSelected == null) {
                            var477 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                            var497 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                            var513 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                            var529 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                            get4 = Lang.t.get("Retour", null);
                            var552 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            var552[0] = cast var477;
                            var552[1] = cast var497;
                            var552[2] = cast var513;
                            var552[3] = cast var529;
                            var561 = cast {};
                            var561.acts = [16];
                            var16 = get4;
                            var561.label = get4;
                            var561.cond = null;
                            var552[4] = cast var561;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var552));
                        } else {
                            var575 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                            var591 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                            get5 = Lang.t.get("Retour", null);
                            var614 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            var614[0] = cast var575;
                            var614[1] = cast var591;
                            var619 = cast {};
                            var619.acts = [16];
                            var16 = get5;
                            var619.label = get5;
                            var619.cond = null;
                            var614[2] = cast var619;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var614));
                        }
                        this.curSkillSelected = arg0CurSkillSelected;
                    }
                    this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                    if (this.curSkillSelected == this.lWeapon) {
                        iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind2) {
                            case Weapon(enumParam1084):
                                var16 = enumParam1084;
                            case Active(enumParam1085):
                                var16 = enumParam1085;
                            case Talisman(enumParam1086):
                                var16 = enumParam1086;
                            case BagItem(enumParam1087):
                                var16 = enumParam1087;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1088):
                                var16 = enumParam1088;
                            case PreciousLoot(enumParam1089):
                                var16 = enumParam1089;
                            case Meta(enumParam1090):
                                var16 = enumParam1090;
                            case Perk(enumParam1091):
                                var16 = enumParam1091;
                            case Skin(enumParam1092):
                                var16 = enumParam1092;
                            case Head(enumParam1093):
                                var16 = enumParam1093;
                            case Aspect(enumParam1094):
                                var16 = enumParam1094;
                            case BossRushStatueUnlock(enumParam1095):
                                var16 = enumParam1095;
                        }
                        upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftWeapon = { id: var16, forgeLevel: upgradeLevel };
                    }
                    if (this.curSkillSelected == this.rWeapon) {
                        iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind3) {
                            case Weapon(enumParam1096):
                                var16 = enumParam1096;
                            case Active(enumParam1097):
                                var16 = enumParam1097;
                            case Talisman(enumParam1098):
                                var16 = enumParam1098;
                            case BagItem(enumParam1099):
                                var16 = enumParam1099;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1100):
                                var16 = enumParam1100;
                            case PreciousLoot(enumParam1101):
                                var16 = enumParam1101;
                            case Meta(enumParam1102):
                                var16 = enumParam1102;
                            case Perk(enumParam1103):
                                var16 = enumParam1103;
                            case Skin(enumParam1104):
                                var16 = enumParam1104;
                            case Head(enumParam1105):
                                var16 = enumParam1105;
                            case Aspect(enumParam1106):
                                var16 = enumParam1106;
                            case BossRushStatueUnlock(enumParam1107):
                                var16 = enumParam1107;
                        }
                        upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightWeapon = { id: var16, forgeLevel: upgradeLevel2 };
                    }
                    if (this.curSkillSelected == this.lSkill) {
                        iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind4) {
                            case Weapon(enumParam1108):
                                var16 = enumParam1108;
                            case Active(enumParam1109):
                                var16 = enumParam1109;
                            case Talisman(enumParam1110):
                                var16 = enumParam1110;
                            case BagItem(enumParam1111):
                                var16 = enumParam1111;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1112):
                                var16 = enumParam1112;
                            case PreciousLoot(enumParam1113):
                                var16 = enumParam1113;
                            case Meta(enumParam1114):
                                var16 = enumParam1114;
                            case Perk(enumParam1115):
                                var16 = enumParam1115;
                            case Skin(enumParam1116):
                                var16 = enumParam1116;
                            case Head(enumParam1117):
                                var16 = enumParam1117;
                            case Aspect(enumParam1118):
                                var16 = enumParam1118;
                            case BossRushStatueUnlock(enumParam1119):
                                var16 = enumParam1119;
                        }
                        upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftSkill = { id: var16, forgeLevel: upgradeLevel3 };
                    }
                    if (this.curSkillSelected == this.rSkill) {
                        iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind5) {
                            case Weapon(enumParam1120):
                                var16 = enumParam1120;
                            case Active(enumParam1121):
                                var16 = enumParam1121;
                            case Talisman(enumParam1122):
                                var16 = enumParam1122;
                            case BagItem(enumParam1123):
                                var16 = enumParam1123;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1124):
                                var16 = enumParam1124;
                            case PreciousLoot(enumParam1125):
                                var16 = enumParam1125;
                            case Meta(enumParam1126):
                                var16 = enumParam1126;
                            case Perk(enumParam1127):
                                var16 = enumParam1127;
                            case Skin(enumParam1128):
                                var16 = enumParam1128;
                            case Head(enumParam1129):
                                var16 = enumParam1129;
                            case Aspect(enumParam1130):
                                var16 = enumParam1130;
                            case BossRushStatueUnlock(enumParam1131):
                                var16 = enumParam1131;
                        }
                        upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightSkill = { id: var16, forgeLevel: upgradeLevel4 };
                    }
                    ii5 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii5._itemData == null) {
                        dataItem7 = Data.item;
                        kind8 = ii5.kind;
                        switch (kind8) {
                            case Weapon(enumParam1132):
                                var16 = enumParam1132;
                            case Active(enumParam1133):
                                var16 = enumParam1133;
                            case Talisman(enumParam1134):
                                var16 = enumParam1134;
                            case BagItem(enumParam1135):
                                var16 = enumParam1135;
                            case __D_Passive:
                                var16 = null;
                            case Consumable(enumParam1136):
                                var16 = enumParam1136;
                            case PreciousLoot(enumParam1137):
                                var16 = enumParam1137;
                            case Meta(enumParam1138):
                                var16 = enumParam1138;
                            case Perk(enumParam1139):
                                var16 = enumParam1139;
                            case Skin(enumParam1140):
                                var16 = enumParam1140;
                            case Head(enumParam1141):
                                var16 = enumParam1141;
                            case Aspect(enumParam1142):
                                var16 = enumParam1142;
                            case BossRushStatueUnlock(enumParam1143):
                                var16 = enumParam1143;
                        }
                        ii5._itemData = dataItem7.byId.get(var16);
                    }
                    var779 = (cast ii5._itemData);
                    if ((var779.group == 4 || var779.group == 5 || var779.group == 6) && (ii5.hasTag("DualWeaponBase") || ii5.hasTag("DualWeaponOffhand"))) {
                        if (this.curSkillSelected == this.rWeapon) {
                            var792 = this.lWeapon;
                        } else {
                            var792 = this.rWeapon;
                        }
                        ii6 = this.getItemAt(this.curX, this.curY).ii;
                        ii7 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii7._itemData == null) {
                            dataItem8 = Data.item;
                            kind9 = ii7.kind;
                            switch (kind9) {
                                case Weapon(enumParam1144):
                                    var16 = enumParam1144;
                                case Active(enumParam1145):
                                    var16 = enumParam1145;
                                case Talisman(enumParam1146):
                                    var16 = enumParam1146;
                                case BagItem(enumParam1147):
                                    var16 = enumParam1147;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1148):
                                    var16 = enumParam1148;
                                case PreciousLoot(enumParam1149):
                                    var16 = enumParam1149;
                                case Meta(enumParam1150):
                                    var16 = enumParam1150;
                                case Perk(enumParam1151):
                                    var16 = enumParam1151;
                                case Skin(enumParam1152):
                                    var16 = enumParam1152;
                                case Head(enumParam1153):
                                    var16 = enumParam1153;
                                case Aspect(enumParam1154):
                                    var16 = enumParam1154;
                                case BossRushStatueUnlock(enumParam1155):
                                    var16 = enumParam1155;
                            }
                            ii7._itemData = dataItem8.byId.get(var16);
                        }
                        clone2 = ii6.clone(false, ii7._itemData.commonProps.item);
                        var792.useItem(clone2);
                        if (var792 == this.lWeapon) {
                            kind10 = clone2.kind;
                            switch (kind10) {
                                case Weapon(enumParam1156):
                                    var16 = enumParam1156;
                                case Active(enumParam1157):
                                    var16 = enumParam1157;
                                case Talisman(enumParam1158):
                                    var16 = enumParam1158;
                                case BagItem(enumParam1159):
                                    var16 = enumParam1159;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1160):
                                    var16 = enumParam1160;
                                case PreciousLoot(enumParam1161):
                                    var16 = enumParam1161;
                                case Meta(enumParam1162):
                                    var16 = enumParam1162;
                                case Perk(enumParam1163):
                                    var16 = enumParam1163;
                                case Skin(enumParam1164):
                                    var16 = enumParam1164;
                                case Head(enumParam1165):
                                    var16 = enumParam1165;
                                case Aspect(enumParam1166):
                                    var16 = enumParam1166;
                                case BossRushStatueUnlock(enumParam1167):
                                    var16 = enumParam1167;
                            }
                            upgradeLevel5 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: var16, forgeLevel: upgradeLevel5 };
                        }
                        if (var792 == this.rWeapon) {
                            kind11 = clone2.kind;
                            switch (kind11) {
                                case Weapon(enumParam1168):
                                    var16 = enumParam1168;
                                case Active(enumParam1169):
                                    var16 = enumParam1169;
                                case Talisman(enumParam1170):
                                    var16 = enumParam1170;
                                case BagItem(enumParam1171):
                                    var16 = enumParam1171;
                                case __D_Passive:
                                    var16 = null;
                                case Consumable(enumParam1172):
                                    var16 = enumParam1172;
                                case PreciousLoot(enumParam1173):
                                    var16 = enumParam1173;
                                case Meta(enumParam1174):
                                    var16 = enumParam1174;
                                case Perk(enumParam1175):
                                    var16 = enumParam1175;
                                case Skin(enumParam1176):
                                    var16 = enumParam1176;
                                case Head(enumParam1177):
                                    var16 = enumParam1177;
                                case Aspect(enumParam1178):
                                    var16 = enumParam1178;
                                case BossRushStatueUnlock(enumParam1179):
                                    var16 = enumParam1179;
                            }
                            upgradeLevel6 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: var16, forgeLevel: upgradeLevel6 };
                        }
                    }
                    this.curSkillSelected = null;
                }
                if (this.curSkillSelected == null) {
                    var867 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                    var887 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                    var903 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                    var919 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                    get6 = Lang.t.get("Retour", null);
                    var942 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                    var942[0] = cast var867;
                    var942[1] = cast var887;
                    var942[2] = cast var903;
                    var942[3] = cast var919;
                    var942[4] = cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var942));
                } else {
                    var965 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                    var981 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                    get7 = Lang.t.get("Retour", null);
                    var1004 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                    var1004[0] = cast var965;
                    var1004[1] = cast var981;
                    var1004[2] = cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var1004));
                }
            }
        }
    };
        var var375: Null<Float> = 0.5;
        var var377: Null<Float> = cast 1;
        var equipmentFlow2: h2d.Flow = this.equipmentFlow;
        if (var377 == null) {
            var377 = 0.0;
        }
        if (var375 == null) {
            var375 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowDown");
        if (equipmentFlow2 != null) {
            equipmentFlow2.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(var375, Float);
        pivot4.centerFactorY = cast(var377, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        var zzSmooth2: Null<Bool> = null;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.curSkillArrow = hSprite3;
        this.equipmentFlow.getProperties(this.curSkillArrow).set_isAbsolute(true);
        var var399: Null<Float> = 0.5;
        var var108: Null<Float> = cast 1;
        var equipmentFlow3: h2d.Flow = this.equipmentFlow;
        if (var108 == null) {
            var108 = 0.0;
        }
        if (var399 == null) {
            var399 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrowDownEmpty");
        if (equipmentFlow3 != null) {
            equipmentFlow3.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(var399, Float);
        pivot5.centerFactorY = cast(var108, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
        var zzSmooth3: Null<Bool> = null;
        if (zzSmooth3 != null) {
            hSprite4.smooth = zzSmooth3;
        }
        this.dualSkillArrow = hSprite4;
        this.equipmentFlow.getProperties(this.dualSkillArrow).set_isAbsolute(true);
        this.flowHelp = new h2d.Flow(this.root);
        this.flowHelp.set_isVertical(true);
        this.flowHelp.onBeforeReflow = function() {
        this.flowHelp.removeChildren();
        this.flowHelp.set_verticalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var f: h2d.Flow = new h2d.Flow(this.flowHelp);
        f.set_verticalAlign(h2d.FlowAlign.Middle);
        f.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        var statusIcon: HSprite = new HSprite(Assets.ui, "locked");
        if (f != null) {
            f.addChild(statusIcon);
        }
        var statusIconPivot: SpritePivot = statusIcon.pivot;
        statusIconPivot.centerFactorX = 0.0;
        statusIconPivot.centerFactorY = 0.0;
        statusIconPivot.usingFactor = true;
        statusIconPivot.isUndefined = false;
        var zzSmooth4: Null<Bool> = null;
        if (zzSmooth4 != null) {
            statusIcon.smooth = zzSmooth4;
        }
        var pixelScale: Float = this.get_pixelScale();
        statusIcon.posChanged = true;
        statusIcon.scaleX = pixelScale;
        statusIcon.posChanged = true;
        statusIcon.scaleY = pixelScale;
        var var22: Int = Std.int(this.get_pixelScale() * 25.0);
        f.getProperties(statusIcon).minWidth = var22;
        var text: Text = new Text(f, false, null);
        text.set_text(GetText.inlineL113(Lang.t, "Nécessite d'être débloqué auprès du Collecteur", null));
        text.maxWidthWanted = Std.int(this.fbItems.x) >> 1;
        text.onResize();
    };
        this.curSkillSelected = null;
        this.onResize();
    }

    public function showGroup(): Void {
        this.wrapperItem.removeChildren();
        this.title.set_text(Lang.getGroupName(this.curGroup, true));
        var cx: Int = 0;
        var cy: Int = 0;
        this.wid = 5;
        var f: h2d.Flow;
        var ii: tool.InventItem;
        this.items = ([] : Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var ii: tool.InventItem; }>);
        var item: { var cx: Int; var cy: Int; var f: h2d.Flow; var ii: tool.InventItem; };
        var all: Array<{ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }> = cast (cast (Data.item.all)).copy();
        var var18: (({ var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }, { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }) -> Int) = (a, b) -> (this.cg.user.itemMeta.hasUnlockedItem(a.id) && !this.cg.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1);
        var var19: ((Dynamic, Dynamic) -> Int);
        var19 = var18;
        all.sort(var19);
        for (s in all) {
            if (s.group == this.curGroup && s.droppable && !tool.DLC.itemIsPressHidden(s.id)) {
                this.hei = cy + 1;
                var cgUser: User;
                cgUser = this.cg.user;
                var itemMeta2: tool.ItemMetaManager;
                itemMeta2 = cgUser.itemMeta;
                var hasUnlockedItem2: Bool;
                hasUnlockedItem2 = cgUser.itemMeta.hasUnlockedItem(s.id);
                var isLocked: Bool;
                isLocked = !hasUnlockedItem2;
                f = new h2d.Flow(this.wrapperItem);
                var bmp: h2d.Drawable;
                if (isLocked) {
                    var hSprite: HSprite;
                    hSprite = new HSprite(Assets.ui, "locked");
                    if (f != null) {
                        f.addChild(hSprite);
                    }
                    var pivot2: SpritePivot;
                    pivot2 = hSprite.pivot;
                    pivot2.centerFactorX = 0.0;
                    pivot2.centerFactorY = 0.0;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                    var zzSmooth5: Null<Bool> = null;
                    if (zzSmooth5 != null) {
                        hSprite.smooth = zzSmooth5;
                    }
                    bmp = hSprite;
                } else {
                    bmp = Icon.createItemIcon(s.id, f);
                }
                ii = tool.InventItem.fromItem(s.id, null);
                var i: Int;
                i = 0;
                var curForgeLevel2: Int;
                curForgeLevel2 = this.curForgeLevel;
                while (i < curForgeLevel2) {
                    i++;
                    ii.addAffix("QualityUp");
                }
                item = { f: f, ii: ii, cx: cx, cy: cy };
                this.items.push(item);
                f.onBeforeReflow = () -> __anon_36763(__ClosureCtx_23891.Ctx(this, bmp));
                var inter: h2d.Interactive;
                inter = new h2d.Interactive(24.0, 24.0, bmp, null);
                var var49: ((hxd.Event) -> Void);
                var49 = (this_) -> {
        if (this.curSkillSelected == null) {
            this.curX = item.cx;
            this.curY = item.cy;
            this.updateSelection();
        }
        return;
    };
                inter.onMove = var49;
                inter.onClick = function(e: hxd.Event) {
        var var15: String = "";
        var var14: String = "";
        var ii2: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var103: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var ii3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var138: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var150: Skill;
        var var113: Skill;
        var curSkillSelectedIi: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var174: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var184: Bool;
        var arg0CurSkillSelected: Skill;
        var var34: Skill;
        var curSkillSelectedIi2: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var229: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var239: Bool;
        var arg0CurSkillSelected2: Skill;
        var var241: Skill;
        var curSkillSelectedIi3: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var286: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var296: Bool;
        var arg0CurSkillSelected3: Skill;
        var var298: Skill;
        var var43: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var50: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var51: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var52: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get2: String;
        var var54: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var383: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var399: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get3: String;
        var var422: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var442: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var462: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var478: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var494: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get4: String;
        var var517: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var526: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var540: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var556: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get5: String;
        var var579: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var584: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var iiKind2: tool.InventItemKind;
        var upgradeLevel: Int;
        var iiKind3: tool.InventItemKind;
        var upgradeLevel2: Int;
        var iiKind4: tool.InventItemKind;
        var upgradeLevel3: Int;
        var iiKind5: tool.InventItemKind;
        var upgradeLevel4: Int;
        var ii4: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var744: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var757: Skill;
        var ii5: tool.InventItem;
        var ii6: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var clone2: tool.InventItem;
        var kind9: tool.InventItemKind;
        var upgradeLevel5: Int;
        var kind10: tool.InventItemKind;
        var upgradeLevel6: Int;
        var var832: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var852: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var868: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var884: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get6: String;
        var var907: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var930: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var var946: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var get7: String;
        var var969: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        if (this.curSkillSelected == null) {
            var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
            var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
            switch (iiKind) {
                case Weapon(var13):
                    var15 = var13;
                    var14 = var13;
                case Active(var61):
                    var15 = var61;
                    var14 = var61;
                case Talisman(hasUnlockedItem2):
                    var15 = hasUnlockedItem2;
                    var14 = hasUnlockedItem2;
                case BagItem(var63):
                    var15 = var63;
                    var14 = var63;
                case __D_Passive:
                    var14 = null;
                case Consumable(var65):
                    var15 = var65;
                    var14 = var65;
                case PreciousLoot(var66):
                    var15 = var66;
                    var14 = var66;
                case Meta(var67):
                    var15 = var67;
                    var14 = var67;
                case Perk(var68):
                    var15 = var68;
                    var14 = var68;
                case Skin(var69):
                    var15 = var69;
                    var14 = var69;
                case Head(var70):
                    var15 = var70;
                    var14 = var70;
                case Aspect(var71):
                    var15 = var71;
                    var14 = var71;
                case BossRushStatueUnlock(var72):
                    var15 = var72;
                    var14 = var72;
            }
            if (!userItemMeta.hasUnlockedItem(var14)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            } else {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                if (this.curSkillSelected == null) {
                    ii2 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii2._itemData == null) {
                        dataItem = Data.item;
                        kind2 = ii2.kind;
                        switch (kind2) {
                            case Weapon(enumParam989):
                                var15 = enumParam989;
                            case Active(enumParam990):
                                var15 = enumParam990;
                            case Talisman(enumParam991):
                                var15 = enumParam991;
                            case BagItem(enumParam992):
                                var15 = enumParam992;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam993):
                                var15 = enumParam993;
                            case PreciousLoot(enumParam994):
                                var15 = enumParam994;
                            case Meta(enumParam995):
                                var15 = enumParam995;
                            case Perk(enumParam996):
                                var15 = enumParam996;
                            case Skin(enumParam997):
                                var15 = enumParam997;
                            case Head(enumParam998):
                                var15 = enumParam998;
                            case Aspect(enumParam999):
                                var15 = enumParam999;
                            case BossRushStatueUnlock(enumParam1000):
                                var15 = enumParam1000;
                        }
                        ii2._itemData = dataItem.byId.get(var15);
                    }
                    var103 = (cast ii2._itemData);
                    if (var103.group != 4 && var103.group != 5 && var103.group != 6) {
                        ii3 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii3._itemData == null) {
                            dataItem2 = Data.item;
                            kind3 = ii3.kind;
                            switch (kind3) {
                                case Weapon(enumParam1001):
                                    var15 = enumParam1001;
                                case Active(enumParam1002):
                                    var15 = enumParam1002;
                                case Talisman(enumParam1003):
                                    var15 = enumParam1003;
                                case BagItem(enumParam1004):
                                    var15 = enumParam1004;
                                case __D_Passive:
                                    var15 = null;
                                case Consumable(enumParam1005):
                                    var15 = enumParam1005;
                                case PreciousLoot(enumParam1006):
                                    var15 = enumParam1006;
                                case Meta(enumParam1007):
                                    var15 = enumParam1007;
                                case Perk(enumParam1008):
                                    var15 = enumParam1008;
                                case Skin(enumParam1009):
                                    var15 = enumParam1009;
                                case Head(enumParam1010):
                                    var15 = enumParam1010;
                                case Aspect(enumParam1011):
                                    var15 = enumParam1011;
                                case BossRushStatueUnlock(enumParam1012):
                                    var15 = enumParam1012;
                            }
                            ii3._itemData = dataItem2.byId.get(var15);
                        }
                        var138 = (cast ii3._itemData);
                        if (var138.group == 0 || var138.group == 1 || var138.group == 2 || var138.group == 3) {
                            if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                var150 = this.rSkill;
                            } else {
                                var150 = this.lSkill;
                            }
                            this.curSkillSelected = var150;
                        }
                    } else {
                        if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                            var113 = this.rWeapon;
                        } else {
                            var113 = this.lWeapon;
                        }
                        this.curSkillSelected = var113;
                    }
                } else {
                    curSkillSelectedIi = this.curSkillSelected.ii;
                    if (curSkillSelectedIi != null) {
                        if (curSkillSelectedIi._itemData == null) {
                            dataItem3 = Data.item;
                            kind4 = curSkillSelectedIi.kind;
                            switch (kind4) {
                                case Weapon(enumParam1013):
                                    var15 = enumParam1013;
                                case Active(enumParam1014):
                                    var15 = enumParam1014;
                                case Talisman(enumParam1015):
                                    var15 = enumParam1015;
                                case BagItem(enumParam1016):
                                    var15 = enumParam1016;
                                case __D_Passive:
                                    var15 = null;
                                case Consumable(enumParam1017):
                                    var15 = enumParam1017;
                                case PreciousLoot(enumParam1018):
                                    var15 = enumParam1018;
                                case Meta(enumParam1019):
                                    var15 = enumParam1019;
                                case Perk(enumParam1020):
                                    var15 = enumParam1020;
                                case Skin(enumParam1021):
                                    var15 = enumParam1021;
                                case Head(enumParam1022):
                                    var15 = enumParam1022;
                                case Aspect(enumParam1023):
                                    var15 = enumParam1023;
                                case BossRushStatueUnlock(enumParam1024):
                                    var15 = enumParam1024;
                            }
                            curSkillSelectedIi._itemData = dataItem3.byId.get(var15);
                        }
                        var174 = (cast curSkillSelectedIi._itemData);
                        var184 = (var174.group == 4 || var174.group == 5 || var174.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                    } else {
                        var184 = false;
                    }
                    if (var184) {
                        arg0CurSkillSelected = this.curSkillSelected;
                        if (arg0CurSkillSelected == this.lWeapon) {
                            var34 = this.rWeapon;
                        } else {
                            var34 = this.lWeapon;
                        }
                        this.curSkillSelected = var34;
                        curSkillSelectedIi2 = this.curSkillSelected.ii;
                        this.curSkillSelected.useItem(null);
                        if (this.curSkillSelected == this.lWeapon) {
                            this.cg.cgData.forcedLeftWeapon = null;
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            this.cg.cgData.forcedRightWeapon = null;
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            this.cg.cgData.forcedLeftSkill = null;
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            this.cg.cgData.forcedRightSkill = null;
                        }
                        if (curSkillSelectedIi2 != null) {
                            if (curSkillSelectedIi2._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = curSkillSelectedIi2.kind;
                                switch (kind5) {
                                    case Weapon(enumParam1025):
                                        var15 = enumParam1025;
                                    case Active(enumParam1026):
                                        var15 = enumParam1026;
                                    case Talisman(enumParam1027):
                                        var15 = enumParam1027;
                                    case BagItem(enumParam1028):
                                        var15 = enumParam1028;
                                    case __D_Passive:
                                        var15 = null;
                                    case Consumable(enumParam1029):
                                        var15 = enumParam1029;
                                    case PreciousLoot(enumParam1030):
                                        var15 = enumParam1030;
                                    case Meta(enumParam1031):
                                        var15 = enumParam1031;
                                    case Perk(enumParam1032):
                                        var15 = enumParam1032;
                                    case Skin(enumParam1033):
                                        var15 = enumParam1033;
                                    case Head(enumParam1034):
                                        var15 = enumParam1034;
                                    case Aspect(enumParam1035):
                                        var15 = enumParam1035;
                                    case BossRushStatueUnlock(enumParam1036):
                                        var15 = enumParam1036;
                                }
                                curSkillSelectedIi2._itemData = dataItem4.byId.get(var15);
                            }
                            var229 = (cast curSkillSelectedIi2._itemData);
                            var239 = (var229.group == 4 || var229.group == 5 || var229.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                        } else {
                            var239 = false;
                        }
                        if (var239) {
                            arg0CurSkillSelected2 = this.curSkillSelected;
                            if (arg0CurSkillSelected2 == this.lWeapon) {
                                var241 = this.rWeapon;
                            } else {
                                var241 = this.lWeapon;
                            }
                            this.curSkillSelected = var241;
                            curSkillSelectedIi3 = this.curSkillSelected.ii;
                            this.curSkillSelected.useItem(null);
                            if (this.curSkillSelected == this.lWeapon) {
                                this.cg.cgData.forcedLeftWeapon = null;
                            }
                            if (this.curSkillSelected == this.rWeapon) {
                                this.cg.cgData.forcedRightWeapon = null;
                            }
                            if (this.curSkillSelected == this.lSkill) {
                                this.cg.cgData.forcedLeftSkill = null;
                            }
                            if (this.curSkillSelected == this.rSkill) {
                                this.cg.cgData.forcedRightSkill = null;
                            }
                            if (curSkillSelectedIi3 != null) {
                                if (curSkillSelectedIi3._itemData == null) {
                                    dataItem5 = Data.item;
                                    kind6 = curSkillSelectedIi3.kind;
                                    switch (kind6) {
                                        case Weapon(enumParam1037):
                                            var15 = enumParam1037;
                                        case Active(enumParam1038):
                                            var15 = enumParam1038;
                                        case Talisman(enumParam1039):
                                            var15 = enumParam1039;
                                        case BagItem(enumParam1040):
                                            var15 = enumParam1040;
                                        case __D_Passive:
                                            var15 = null;
                                        case Consumable(enumParam1041):
                                            var15 = enumParam1041;
                                        case PreciousLoot(enumParam1042):
                                            var15 = enumParam1042;
                                        case Meta(enumParam1043):
                                            var15 = enumParam1043;
                                        case Perk(enumParam1044):
                                            var15 = enumParam1044;
                                        case Skin(enumParam1045):
                                            var15 = enumParam1045;
                                        case Head(enumParam1046):
                                            var15 = enumParam1046;
                                        case Aspect(enumParam1047):
                                            var15 = enumParam1047;
                                        case BossRushStatueUnlock(enumParam1048):
                                            var15 = enumParam1048;
                                    }
                                    curSkillSelectedIi3._itemData = dataItem5.byId.get(var15);
                                }
                                var286 = (cast curSkillSelectedIi3._itemData);
                                var296 = (var286.group == 4 || var286.group == 5 || var286.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                            } else {
                                var296 = false;
                            }
                            if (var296) {
                                arg0CurSkillSelected3 = this.curSkillSelected;
                                if (arg0CurSkillSelected3 == this.lWeapon) {
                                    var298 = this.rWeapon;
                                } else {
                                    var298 = this.lWeapon;
                                }
                                this.curSkillSelected = var298;
                                this.onReset();
                                this.curSkillSelected = arg0CurSkillSelected3;
                            }
                            if (this.curSkillSelected == null) {
                                var43 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                                var50 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                                var51 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                                var52 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                                get2 = Lang.t.get("Retour", null);
                                var54 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                var54[0] = cast var43;
                                var54[1] = cast var50;
                                var54[2] = cast var51;
                                var54[3] = cast var52;
                                var54[4] = cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var54));
                            } else {
                                var383 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                                var399 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                                get3 = Lang.t.get("Retour", null);
                                var422 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                var422[0] = cast var383;
                                var422[1] = cast var399;
                                var422[2] = cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(var422));
                            }
                            this.curSkillSelected = arg0CurSkillSelected2;
                        }
                        if (this.curSkillSelected == null) {
                            var442 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                            var462 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                            var478 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                            var494 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                            get4 = Lang.t.get("Retour", null);
                            var517 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            var517[0] = cast var442;
                            var517[1] = cast var462;
                            var517[2] = cast var478;
                            var517[3] = cast var494;
                            var526 = cast {};
                            var526.acts = [16];
                            var15 = get4;
                            var526.label = get4;
                            var526.cond = null;
                            var517[4] = cast var526;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var517));
                        } else {
                            var540 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                            var556 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                            get5 = Lang.t.get("Retour", null);
                            var579 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            var579[0] = cast var540;
                            var579[1] = cast var556;
                            var584 = cast {};
                            var584.acts = [16];
                            var15 = get5;
                            var584.label = get5;
                            var584.cond = null;
                            var579[2] = cast var584;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(var579));
                        }
                        this.curSkillSelected = arg0CurSkillSelected;
                    }
                    this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                    if (this.curSkillSelected == this.lWeapon) {
                        iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind2) {
                            case Weapon(enumParam1049):
                                var15 = enumParam1049;
                            case Active(enumParam1050):
                                var15 = enumParam1050;
                            case Talisman(enumParam1051):
                                var15 = enumParam1051;
                            case BagItem(enumParam1052):
                                var15 = enumParam1052;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam1053):
                                var15 = enumParam1053;
                            case PreciousLoot(enumParam1054):
                                var15 = enumParam1054;
                            case Meta(enumParam1055):
                                var15 = enumParam1055;
                            case Perk(enumParam1056):
                                var15 = enumParam1056;
                            case Skin(enumParam1057):
                                var15 = enumParam1057;
                            case Head(enumParam1058):
                                var15 = enumParam1058;
                            case Aspect(enumParam1059):
                                var15 = enumParam1059;
                            case BossRushStatueUnlock(enumParam1060):
                                var15 = enumParam1060;
                        }
                        upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftWeapon = { id: var15, forgeLevel: upgradeLevel };
                    }
                    if (this.curSkillSelected == this.rWeapon) {
                        iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind3) {
                            case Weapon(enumParam1061):
                                var15 = enumParam1061;
                            case Active(enumParam1062):
                                var15 = enumParam1062;
                            case Talisman(enumParam1063):
                                var15 = enumParam1063;
                            case BagItem(enumParam1064):
                                var15 = enumParam1064;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam1065):
                                var15 = enumParam1065;
                            case PreciousLoot(enumParam1066):
                                var15 = enumParam1066;
                            case Meta(enumParam1067):
                                var15 = enumParam1067;
                            case Perk(enumParam1068):
                                var15 = enumParam1068;
                            case Skin(enumParam1069):
                                var15 = enumParam1069;
                            case Head(enumParam1070):
                                var15 = enumParam1070;
                            case Aspect(enumParam1071):
                                var15 = enumParam1071;
                            case BossRushStatueUnlock(enumParam1072):
                                var15 = enumParam1072;
                        }
                        upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightWeapon = { id: var15, forgeLevel: upgradeLevel2 };
                    }
                    if (this.curSkillSelected == this.lSkill) {
                        iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind4) {
                            case Weapon(enumParam1073):
                                var15 = enumParam1073;
                            case Active(enumParam1074):
                                var15 = enumParam1074;
                            case Talisman(enumParam1075):
                                var15 = enumParam1075;
                            case BagItem(enumParam1076):
                                var15 = enumParam1076;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam1077):
                                var15 = enumParam1077;
                            case PreciousLoot(enumParam1078):
                                var15 = enumParam1078;
                            case Meta(enumParam1079):
                                var15 = enumParam1079;
                            case Perk(enumParam1080):
                                var15 = enumParam1080;
                            case Skin(enumParam1081):
                                var15 = enumParam1081;
                            case Head(enumParam1082):
                                var15 = enumParam1082;
                            case Aspect(enumParam1083):
                                var15 = enumParam1083;
                            case BossRushStatueUnlock(enumParam1084):
                                var15 = enumParam1084;
                        }
                        upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftSkill = { id: var15, forgeLevel: upgradeLevel3 };
                    }
                    if (this.curSkillSelected == this.rSkill) {
                        iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind5) {
                            case Weapon(enumParam1085):
                                var15 = enumParam1085;
                            case Active(enumParam1086):
                                var15 = enumParam1086;
                            case Talisman(enumParam1087):
                                var15 = enumParam1087;
                            case BagItem(enumParam1088):
                                var15 = enumParam1088;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam1089):
                                var15 = enumParam1089;
                            case PreciousLoot(enumParam1090):
                                var15 = enumParam1090;
                            case Meta(enumParam1091):
                                var15 = enumParam1091;
                            case Perk(enumParam1092):
                                var15 = enumParam1092;
                            case Skin(enumParam1093):
                                var15 = enumParam1093;
                            case Head(enumParam1094):
                                var15 = enumParam1094;
                            case Aspect(enumParam1095):
                                var15 = enumParam1095;
                            case BossRushStatueUnlock(enumParam1096):
                                var15 = enumParam1096;
                        }
                        upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightSkill = { id: var15, forgeLevel: upgradeLevel4 };
                    }
                    ii4 = this.getItemAt(this.curX, this.curY).ii;
                    if (ii4._itemData == null) {
                        dataItem6 = Data.item;
                        kind7 = ii4.kind;
                        switch (kind7) {
                            case Weapon(enumParam1097):
                                var15 = enumParam1097;
                            case Active(enumParam1098):
                                var15 = enumParam1098;
                            case Talisman(enumParam1099):
                                var15 = enumParam1099;
                            case BagItem(enumParam1100):
                                var15 = enumParam1100;
                            case __D_Passive:
                                var15 = null;
                            case Consumable(enumParam1101):
                                var15 = enumParam1101;
                            case PreciousLoot(enumParam1102):
                                var15 = enumParam1102;
                            case Meta(enumParam1103):
                                var15 = enumParam1103;
                            case Perk(enumParam1104):
                                var15 = enumParam1104;
                            case Skin(enumParam1105):
                                var15 = enumParam1105;
                            case Head(enumParam1106):
                                var15 = enumParam1106;
                            case Aspect(enumParam1107):
                                var15 = enumParam1107;
                            case BossRushStatueUnlock(enumParam1108):
                                var15 = enumParam1108;
                        }
                        ii4._itemData = dataItem6.byId.get(var15);
                    }
                    var744 = (cast ii4._itemData);
                    if ((var744.group == 4 || var744.group == 5 || var744.group == 6) && (ii4.hasTag("DualWeaponBase") || ii4.hasTag("DualWeaponOffhand"))) {
                        if (this.curSkillSelected == this.rWeapon) {
                            var757 = this.lWeapon;
                        } else {
                            var757 = this.rWeapon;
                        }
                        ii5 = this.getItemAt(this.curX, this.curY).ii;
                        ii6 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii6._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = ii6.kind;
                            switch (kind8) {
                                case Weapon(enumParam1109):
                                    var15 = enumParam1109;
                                case Active(enumParam1110):
                                    var15 = enumParam1110;
                                case Talisman(enumParam1111):
                                    var15 = enumParam1111;
                                case BagItem(enumParam1112):
                                    var15 = enumParam1112;
                                case __D_Passive:
                                    var15 = null;
                                case Consumable(enumParam1113):
                                    var15 = enumParam1113;
                                case PreciousLoot(enumParam1114):
                                    var15 = enumParam1114;
                                case Meta(enumParam1115):
                                    var15 = enumParam1115;
                                case Perk(enumParam1116):
                                    var15 = enumParam1116;
                                case Skin(enumParam1117):
                                    var15 = enumParam1117;
                                case Head(enumParam1118):
                                    var15 = enumParam1118;
                                case Aspect(enumParam1119):
                                    var15 = enumParam1119;
                                case BossRushStatueUnlock(enumParam1120):
                                    var15 = enumParam1120;
                            }
                            ii6._itemData = dataItem7.byId.get(var15);
                        }
                        clone2 = ii5.clone(false, ii6._itemData.commonProps.item);
                        var757.useItem(clone2);
                        if (var757 == this.lWeapon) {
                            kind9 = clone2.kind;
                            switch (kind9) {
                                case Weapon(enumParam1121):
                                    var15 = enumParam1121;
                                case Active(enumParam1122):
                                    var15 = enumParam1122;
                                case Talisman(enumParam1123):
                                    var15 = enumParam1123;
                                case BagItem(enumParam1124):
                                    var15 = enumParam1124;
                                case __D_Passive:
                                    var15 = null;
                                case Consumable(enumParam1125):
                                    var15 = enumParam1125;
                                case PreciousLoot(enumParam1126):
                                    var15 = enumParam1126;
                                case Meta(enumParam1127):
                                    var15 = enumParam1127;
                                case Perk(enumParam1128):
                                    var15 = enumParam1128;
                                case Skin(enumParam1129):
                                    var15 = enumParam1129;
                                case Head(enumParam1130):
                                    var15 = enumParam1130;
                                case Aspect(enumParam1131):
                                    var15 = enumParam1131;
                                case BossRushStatueUnlock(enumParam1132):
                                    var15 = enumParam1132;
                            }
                            upgradeLevel5 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: var15, forgeLevel: upgradeLevel5 };
                        }
                        if (var757 == this.rWeapon) {
                            kind10 = clone2.kind;
                            switch (kind10) {
                                case Weapon(enumParam1133):
                                    var15 = enumParam1133;
                                case Active(enumParam1134):
                                    var15 = enumParam1134;
                                case Talisman(enumParam1135):
                                    var15 = enumParam1135;
                                case BagItem(enumParam1136):
                                    var15 = enumParam1136;
                                case __D_Passive:
                                    var15 = null;
                                case Consumable(enumParam1137):
                                    var15 = enumParam1137;
                                case PreciousLoot(enumParam1138):
                                    var15 = enumParam1138;
                                case Meta(enumParam1139):
                                    var15 = enumParam1139;
                                case Perk(enumParam1140):
                                    var15 = enumParam1140;
                                case Skin(enumParam1141):
                                    var15 = enumParam1141;
                                case Head(enumParam1142):
                                    var15 = enumParam1142;
                                case Aspect(enumParam1143):
                                    var15 = enumParam1143;
                                case BossRushStatueUnlock(enumParam1144):
                                    var15 = enumParam1144;
                            }
                            upgradeLevel6 = clone2.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: var15, forgeLevel: upgradeLevel6 };
                        }
                    }
                    this.curSkillSelected = null;
                }
                if (this.curSkillSelected == null) {
                    var832 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                    var852 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                    var868 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                    var884 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                    get6 = Lang.t.get("Retour", null);
                    var907 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                    var907[0] = cast var832;
                    var907[1] = cast var852;
                    var907[2] = cast var868;
                    var907[3] = cast var884;
                    var907[4] = cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var907));
                } else {
                    var930 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                    var946 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                    get7 = Lang.t.get("Retour", null);
                    var969 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                    var969[0] = cast var930;
                    var969[1] = cast var946;
                    var969[2] = cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(var969));
                }
            }
        }
    };
                cx++;
                if (cx >= this.wid) {
                    cx = 0;
                    cy++;
                }
            }
        }
    }

    public function getItemAt(cx: Int, cy: Int): { var cx: Int; var cy: Int; var f: h2d.Flow; var ii: tool.InventItem; } {
        for (i in this.items) {
            if (i.cx == cx && i.cy == cy) {
                return i;
            }
        }
        return null;
    }

    public function selectItem(dx: Int, dy: Int): Void {
        if (dx != 0) {
            this.curX += dx;
            if (this.curX < 0) {
                this.curX = this.wid - 1;
                while (this.getItemAt(this.curX, this.curY) == null) {
                    this.curX--;
                }
            } else {
                if (this.curX >= this.wid || this.getItemAt(this.curX, this.curY) == null) {
                    this.curX = 0;
                }
            }
        }
        if (dy != 0) {
            this.curY += dy;
            if (this.curY < 0) {
                this.curY = this.hei - 1;
                while (this.getItemAt(this.curX, this.curY) == null) {
                    this.curY--;
                }
            } else {
                if (this.curY >= this.hei || this.getItemAt(this.curX, this.curY) == null) {
                    this.curY = 0;
                }
            }
        }
        this.updateSelection();
    }

    public function updateSelection(): Void {
        var var35: String;
        var var103: tool.InventItem;
        var var107: Int;
        this.updateScrollingBox();
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var outerWidth: Int = this.getItemAt(this.curX, this.curY).f.get_outerWidth();
        var var10: Int = Std.int(this.get_pixelScale() * 10.0);
        var pixelScale: Float = this.get_pixelScale();
        selectionSG2.set_width(Std.int((outerWidth + var10) / pixelScale));
        var selectionSG3: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var outerHeight: Int = this.getItemAt(this.curX, this.curY).f.get_outerHeight();
        var var14: Int = Std.int(this.get_pixelScale() * 10.0);
        var pixelScale2: Float = this.get_pixelScale();
        selectionSG3.set_height(Std.int((outerHeight + var14) / pixelScale2));
        var pos: h2d.col.Point = Main.ME.localToGlobal(this.getItemAt(this.curX, this.curY).f, cast 0, cast 0);
        var selectionSG4: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var72: Float = pos.x - Std.int(this.get_pixelScale() * 5.0);
        selectionSG4.posChanged = true;
        selectionSG4.x = var72;
        var selectionSG5: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var var81: Float = pos.y - Std.int(this.get_pixelScale() * 5.0);
        selectionSG5.posChanged = true;
        selectionSG5.y = var81;
        var itemDesc2: NewItemDesc = this.itemDesc;
        var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
        var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
        switch (iiKind) {
            case Weapon(enumParam154):
                var35 = enumParam154;
            case Active(enumParam155):
                var35 = enumParam155;
            case Talisman(enumParam156):
                var35 = enumParam156;
            case BagItem(enumParam157):
                var35 = enumParam157;
            case __D_Passive:
                var35 = null;
            case Consumable(enumParam158):
                var35 = enumParam158;
            case PreciousLoot(enumParam159):
                var35 = enumParam159;
            case Meta(enumParam160):
                var35 = enumParam160;
            case Perk(enumParam161):
                var35 = enumParam161;
            case Skin(enumParam162):
                var35 = enumParam162;
            case Head(enumParam163):
                var35 = enumParam163;
            case Aspect(enumParam164):
                var35 = enumParam164;
            case BossRushStatueUnlock(enumParam165):
                var35 = enumParam165;
        }
        if (userItemMeta.hasUnlockedItem(var35)) {
            var103 = this.getItemAt(this.curX, this.curY).ii;
        } else {
            var103 = null;
        }
        itemDesc2.setItem(var103);
        var itemDesc3: NewItemDesc = this.itemDesc;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            var107 = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            var107 = hxd.Window.getInstance().get_width();
        }
        var var111: Float = this.get_pixelScale() * 20.0;
        var var118: Int = Std.int(var107 * 0.5 + Std.int(var111));
        itemDesc3.posChanged = true;
        itemDesc3.x = var118;
        var itemDesc4: NewItemDesc = this.itemDesc;
        itemDesc4.posChanged = true;
        itemDesc4.y = this.fbItems.y;
        var equipmentFlow2: h2d.Flow = this.equipmentFlow;
        var var136: Float = this.itemDesc.x + (Std.int(this.itemDesc.wid - this.equipmentFlow.get_outerWidth()) >> 1);
        equipmentFlow2.posChanged = true;
        equipmentFlow2.x = var136;
        var equipmentFlow3: h2d.Flow = this.equipmentFlow;
        var var151: Float = this.itemDesc.y + this.itemDesc.hei + Std.int(this.get_pixelScale() * 50.0);
        equipmentFlow3.posChanged = true;
        equipmentFlow3.y = var151;
    }

    public function updateScrollingBox(): Void {
        var ratio: Float = this.getItemAt(this.curX, this.curY).cy / (this.hei - 1);
        var sliderScroller2: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller2: UIBox = this.boxScroller;
        var var44: Float = boxScrollerX + (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2 >> 1);
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var var19: Float = boxScrollerY + Std.int((boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2) * ratio);
        sliderScroller2.posChanged = true;
        sliderScroller2.x = var44;
        sliderScroller2.posChanged = true;
        sliderScroller2.y = var19;
        if (this.items.length <= 35) {
            var wrapperItem2: h2d.Object<Dynamic> = this.wrapperItem;
            var maskHeight: Int = this.mask.height;
            var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
            var var69: Int = Std.int(maskHeight - (bounds.yMax - bounds.yMin)) >> 1;
            wrapperItem2.posChanged = true;
            wrapperItem2.y = var69;
        } else {
            var maskHeight2: Int = this.mask.height;
            var bounds2: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
            var minY: Int = Std.int(maskHeight2 - (bounds2.yMax - bounds2.yMin)) - Std.int(this.get_pixelScale() * 5.0);
            var maxY: Int = Std.int(this.get_pixelScale() * 5.0);
            var y: Int = -Std.int(this.getItemAt(this.curX, this.curY).f.y) + Std.int(this.get_pixelScale() * 125.0);
            var wrapperItem3: h2d.Object<Dynamic> = this.wrapperItem;
            wrapperItem3.posChanged = true;
            var var104: Int;
            if (y < minY) {
                var104 = minY;
            } else {
                if (maxY < y) {
                    var104 = maxY;
                } else {
                    var104 = y;
                }
            }
            wrapperItem3.y = var104;
        }
    }

    public function selectSkill(): Void {
        var var12: String;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var74: Skill;
        var var39: Skill;
        var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
        if (ii2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = ii2.kind;
            switch (kind2) {
                case Weapon(enumParam75):
                    var12 = enumParam75;
                case Active(enumParam76):
                    var12 = enumParam76;
                case Talisman(enumParam77):
                    var12 = enumParam77;
                case BagItem(enumParam78):
                    var12 = enumParam78;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam79):
                    var12 = enumParam79;
                case PreciousLoot(enumParam80):
                    var12 = enumParam80;
                case Meta(enumParam81):
                    var12 = enumParam81;
                case Perk(enumParam82):
                    var12 = enumParam82;
                case Skin(enumParam83):
                    var12 = enumParam83;
                case Head(enumParam84):
                    var12 = enumParam84;
                case Aspect(enumParam85):
                    var12 = enumParam85;
                case BossRushStatueUnlock(enumParam86):
                    var12 = enumParam86;
            }
            ii2._itemData = dataItem.byId.get(var12);
        }
        var var32: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
        if (var32.group != 4 && var32.group != 5 && var32.group != 6) {
            var ii3: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii3._itemData == null) {
                dataItem2 = Data.item;
                kind3 = ii3.kind;
                switch (kind3) {
                    case Weapon(enumParam87):
                        var12 = enumParam87;
                    case Active(enumParam88):
                        var12 = enumParam88;
                    case Talisman(enumParam89):
                        var12 = enumParam89;
                    case BagItem(enumParam90):
                        var12 = enumParam90;
                    case __D_Passive:
                        var12 = null;
                    case Consumable(enumParam91):
                        var12 = enumParam91;
                    case PreciousLoot(enumParam92):
                        var12 = enumParam92;
                    case Meta(enumParam93):
                        var12 = enumParam93;
                    case Perk(enumParam94):
                        var12 = enumParam94;
                    case Skin(enumParam95):
                        var12 = enumParam95;
                    case Head(enumParam96):
                        var12 = enumParam96;
                    case Aspect(enumParam97):
                        var12 = enumParam97;
                    case BossRushStatueUnlock(enumParam98):
                        var12 = enumParam98;
                }
                ii3._itemData = dataItem2.byId.get(var12);
            }
            var var63: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii3._itemData);
            if (var63.group == 0 || var63.group == 1 || var63.group == 2 || var63.group == 3) {
                if (this.curSkillSelected == this.lSkill) {
                    var74 = this.rSkill;
                } else {
                    var74 = this.lSkill;
                }
                this.curSkillSelected = var74;
            }
        } else {
            if (this.curSkillSelected == this.lWeapon) {
                var39 = this.rWeapon;
            } else {
                var39 = this.lWeapon;
            }
            this.curSkillSelected = var39;
        }
    }

    public function onReset(): Void {
        var var15: String;
        var var71: Bool;
        var var72: Skill;
        var ii: tool.InventItem = this.curSkillSelected.ii;
        this.curSkillSelected.useItem(null);
        if (this.curSkillSelected == this.lWeapon) {
            this.cg.cgData.forcedLeftWeapon = null;
        }
        if (this.curSkillSelected == this.rWeapon) {
            this.cg.cgData.forcedRightWeapon = null;
        }
        if (this.curSkillSelected == this.lSkill) {
            this.cg.cgData.forcedLeftSkill = null;
        }
        if (this.curSkillSelected == this.rSkill) {
            this.cg.cgData.forcedRightSkill = null;
        }
        if (ii != null) {
            if (ii._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var iiKind: tool.InventItemKind;
                iiKind = ii.kind;
                switch (iiKind) {
                    case Weapon(enumParam221):
                        var15 = enumParam221;
                    case Active(enumParam222):
                        var15 = enumParam222;
                    case Talisman(enumParam223):
                        var15 = enumParam223;
                    case BagItem(enumParam224):
                        var15 = enumParam224;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam225):
                        var15 = enumParam225;
                    case PreciousLoot(enumParam226):
                        var15 = enumParam226;
                    case Meta(enumParam227):
                        var15 = enumParam227;
                    case Perk(enumParam228):
                        var15 = enumParam228;
                    case Skin(enumParam229):
                        var15 = enumParam229;
                    case Head(enumParam230):
                        var15 = enumParam230;
                    case Aspect(enumParam231):
                        var15 = enumParam231;
                    case BossRushStatueUnlock(enumParam232):
                        var15 = enumParam232;
                }
                ii._itemData = dataItem.byId.get(var15);
            }
            var var62: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii._itemData);
            var71 = (var62.group == 4 || var62.group == 5 || var62.group == 6) && (ii.hasTag("DualWeaponBase") || ii.hasTag("DualWeaponOffhand"));
        } else {
            var71 = false;
        }
        if (var71) {
            var swap: Skill = this.curSkillSelected;
            if (swap == this.lWeapon) {
                var72 = this.rWeapon;
            } else {
                var72 = this.lWeapon;
            }
            this.curSkillSelected = var72;
            this.onReset();
            this.curSkillSelected = swap;
        }
        if (this.curSkillSelected == null) {
            var var22: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
            var22[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
            var22[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
            var22[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
            var22[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
            var22[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
            super.createControlLabel(cast hl.types.ArrayObj.alloc(var22));
        } else {
            var var163: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
            var163[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
            var163[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
            var163[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
            super.createControlLabel(cast hl.types.ArrayObj.alloc(var163));
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var blackBG2: HSprite = this.blackBG;
        var var75: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        blackBG2.posChanged = true;
        blackBG2.scaleX = var75;
        var blackBG3: HSprite = this.blackBG;
        var var81: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        blackBG3.posChanged = true;
        blackBG3.scaleY = var81;
        if (this.curSkillSelected == null) {
            var var12: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
            var12[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
            var12[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
            var12[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
            var12[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
            var12[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
            super.createControlLabel(cast hl.types.ArrayObj.alloc(var12));
        } else {
            var var172: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
            var172[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
            var172[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
            var172[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
            super.createControlLabel(cast hl.types.ArrayObj.alloc(var172));
        }
        this.equipmentFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        this.equipmentFlow.reflow();
        var curSkillArrow2: HSprite = this.curSkillArrow;
        var pixelScale: Float = this.get_pixelScale();
        curSkillArrow2.posChanged = true;
        curSkillArrow2.scaleX = pixelScale;
        curSkillArrow2.posChanged = true;
        curSkillArrow2.scaleY = pixelScale;
        var dualSkillArrow2: HSprite = this.dualSkillArrow;
        var pixelScale2: Float = this.get_pixelScale();
        dualSkillArrow2.posChanged = true;
        dualSkillArrow2.scaleX = pixelScale2;
        dualSkillArrow2.posChanged = true;
        dualSkillArrow2.scaleY = pixelScale2;
        var selectionSG2: h2d.TileGroup.ScaleGrid = this.selectionSG;
        var pixelScale3: Float = this.get_pixelScale();
        selectionSG2.posChanged = true;
        selectionSG2.scaleX = pixelScale3;
        selectionSG2.posChanged = true;
        selectionSG2.scaleY = pixelScale3;
        for (i in this.items) {
            i.f.reflow();
            var iF: h2d.Flow;
            iF = i.f;
            var var259: Float;
            var259 = (i.cx : Int) * (i.f.get_outerWidth() + Std.int(this.get_pixelScale() * 10.0));
            var var266: Float;
            var266 = (i.cy : Int) * (i.f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0));
            iF.posChanged = true;
            iF.x = var259;
            iF.posChanged = true;
            iF.y = var266;
        }
        this.lWeapon.onResize();
        this.rWeapon.onResize();
        this.lSkill.onResize();
        this.rSkill.onResize();
        this.fbItems.set_minWidth(this.fbItems.set_maxWidth(Std.int(this.get_pixelScale() * 200.0)));
        this.fbItems.set_minHeight(this.fbItems.set_maxHeight(Std.int(this.get_pixelScale() * 250.0)));
        this.fbItems.reflow();
        var fbItems2: FlowBox = this.fbItems;
        var var293: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbItemsBox: UIBox = this.fbItems.box;
        var wid2: Int = fbItemsBox.wid;
        var var300: Float = fbItemsBox.padH * fbItemsBox.get_pixelScale();
        var var314: Int = Std.int(var293 * 0.5 - (wid2 + Std.int(var300) * 2) - Std.int(this.get_pixelScale() * 20.0));
        fbItems2.posChanged = true;
        fbItems2.x = var314;
        var fbItems3: FlowBox = this.fbItems;
        var var322: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var fbItemsBox3: UIBox = this.fbItems.box;
        var var340: Int = Std.int(var322 - (fbItemsBox3.hei + Std.int(fbItemsBox3.padV * fbItemsBox3.get_pixelScale()) * 2)) >> 1;
        fbItems3.posChanged = true;
        fbItems3.y = var340;
        var fbItemsBox4: UIBox = this.fbItems.box;
        var var354: Int = fbItemsBox4.wid + Std.int(fbItemsBox4.padH * fbItemsBox4.get_pixelScale()) * 2;
        var var359: Int = Std.int(this.get_pixelScale() * 20.0);
        this.mask.width = var354 + var359;
        var fbItemsBox2: UIBox = this.fbItems.box;
        var var371: Int = fbItemsBox2.hei + Std.int(fbItemsBox2.padV * fbItemsBox2.get_pixelScale()) * 2;
        var var376: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = var371 - var376;
        var mask2: h2d.Mask = this.mask;
        mask2.posChanged = true;
        mask2.x = this.fbItems.x;
        var mask3: h2d.Mask = this.mask;
        var var389: Float = this.fbItems.y + Std.int(this.get_pixelScale() * 5.0);
        mask3.posChanged = true;
        mask3.y = var389;
        var wrapperItem2: h2d.Object<Dynamic> = this.wrapperItem;
        var var395: Int = Std.int(this.get_pixelScale() * 5.0);
        wrapperItem2.posChanged = true;
        wrapperItem2.y = var395;
        var wrapperItem3: h2d.Object<Dynamic> = this.wrapperItem;
        var var403: Int = Std.int(this.get_pixelScale() * 25.0);
        wrapperItem3.posChanged = true;
        wrapperItem3.x = var403;
        var inter2: h2d.Interactive = this.inter;
        var maskWidth: Int = this.mask.width;
        inter2.width = maskWidth;
        var inter3: h2d.Interactive = this.inter;
        var maskHeight: Int = this.mask.height;
        inter3.height = maskHeight;
        var var420: Float = this.mask.height - Std.int(this.get_pixelScale() * 20.0);
        var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
        var var425: Float = bounds.yMax - bounds.yMin;
        var scrollerHeight: Float = (var420 < var425 ? var420 : var425);
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), scrollerHeight);
        var boxScroller2: UIBox = this.boxScroller;
        var var434: Float = Std.int(this.get_pixelScale() * 5.0);
        var var440: Int = Std.int(this.mask.height - scrollerHeight) >> 1;
        boxScroller2.posChanged = true;
        boxScroller2.x = var434;
        boxScroller2.posChanged = true;
        boxScroller2.y = var440;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale4: Float = this.get_pixelScale();
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleX = pixelScale4;
        sliderScroller2.posChanged = true;
        sliderScroller2.scaleY = pixelScale4;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller3: UIBox = this.boxScroller;
        var var463: Float = boxScrollerX + (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2 >> 1);
        sliderScroller3.posChanged = true;
        sliderScroller3.x = var463;
        sliderScroller3.posChanged = true;
        sliderScroller3.y = this.boxScroller.y;
        this.itemDesc.onResize();
        this.selectItem(0, 0);
        this.title.onResize();
        var title3: Text = this.title;
        var var474: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var var484: Float = var474 - Std.int(title2.get_textWidth() * title2.scaleX) >> 1;
        var var489: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var493: Float = var489 * 0.025;
        var var494: Int = Std.int(var493);
        title3.posChanged = true;
        title3.x = var484;
        title3.posChanged = true;
        title3.y = var494;
        this.flowHelp.reflow();
        var flowHelp2: h2d.Flow = this.flowHelp;
        var var509: Float = Std.int(this.fbItems.x - this.flowHelp.get_outerWidth()) >> 1;
        var var514: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var var519: Float = var514 - this.flowHelp.get_outerHeight();
        var var522: Int = Std.int(var519) >> 1;
        flowHelp2.posChanged = true;
        flowHelp2.x = var509;
        flowHelp2.posChanged = true;
        flowHelp2.y = var522;
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.cg.unblur();
        this.cg.updatePreset();
        this.controller.dispose();
    }

    public override function update(): Void {
        var var87: tool.Controller;
        var var110: Int;
        var var118: Bool;
        var var122: Int;
        var var19: Bool;
        var var134: Int;
        var var21: Bool;
        var var144: Bool;
        var var164: Bool;
        var controller3: tool.Controller.ControllerAccess;
        var var179: tool.Controller;
        var var207: Int;
        var var217: Bool;
        var var221: Int;
        var var230: Bool;
        var var234: Int;
        var var24: Bool;
        var var244: Bool;
        var var264: Bool;
        var controller4: tool.Controller.ControllerAccess;
        var var279: tool.Controller;
        var var307: Int;
        var var317: Bool;
        var var321: Int;
        var var330: Bool;
        var var334: Int;
        var var27: Bool;
        var var344: Bool;
        var var364: Bool;
        var controller5: tool.Controller.ControllerAccess;
        var var379: tool.Controller;
        var var407: Int;
        var var417: Bool;
        var var421: Int;
        var var430: Bool;
        var var434: Int;
        var var30: Bool;
        var var444: Bool;
        var var464: Bool;
        var var480: tool.Controller;
        var var508: Int;
        var var518: Bool;
        var var522: Int;
        var var532: Bool;
        var var536: Int;
        var var546: Bool;
        var var547: Bool;
        var userItemMeta: tool.ItemMetaManager;
        var iiKind: tool.InventItemKind;
        var var38: String = "";
        var var9: String = "";
        var ii2: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var598: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var ii3: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var633: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var645: Skill;
        var var608: Skill;
        var curSkillSelectedIi: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var669: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var680: Bool;
        var curSkillSelected2: Skill;
        var var55: Skill;
        var curSkillSelectedIi2: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var725: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var736: Bool;
        var curSkillSelected3: Skill;
        var var738: Skill;
        var curSkillSelectedIi3: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var783: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var794: Bool;
        var curSkillSelected4: Skill;
        var var796: Skill;
        var var63: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var890: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var949: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var1047: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var iiKind2: tool.InventItemKind;
        var upgradeLevel: Int;
        var iiKind3: tool.InventItemKind;
        var upgradeLevel2: Int;
        var iiKind4: tool.InventItemKind;
        var upgradeLevel3: Int;
        var iiKind5: tool.InventItemKind;
        var upgradeLevel4: Int;
        var ii4: tool.InventItem;
        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind7: tool.InventItemKind;
        var var1249: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var1262: Skill;
        var ii5: tool.InventItem;
        var ii6: tool.InventItem;
        var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind8: tool.InventItemKind;
        var clone2: tool.InventItem;
        var kind9: tool.InventItemKind;
        var upgradeLevel5: Int;
        var kind10: tool.InventItemKind;
        var upgradeLevel6: Int;
        var var1339: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var1437: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var controller10: tool.Controller.ControllerAccess;
        var parent2: tool.Controller;
        var var1534: Int;
        var var1544: Bool;
        var var1548: Int;
        var var1558: Bool;
        var var1562: Int;
        var var1572: Bool;
        var var1573: Bool;
        var controller11: tool.Controller.ControllerAccess;
        var parent3: tool.Controller;
        var var1623: Int;
        var var1633: Bool;
        var var1637: Int;
        var var1647: Bool;
        var var1651: Int;
        var var1661: Bool;
        var var1662: Bool;
        var var1689: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var1787: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var controller6: tool.Controller.ControllerAccess;
        var parent4: tool.Controller;
        var var1883: Int;
        var var1893: Bool;
        var var1897: Int;
        var var1906: Bool;
        var var1910: Int;
        var var74: Bool;
        var var1920: Bool;
        var indexOf2: Int;
        var controller7: tool.Controller.ControllerAccess;
        var parent5: tool.Controller;
        var var1980: Int;
        var var1990: Bool;
        var var1994: Int;
        var var2003: Bool;
        var var2007: Int;
        var var79: Bool;
        var var2017: Bool;
        var indexOf3: Int;
        var arItemGroups2: Array<Int>;
        var var2028: Int;
        var controller8: tool.Controller.ControllerAccess;
        var parent6: tool.Controller;
        var var2079: Int;
        var var2089: Bool;
        var var2093: Int;
        var var2102: Bool;
        var var2106: Int;
        var var81: Bool;
        var var2116: Bool;
        var var2142: tool.Controller;
        var var2170: Int;
        var var2180: Bool;
        var var2184: Int;
        var var2194: Bool;
        var var2198: Int;
        var var2208: Bool;
        var var2209: Bool;
        var var2229: Bool;
        var controller13: tool.Controller.ControllerAccess;
        var var2243: tool.Controller;
        var var2271: Int;
        var var2281: Bool;
        var var2285: Int;
        var var2295: Bool;
        var var2299: Int;
        var var2309: Bool;
        var var2310: Bool;
        var var2330: Bool;
        var var2345: tool.Controller;
        var var2373: Int;
        var var2383: Bool;
        var var2387: Int;
        var var2397: Bool;
        var var2401: Int;
        var var2411: Bool;
        var var2412: Bool;
        var userItemMeta2: tool.ItemMetaManager;
        var iiKind6: tool.InventItemKind;
        var ii7: tool.InventItem;
        var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind11: tool.InventItemKind;
        var var2483: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var ii8: tool.InventItem;
        var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind12: tool.InventItemKind;
        var var2520: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var2533: Skill;
        var var2494: Skill;
        var curSkillSelectedIi4: tool.InventItem;
        var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind13: tool.InventItemKind;
        var var2557: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var2568: Bool;
        var curSkillSelected5: Skill;
        var var2571: Skill;
        var curSkillSelectedIi5: tool.InventItem;
        var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind14: tool.InventItemKind;
        var var2617: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var2628: Bool;
        var curSkillSelected6: Skill;
        var var2631: Skill;
        var curSkillSelectedIi6: tool.InventItem;
        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind15: tool.InventItemKind;
        var var2677: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var2688: Bool;
        var curSkillSelected7: Skill;
        var var2691: Skill;
        var var2695: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var2793: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var2852: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var2950: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var iiKind7: tool.InventItemKind;
        var upgradeLevel7: Int;
        var iiKind8: tool.InventItemKind;
        var upgradeLevel8: Int;
        var iiKind9: tool.InventItemKind;
        var upgradeLevel9: Int;
        var iiKind10: tool.InventItemKind;
        var upgradeLevel10: Int;
        var ii9: tool.InventItem;
        var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind16: tool.InventItemKind;
        var var3152: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3165: Skill;
        var ii10: tool.InventItem;
        var ii11: tool.InventItem;
        var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind17: tool.InventItemKind;
        var clone3: tool.InventItem;
        var kind18: tool.InventItemKind;
        var upgradeLevel11: Int;
        var kind19: tool.InventItemKind;
        var upgradeLevel12: Int;
        var var3244: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var3342: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var controller15: tool.Controller.ControllerAccess;
        var var3410: tool.Controller;
        var var3438: Int;
        var var3448: Bool;
        var var3452: Int;
        var var3462: Bool;
        var var3466: Int;
        var var3476: Bool;
        var var3477: Bool;
        var curSkillSelectedIi7: tool.InventItem;
        var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind20: tool.InventItemKind;
        var var3526: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3537: Bool;
        var curSkillSelected8: Skill;
        var var3540: Skill;
        var curSkillSelectedIi8: tool.InventItem;
        var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind21: tool.InventItemKind;
        var var3586: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var3597: Bool;
        var curSkillSelected9: Skill;
        var var3600: Skill;
        var var3604: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var3702: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var3761: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var3859: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var controller16: tool.Controller.ControllerAccess;
        var parent7: tool.Controller;
        var var3956: Int;
        var var3966: Bool;
        var var3970: Int;
        var var3980: Bool;
        var var3984: Int;
        var var3994: Bool;
        var var3995: Bool;
        var var4003: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var var4101: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        super.update();
        if (this.curSkillSelected == null) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            if (!controller2.manualLock && !controller2.parent.isLocked) {
                if (controller2.parent.exclusiveId != null) {
                    if (controller2.parent.exclusiveId == controller2.id && !(Sys.time() < controller2.parent.suspendTimer)) {
                        var87 = controller2.parent;
                        if (!var87.padIsPressed(var87.get_bindings().padA[13]) && !var87.padIsPressed(var87.get_bindings().padB[13]) && !var87.padIsPressed(var87.get_bindings().padC[13])) {
                            var110 = var87.get_bindings().primary[13];
                            if (var87.mode & tool.Controller.ENABLE_KEY != 0 && var110 >= 0) {
                                var118 = hxd.Key.isPressed(var110);
                            } else {
                                var118 = false;
                            }
                            if (!var118) {
                                var122 = var87.get_bindings().secondary[13];
                                if (var87.mode & tool.Controller.ENABLE_KEY != 0 && var122 >= 0) {
                                    var19 = hxd.Key.isPressed(var122);
                                } else {
                                    var19 = false;
                                }
                            } else {
                                var19 = true;
                            }
                            if (!var19) {
                                var134 = var87.get_bindings().third[13];
                                if (var87.mode & tool.Controller.ENABLE_KEY != 0 && var134 >= 0) {
                                    var21 = hxd.Key.isPressed(var134);
                                } else {
                                    var21 = false;
                                }
                                var144 = var21;
                            } else {
                                var144 = true;
                            }
                        } else {
                            var144 = true;
                        }
                        var164 = var144 || var87.padIsPressed(var87.defaultInputsForDir(13)[0]) || var87.padIsPressed(var87.defaultInputsForDir(13)[1]);
                    } else {
                        var164 = false;
                    }
                } else {
                    if (!(Sys.time() < controller2.parent.suspendTimer)) {
                        var87 = controller2.parent;
                        if (!var87.padIsPressed(var87.get_bindings().padA[13]) && !var87.padIsPressed(var87.get_bindings().padB[13]) && !var87.padIsPressed(var87.get_bindings().padC[13])) {
                            var110 = var87.get_bindings().primary[13];
                            if (var87.mode & tool.Controller.ENABLE_KEY != 0 && var110 >= 0) {
                                var118 = hxd.Key.isPressed(var110);
                            } else {
                                var118 = false;
                            }
                            if (!var118) {
                                var122 = var87.get_bindings().secondary[13];
                                if (var87.mode & tool.Controller.ENABLE_KEY != 0 && var122 >= 0) {
                                    var19 = hxd.Key.isPressed(var122);
                                } else {
                                    var19 = false;
                                }
                            } else {
                                var19 = true;
                            }
                            if (!var19) {
                                var134 = var87.get_bindings().third[13];
                                if (var87.mode & tool.Controller.ENABLE_KEY != 0 && var134 >= 0) {
                                    var21 = hxd.Key.isPressed(var134);
                                } else {
                                    var21 = false;
                                }
                                var144 = var21;
                            } else {
                                var144 = true;
                            }
                        } else {
                            var144 = true;
                        }
                        var164 = var144 || var87.padIsPressed(var87.defaultInputsForDir(13)[0]) || var87.padIsPressed(var87.defaultInputsForDir(13)[1]);
                    } else {
                        var164 = false;
                    }
                }
            } else {
                var164 = false;
            }
            if (var164) {
                this.selectItem(1, 0);
            } else {
                controller3 = this.controller;
                if (!controller3.manualLock && !controller3.parent.isLocked) {
                    if (controller3.parent.exclusiveId != null) {
                        if (controller3.parent.exclusiveId == controller3.id && !(Sys.time() < controller3.parent.suspendTimer)) {
                            var179 = controller3.parent;
                            if (!var179.padIsPressed(var179.get_bindings().padA[11]) && !var179.padIsPressed(var179.get_bindings().padB[11]) && !var179.padIsPressed(var179.get_bindings().padC[11])) {
                                var207 = var179.get_bindings().primary[11];
                                if (var179.mode & tool.Controller.ENABLE_KEY != 0 && var207 >= 0) {
                                    var217 = hxd.Key.isPressed(var207);
                                } else {
                                    var217 = false;
                                }
                                if (!var217) {
                                    var221 = var179.get_bindings().secondary[11];
                                    if (var179.mode & tool.Controller.ENABLE_KEY != 0 && var221 >= 0) {
                                        var230 = hxd.Key.isPressed(var221);
                                    } else {
                                        var230 = false;
                                    }
                                } else {
                                    var230 = true;
                                }
                                if (!var230) {
                                    var234 = var179.get_bindings().third[11];
                                    if (var179.mode & tool.Controller.ENABLE_KEY != 0 && var234 >= 0) {
                                        var24 = hxd.Key.isPressed(var234);
                                    } else {
                                        var24 = false;
                                    }
                                    var244 = var24;
                                } else {
                                    var244 = true;
                                }
                            } else {
                                var244 = true;
                            }
                            var264 = var244 || var179.padIsPressed(var179.defaultInputsForDir(11)[0]) || var179.padIsPressed(var179.defaultInputsForDir(11)[1]);
                        } else {
                            var264 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller3.parent.suspendTimer)) {
                            var179 = controller3.parent;
                            if (!var179.padIsPressed(var179.get_bindings().padA[11]) && !var179.padIsPressed(var179.get_bindings().padB[11]) && !var179.padIsPressed(var179.get_bindings().padC[11])) {
                                var207 = var179.get_bindings().primary[11];
                                if (var179.mode & tool.Controller.ENABLE_KEY != 0 && var207 >= 0) {
                                    var217 = hxd.Key.isPressed(var207);
                                } else {
                                    var217 = false;
                                }
                                if (!var217) {
                                    var221 = var179.get_bindings().secondary[11];
                                    if (var179.mode & tool.Controller.ENABLE_KEY != 0 && var221 >= 0) {
                                        var230 = hxd.Key.isPressed(var221);
                                    } else {
                                        var230 = false;
                                    }
                                } else {
                                    var230 = true;
                                }
                                if (!var230) {
                                    var234 = var179.get_bindings().third[11];
                                    if (var179.mode & tool.Controller.ENABLE_KEY != 0 && var234 >= 0) {
                                        var24 = hxd.Key.isPressed(var234);
                                    } else {
                                        var24 = false;
                                    }
                                    var244 = var24;
                                } else {
                                    var244 = true;
                                }
                            } else {
                                var244 = true;
                            }
                            var264 = var244 || var179.padIsPressed(var179.defaultInputsForDir(11)[0]) || var179.padIsPressed(var179.defaultInputsForDir(11)[1]);
                        } else {
                            var264 = false;
                        }
                    }
                } else {
                    var264 = false;
                }
                if (var264) {
                    this.selectItem(-1, 0);
                } else {
                    controller4 = this.controller;
                    if (!controller4.manualLock && !controller4.parent.isLocked) {
                        if (controller4.parent.exclusiveId != null) {
                            if (controller4.parent.exclusiveId == controller4.id && !(Sys.time() < controller4.parent.suspendTimer)) {
                                var279 = controller4.parent;
                                if (!var279.padIsPressed(var279.get_bindings().padA[10]) && !var279.padIsPressed(var279.get_bindings().padB[10]) && !var279.padIsPressed(var279.get_bindings().padC[10])) {
                                    var307 = var279.get_bindings().primary[10];
                                    if (var279.mode & tool.Controller.ENABLE_KEY != 0 && var307 >= 0) {
                                        var317 = hxd.Key.isPressed(var307);
                                    } else {
                                        var317 = false;
                                    }
                                    if (!var317) {
                                        var321 = var279.get_bindings().secondary[10];
                                        if (var279.mode & tool.Controller.ENABLE_KEY != 0 && var321 >= 0) {
                                            var330 = hxd.Key.isPressed(var321);
                                        } else {
                                            var330 = false;
                                        }
                                    } else {
                                        var330 = true;
                                    }
                                    if (!var330) {
                                        var334 = var279.get_bindings().third[10];
                                        if (var279.mode & tool.Controller.ENABLE_KEY != 0 && var334 >= 0) {
                                            var27 = hxd.Key.isPressed(var334);
                                        } else {
                                            var27 = false;
                                        }
                                        var344 = var27;
                                    } else {
                                        var344 = true;
                                    }
                                } else {
                                    var344 = true;
                                }
                                var364 = var344 || var279.padIsPressed(var279.defaultInputsForDir(10)[0]) || var279.padIsPressed(var279.defaultInputsForDir(10)[1]);
                            } else {
                                var364 = false;
                            }
                        } else {
                            if (!(Sys.time() < controller4.parent.suspendTimer)) {
                                var279 = controller4.parent;
                                if (!var279.padIsPressed(var279.get_bindings().padA[10]) && !var279.padIsPressed(var279.get_bindings().padB[10]) && !var279.padIsPressed(var279.get_bindings().padC[10])) {
                                    var307 = var279.get_bindings().primary[10];
                                    if (var279.mode & tool.Controller.ENABLE_KEY != 0 && var307 >= 0) {
                                        var317 = hxd.Key.isPressed(var307);
                                    } else {
                                        var317 = false;
                                    }
                                    if (!var317) {
                                        var321 = var279.get_bindings().secondary[10];
                                        if (var279.mode & tool.Controller.ENABLE_KEY != 0 && var321 >= 0) {
                                            var330 = hxd.Key.isPressed(var321);
                                        } else {
                                            var330 = false;
                                        }
                                    } else {
                                        var330 = true;
                                    }
                                    if (!var330) {
                                        var334 = var279.get_bindings().third[10];
                                        if (var279.mode & tool.Controller.ENABLE_KEY != 0 && var334 >= 0) {
                                            var27 = hxd.Key.isPressed(var334);
                                        } else {
                                            var27 = false;
                                        }
                                        var344 = var27;
                                    } else {
                                        var344 = true;
                                    }
                                } else {
                                    var344 = true;
                                }
                                var364 = var344 || var279.padIsPressed(var279.defaultInputsForDir(10)[0]) || var279.padIsPressed(var279.defaultInputsForDir(10)[1]);
                            } else {
                                var364 = false;
                            }
                        }
                    } else {
                        var364 = false;
                    }
                    if (var364) {
                        this.selectItem(0, -1);
                    } else {
                        controller5 = this.controller;
                        if (!controller5.manualLock && !controller5.parent.isLocked) {
                            if (controller5.parent.exclusiveId != null) {
                                if (controller5.parent.exclusiveId == controller5.id && !(Sys.time() < controller5.parent.suspendTimer)) {
                                    var379 = controller5.parent;
                                    if (!var379.padIsPressed(var379.get_bindings().padA[12]) && !var379.padIsPressed(var379.get_bindings().padB[12]) && !var379.padIsPressed(var379.get_bindings().padC[12])) {
                                        var407 = var379.get_bindings().primary[12];
                                        if (var379.mode & tool.Controller.ENABLE_KEY != 0 && var407 >= 0) {
                                            var417 = hxd.Key.isPressed(var407);
                                        } else {
                                            var417 = false;
                                        }
                                        if (!var417) {
                                            var421 = var379.get_bindings().secondary[12];
                                            if (var379.mode & tool.Controller.ENABLE_KEY != 0 && var421 >= 0) {
                                                var430 = hxd.Key.isPressed(var421);
                                            } else {
                                                var430 = false;
                                            }
                                        } else {
                                            var430 = true;
                                        }
                                        if (!var430) {
                                            var434 = var379.get_bindings().third[12];
                                            if (var379.mode & tool.Controller.ENABLE_KEY != 0 && var434 >= 0) {
                                                var30 = hxd.Key.isPressed(var434);
                                            } else {
                                                var30 = false;
                                            }
                                            var444 = var30;
                                        } else {
                                            var444 = true;
                                        }
                                    } else {
                                        var444 = true;
                                    }
                                    var464 = var444 || var379.padIsPressed(var379.defaultInputsForDir(12)[0]) || var379.padIsPressed(var379.defaultInputsForDir(12)[1]);
                                } else {
                                    var464 = false;
                                }
                            } else {
                                if (!(Sys.time() < controller5.parent.suspendTimer)) {
                                    var379 = controller5.parent;
                                    if (!var379.padIsPressed(var379.get_bindings().padA[12]) && !var379.padIsPressed(var379.get_bindings().padB[12]) && !var379.padIsPressed(var379.get_bindings().padC[12])) {
                                        var407 = var379.get_bindings().primary[12];
                                        if (var379.mode & tool.Controller.ENABLE_KEY != 0 && var407 >= 0) {
                                            var417 = hxd.Key.isPressed(var407);
                                        } else {
                                            var417 = false;
                                        }
                                        if (!var417) {
                                            var421 = var379.get_bindings().secondary[12];
                                            if (var379.mode & tool.Controller.ENABLE_KEY != 0 && var421 >= 0) {
                                                var430 = hxd.Key.isPressed(var421);
                                            } else {
                                                var430 = false;
                                            }
                                        } else {
                                            var430 = true;
                                        }
                                        if (!var430) {
                                            var434 = var379.get_bindings().third[12];
                                            if (var379.mode & tool.Controller.ENABLE_KEY != 0 && var434 >= 0) {
                                                var30 = hxd.Key.isPressed(var434);
                                            } else {
                                                var30 = false;
                                            }
                                            var444 = var30;
                                        } else {
                                            var444 = true;
                                        }
                                    } else {
                                        var444 = true;
                                    }
                                    var464 = var444 || var379.padIsPressed(var379.defaultInputsForDir(12)[0]) || var379.padIsPressed(var379.defaultInputsForDir(12)[1]);
                                } else {
                                    var464 = false;
                                }
                            }
                        } else {
                            var464 = false;
                        }
                        if (var464) {
                            this.selectItem(0, 1);
                        }
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            if (!controller9.manualLock && !controller9.parent.isLocked) {
                if (controller9.parent.exclusiveId != null) {
                    if (controller9.parent.exclusiveId == controller9.id && !(Sys.time() < controller9.parent.suspendTimer)) {
                        var480 = controller9.parent;
                        if (!var480.padIsPressed(var480.get_bindings().padA[14]) && !var480.padIsPressed(var480.get_bindings().padB[14]) && !var480.padIsPressed(var480.get_bindings().padC[14])) {
                            var508 = var480.get_bindings().primary[14];
                            if (var480.mode & tool.Controller.ENABLE_KEY != 0 && var508 >= 0) {
                                var518 = hxd.Key.isPressed(var508);
                            } else {
                                var518 = false;
                            }
                            if (!var518) {
                                var522 = var480.get_bindings().secondary[14];
                                if (var480.mode & tool.Controller.ENABLE_KEY != 0 && var522 >= 0) {
                                    var532 = hxd.Key.isPressed(var522);
                                } else {
                                    var532 = false;
                                }
                            } else {
                                var532 = true;
                            }
                            if (!var532) {
                                var536 = var480.get_bindings().third[14];
                                if (var480.mode & tool.Controller.ENABLE_KEY != 0 && var536 >= 0) {
                                    var546 = hxd.Key.isPressed(var536);
                                } else {
                                    var546 = false;
                                }
                                var547 = var546;
                            } else {
                                var547 = true;
                            }
                        } else {
                            var547 = true;
                        }
                    } else {
                        var547 = false;
                    }
                } else {
                    if (!(Sys.time() < controller9.parent.suspendTimer)) {
                        var480 = controller9.parent;
                        if (!var480.padIsPressed(var480.get_bindings().padA[14]) && !var480.padIsPressed(var480.get_bindings().padB[14]) && !var480.padIsPressed(var480.get_bindings().padC[14])) {
                            var508 = var480.get_bindings().primary[14];
                            if (var480.mode & tool.Controller.ENABLE_KEY != 0 && var508 >= 0) {
                                var518 = hxd.Key.isPressed(var508);
                            } else {
                                var518 = false;
                            }
                            if (!var518) {
                                var522 = var480.get_bindings().secondary[14];
                                if (var480.mode & tool.Controller.ENABLE_KEY != 0 && var522 >= 0) {
                                    var532 = hxd.Key.isPressed(var522);
                                } else {
                                    var532 = false;
                                }
                            } else {
                                var532 = true;
                            }
                            if (!var532) {
                                var536 = var480.get_bindings().third[14];
                                if (var480.mode & tool.Controller.ENABLE_KEY != 0 && var536 >= 0) {
                                    var546 = hxd.Key.isPressed(var536);
                                } else {
                                    var546 = false;
                                }
                                var547 = var546;
                            } else {
                                var547 = true;
                            }
                        } else {
                            var547 = true;
                        }
                    } else {
                        var547 = false;
                    }
                }
            } else {
                var547 = false;
            }
            if (var547) {
                userItemMeta = this.cg.user.itemMeta;
                iiKind = this.getItemAt(this.curX, this.curY).ii.kind;
                switch (iiKind) {
                    case Weapon(var554):
                        var38 = var554;
                        var9 = var554;
                    case Active(var555):
                        var38 = var555;
                        var9 = var555;
                    case Talisman(var556):
                        var38 = var556;
                        var9 = var556;
                    case BagItem(var557):
                        var38 = var557;
                        var9 = var557;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var559):
                        var38 = var559;
                        var9 = var559;
                    case PreciousLoot(var560):
                        var38 = var560;
                        var9 = var560;
                    case Meta(var561):
                        var38 = var561;
                        var9 = var561;
                    case Perk(var562):
                        var38 = var562;
                        var9 = var562;
                    case Skin(var563):
                        var38 = var563;
                        var9 = var563;
                    case Head(var564):
                        var38 = var564;
                        var9 = var564;
                    case Aspect(var565):
                        var38 = var565;
                        var9 = var565;
                    case BossRushStatueUnlock(var566):
                        var38 = var566;
                        var9 = var566;
                }
                if (!userItemMeta.hasUnlockedItem(var9)) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                } else {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    if (this.curSkillSelected == null) {
                        ii2 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii2._itemData == null) {
                            dataItem = Data.item;
                            kind2 = ii2.kind;
                            switch (kind2) {
                                case Weapon(enumParam4158):
                                    var38 = enumParam4158;
                                case Active(enumParam4159):
                                    var38 = enumParam4159;
                                case Talisman(enumParam4160):
                                    var38 = enumParam4160;
                                case BagItem(enumParam4161):
                                    var38 = enumParam4161;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4162):
                                    var38 = enumParam4162;
                                case PreciousLoot(enumParam4163):
                                    var38 = enumParam4163;
                                case Meta(enumParam4164):
                                    var38 = enumParam4164;
                                case Perk(enumParam4165):
                                    var38 = enumParam4165;
                                case Skin(enumParam4166):
                                    var38 = enumParam4166;
                                case Head(enumParam4167):
                                    var38 = enumParam4167;
                                case Aspect(enumParam4168):
                                    var38 = enumParam4168;
                                case BossRushStatueUnlock(enumParam4169):
                                    var38 = enumParam4169;
                            }
                            ii2._itemData = dataItem.byId.get(var38);
                        }
                        var598 = (cast ii2._itemData);
                        if (var598.group != 4 && var598.group != 5 && var598.group != 6) {
                            ii3 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii3._itemData == null) {
                                dataItem2 = Data.item;
                                kind3 = ii3.kind;
                                switch (kind3) {
                                    case Weapon(enumParam4170):
                                        var38 = enumParam4170;
                                    case Active(enumParam4171):
                                        var38 = enumParam4171;
                                    case Talisman(enumParam4172):
                                        var38 = enumParam4172;
                                    case BagItem(enumParam4173):
                                        var38 = enumParam4173;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4174):
                                        var38 = enumParam4174;
                                    case PreciousLoot(enumParam4175):
                                        var38 = enumParam4175;
                                    case Meta(enumParam4176):
                                        var38 = enumParam4176;
                                    case Perk(enumParam4177):
                                        var38 = enumParam4177;
                                    case Skin(enumParam4178):
                                        var38 = enumParam4178;
                                    case Head(enumParam4179):
                                        var38 = enumParam4179;
                                    case Aspect(enumParam4180):
                                        var38 = enumParam4180;
                                    case BossRushStatueUnlock(enumParam4181):
                                        var38 = enumParam4181;
                                }
                                ii3._itemData = dataItem2.byId.get(var38);
                            }
                            var633 = (cast ii3._itemData);
                            if (var633.group == 0 || var633.group == 1 || var633.group == 2 || var633.group == 3) {
                                if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                    var645 = this.rSkill;
                                } else {
                                    var645 = this.lSkill;
                                }
                                this.curSkillSelected = var645;
                            }
                        } else {
                            if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                                var608 = this.rWeapon;
                            } else {
                                var608 = this.lWeapon;
                            }
                            this.curSkillSelected = var608;
                        }
                    } else {
                        curSkillSelectedIi = this.curSkillSelected.ii;
                        if (curSkillSelectedIi != null) {
                            if (curSkillSelectedIi._itemData == null) {
                                dataItem3 = Data.item;
                                kind4 = curSkillSelectedIi.kind;
                                switch (kind4) {
                                    case Weapon(enumParam4182):
                                        var38 = enumParam4182;
                                    case Active(enumParam4183):
                                        var38 = enumParam4183;
                                    case Talisman(enumParam4184):
                                        var38 = enumParam4184;
                                    case BagItem(enumParam4185):
                                        var38 = enumParam4185;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4186):
                                        var38 = enumParam4186;
                                    case PreciousLoot(enumParam4187):
                                        var38 = enumParam4187;
                                    case Meta(enumParam4188):
                                        var38 = enumParam4188;
                                    case Perk(enumParam4189):
                                        var38 = enumParam4189;
                                    case Skin(enumParam4190):
                                        var38 = enumParam4190;
                                    case Head(enumParam4191):
                                        var38 = enumParam4191;
                                    case Aspect(enumParam4192):
                                        var38 = enumParam4192;
                                    case BossRushStatueUnlock(enumParam4193):
                                        var38 = enumParam4193;
                                }
                                curSkillSelectedIi._itemData = dataItem3.byId.get(var38);
                            }
                            var669 = (cast curSkillSelectedIi._itemData);
                            var680 = (var669.group == 4 || var669.group == 5 || var669.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                        } else {
                            var680 = false;
                        }
                        if (var680) {
                            curSkillSelected2 = this.curSkillSelected;
                            if (curSkillSelected2 == this.lWeapon) {
                                var55 = this.rWeapon;
                            } else {
                                var55 = this.lWeapon;
                            }
                            this.curSkillSelected = var55;
                            curSkillSelectedIi2 = this.curSkillSelected.ii;
                            this.curSkillSelected.useItem(null);
                            if (this.curSkillSelected == this.lWeapon) {
                                this.cg.cgData.forcedLeftWeapon = null;
                            }
                            if (this.curSkillSelected == this.rWeapon) {
                                this.cg.cgData.forcedRightWeapon = null;
                            }
                            if (this.curSkillSelected == this.lSkill) {
                                this.cg.cgData.forcedLeftSkill = null;
                            }
                            if (this.curSkillSelected == this.rSkill) {
                                this.cg.cgData.forcedRightSkill = null;
                            }
                            if (curSkillSelectedIi2 != null) {
                                if (curSkillSelectedIi2._itemData == null) {
                                    dataItem4 = Data.item;
                                    kind5 = curSkillSelectedIi2.kind;
                                    switch (kind5) {
                                        case Weapon(enumParam4194):
                                            var38 = enumParam4194;
                                        case Active(enumParam4195):
                                            var38 = enumParam4195;
                                        case Talisman(enumParam4196):
                                            var38 = enumParam4196;
                                        case BagItem(enumParam4197):
                                            var38 = enumParam4197;
                                        case __D_Passive:
                                            var38 = null;
                                        case Consumable(enumParam4198):
                                            var38 = enumParam4198;
                                        case PreciousLoot(enumParam4199):
                                            var38 = enumParam4199;
                                        case Meta(enumParam4200):
                                            var38 = enumParam4200;
                                        case Perk(enumParam4201):
                                            var38 = enumParam4201;
                                        case Skin(enumParam4202):
                                            var38 = enumParam4202;
                                        case Head(enumParam4203):
                                            var38 = enumParam4203;
                                        case Aspect(enumParam4204):
                                            var38 = enumParam4204;
                                        case BossRushStatueUnlock(enumParam4205):
                                            var38 = enumParam4205;
                                    }
                                    curSkillSelectedIi2._itemData = dataItem4.byId.get(var38);
                                }
                                var725 = (cast curSkillSelectedIi2._itemData);
                                var736 = (var725.group == 4 || var725.group == 5 || var725.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                            } else {
                                var736 = false;
                            }
                            if (var736) {
                                curSkillSelected3 = this.curSkillSelected;
                                if (curSkillSelected3 == this.lWeapon) {
                                    var738 = this.rWeapon;
                                } else {
                                    var738 = this.lWeapon;
                                }
                                this.curSkillSelected = var738;
                                curSkillSelectedIi3 = this.curSkillSelected.ii;
                                this.curSkillSelected.useItem(null);
                                if (this.curSkillSelected == this.lWeapon) {
                                    this.cg.cgData.forcedLeftWeapon = null;
                                }
                                if (this.curSkillSelected == this.rWeapon) {
                                    this.cg.cgData.forcedRightWeapon = null;
                                }
                                if (this.curSkillSelected == this.lSkill) {
                                    this.cg.cgData.forcedLeftSkill = null;
                                }
                                if (this.curSkillSelected == this.rSkill) {
                                    this.cg.cgData.forcedRightSkill = null;
                                }
                                if (curSkillSelectedIi3 != null) {
                                    if (curSkillSelectedIi3._itemData == null) {
                                        dataItem5 = Data.item;
                                        kind6 = curSkillSelectedIi3.kind;
                                        switch (kind6) {
                                            case Weapon(enumParam4206):
                                                var38 = enumParam4206;
                                            case Active(enumParam4207):
                                                var38 = enumParam4207;
                                            case Talisman(enumParam4208):
                                                var38 = enumParam4208;
                                            case BagItem(enumParam4209):
                                                var38 = enumParam4209;
                                            case __D_Passive:
                                                var38 = null;
                                            case Consumable(enumParam4210):
                                                var38 = enumParam4210;
                                            case PreciousLoot(enumParam4211):
                                                var38 = enumParam4211;
                                            case Meta(enumParam4212):
                                                var38 = enumParam4212;
                                            case Perk(enumParam4213):
                                                var38 = enumParam4213;
                                            case Skin(enumParam4214):
                                                var38 = enumParam4214;
                                            case Head(enumParam4215):
                                                var38 = enumParam4215;
                                            case Aspect(enumParam4216):
                                                var38 = enumParam4216;
                                            case BossRushStatueUnlock(enumParam4217):
                                                var38 = enumParam4217;
                                        }
                                        curSkillSelectedIi3._itemData = dataItem5.byId.get(var38);
                                    }
                                    var783 = (cast curSkillSelectedIi3._itemData);
                                    var794 = (var783.group == 4 || var783.group == 5 || var783.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                                } else {
                                    var794 = false;
                                }
                                if (var794) {
                                    curSkillSelected4 = this.curSkillSelected;
                                    if (curSkillSelected4 == this.lWeapon) {
                                        var796 = this.rWeapon;
                                    } else {
                                        var796 = this.lWeapon;
                                    }
                                    this.curSkillSelected = var796;
                                    this.onReset();
                                    this.curSkillSelected = curSkillSelected4;
                                }
                                if (this.curSkillSelected == null) {
                                    var63 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                    var63[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                    var63[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                    var63[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                    var63[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                    var63[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                    super.createControlLabel(cast hl.types.ArrayObj.alloc(var63));
                                } else {
                                    var890 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                    var890[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                    var890[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                    var890[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                    super.createControlLabel(cast hl.types.ArrayObj.alloc(var890));
                                }
                                this.curSkillSelected = curSkillSelected3;
                            }
                            if (this.curSkillSelected == null) {
                                var949 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                var949[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                var949[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                var949[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                var949[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                var949[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                super.createControlLabel(cast hl.types.ArrayObj.alloc(var949));
                            } else {
                                var1047 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                var1047[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                var1047[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                var1047[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                super.createControlLabel(cast hl.types.ArrayObj.alloc(var1047));
                            }
                            this.curSkillSelected = curSkillSelected2;
                        }
                        this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                        if (this.curSkillSelected == this.lWeapon) {
                            iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind2) {
                                case Weapon(enumParam4218):
                                    var38 = enumParam4218;
                                case Active(enumParam4219):
                                    var38 = enumParam4219;
                                case Talisman(enumParam4220):
                                    var38 = enumParam4220;
                                case BagItem(enumParam4221):
                                    var38 = enumParam4221;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4222):
                                    var38 = enumParam4222;
                                case PreciousLoot(enumParam4223):
                                    var38 = enumParam4223;
                                case Meta(enumParam4224):
                                    var38 = enumParam4224;
                                case Perk(enumParam4225):
                                    var38 = enumParam4225;
                                case Skin(enumParam4226):
                                    var38 = enumParam4226;
                                case Head(enumParam4227):
                                    var38 = enumParam4227;
                                case Aspect(enumParam4228):
                                    var38 = enumParam4228;
                                case BossRushStatueUnlock(enumParam4229):
                                    var38 = enumParam4229;
                            }
                            upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: var38, forgeLevel: upgradeLevel };
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind3) {
                                case Weapon(enumParam4230):
                                    var38 = enumParam4230;
                                case Active(enumParam4231):
                                    var38 = enumParam4231;
                                case Talisman(enumParam4232):
                                    var38 = enumParam4232;
                                case BagItem(enumParam4233):
                                    var38 = enumParam4233;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4234):
                                    var38 = enumParam4234;
                                case PreciousLoot(enumParam4235):
                                    var38 = enumParam4235;
                                case Meta(enumParam4236):
                                    var38 = enumParam4236;
                                case Perk(enumParam4237):
                                    var38 = enumParam4237;
                                case Skin(enumParam4238):
                                    var38 = enumParam4238;
                                case Head(enumParam4239):
                                    var38 = enumParam4239;
                                case Aspect(enumParam4240):
                                    var38 = enumParam4240;
                                case BossRushStatueUnlock(enumParam4241):
                                    var38 = enumParam4241;
                            }
                            upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: var38, forgeLevel: upgradeLevel2 };
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind4) {
                                case Weapon(enumParam4242):
                                    var38 = enumParam4242;
                                case Active(enumParam4243):
                                    var38 = enumParam4243;
                                case Talisman(enumParam4244):
                                    var38 = enumParam4244;
                                case BagItem(enumParam4245):
                                    var38 = enumParam4245;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4246):
                                    var38 = enumParam4246;
                                case PreciousLoot(enumParam4247):
                                    var38 = enumParam4247;
                                case Meta(enumParam4248):
                                    var38 = enumParam4248;
                                case Perk(enumParam4249):
                                    var38 = enumParam4249;
                                case Skin(enumParam4250):
                                    var38 = enumParam4250;
                                case Head(enumParam4251):
                                    var38 = enumParam4251;
                                case Aspect(enumParam4252):
                                    var38 = enumParam4252;
                                case BossRushStatueUnlock(enumParam4253):
                                    var38 = enumParam4253;
                            }
                            upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftSkill = { id: var38, forgeLevel: upgradeLevel3 };
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind5) {
                                case Weapon(enumParam4254):
                                    var38 = enumParam4254;
                                case Active(enumParam4255):
                                    var38 = enumParam4255;
                                case Talisman(enumParam4256):
                                    var38 = enumParam4256;
                                case BagItem(enumParam4257):
                                    var38 = enumParam4257;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4258):
                                    var38 = enumParam4258;
                                case PreciousLoot(enumParam4259):
                                    var38 = enumParam4259;
                                case Meta(enumParam4260):
                                    var38 = enumParam4260;
                                case Perk(enumParam4261):
                                    var38 = enumParam4261;
                                case Skin(enumParam4262):
                                    var38 = enumParam4262;
                                case Head(enumParam4263):
                                    var38 = enumParam4263;
                                case Aspect(enumParam4264):
                                    var38 = enumParam4264;
                                case BossRushStatueUnlock(enumParam4265):
                                    var38 = enumParam4265;
                            }
                            upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightSkill = { id: var38, forgeLevel: upgradeLevel4 };
                        }
                        ii4 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii4._itemData == null) {
                            dataItem6 = Data.item;
                            kind7 = ii4.kind;
                            switch (kind7) {
                                case Weapon(enumParam4266):
                                    var38 = enumParam4266;
                                case Active(enumParam4267):
                                    var38 = enumParam4267;
                                case Talisman(enumParam4268):
                                    var38 = enumParam4268;
                                case BagItem(enumParam4269):
                                    var38 = enumParam4269;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4270):
                                    var38 = enumParam4270;
                                case PreciousLoot(enumParam4271):
                                    var38 = enumParam4271;
                                case Meta(enumParam4272):
                                    var38 = enumParam4272;
                                case Perk(enumParam4273):
                                    var38 = enumParam4273;
                                case Skin(enumParam4274):
                                    var38 = enumParam4274;
                                case Head(enumParam4275):
                                    var38 = enumParam4275;
                                case Aspect(enumParam4276):
                                    var38 = enumParam4276;
                                case BossRushStatueUnlock(enumParam4277):
                                    var38 = enumParam4277;
                            }
                            ii4._itemData = dataItem6.byId.get(var38);
                        }
                        var1249 = (cast ii4._itemData);
                        if ((var1249.group == 4 || var1249.group == 5 || var1249.group == 6) && (ii4.hasTag("DualWeaponBase") || ii4.hasTag("DualWeaponOffhand"))) {
                            if (this.curSkillSelected == this.rWeapon) {
                                var1262 = this.lWeapon;
                            } else {
                                var1262 = this.rWeapon;
                            }
                            ii5 = this.getItemAt(this.curX, this.curY).ii;
                            ii6 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii6._itemData == null) {
                                dataItem7 = Data.item;
                                kind8 = ii6.kind;
                                switch (kind8) {
                                    case Weapon(enumParam4278):
                                        var38 = enumParam4278;
                                    case Active(enumParam4279):
                                        var38 = enumParam4279;
                                    case Talisman(enumParam4280):
                                        var38 = enumParam4280;
                                    case BagItem(enumParam4281):
                                        var38 = enumParam4281;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4282):
                                        var38 = enumParam4282;
                                    case PreciousLoot(enumParam4283):
                                        var38 = enumParam4283;
                                    case Meta(enumParam4284):
                                        var38 = enumParam4284;
                                    case Perk(enumParam4285):
                                        var38 = enumParam4285;
                                    case Skin(enumParam4286):
                                        var38 = enumParam4286;
                                    case Head(enumParam4287):
                                        var38 = enumParam4287;
                                    case Aspect(enumParam4288):
                                        var38 = enumParam4288;
                                    case BossRushStatueUnlock(enumParam4289):
                                        var38 = enumParam4289;
                                }
                                ii6._itemData = dataItem7.byId.get(var38);
                            }
                            clone2 = ii5.clone(false, ii6._itemData.commonProps.item);
                            var1262.useItem(clone2);
                            if (var1262 == this.lWeapon) {
                                kind9 = clone2.kind;
                                switch (kind9) {
                                    case Weapon(enumParam4290):
                                        var38 = enumParam4290;
                                    case Active(enumParam4291):
                                        var38 = enumParam4291;
                                    case Talisman(enumParam4292):
                                        var38 = enumParam4292;
                                    case BagItem(enumParam4293):
                                        var38 = enumParam4293;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4294):
                                        var38 = enumParam4294;
                                    case PreciousLoot(enumParam4295):
                                        var38 = enumParam4295;
                                    case Meta(enumParam4296):
                                        var38 = enumParam4296;
                                    case Perk(enumParam4297):
                                        var38 = enumParam4297;
                                    case Skin(enumParam4298):
                                        var38 = enumParam4298;
                                    case Head(enumParam4299):
                                        var38 = enumParam4299;
                                    case Aspect(enumParam4300):
                                        var38 = enumParam4300;
                                    case BossRushStatueUnlock(enumParam4301):
                                        var38 = enumParam4301;
                                }
                                upgradeLevel5 = clone2.getUpgradeLevel();
                                this.cg.cgData.forcedLeftWeapon = { id: var38, forgeLevel: upgradeLevel5 };
                            }
                            if (var1262 == this.rWeapon) {
                                kind10 = clone2.kind;
                                switch (kind10) {
                                    case Weapon(enumParam4302):
                                        var38 = enumParam4302;
                                    case Active(enumParam4303):
                                        var38 = enumParam4303;
                                    case Talisman(enumParam4304):
                                        var38 = enumParam4304;
                                    case BagItem(enumParam4305):
                                        var38 = enumParam4305;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4306):
                                        var38 = enumParam4306;
                                    case PreciousLoot(enumParam4307):
                                        var38 = enumParam4307;
                                    case Meta(enumParam4308):
                                        var38 = enumParam4308;
                                    case Perk(enumParam4309):
                                        var38 = enumParam4309;
                                    case Skin(enumParam4310):
                                        var38 = enumParam4310;
                                    case Head(enumParam4311):
                                        var38 = enumParam4311;
                                    case Aspect(enumParam4312):
                                        var38 = enumParam4312;
                                    case BossRushStatueUnlock(enumParam4313):
                                        var38 = enumParam4313;
                                }
                                upgradeLevel6 = clone2.getUpgradeLevel();
                                this.cg.cgData.forcedRightWeapon = { id: var38, forgeLevel: upgradeLevel6 };
                            }
                        }
                        this.curSkillSelected = null;
                    }
                    if (this.curSkillSelected == null) {
                        var1339 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                        var1339[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        var1339[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        var1339[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        var1339[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        var1339[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(var1339));
                    } else {
                        var1437 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                        var1437[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        var1437[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        var1437[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(var1437));
                    }
                }
            } else {
                controller10 = this.controller;
                if (!controller10.manualLock && !controller10.parent.isLocked && (controller10.parent.exclusiveId == null || controller10.parent.exclusiveId == controller10.id) && !(Sys.time() < controller10.parent.suspendTimer)) {
                    parent2 = controller10.parent;
                    if (!parent2.padIsPressed(parent2.get_bindings().padA[21]) && !parent2.padIsPressed(parent2.get_bindings().padB[21]) && !parent2.padIsPressed(parent2.get_bindings().padC[21])) {
                        var1534 = parent2.get_bindings().primary[21];
                        if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1534 >= 0) {
                            var1544 = hxd.Key.isPressed(var1534);
                        } else {
                            var1544 = false;
                        }
                        if (!var1544) {
                            var1548 = parent2.get_bindings().secondary[21];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1548 >= 0) {
                                var1558 = hxd.Key.isPressed(var1548);
                            } else {
                                var1558 = false;
                            }
                        } else {
                            var1558 = true;
                        }
                        if (!var1558) {
                            var1562 = parent2.get_bindings().third[21];
                            if (parent2.mode & tool.Controller.ENABLE_KEY != 0 && var1562 >= 0) {
                                var1572 = hxd.Key.isPressed(var1562);
                            } else {
                                var1572 = false;
                            }
                            var1573 = var1572;
                        } else {
                            var1573 = true;
                        }
                    } else {
                        var1573 = true;
                    }
                } else {
                    var1573 = false;
                }
                if (var1573) {
                    this.curForgeLevel++;
                    if (this.curForgeLevel > 3) {
                        this.curForgeLevel = 0;
                    }
                    this.showGroup();
                    this.onResize();
                } else {
                    controller11 = this.controller;
                    if (!controller11.manualLock && !controller11.parent.isLocked && (controller11.parent.exclusiveId == null || controller11.parent.exclusiveId == controller11.id) && !(Sys.time() < controller11.parent.suspendTimer)) {
                        parent3 = controller11.parent;
                        if (!parent3.padIsPressed(parent3.get_bindings().padA[20]) && !parent3.padIsPressed(parent3.get_bindings().padB[20]) && !parent3.padIsPressed(parent3.get_bindings().padC[20])) {
                            var1623 = parent3.get_bindings().primary[20];
                            if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1623 >= 0) {
                                var1633 = hxd.Key.isPressed(var1623);
                            } else {
                                var1633 = false;
                            }
                            if (!var1633) {
                                var1637 = parent3.get_bindings().secondary[20];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1637 >= 0) {
                                    var1647 = hxd.Key.isPressed(var1637);
                                } else {
                                    var1647 = false;
                                }
                            } else {
                                var1647 = true;
                            }
                            if (!var1647) {
                                var1651 = parent3.get_bindings().third[20];
                                if (parent3.mode & tool.Controller.ENABLE_KEY != 0 && var1651 >= 0) {
                                    var1661 = hxd.Key.isPressed(var1651);
                                } else {
                                    var1661 = false;
                                }
                                var1662 = var1661;
                            } else {
                                var1662 = true;
                            }
                        } else {
                            var1662 = true;
                        }
                    } else {
                        var1662 = false;
                    }
                    if (var1662) {
                        this.lWeapon.useItem(null);
                        this.rWeapon.useItem(null);
                        this.lSkill.useItem(null);
                        this.rSkill.useItem(null);
                        this.cg.cgData.forcedLeftWeapon = null;
                        this.cg.cgData.forcedRightWeapon = null;
                        this.cg.cgData.forcedLeftSkill = null;
                        this.cg.cgData.forcedRightSkill = null;
                        if (this.curSkillSelected == null) {
                            var1689 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            var1689[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                            var1689[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                            var1689[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                            var1689[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                            var1689[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(var1689));
                        } else {
                            var1787 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            var1787[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                            var1787[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                            var1787[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(var1787));
                        }
                    } else {
                        controller6 = this.controller;
                        if (!controller6.manualLock && !controller6.parent.isLocked && (controller6.parent.exclusiveId == null || controller6.parent.exclusiveId == controller6.id) && !(Sys.time() < controller6.parent.suspendTimer)) {
                            parent4 = controller6.parent;
                            if (!parent4.padIsPressed(parent4.get_bindings().padA[23]) && !parent4.padIsPressed(parent4.get_bindings().padB[23]) && !parent4.padIsPressed(parent4.get_bindings().padC[23])) {
                                var1883 = parent4.get_bindings().primary[23];
                                if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1883 >= 0) {
                                    var1893 = hxd.Key.isPressed(var1883);
                                } else {
                                    var1893 = false;
                                }
                                if (!var1893) {
                                    var1897 = parent4.get_bindings().secondary[23];
                                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1897 >= 0) {
                                        var1906 = hxd.Key.isPressed(var1897);
                                    } else {
                                        var1906 = false;
                                    }
                                } else {
                                    var1906 = true;
                                }
                                if (!var1906) {
                                    var1910 = parent4.get_bindings().third[23];
                                    if (parent4.mode & tool.Controller.ENABLE_KEY != 0 && var1910 >= 0) {
                                        var74 = hxd.Key.isPressed(var1910);
                                    } else {
                                        var74 = false;
                                    }
                                    var1920 = var74;
                                } else {
                                    var1920 = true;
                                }
                            } else {
                                var1920 = true;
                            }
                        } else {
                            var1920 = false;
                        }
                        if (var1920) {
                            indexOf2 = this.arItemGroups.indexOf(this.curGroup, null);
                            this.curGroup = this.arItemGroups[(indexOf2 < this.arItemGroups.length - 1 ? indexOf2 + 1 : 0)];
                            this.showGroup();
                            this.curX = 0;
                            this.curY = 0;
                            this.onResize();
                        } else {
                            controller7 = this.controller;
                            if (!controller7.manualLock && !controller7.parent.isLocked && (controller7.parent.exclusiveId == null || controller7.parent.exclusiveId == controller7.id) && !(Sys.time() < controller7.parent.suspendTimer)) {
                                parent5 = controller7.parent;
                                if (!parent5.padIsPressed(parent5.get_bindings().padA[22]) && !parent5.padIsPressed(parent5.get_bindings().padB[22]) && !parent5.padIsPressed(parent5.get_bindings().padC[22])) {
                                    var1980 = parent5.get_bindings().primary[22];
                                    if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1980 >= 0) {
                                        var1990 = hxd.Key.isPressed(var1980);
                                    } else {
                                        var1990 = false;
                                    }
                                    if (!var1990) {
                                        var1994 = parent5.get_bindings().secondary[22];
                                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var1994 >= 0) {
                                            var2003 = hxd.Key.isPressed(var1994);
                                        } else {
                                            var2003 = false;
                                        }
                                    } else {
                                        var2003 = true;
                                    }
                                    if (!var2003) {
                                        var2007 = parent5.get_bindings().third[22];
                                        if (parent5.mode & tool.Controller.ENABLE_KEY != 0 && var2007 >= 0) {
                                            var79 = hxd.Key.isPressed(var2007);
                                        } else {
                                            var79 = false;
                                        }
                                        var2017 = var79;
                                    } else {
                                        var2017 = true;
                                    }
                                } else {
                                    var2017 = true;
                                }
                            } else {
                                var2017 = false;
                            }
                            if (var2017) {
                                indexOf3 = this.arItemGroups.indexOf(this.curGroup, null);
                                arItemGroups2 = this.arItemGroups;
                                if (indexOf3 > 0) {
                                    var2028 = indexOf3 - 1;
                                } else {
                                    var2028 = this.arItemGroups.length - 1;
                                }
                                this.curGroup = arItemGroups2[var2028];
                                this.showGroup();
                                this.curX = 0;
                                this.curY = 0;
                                this.onResize();
                            } else {
                                controller8 = this.controller;
                                if (!controller8.manualLock && !controller8.parent.isLocked && (controller8.parent.exclusiveId == null || controller8.parent.exclusiveId == controller8.id) && !(Sys.time() < controller8.parent.suspendTimer)) {
                                    parent6 = controller8.parent;
                                    if (!parent6.padIsPressed(parent6.get_bindings().padA[16]) && !parent6.padIsPressed(parent6.get_bindings().padB[16]) && !parent6.padIsPressed(parent6.get_bindings().padC[16])) {
                                        var2079 = parent6.get_bindings().primary[16];
                                        if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var2079 >= 0) {
                                            var2089 = hxd.Key.isPressed(var2079);
                                        } else {
                                            var2089 = false;
                                        }
                                        if (!var2089) {
                                            var2093 = parent6.get_bindings().secondary[16];
                                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var2093 >= 0) {
                                                var2102 = hxd.Key.isPressed(var2093);
                                            } else {
                                                var2102 = false;
                                            }
                                        } else {
                                            var2102 = true;
                                        }
                                        if (!var2102) {
                                            var2106 = parent6.get_bindings().third[16];
                                            if (parent6.mode & tool.Controller.ENABLE_KEY != 0 && var2106 >= 0) {
                                                var81 = hxd.Key.isPressed(var2106);
                                            } else {
                                                var81 = false;
                                            }
                                            var2116 = var81;
                                        } else {
                                            var2116 = true;
                                        }
                                    } else {
                                        var2116 = true;
                                    }
                                } else {
                                    var2116 = false;
                                }
                                if (var2116) {
                                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_back.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                                    this.destroyed = true;
                                }
                            }
                        }
                    }
                }
            }
        } else {
            var controller12: tool.Controller.ControllerAccess = this.controller;
            if (!controller12.manualLock && !controller12.parent.isLocked) {
                if (controller12.parent.exclusiveId != null) {
                    if (controller12.parent.exclusiveId == controller12.id && !(Sys.time() < controller12.parent.suspendTimer)) {
                        var2142 = controller12.parent;
                        if (!var2142.padIsPressed(var2142.get_bindings().padA[13]) && !var2142.padIsPressed(var2142.get_bindings().padB[13]) && !var2142.padIsPressed(var2142.get_bindings().padC[13])) {
                            var2170 = var2142.get_bindings().primary[13];
                            if (var2142.mode & tool.Controller.ENABLE_KEY != 0 && var2170 >= 0) {
                                var2180 = hxd.Key.isPressed(var2170);
                            } else {
                                var2180 = false;
                            }
                            if (!var2180) {
                                var2184 = var2142.get_bindings().secondary[13];
                                if (var2142.mode & tool.Controller.ENABLE_KEY != 0 && var2184 >= 0) {
                                    var2194 = hxd.Key.isPressed(var2184);
                                } else {
                                    var2194 = false;
                                }
                            } else {
                                var2194 = true;
                            }
                            if (!var2194) {
                                var2198 = var2142.get_bindings().third[13];
                                if (var2142.mode & tool.Controller.ENABLE_KEY != 0 && var2198 >= 0) {
                                    var2208 = hxd.Key.isPressed(var2198);
                                } else {
                                    var2208 = false;
                                }
                                var2209 = var2208;
                            } else {
                                var2209 = true;
                            }
                        } else {
                            var2209 = true;
                        }
                        var2229 = var2209 || var2142.padIsPressed(var2142.defaultInputsForDir(13)[0]) || var2142.padIsPressed(var2142.defaultInputsForDir(13)[1]);
                    } else {
                        var2229 = false;
                    }
                } else {
                    if (!(Sys.time() < controller12.parent.suspendTimer)) {
                        var2142 = controller12.parent;
                        if (!var2142.padIsPressed(var2142.get_bindings().padA[13]) && !var2142.padIsPressed(var2142.get_bindings().padB[13]) && !var2142.padIsPressed(var2142.get_bindings().padC[13])) {
                            var2170 = var2142.get_bindings().primary[13];
                            if (var2142.mode & tool.Controller.ENABLE_KEY != 0 && var2170 >= 0) {
                                var2180 = hxd.Key.isPressed(var2170);
                            } else {
                                var2180 = false;
                            }
                            if (!var2180) {
                                var2184 = var2142.get_bindings().secondary[13];
                                if (var2142.mode & tool.Controller.ENABLE_KEY != 0 && var2184 >= 0) {
                                    var2194 = hxd.Key.isPressed(var2184);
                                } else {
                                    var2194 = false;
                                }
                            } else {
                                var2194 = true;
                            }
                            if (!var2194) {
                                var2198 = var2142.get_bindings().third[13];
                                if (var2142.mode & tool.Controller.ENABLE_KEY != 0 && var2198 >= 0) {
                                    var2208 = hxd.Key.isPressed(var2198);
                                } else {
                                    var2208 = false;
                                }
                                var2209 = var2208;
                            } else {
                                var2209 = true;
                            }
                        } else {
                            var2209 = true;
                        }
                        var2229 = var2209 || var2142.padIsPressed(var2142.defaultInputsForDir(13)[0]) || var2142.padIsPressed(var2142.defaultInputsForDir(13)[1]);
                    } else {
                        var2229 = false;
                    }
                }
            } else {
                var2229 = false;
            }
            if (!var2229) {
                controller13 = this.controller;
                if (!controller13.manualLock && !controller13.parent.isLocked) {
                    if (controller13.parent.exclusiveId != null) {
                        if (controller13.parent.exclusiveId == controller13.id && !(Sys.time() < controller13.parent.suspendTimer)) {
                            var2243 = controller13.parent;
                            if (!var2243.padIsPressed(var2243.get_bindings().padA[11]) && !var2243.padIsPressed(var2243.get_bindings().padB[11]) && !var2243.padIsPressed(var2243.get_bindings().padC[11])) {
                                var2271 = var2243.get_bindings().primary[11];
                                if (var2243.mode & tool.Controller.ENABLE_KEY != 0 && var2271 >= 0) {
                                    var2281 = hxd.Key.isPressed(var2271);
                                } else {
                                    var2281 = false;
                                }
                                if (!var2281) {
                                    var2285 = var2243.get_bindings().secondary[11];
                                    if (var2243.mode & tool.Controller.ENABLE_KEY != 0 && var2285 >= 0) {
                                        var2295 = hxd.Key.isPressed(var2285);
                                    } else {
                                        var2295 = false;
                                    }
                                } else {
                                    var2295 = true;
                                }
                                if (!var2295) {
                                    var2299 = var2243.get_bindings().third[11];
                                    if (var2243.mode & tool.Controller.ENABLE_KEY != 0 && var2299 >= 0) {
                                        var2309 = hxd.Key.isPressed(var2299);
                                    } else {
                                        var2309 = false;
                                    }
                                    var2310 = var2309;
                                } else {
                                    var2310 = true;
                                }
                            } else {
                                var2310 = true;
                            }
                            var2330 = var2310 || var2243.padIsPressed(var2243.defaultInputsForDir(11)[0]) || var2243.padIsPressed(var2243.defaultInputsForDir(11)[1]);
                        } else {
                            var2330 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller13.parent.suspendTimer)) {
                            var2243 = controller13.parent;
                            if (!var2243.padIsPressed(var2243.get_bindings().padA[11]) && !var2243.padIsPressed(var2243.get_bindings().padB[11]) && !var2243.padIsPressed(var2243.get_bindings().padC[11])) {
                                var2271 = var2243.get_bindings().primary[11];
                                if (var2243.mode & tool.Controller.ENABLE_KEY != 0 && var2271 >= 0) {
                                    var2281 = hxd.Key.isPressed(var2271);
                                } else {
                                    var2281 = false;
                                }
                                if (!var2281) {
                                    var2285 = var2243.get_bindings().secondary[11];
                                    if (var2243.mode & tool.Controller.ENABLE_KEY != 0 && var2285 >= 0) {
                                        var2295 = hxd.Key.isPressed(var2285);
                                    } else {
                                        var2295 = false;
                                    }
                                } else {
                                    var2295 = true;
                                }
                                if (!var2295) {
                                    var2299 = var2243.get_bindings().third[11];
                                    if (var2243.mode & tool.Controller.ENABLE_KEY != 0 && var2299 >= 0) {
                                        var2309 = hxd.Key.isPressed(var2299);
                                    } else {
                                        var2309 = false;
                                    }
                                    var2310 = var2309;
                                } else {
                                    var2310 = true;
                                }
                            } else {
                                var2310 = true;
                            }
                            var2330 = var2310 || var2243.padIsPressed(var2243.defaultInputsForDir(11)[0]) || var2243.padIsPressed(var2243.defaultInputsForDir(11)[1]);
                        } else {
                            var2330 = false;
                        }
                    }
                } else {
                    var2330 = false;
                }
            } else {
                var2330 = true;
            }
            if (var2330) {
                this.selectSkill();
            }
            var controller14: tool.Controller.ControllerAccess = this.controller;
            if (!controller14.manualLock && !controller14.parent.isLocked) {
                if (controller14.parent.exclusiveId != null) {
                    if (controller14.parent.exclusiveId == controller14.id && !(Sys.time() < controller14.parent.suspendTimer)) {
                        var2345 = controller14.parent;
                        if (!var2345.padIsPressed(var2345.get_bindings().padA[14]) && !var2345.padIsPressed(var2345.get_bindings().padB[14]) && !var2345.padIsPressed(var2345.get_bindings().padC[14])) {
                            var2373 = var2345.get_bindings().primary[14];
                            if (var2345.mode & tool.Controller.ENABLE_KEY != 0 && var2373 >= 0) {
                                var2383 = hxd.Key.isPressed(var2373);
                            } else {
                                var2383 = false;
                            }
                            if (!var2383) {
                                var2387 = var2345.get_bindings().secondary[14];
                                if (var2345.mode & tool.Controller.ENABLE_KEY != 0 && var2387 >= 0) {
                                    var2397 = hxd.Key.isPressed(var2387);
                                } else {
                                    var2397 = false;
                                }
                            } else {
                                var2397 = true;
                            }
                            if (!var2397) {
                                var2401 = var2345.get_bindings().third[14];
                                if (var2345.mode & tool.Controller.ENABLE_KEY != 0 && var2401 >= 0) {
                                    var2411 = hxd.Key.isPressed(var2401);
                                } else {
                                    var2411 = false;
                                }
                                var2412 = var2411;
                            } else {
                                var2412 = true;
                            }
                        } else {
                            var2412 = true;
                        }
                    } else {
                        var2412 = false;
                    }
                } else {
                    if (!(Sys.time() < controller14.parent.suspendTimer)) {
                        var2345 = controller14.parent;
                        if (!var2345.padIsPressed(var2345.get_bindings().padA[14]) && !var2345.padIsPressed(var2345.get_bindings().padB[14]) && !var2345.padIsPressed(var2345.get_bindings().padC[14])) {
                            var2373 = var2345.get_bindings().primary[14];
                            if (var2345.mode & tool.Controller.ENABLE_KEY != 0 && var2373 >= 0) {
                                var2383 = hxd.Key.isPressed(var2373);
                            } else {
                                var2383 = false;
                            }
                            if (!var2383) {
                                var2387 = var2345.get_bindings().secondary[14];
                                if (var2345.mode & tool.Controller.ENABLE_KEY != 0 && var2387 >= 0) {
                                    var2397 = hxd.Key.isPressed(var2387);
                                } else {
                                    var2397 = false;
                                }
                            } else {
                                var2397 = true;
                            }
                            if (!var2397) {
                                var2401 = var2345.get_bindings().third[14];
                                if (var2345.mode & tool.Controller.ENABLE_KEY != 0 && var2401 >= 0) {
                                    var2411 = hxd.Key.isPressed(var2401);
                                } else {
                                    var2411 = false;
                                }
                                var2412 = var2411;
                            } else {
                                var2412 = true;
                            }
                        } else {
                            var2412 = true;
                        }
                    } else {
                        var2412 = false;
                    }
                }
            } else {
                var2412 = false;
            }
            if (var2412) {
                userItemMeta2 = this.cg.user.itemMeta;
                iiKind6 = this.getItemAt(this.curX, this.curY).ii.kind;
                switch (iiKind6) {
                    case Weapon(var2425):
                        var38 = var2425;
                        var9 = var2425;
                    case Active(var2426):
                        var38 = var2426;
                        var9 = var2426;
                    case Talisman(var2427):
                        var38 = var2427;
                        var9 = var2427;
                    case BagItem(var2428):
                        var38 = var2428;
                        var9 = var2428;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(var2430):
                        var38 = var2430;
                        var9 = var2430;
                    case PreciousLoot(var2431):
                        var38 = var2431;
                        var9 = var2431;
                    case Meta(var2432):
                        var38 = var2432;
                        var9 = var2432;
                    case Perk(var2433):
                        var38 = var2433;
                        var9 = var2433;
                    case Skin(var2434):
                        var38 = var2434;
                        var9 = var2434;
                    case Head(var2435):
                        var38 = var2435;
                        var9 = var2435;
                    case Aspect(var2436):
                        var38 = var2436;
                        var9 = var2436;
                    case BossRushStatueUnlock(var2437):
                        var38 = var2437;
                        var9 = var2437;
                }
                if (!userItemMeta2.hasUnlockedItem(var9)) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                } else {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    if (this.curSkillSelected == null) {
                        ii7 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii7._itemData == null) {
                            dataItem8 = Data.item;
                            kind11 = ii7.kind;
                            switch (kind11) {
                                case Weapon(enumParam4314):
                                    var38 = enumParam4314;
                                case Active(enumParam4315):
                                    var38 = enumParam4315;
                                case Talisman(enumParam4316):
                                    var38 = enumParam4316;
                                case BagItem(enumParam4317):
                                    var38 = enumParam4317;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4318):
                                    var38 = enumParam4318;
                                case PreciousLoot(enumParam4319):
                                    var38 = enumParam4319;
                                case Meta(enumParam4320):
                                    var38 = enumParam4320;
                                case Perk(enumParam4321):
                                    var38 = enumParam4321;
                                case Skin(enumParam4322):
                                    var38 = enumParam4322;
                                case Head(enumParam4323):
                                    var38 = enumParam4323;
                                case Aspect(enumParam4324):
                                    var38 = enumParam4324;
                                case BossRushStatueUnlock(enumParam4325):
                                    var38 = enumParam4325;
                            }
                            ii7._itemData = dataItem8.byId.get(var38);
                        }
                        var2483 = (cast ii7._itemData);
                        if (var2483.group != 4 && var2483.group != 5 && var2483.group != 6) {
                            ii8 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii8._itemData == null) {
                                dataItem9 = Data.item;
                                kind12 = ii8.kind;
                                switch (kind12) {
                                    case Weapon(enumParam4326):
                                        var38 = enumParam4326;
                                    case Active(enumParam4327):
                                        var38 = enumParam4327;
                                    case Talisman(enumParam4328):
                                        var38 = enumParam4328;
                                    case BagItem(enumParam4329):
                                        var38 = enumParam4329;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4330):
                                        var38 = enumParam4330;
                                    case PreciousLoot(enumParam4331):
                                        var38 = enumParam4331;
                                    case Meta(enumParam4332):
                                        var38 = enumParam4332;
                                    case Perk(enumParam4333):
                                        var38 = enumParam4333;
                                    case Skin(enumParam4334):
                                        var38 = enumParam4334;
                                    case Head(enumParam4335):
                                        var38 = enumParam4335;
                                    case Aspect(enumParam4336):
                                        var38 = enumParam4336;
                                    case BossRushStatueUnlock(enumParam4337):
                                        var38 = enumParam4337;
                                }
                                ii8._itemData = dataItem9.byId.get(var38);
                            }
                            var2520 = (cast ii8._itemData);
                            if (var2520.group == 0 || var2520.group == 1 || var2520.group == 2 || var2520.group == 3) {
                                if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                    var2533 = this.rSkill;
                                } else {
                                    var2533 = this.lSkill;
                                }
                                this.curSkillSelected = var2533;
                            }
                        } else {
                            if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                                var2494 = this.rWeapon;
                            } else {
                                var2494 = this.lWeapon;
                            }
                            this.curSkillSelected = var2494;
                        }
                    } else {
                        curSkillSelectedIi4 = this.curSkillSelected.ii;
                        if (curSkillSelectedIi4 != null) {
                            if (curSkillSelectedIi4._itemData == null) {
                                dataItem10 = Data.item;
                                kind13 = curSkillSelectedIi4.kind;
                                switch (kind13) {
                                    case Weapon(enumParam4338):
                                        var38 = enumParam4338;
                                    case Active(enumParam4339):
                                        var38 = enumParam4339;
                                    case Talisman(enumParam4340):
                                        var38 = enumParam4340;
                                    case BagItem(enumParam4341):
                                        var38 = enumParam4341;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4342):
                                        var38 = enumParam4342;
                                    case PreciousLoot(enumParam4343):
                                        var38 = enumParam4343;
                                    case Meta(enumParam4344):
                                        var38 = enumParam4344;
                                    case Perk(enumParam4345):
                                        var38 = enumParam4345;
                                    case Skin(enumParam4346):
                                        var38 = enumParam4346;
                                    case Head(enumParam4347):
                                        var38 = enumParam4347;
                                    case Aspect(enumParam4348):
                                        var38 = enumParam4348;
                                    case BossRushStatueUnlock(enumParam4349):
                                        var38 = enumParam4349;
                                }
                                curSkillSelectedIi4._itemData = dataItem10.byId.get(var38);
                            }
                            var2557 = (cast curSkillSelectedIi4._itemData);
                            var2568 = (var2557.group == 4 || var2557.group == 5 || var2557.group == 6) && (curSkillSelectedIi4.hasTag("DualWeaponBase") || curSkillSelectedIi4.hasTag("DualWeaponOffhand"));
                        } else {
                            var2568 = false;
                        }
                        if (var2568) {
                            curSkillSelected5 = this.curSkillSelected;
                            if (curSkillSelected5 == this.lWeapon) {
                                var2571 = this.rWeapon;
                            } else {
                                var2571 = this.lWeapon;
                            }
                            this.curSkillSelected = var2571;
                            curSkillSelectedIi5 = this.curSkillSelected.ii;
                            this.curSkillSelected.useItem(null);
                            if (this.curSkillSelected == this.lWeapon) {
                                this.cg.cgData.forcedLeftWeapon = null;
                            }
                            if (this.curSkillSelected == this.rWeapon) {
                                this.cg.cgData.forcedRightWeapon = null;
                            }
                            if (this.curSkillSelected == this.lSkill) {
                                this.cg.cgData.forcedLeftSkill = null;
                            }
                            if (this.curSkillSelected == this.rSkill) {
                                this.cg.cgData.forcedRightSkill = null;
                            }
                            if (curSkillSelectedIi5 != null) {
                                if (curSkillSelectedIi5._itemData == null) {
                                    dataItem11 = Data.item;
                                    kind14 = curSkillSelectedIi5.kind;
                                    switch (kind14) {
                                        case Weapon(enumParam4350):
                                            var38 = enumParam4350;
                                        case Active(enumParam4351):
                                            var38 = enumParam4351;
                                        case Talisman(enumParam4352):
                                            var38 = enumParam4352;
                                        case BagItem(enumParam4353):
                                            var38 = enumParam4353;
                                        case __D_Passive:
                                            var38 = null;
                                        case Consumable(enumParam4354):
                                            var38 = enumParam4354;
                                        case PreciousLoot(enumParam4355):
                                            var38 = enumParam4355;
                                        case Meta(enumParam4356):
                                            var38 = enumParam4356;
                                        case Perk(enumParam4357):
                                            var38 = enumParam4357;
                                        case Skin(enumParam4358):
                                            var38 = enumParam4358;
                                        case Head(enumParam4359):
                                            var38 = enumParam4359;
                                        case Aspect(enumParam4360):
                                            var38 = enumParam4360;
                                        case BossRushStatueUnlock(enumParam4361):
                                            var38 = enumParam4361;
                                    }
                                    curSkillSelectedIi5._itemData = dataItem11.byId.get(var38);
                                }
                                var2617 = (cast curSkillSelectedIi5._itemData);
                                var2628 = (var2617.group == 4 || var2617.group == 5 || var2617.group == 6) && (curSkillSelectedIi5.hasTag("DualWeaponBase") || curSkillSelectedIi5.hasTag("DualWeaponOffhand"));
                            } else {
                                var2628 = false;
                            }
                            if (var2628) {
                                curSkillSelected6 = this.curSkillSelected;
                                if (curSkillSelected6 == this.lWeapon) {
                                    var2631 = this.rWeapon;
                                } else {
                                    var2631 = this.lWeapon;
                                }
                                this.curSkillSelected = var2631;
                                curSkillSelectedIi6 = this.curSkillSelected.ii;
                                this.curSkillSelected.useItem(null);
                                if (this.curSkillSelected == this.lWeapon) {
                                    this.cg.cgData.forcedLeftWeapon = null;
                                }
                                if (this.curSkillSelected == this.rWeapon) {
                                    this.cg.cgData.forcedRightWeapon = null;
                                }
                                if (this.curSkillSelected == this.lSkill) {
                                    this.cg.cgData.forcedLeftSkill = null;
                                }
                                if (this.curSkillSelected == this.rSkill) {
                                    this.cg.cgData.forcedRightSkill = null;
                                }
                                if (curSkillSelectedIi6 != null) {
                                    if (curSkillSelectedIi6._itemData == null) {
                                        dataItem12 = Data.item;
                                        kind15 = curSkillSelectedIi6.kind;
                                        switch (kind15) {
                                            case Weapon(enumParam4362):
                                                var38 = enumParam4362;
                                            case Active(enumParam4363):
                                                var38 = enumParam4363;
                                            case Talisman(enumParam4364):
                                                var38 = enumParam4364;
                                            case BagItem(enumParam4365):
                                                var38 = enumParam4365;
                                            case __D_Passive:
                                                var38 = null;
                                            case Consumable(enumParam4366):
                                                var38 = enumParam4366;
                                            case PreciousLoot(enumParam4367):
                                                var38 = enumParam4367;
                                            case Meta(enumParam4368):
                                                var38 = enumParam4368;
                                            case Perk(enumParam4369):
                                                var38 = enumParam4369;
                                            case Skin(enumParam4370):
                                                var38 = enumParam4370;
                                            case Head(enumParam4371):
                                                var38 = enumParam4371;
                                            case Aspect(enumParam4372):
                                                var38 = enumParam4372;
                                            case BossRushStatueUnlock(enumParam4373):
                                                var38 = enumParam4373;
                                        }
                                        curSkillSelectedIi6._itemData = dataItem12.byId.get(var38);
                                    }
                                    var2677 = (cast curSkillSelectedIi6._itemData);
                                    var2688 = (var2677.group == 4 || var2677.group == 5 || var2677.group == 6) && (curSkillSelectedIi6.hasTag("DualWeaponBase") || curSkillSelectedIi6.hasTag("DualWeaponOffhand"));
                                } else {
                                    var2688 = false;
                                }
                                if (var2688) {
                                    curSkillSelected7 = this.curSkillSelected;
                                    if (curSkillSelected7 == this.lWeapon) {
                                        var2691 = this.rWeapon;
                                    } else {
                                        var2691 = this.lWeapon;
                                    }
                                    this.curSkillSelected = var2691;
                                    this.onReset();
                                    this.curSkillSelected = curSkillSelected7;
                                }
                                if (this.curSkillSelected == null) {
                                    var2695 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                    var2695[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                    var2695[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                    var2695[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                    var2695[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                    var2695[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                    super.createControlLabel(cast hl.types.ArrayObj.alloc(var2695));
                                } else {
                                    var2793 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                    var2793[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                    var2793[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                    var2793[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                    super.createControlLabel(cast hl.types.ArrayObj.alloc(var2793));
                                }
                                this.curSkillSelected = curSkillSelected6;
                            }
                            if (this.curSkillSelected == null) {
                                var2852 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                var2852[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                var2852[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                var2852[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                var2852[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                var2852[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                super.createControlLabel(cast hl.types.ArrayObj.alloc(var2852));
                            } else {
                                var2950 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                var2950[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                var2950[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                var2950[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                super.createControlLabel(cast hl.types.ArrayObj.alloc(var2950));
                            }
                            this.curSkillSelected = curSkillSelected5;
                        }
                        this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                        if (this.curSkillSelected == this.lWeapon) {
                            iiKind7 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind7) {
                                case Weapon(enumParam4374):
                                    var38 = enumParam4374;
                                case Active(enumParam4375):
                                    var38 = enumParam4375;
                                case Talisman(enumParam4376):
                                    var38 = enumParam4376;
                                case BagItem(enumParam4377):
                                    var38 = enumParam4377;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4378):
                                    var38 = enumParam4378;
                                case PreciousLoot(enumParam4379):
                                    var38 = enumParam4379;
                                case Meta(enumParam4380):
                                    var38 = enumParam4380;
                                case Perk(enumParam4381):
                                    var38 = enumParam4381;
                                case Skin(enumParam4382):
                                    var38 = enumParam4382;
                                case Head(enumParam4383):
                                    var38 = enumParam4383;
                                case Aspect(enumParam4384):
                                    var38 = enumParam4384;
                                case BossRushStatueUnlock(enumParam4385):
                                    var38 = enumParam4385;
                            }
                            upgradeLevel7 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: var38, forgeLevel: upgradeLevel7 };
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            iiKind8 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind8) {
                                case Weapon(enumParam4386):
                                    var38 = enumParam4386;
                                case Active(enumParam4387):
                                    var38 = enumParam4387;
                                case Talisman(enumParam4388):
                                    var38 = enumParam4388;
                                case BagItem(enumParam4389):
                                    var38 = enumParam4389;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4390):
                                    var38 = enumParam4390;
                                case PreciousLoot(enumParam4391):
                                    var38 = enumParam4391;
                                case Meta(enumParam4392):
                                    var38 = enumParam4392;
                                case Perk(enumParam4393):
                                    var38 = enumParam4393;
                                case Skin(enumParam4394):
                                    var38 = enumParam4394;
                                case Head(enumParam4395):
                                    var38 = enumParam4395;
                                case Aspect(enumParam4396):
                                    var38 = enumParam4396;
                                case BossRushStatueUnlock(enumParam4397):
                                    var38 = enumParam4397;
                            }
                            upgradeLevel8 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: var38, forgeLevel: upgradeLevel8 };
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            iiKind9 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind9) {
                                case Weapon(enumParam4398):
                                    var38 = enumParam4398;
                                case Active(enumParam4399):
                                    var38 = enumParam4399;
                                case Talisman(enumParam4400):
                                    var38 = enumParam4400;
                                case BagItem(enumParam4401):
                                    var38 = enumParam4401;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4402):
                                    var38 = enumParam4402;
                                case PreciousLoot(enumParam4403):
                                    var38 = enumParam4403;
                                case Meta(enumParam4404):
                                    var38 = enumParam4404;
                                case Perk(enumParam4405):
                                    var38 = enumParam4405;
                                case Skin(enumParam4406):
                                    var38 = enumParam4406;
                                case Head(enumParam4407):
                                    var38 = enumParam4407;
                                case Aspect(enumParam4408):
                                    var38 = enumParam4408;
                                case BossRushStatueUnlock(enumParam4409):
                                    var38 = enumParam4409;
                            }
                            upgradeLevel9 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftSkill = { id: var38, forgeLevel: upgradeLevel9 };
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            iiKind10 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind10) {
                                case Weapon(enumParam4410):
                                    var38 = enumParam4410;
                                case Active(enumParam4411):
                                    var38 = enumParam4411;
                                case Talisman(enumParam4412):
                                    var38 = enumParam4412;
                                case BagItem(enumParam4413):
                                    var38 = enumParam4413;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4414):
                                    var38 = enumParam4414;
                                case PreciousLoot(enumParam4415):
                                    var38 = enumParam4415;
                                case Meta(enumParam4416):
                                    var38 = enumParam4416;
                                case Perk(enumParam4417):
                                    var38 = enumParam4417;
                                case Skin(enumParam4418):
                                    var38 = enumParam4418;
                                case Head(enumParam4419):
                                    var38 = enumParam4419;
                                case Aspect(enumParam4420):
                                    var38 = enumParam4420;
                                case BossRushStatueUnlock(enumParam4421):
                                    var38 = enumParam4421;
                            }
                            upgradeLevel10 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightSkill = { id: var38, forgeLevel: upgradeLevel10 };
                        }
                        ii9 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii9._itemData == null) {
                            dataItem13 = Data.item;
                            kind16 = ii9.kind;
                            switch (kind16) {
                                case Weapon(enumParam4422):
                                    var38 = enumParam4422;
                                case Active(enumParam4423):
                                    var38 = enumParam4423;
                                case Talisman(enumParam4424):
                                    var38 = enumParam4424;
                                case BagItem(enumParam4425):
                                    var38 = enumParam4425;
                                case __D_Passive:
                                    var38 = null;
                                case Consumable(enumParam4426):
                                    var38 = enumParam4426;
                                case PreciousLoot(enumParam4427):
                                    var38 = enumParam4427;
                                case Meta(enumParam4428):
                                    var38 = enumParam4428;
                                case Perk(enumParam4429):
                                    var38 = enumParam4429;
                                case Skin(enumParam4430):
                                    var38 = enumParam4430;
                                case Head(enumParam4431):
                                    var38 = enumParam4431;
                                case Aspect(enumParam4432):
                                    var38 = enumParam4432;
                                case BossRushStatueUnlock(enumParam4433):
                                    var38 = enumParam4433;
                            }
                            ii9._itemData = dataItem13.byId.get(var38);
                        }
                        var3152 = (cast ii9._itemData);
                        if ((var3152.group == 4 || var3152.group == 5 || var3152.group == 6) && (ii9.hasTag("DualWeaponBase") || ii9.hasTag("DualWeaponOffhand"))) {
                            if (this.curSkillSelected == this.rWeapon) {
                                var3165 = this.lWeapon;
                            } else {
                                var3165 = this.rWeapon;
                            }
                            ii10 = this.getItemAt(this.curX, this.curY).ii;
                            ii11 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii11._itemData == null) {
                                dataItem14 = Data.item;
                                kind17 = ii11.kind;
                                switch (kind17) {
                                    case Weapon(enumParam4434):
                                        var38 = enumParam4434;
                                    case Active(enumParam4435):
                                        var38 = enumParam4435;
                                    case Talisman(enumParam4436):
                                        var38 = enumParam4436;
                                    case BagItem(enumParam4437):
                                        var38 = enumParam4437;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4438):
                                        var38 = enumParam4438;
                                    case PreciousLoot(enumParam4439):
                                        var38 = enumParam4439;
                                    case Meta(enumParam4440):
                                        var38 = enumParam4440;
                                    case Perk(enumParam4441):
                                        var38 = enumParam4441;
                                    case Skin(enumParam4442):
                                        var38 = enumParam4442;
                                    case Head(enumParam4443):
                                        var38 = enumParam4443;
                                    case Aspect(enumParam4444):
                                        var38 = enumParam4444;
                                    case BossRushStatueUnlock(enumParam4445):
                                        var38 = enumParam4445;
                                }
                                ii11._itemData = dataItem14.byId.get(var38);
                            }
                            clone3 = ii10.clone(false, ii11._itemData.commonProps.item);
                            var3165.useItem(clone3);
                            if (var3165 == this.lWeapon) {
                                kind18 = clone3.kind;
                                switch (kind18) {
                                    case Weapon(enumParam4446):
                                        var38 = enumParam4446;
                                    case Active(enumParam4447):
                                        var38 = enumParam4447;
                                    case Talisman(enumParam4448):
                                        var38 = enumParam4448;
                                    case BagItem(enumParam4449):
                                        var38 = enumParam4449;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4450):
                                        var38 = enumParam4450;
                                    case PreciousLoot(enumParam4451):
                                        var38 = enumParam4451;
                                    case Meta(enumParam4452):
                                        var38 = enumParam4452;
                                    case Perk(enumParam4453):
                                        var38 = enumParam4453;
                                    case Skin(enumParam4454):
                                        var38 = enumParam4454;
                                    case Head(enumParam4455):
                                        var38 = enumParam4455;
                                    case Aspect(enumParam4456):
                                        var38 = enumParam4456;
                                    case BossRushStatueUnlock(enumParam4457):
                                        var38 = enumParam4457;
                                }
                                upgradeLevel11 = clone3.getUpgradeLevel();
                                this.cg.cgData.forcedLeftWeapon = { id: var38, forgeLevel: upgradeLevel11 };
                            }
                            if (var3165 == this.rWeapon) {
                                kind19 = clone3.kind;
                                switch (kind19) {
                                    case Weapon(enumParam4458):
                                        var38 = enumParam4458;
                                    case Active(enumParam4459):
                                        var38 = enumParam4459;
                                    case Talisman(enumParam4460):
                                        var38 = enumParam4460;
                                    case BagItem(enumParam4461):
                                        var38 = enumParam4461;
                                    case __D_Passive:
                                        var38 = null;
                                    case Consumable(enumParam4462):
                                        var38 = enumParam4462;
                                    case PreciousLoot(enumParam4463):
                                        var38 = enumParam4463;
                                    case Meta(enumParam4464):
                                        var38 = enumParam4464;
                                    case Perk(enumParam4465):
                                        var38 = enumParam4465;
                                    case Skin(enumParam4466):
                                        var38 = enumParam4466;
                                    case Head(enumParam4467):
                                        var38 = enumParam4467;
                                    case Aspect(enumParam4468):
                                        var38 = enumParam4468;
                                    case BossRushStatueUnlock(enumParam4469):
                                        var38 = enumParam4469;
                                }
                                upgradeLevel12 = clone3.getUpgradeLevel();
                                this.cg.cgData.forcedRightWeapon = { id: var38, forgeLevel: upgradeLevel12 };
                            }
                        }
                        this.curSkillSelected = null;
                    }
                    if (this.curSkillSelected == null) {
                        var3244 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                        var3244[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        var3244[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        var3244[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        var3244[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        var3244[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(var3244));
                    } else {
                        var3342 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                        var3342[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        var3342[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        var3342[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(var3342));
                    }
                }
            } else {
                controller15 = this.controller;
                if (!controller15.manualLock && !controller15.parent.isLocked) {
                    if (controller15.parent.exclusiveId != null) {
                        if (controller15.parent.exclusiveId == controller15.id && !(Sys.time() < controller15.parent.suspendTimer)) {
                            var3410 = controller15.parent;
                            if (!var3410.padIsPressed(var3410.get_bindings().padA[20]) && !var3410.padIsPressed(var3410.get_bindings().padB[20]) && !var3410.padIsPressed(var3410.get_bindings().padC[20])) {
                                var3438 = var3410.get_bindings().primary[20];
                                if (var3410.mode & tool.Controller.ENABLE_KEY != 0 && var3438 >= 0) {
                                    var3448 = hxd.Key.isPressed(var3438);
                                } else {
                                    var3448 = false;
                                }
                                if (!var3448) {
                                    var3452 = var3410.get_bindings().secondary[20];
                                    if (var3410.mode & tool.Controller.ENABLE_KEY != 0 && var3452 >= 0) {
                                        var3462 = hxd.Key.isPressed(var3452);
                                    } else {
                                        var3462 = false;
                                    }
                                } else {
                                    var3462 = true;
                                }
                                if (!var3462) {
                                    var3466 = var3410.get_bindings().third[20];
                                    if (var3410.mode & tool.Controller.ENABLE_KEY != 0 && var3466 >= 0) {
                                        var3476 = hxd.Key.isPressed(var3466);
                                    } else {
                                        var3476 = false;
                                    }
                                    var3477 = var3476;
                                } else {
                                    var3477 = true;
                                }
                            } else {
                                var3477 = true;
                            }
                        } else {
                            var3477 = false;
                        }
                    } else {
                        if (!(Sys.time() < controller15.parent.suspendTimer)) {
                            var3410 = controller15.parent;
                            if (!var3410.padIsPressed(var3410.get_bindings().padA[20]) && !var3410.padIsPressed(var3410.get_bindings().padB[20]) && !var3410.padIsPressed(var3410.get_bindings().padC[20])) {
                                var3438 = var3410.get_bindings().primary[20];
                                if (var3410.mode & tool.Controller.ENABLE_KEY != 0 && var3438 >= 0) {
                                    var3448 = hxd.Key.isPressed(var3438);
                                } else {
                                    var3448 = false;
                                }
                                if (!var3448) {
                                    var3452 = var3410.get_bindings().secondary[20];
                                    if (var3410.mode & tool.Controller.ENABLE_KEY != 0 && var3452 >= 0) {
                                        var3462 = hxd.Key.isPressed(var3452);
                                    } else {
                                        var3462 = false;
                                    }
                                } else {
                                    var3462 = true;
                                }
                                if (!var3462) {
                                    var3466 = var3410.get_bindings().third[20];
                                    if (var3410.mode & tool.Controller.ENABLE_KEY != 0 && var3466 >= 0) {
                                        var3476 = hxd.Key.isPressed(var3466);
                                    } else {
                                        var3476 = false;
                                    }
                                    var3477 = var3476;
                                } else {
                                    var3477 = true;
                                }
                            } else {
                                var3477 = true;
                            }
                        } else {
                            var3477 = false;
                        }
                    }
                } else {
                    var3477 = false;
                }
                if (var3477) {
                    curSkillSelectedIi7 = this.curSkillSelected.ii;
                    this.curSkillSelected.useItem(null);
                    if (this.curSkillSelected == this.lWeapon) {
                        this.cg.cgData.forcedLeftWeapon = null;
                    }
                    if (this.curSkillSelected == this.rWeapon) {
                        this.cg.cgData.forcedRightWeapon = null;
                    }
                    if (this.curSkillSelected == this.lSkill) {
                        this.cg.cgData.forcedLeftSkill = null;
                    }
                    if (this.curSkillSelected == this.rSkill) {
                        this.cg.cgData.forcedRightSkill = null;
                    }
                    if (curSkillSelectedIi7 != null) {
                        if (curSkillSelectedIi7._itemData == null) {
                            dataItem15 = Data.item;
                            kind20 = curSkillSelectedIi7.kind;
                            switch (kind20) {
                                case Weapon(enumParam4470):
                                    var9 = enumParam4470;
                                case Active(enumParam4471):
                                    var9 = enumParam4471;
                                case Talisman(enumParam4472):
                                    var9 = enumParam4472;
                                case BagItem(enumParam4473):
                                    var9 = enumParam4473;
                                case __D_Passive:
                                    var9 = null;
                                case Consumable(enumParam4474):
                                    var9 = enumParam4474;
                                case PreciousLoot(enumParam4475):
                                    var9 = enumParam4475;
                                case Meta(enumParam4476):
                                    var9 = enumParam4476;
                                case Perk(enumParam4477):
                                    var9 = enumParam4477;
                                case Skin(enumParam4478):
                                    var9 = enumParam4478;
                                case Head(enumParam4479):
                                    var9 = enumParam4479;
                                case Aspect(enumParam4480):
                                    var9 = enumParam4480;
                                case BossRushStatueUnlock(enumParam4481):
                                    var9 = enumParam4481;
                            }
                            curSkillSelectedIi7._itemData = dataItem15.byId.get(var9);
                        }
                        var3526 = (cast curSkillSelectedIi7._itemData);
                        var3537 = (var3526.group == 4 || var3526.group == 5 || var3526.group == 6) && (curSkillSelectedIi7.hasTag("DualWeaponBase") || curSkillSelectedIi7.hasTag("DualWeaponOffhand"));
                    } else {
                        var3537 = false;
                    }
                    if (var3537) {
                        curSkillSelected8 = this.curSkillSelected;
                        if (curSkillSelected8 == this.lWeapon) {
                            var3540 = this.rWeapon;
                        } else {
                            var3540 = this.lWeapon;
                        }
                        this.curSkillSelected = var3540;
                        curSkillSelectedIi8 = this.curSkillSelected.ii;
                        this.curSkillSelected.useItem(null);
                        if (this.curSkillSelected == this.lWeapon) {
                            this.cg.cgData.forcedLeftWeapon = null;
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            this.cg.cgData.forcedRightWeapon = null;
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            this.cg.cgData.forcedLeftSkill = null;
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            this.cg.cgData.forcedRightSkill = null;
                        }
                        if (curSkillSelectedIi8 != null) {
                            if (curSkillSelectedIi8._itemData == null) {
                                dataItem16 = Data.item;
                                kind21 = curSkillSelectedIi8.kind;
                                switch (kind21) {
                                    case Weapon(enumParam4482):
                                        var9 = enumParam4482;
                                    case Active(enumParam4483):
                                        var9 = enumParam4483;
                                    case Talisman(enumParam4484):
                                        var9 = enumParam4484;
                                    case BagItem(enumParam4485):
                                        var9 = enumParam4485;
                                    case __D_Passive:
                                        var9 = null;
                                    case Consumable(enumParam4486):
                                        var9 = enumParam4486;
                                    case PreciousLoot(enumParam4487):
                                        var9 = enumParam4487;
                                    case Meta(enumParam4488):
                                        var9 = enumParam4488;
                                    case Perk(enumParam4489):
                                        var9 = enumParam4489;
                                    case Skin(enumParam4490):
                                        var9 = enumParam4490;
                                    case Head(enumParam4491):
                                        var9 = enumParam4491;
                                    case Aspect(enumParam4492):
                                        var9 = enumParam4492;
                                    case BossRushStatueUnlock(enumParam4493):
                                        var9 = enumParam4493;
                                }
                                curSkillSelectedIi8._itemData = dataItem16.byId.get(var9);
                            }
                            var3586 = (cast curSkillSelectedIi8._itemData);
                            var3597 = (var3586.group == 4 || var3586.group == 5 || var3586.group == 6) && (curSkillSelectedIi8.hasTag("DualWeaponBase") || curSkillSelectedIi8.hasTag("DualWeaponOffhand"));
                        } else {
                            var3597 = false;
                        }
                        if (var3597) {
                            curSkillSelected9 = this.curSkillSelected;
                            if (curSkillSelected9 == this.lWeapon) {
                                var3600 = this.rWeapon;
                            } else {
                                var3600 = this.lWeapon;
                            }
                            this.curSkillSelected = var3600;
                            this.onReset();
                            this.curSkillSelected = curSkillSelected9;
                        }
                        if (this.curSkillSelected == null) {
                            var3604 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            var3604[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                            var3604[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                            var3604[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                            var3604[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                            var3604[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(var3604));
                        } else {
                            var3702 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            var3702[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                            var3702[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                            var3702[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(var3702));
                        }
                        this.curSkillSelected = curSkillSelected8;
                    }
                    if (this.curSkillSelected == null) {
                        var3761 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                        var3761[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        var3761[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        var3761[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        var3761[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        var3761[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(var3761));
                    } else {
                        var3859 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                        var3859[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        var3859[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        var3859[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(var3859));
                    }
                } else {
                    controller16 = this.controller;
                    if (!controller16.manualLock && !controller16.parent.isLocked && (controller16.parent.exclusiveId == null || controller16.parent.exclusiveId == controller16.id) && !(Sys.time() < controller16.parent.suspendTimer)) {
                        parent7 = controller16.parent;
                        if (!parent7.padIsPressed(parent7.get_bindings().padA[16]) && !parent7.padIsPressed(parent7.get_bindings().padB[16]) && !parent7.padIsPressed(parent7.get_bindings().padC[16])) {
                            var3956 = parent7.get_bindings().primary[16];
                            if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var3956 >= 0) {
                                var3966 = hxd.Key.isPressed(var3956);
                            } else {
                                var3966 = false;
                            }
                            if (!var3966) {
                                var3970 = parent7.get_bindings().secondary[16];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var3970 >= 0) {
                                    var3980 = hxd.Key.isPressed(var3970);
                                } else {
                                    var3980 = false;
                                }
                            } else {
                                var3980 = true;
                            }
                            if (!var3980) {
                                var3984 = parent7.get_bindings().third[16];
                                if (parent7.mode & tool.Controller.ENABLE_KEY != 0 && var3984 >= 0) {
                                    var3994 = hxd.Key.isPressed(var3984);
                                } else {
                                    var3994 = false;
                                }
                                var3995 = var3994;
                            } else {
                                var3995 = true;
                            }
                        } else {
                            var3995 = true;
                        }
                    } else {
                        var3995 = false;
                    }
                    if (var3995) {
                        this.curSkillSelected = null;
                        if (this.curSkillSelected == null) {
                            var4003 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            var4003[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                            var4003[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                            var4003[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                            var4003[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                            var4003[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(var4003));
                        } else {
                            var4101 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            var4101[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                            var4101[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                            var4101[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(var4101));
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var29: String;
        var var91: Bool;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var129: Bool;
        var otherWeaponSkill: Skill;
        var var170: Float;
        super.postUpdate();
        this.curSkillArrow.set_visible(this.curSkillSelected != null);
        if (this.curSkillSelected != null) {
            var curSkillArrow2: HSprite = this.curSkillArrow;
            var curSkillSelectedX: Float = this.curSkillSelected.x;
            var curSkillSelected2: Skill = this.curSkillSelected;
            var var7: Int = Skill.ICONBG_SIZE;
            var var9: Int = (curSkillSelected2.mainBg == null ? 0 : 2);
            var var14: Float = curSkillSelectedX + (Std.int(curSkillSelected2.get_pixelScale() * (var7 + var9)) >> 1);
            var var50: Int = Std.int(this.get_pixelScale() * 5.0);
            var var54: Float = Math.cos(this.ftime / 10.0);
            var var59: Int = Std.int(this.get_pixelScale() * 3.0);
            var var60: Float = -var50 + var54 * var59;
            curSkillArrow2.posChanged = true;
            curSkillArrow2.x = var14;
            curSkillArrow2.posChanged = true;
            curSkillArrow2.y = var60;
        }
        var dualSkillArrow3: HSprite = this.dualSkillArrow;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind2 = ii2.kind;
                switch (kind2) {
                    case Weapon(enumParam190):
                        var29 = enumParam190;
                    case Active(enumParam191):
                        var29 = enumParam191;
                    case Talisman(enumParam192):
                        var29 = enumParam192;
                    case BagItem(enumParam193):
                        var29 = enumParam193;
                    case __D_Passive:
                        var29 = null;
                    case Consumable(enumParam194):
                        var29 = enumParam194;
                    case PreciousLoot(enumParam195):
                        var29 = enumParam195;
                    case Meta(enumParam196):
                        var29 = enumParam196;
                    case Perk(enumParam197):
                        var29 = enumParam197;
                    case Skin(enumParam198):
                        var29 = enumParam198;
                    case Head(enumParam199):
                        var29 = enumParam199;
                    case Aspect(enumParam200):
                        var29 = enumParam200;
                    case BossRushStatueUnlock(enumParam201):
                        var29 = enumParam201;
                }
                ii2._itemData = dataItem.byId.get(var29);
            }
            var var81: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii2._itemData);
            var91 = (var81.group == 4 || var81.group == 5 || var81.group == 6) && (ii2.hasTag("DualWeaponBase") || ii2.hasTag("DualWeaponOffhand"));
        } else {
            var91 = false;
        }
        dualSkillArrow3.set_visible(var91);
        if (this.curSkillSelected != null) {
            var ii3: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii3._itemData == null) {
                dataItem2 = Data.item;
                kind3 = ii3.kind;
                switch (kind3) {
                    case Weapon(enumParam202):
                        var29 = enumParam202;
                    case Active(enumParam203):
                        var29 = enumParam203;
                    case Talisman(enumParam204):
                        var29 = enumParam204;
                    case BagItem(enumParam205):
                        var29 = enumParam205;
                    case __D_Passive:
                        var29 = null;
                    case Consumable(enumParam206):
                        var29 = enumParam206;
                    case PreciousLoot(enumParam207):
                        var29 = enumParam207;
                    case Meta(enumParam208):
                        var29 = enumParam208;
                    case Perk(enumParam209):
                        var29 = enumParam209;
                    case Skin(enumParam210):
                        var29 = enumParam210;
                    case Head(enumParam211):
                        var29 = enumParam211;
                    case Aspect(enumParam212):
                        var29 = enumParam212;
                    case BossRushStatueUnlock(enumParam213):
                        var29 = enumParam213;
                }
                ii3._itemData = dataItem2.byId.get(var29);
            }
            var var119: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = (cast ii3._itemData);
            var129 = (var119.group == 4 || var119.group == 5 || var119.group == 6) && (ii3.hasTag("DualWeaponBase") || ii3.hasTag("DualWeaponOffhand"));
        } else {
            var129 = false;
        }
        if (var129) {
            if (this.curSkillSelected == this.rWeapon) {
                otherWeaponSkill = this.lWeapon;
            } else {
                otherWeaponSkill = this.rWeapon;
            }
            var dualSkillArrow2: HSprite = this.dualSkillArrow;
            var var134: Int = Skill.ICONBG_SIZE;
            var var136: Int = (otherWeaponSkill.mainBg == null ? 0 : 2);
            var var146: Float = otherWeaponSkill.x + (Std.int(otherWeaponSkill.get_pixelScale() * (var134 + var136)) >> 1);
            var var151: Int = Std.int(this.get_pixelScale() * 5.0);
            var var156: Float = Math.cos(this.ftime / 10.0);
            var var162: Int = Std.int(this.get_pixelScale() * 3.0);
            var var165: Float = -var151 + var156 * var162;
            dualSkillArrow2.posChanged = true;
            dualSkillArrow2.x = var146;
            dualSkillArrow2.posChanged = true;
            dualSkillArrow2.y = var165;
        }
        if (this.curSkillSelected != null) {
            var170 = 1.0;
        } else {
            var var173: Float = this.ftime * 0.1;
            var v02: Null<Float> = (cast Data.gui.byId.get("co_blinkCursorSpeed") : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + "co_blinkCursorSpeed";
            }
            var170 = 0.8 + 0.2 * Math.cos(var173 * cast(v02, Float));
        }
        this.selectionSG.alpha = var170;
    }

    public static function __anon_36763(arg0: __ClosureCtx_23891): Void {
        var pixelScale: Float = (switch (arg0) { case __ClosureCtx_23891.Ctx(__param, _): __param; }).get_pixelScale();
        (switch (arg0) { case __ClosureCtx_23891.Ctx(_, __param): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_23891.Ctx(_, __param): __param; }).scaleX = pixelScale;
        (switch (arg0) { case __ClosureCtx_23891.Ctx(_, __param): __param; }).posChanged = true;
        (switch (arg0) { case __ClosureCtx_23891.Ctx(_, __param): __param; }).scaleY = pixelScale;
    }
}
