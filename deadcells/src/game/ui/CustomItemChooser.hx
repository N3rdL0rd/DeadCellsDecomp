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

class CustomItemChooser extends Process {
    public var blackBG: HSprite;
    public var controller: tool.Controller.ControllerAccess;
    public var title: Text;
    public var wrapperItem: h2d.Object;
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
    public var selectionSG: h2d.ScaleGrid;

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
        var zzSmooth0: Null<Bool> = null;
        var zzParent: h2d.Object = null;
        var hSprite: HSprite = new HSprite(Assets.ui, "walterWhite", 0);
        if (zzParent != null) {
            zzParent.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = 0.0;
        pivot2.centerFactorY = 0.0;
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (zzSmooth0 != null) {
            hSprite.smooth = zzSmooth0;
        }
        this.blackBG = hSprite;
        var blackBGColor: h3d.Vector = this.blackBG.color;
        var rWeapon: Null<Float> = 1.0;
        if (rWeapon == null) {
            rWeapon = 1.0;
        }
        var n: Int = Std.int(cast(rWeapon, Float) * 255.0) << 24 | 0;
        blackBGColor.x = (n >> 16 & 255) / 255.0;
        blackBGColor.y = (n >> 8 & 255) / 255.0;
        blackBGColor.z = (n & 255) / 255.0;
        blackBGColor.w = (n >>> 24) / 255.0;
        this.root.addChildAt(this.blackBG, 0);
        this.blackBG.alpha = 0.85;
        this.title = new Text(null, false, true);
        this.root.addChildAt(this.title, 1);
        this.fbItems = FlowBox.createBoxValidation(null, cast 5, cast 5);
        this.fbItems.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
        this.fbItems.set_horizontalAlign(h2d.Flow.FlowAlign.Middle);
        this.root.addChildAt(this.fbItems, 1);
        this.selectionSG = new h2d.ScaleGrid(Assets.ui.getTile("boxSelect"), 8, 8, null);
        this.root.addChildAt(this.selectionSG, 2);
        var ii: tool.InventItem;
        this.items = ([] : Array<{ var cx: Int; var cy: Int; var f: h2d.Flow; var ii: tool.InventItem; }>);
        this.mask = new h2d.Mask(0, 0, null);
        this.root.addChildAt(this.mask, 3);
        this.wrapperItem = new h2d.Object(null);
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
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        var zzSmooth1: Null<Bool> = null;     var mask: h2d.Object = this.mask;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite2: HSprite = new HSprite(Assets.ui, "sliderButtonOff", 0);
        if (mask != null) {
            mask.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX, Float);
        pivot3.centerFactorY = cast(centerFactorY, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (zzSmooth1 != null) {
            hSprite2.smooth = zzSmooth1;
        }
        this.sliderScroller = hSprite2;
        this.showGroup();
        this.itemDesc = new NewItemDesc(this, null, (null:h2d.Object));
        this.root.addChildAt(this.itemDesc, 1);
        this.equipmentFlow = new h2d.Flow(null);
        this.root.addChildAt(this.equipmentFlow, 1);
        this.lWeapon = new Skill(2, this.equipmentFlow);
        var i: Int;
        if (cg.cgData.forcedLeftWeapon != null) {
            var ii = tool.InventItem.fromItem(cg.cgData.forcedLeftWeapon.id, null);
            var i = 0;
            var forcedLeftWeaponForgeLevel: Int = cg.cgData.forcedLeftWeapon.forgeLevel;
            while (i < forcedLeftWeaponForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
            this.lWeapon.useItem(ii);
        }
        var lWeapon3: Skill = this.lWeapon;
        var value: Float = Skill.ICONBG_SIZE + (lWeapon3.mainBg == null ? 0 : 2);
        var n2: Int = Std.int(lWeapon3.get_pixelScale() * value);
        var lWeapon2: Skill = this.lWeapon;
        var dim:Float = Skill.ICONBG_SIZE + (lWeapon2.mainBg == null ? 0 : 12);     var value2: Float = lWeapon2.get_pixelScale() * dim;
        var inter: h2d.Interactive = new h2d.Interactive(n2, Std.int(value2), this.lWeapon, null);
        inter.onMove = function(e: hxd.Event) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var enumParam: String;
            var lSkill: Bool;
            if (this.curSkillSelected != null) {
                var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(enumParam39):
                            enumParam = enumParam39;
                        case Active(enumParam40):
                            enumParam = enumParam40;
                        case Talisman(enumParam41):
                            enumParam = enumParam41;
                        case BagItem(enumParam42):
                            enumParam = enumParam42;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam43):
                            enumParam = enumParam43;
                        case PreciousLoot(enumParam44):
                            enumParam = enumParam44;
                        case Meta(enumParam45):
                            enumParam = enumParam45;
                        case Perk(enumParam46):
                            enumParam = enumParam46;
                        case Skin(enumParam47):
                            enumParam = enumParam47;
                        case Head(enumParam48):
                            enumParam = enumParam48;
                        case Aspect(enumParam49):
                            enumParam = enumParam49;
                        case BossRushStatueUnlock(enumParam50):
                            enumParam = enumParam50;
                    }
                    ii2._itemData = dataItem.byId.get(enumParam);
                }
                var itemData: Rows.ItemRow2 = (cast ii2._itemData);
                lSkill = itemData.group == 4 || itemData.group == 5 || itemData.group == 6;
            } else {
                lSkill = false;
            }
            if (lSkill) {
                this.curSkillSelected = this.lWeapon;
            }
        };
        inter.onClick = function(e: hxd.Event) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var lSkill: String;
            var lSkill4: String;
            var flag: Bool;
            var ii3: tool.InventItem;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var itemData2: Rows.ItemRow2;
            var ii4: tool.InventItem;
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind4: tool.InventItemKind;
            var itemData3: Rows.ItemRow2;
            var skill: Skill;
            var rWeapon4: Skill;
            var curSkillSelectedIi: tool.InventItem;
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind5: tool.InventItemKind;
            var itemData4: Rows.ItemRow2;
            var flag2: Bool;
            var arg0CurSkillSelected: Skill;
            var rWeapon: Skill;
            var curSkillSelectedIi2: tool.InventItem;
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind6: tool.InventItemKind;
            var itemData5: Rows.ItemRow2;
            var flag3: Bool;
            var arg0CurSkillSelected2: Skill;
            var rWeapon3: Skill;
            var curSkillSelectedIi3: tool.InventItem;
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind7: tool.InventItemKind;
            var lSkill3: Rows.ItemRow2;
            var flag4: Bool;
            var arg0CurSkillSelected3: Skill;
            var rWeapon5: Skill;
            var value3: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value4: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value5: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value6: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get2: String;
            var fn: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value7: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value8: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get3: String;
            var fn2: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value9: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value10: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value11: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value12: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get4: String;
            var fn3: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var info: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value13: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value14: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get5: String;
            var fn4: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var info2: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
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
            var itemData6: Rows.ItemRow2;
            var lWeapon: Skill;
            var ii6: tool.InventItem;
            var ii7: tool.InventItem;
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind9: tool.InventItemKind;
            var clone: tool.InventItem;
            var kind10: tool.InventItemKind;
            var upgradeLevel5: Int;
            var kind11: tool.InventItemKind;
            var upgradeLevel6: Int;
            var value15: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value16: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value17: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value18: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get6: String;
            var fn5: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value19: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value20: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get7: String;
            var fn6: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            if (this.curSkillSelected != null) {
                var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(var14):
                            lSkill = var14;
                            lSkill4 = var14;
                        case Active(var61):
                            lSkill = var61;
                            lSkill4 = var61;
                        case Talisman(var62):
                            lSkill = var62;
                            lSkill4 = var62;
                        case BagItem(var63):
                            lSkill = var63;
                            lSkill4 = var63;
                        case __D_Passive:
                            lSkill4 = null;
                        case Consumable(var65):
                            lSkill = var65;
                            lSkill4 = var65;
                        case PreciousLoot(var66):
                            lSkill = var66;
                            lSkill4 = var66;
                        case Meta(var67):
                            lSkill = var67;
                            lSkill4 = var67;
                        case Perk(var68):
                            lSkill = var68;
                            lSkill4 = var68;
                        case Skin(var69):
                            lSkill = var69;
                            lSkill4 = var69;
                        case Head(var70):
                            lSkill = var70;
                            lSkill4 = var70;
                        case Aspect(var71):
                            lSkill = var71;
                            lSkill4 = var71;
                        case BossRushStatueUnlock(var72):
                            lSkill = var72;
                            lSkill4 = var72;
                    }
                    ii2._itemData = dataItem.byId.get(lSkill4);
                }
                var itemData7: Rows.ItemRow2 = (cast ii2._itemData);
                flag = itemData7.group == 4 || itemData7.group == 5 || itemData7.group == 6;
            } else {
                flag = false;
            }
            if (flag) {
                var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
                var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                switch (iiKind) {
                    case Weapon(var87):
                        lSkill = var87;
                        lSkill4 = var87;
                    case Active(var88):
                        lSkill = var88;
                        lSkill4 = var88;
                    case Talisman(var89):
                        lSkill = var89;
                        lSkill4 = var89;
                    case BagItem(var90):
                        lSkill = var90;
                        lSkill4 = var90;
                    case __D_Passive:
                        lSkill4 = null;
                    case Consumable(var92):
                        lSkill = var92;
                        lSkill4 = var92;
                    case PreciousLoot(lSkill2):
                        lSkill = lSkill2;
                        lSkill4 = lSkill2;
                    case Meta(var94):
                        lSkill = var94;
                        lSkill4 = var94;
                    case Perk(var95):
                        lSkill = var95;
                        lSkill4 = var95;
                    case Skin(var96):
                        lSkill = var96;
                        lSkill4 = var96;
                    case Head(var97):
                        lSkill = var97;
                        lSkill4 = var97;
                    case Aspect(var98):
                        lSkill = var98;
                        lSkill4 = var98;
                    case BossRushStatueUnlock(var99):
                        lSkill = var99;
                        lSkill4 = var99;
                }
                if (!userItemMeta.hasUnlockedItem(lSkill4)) {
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
                                    lSkill = enumParam1022;
                                case Active(enumParam1023):
                                    lSkill = enumParam1023;
                                case Talisman(enumParam1024):
                                    lSkill = enumParam1024;
                                case BagItem(enumParam1025):
                                    lSkill = enumParam1025;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1026):
                                    lSkill = enumParam1026;
                                case PreciousLoot(enumParam1027):
                                    lSkill = enumParam1027;
                                case Meta(enumParam1028):
                                    lSkill = enumParam1028;
                                case Perk(enumParam1029):
                                    lSkill = enumParam1029;
                                case Skin(enumParam1030):
                                    lSkill = enumParam1030;
                                case Head(enumParam1031):
                                    lSkill = enumParam1031;
                                case Aspect(enumParam1032):
                                    lSkill = enumParam1032;
                                case BossRushStatueUnlock(enumParam1033):
                                    lSkill = enumParam1033;
                            }
                            ii3._itemData = dataItem2.byId.get(lSkill);
                        }
                        itemData2 = (cast ii3._itemData);
                        if (itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) {
                            if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                                rWeapon4 = this.rWeapon;
                            } else {
                                rWeapon4 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon4;
                        } else {
                            ii4 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii4._itemData == null) {
                                dataItem3 = Data.item;
                                kind4 = ii4.kind;
                                switch (kind4) {
                                    case Weapon(enumParam1034):
                                        lSkill = enumParam1034;
                                    case Active(enumParam1035):
                                        lSkill = enumParam1035;
                                    case Talisman(enumParam1036):
                                        lSkill = enumParam1036;
                                    case BagItem(enumParam1037):
                                        lSkill = enumParam1037;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1038):
                                        lSkill = enumParam1038;
                                    case PreciousLoot(enumParam1039):
                                        lSkill = enumParam1039;
                                    case Meta(enumParam1040):
                                        lSkill = enumParam1040;
                                    case Perk(enumParam1041):
                                        lSkill = enumParam1041;
                                    case Skin(enumParam1042):
                                        lSkill = enumParam1042;
                                    case Head(enumParam1043):
                                        lSkill = enumParam1043;
                                    case Aspect(enumParam1044):
                                        lSkill = enumParam1044;
                                    case BossRushStatueUnlock(enumParam1045):
                                        lSkill = enumParam1045;
                                }
                                ii4._itemData = dataItem3.byId.get(lSkill);
                            }
                            itemData3 = (cast ii4._itemData);
                            if (itemData3.group == 0 || itemData3.group == 1 || itemData3.group == 2 || itemData3.group == 3) {
                                if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                    rWeapon4 = this.rSkill;
                                } else {
                                    rWeapon4 = this.lSkill;
                                }
                                this.curSkillSelected = rWeapon4;
                            }
                        }
                    } else {
                        var curSkillSelectedIi = this.curSkillSelected.ii;
                        if (curSkillSelectedIi != null) {
                            if (curSkillSelectedIi._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = curSkillSelectedIi.kind;
                                switch (kind5) {
                                    case Weapon(enumParam1046):
                                        lSkill = enumParam1046;
                                    case Active(enumParam1047):
                                        lSkill = enumParam1047;
                                    case Talisman(enumParam1048):
                                        lSkill = enumParam1048;
                                    case BagItem(enumParam1049):
                                        lSkill = enumParam1049;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1050):
                                        lSkill = enumParam1050;
                                    case PreciousLoot(enumParam1051):
                                        lSkill = enumParam1051;
                                    case Meta(enumParam1052):
                                        lSkill = enumParam1052;
                                    case Perk(enumParam1053):
                                        lSkill = enumParam1053;
                                    case Skin(enumParam1054):
                                        lSkill = enumParam1054;
                                    case Head(enumParam1055):
                                        lSkill = enumParam1055;
                                    case Aspect(enumParam1056):
                                        lSkill = enumParam1056;
                                    case BossRushStatueUnlock(enumParam1057):
                                        lSkill = enumParam1057;
                                }
                                curSkillSelectedIi._itemData = dataItem4.byId.get(lSkill);
                            }
                            itemData4 = (cast curSkillSelectedIi._itemData);
                            flag2 = (itemData4.group == 4 || itemData4.group == 5 || itemData4.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            var arg0CurSkillSelected = this.curSkillSelected;
                            if (arg0CurSkillSelected == this.lWeapon) {
                                rWeapon = this.rWeapon;
                            } else {
                                rWeapon = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon;
                            var curSkillSelectedIi2 = this.curSkillSelected.ii;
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
                                            lSkill = enumParam1058;
                                        case Active(enumParam1059):
                                            lSkill = enumParam1059;
                                        case Talisman(enumParam1060):
                                            lSkill = enumParam1060;
                                        case BagItem(enumParam1061):
                                            lSkill = enumParam1061;
                                        case __D_Passive:
                                            lSkill = null;
                                        case Consumable(enumParam1062):
                                            lSkill = enumParam1062;
                                        case PreciousLoot(enumParam1063):
                                            lSkill = enumParam1063;
                                        case Meta(enumParam1064):
                                            lSkill = enumParam1064;
                                        case Perk(enumParam1065):
                                            lSkill = enumParam1065;
                                        case Skin(enumParam1066):
                                            lSkill = enumParam1066;
                                        case Head(enumParam1067):
                                            lSkill = enumParam1067;
                                        case Aspect(enumParam1068):
                                            lSkill = enumParam1068;
                                        case BossRushStatueUnlock(enumParam1069):
                                            lSkill = enumParam1069;
                                    }
                                    curSkillSelectedIi2._itemData = dataItem5.byId.get(lSkill);
                                }
                                itemData5 = (cast curSkillSelectedIi2._itemData);
                                flag3 = (itemData5.group == 4 || itemData5.group == 5 || itemData5.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var arg0CurSkillSelected2 = this.curSkillSelected;
                                if (arg0CurSkillSelected2 == this.lWeapon) {
                                    rWeapon3 = this.rWeapon;
                                } else {
                                    rWeapon3 = this.lWeapon;
                                }
                                this.curSkillSelected = rWeapon3;
                                var curSkillSelectedIi3 = this.curSkillSelected.ii;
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
                                                lSkill = enumParam1070;
                                            case Active(enumParam1071):
                                                lSkill = enumParam1071;
                                            case Talisman(enumParam1072):
                                                lSkill = enumParam1072;
                                            case BagItem(enumParam1073):
                                                lSkill = enumParam1073;
                                            case __D_Passive:
                                                lSkill = null;
                                            case Consumable(enumParam1074):
                                                lSkill = enumParam1074;
                                            case PreciousLoot(enumParam1075):
                                                lSkill = enumParam1075;
                                            case Meta(enumParam1076):
                                                lSkill = enumParam1076;
                                            case Perk(enumParam1077):
                                                lSkill = enumParam1077;
                                            case Skin(enumParam1078):
                                                lSkill = enumParam1078;
                                            case Head(enumParam1079):
                                                lSkill = enumParam1079;
                                            case Aspect(enumParam1080):
                                                lSkill = enumParam1080;
                                            case BossRushStatueUnlock(enumParam1081):
                                                lSkill = enumParam1081;
                                        }
                                        curSkillSelectedIi3._itemData = dataItem6.byId.get(lSkill);
                                    }
                                    lSkill3 = (cast curSkillSelectedIi3._itemData);
                                    flag4 = (lSkill3.group == 4 || lSkill3.group == 5 || lSkill3.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                                } else {
                                    flag4 = false;
                                }
                                if (flag4) {
                                    var arg0CurSkillSelected3 = this.curSkillSelected;
                                    if (arg0CurSkillSelected3 == this.lWeapon) {
                                        rWeapon5 = this.rWeapon;
                                    } else {
                                        rWeapon5 = this.lWeapon;
                                    }
                                    this.curSkillSelected = rWeapon5;
                                    this.onReset();
                                    this.curSkillSelected = arg0CurSkillSelected3;
                                }
                                if (this.curSkillSelected == null) {
                                    var value3 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                    var value4 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                    var value5 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                    var value6 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                    get2 = Lang.t.get("Retour", null);
                                    this.createControlLabel([cast value3, cast value4, cast value5, cast value6, cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) }]);
                                } else {
                                    var value7 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                    var value8 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                    get3 = Lang.t.get("Retour", null);
                                    this.createControlLabel([cast value7, cast value8, cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) }]);
                                }
                                this.curSkillSelected = arg0CurSkillSelected2;
                            }
                            if (this.curSkillSelected == null) {
                                var value9 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                var value10 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                var value11 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                var value12 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                get4 = Lang.t.get("Retour", null);
                                this.createControlLabel([cast value9, cast value10, cast value11, cast value12, cast { acts: [16], label: (lSkill = get4), cond: (null : (Void -> Bool)) }]);
                            } else {
                                var value13 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                var value14 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                get5 = Lang.t.get("Retour", null);
                                this.createControlLabel([cast value13, cast value14, cast { acts: [16], label: (lSkill = get5), cond: (null : (Void -> Bool)) }]);
                            }
                            this.curSkillSelected = arg0CurSkillSelected;
                        }
                        this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                        if (this.curSkillSelected == this.lWeapon) {
                            iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind2) {
                                case Weapon(enumParam1082):
                                    lSkill = enumParam1082;
                                case Active(enumParam1083):
                                    lSkill = enumParam1083;
                                case Talisman(enumParam1084):
                                    lSkill = enumParam1084;
                                case BagItem(enumParam1085):
                                    lSkill = enumParam1085;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1086):
                                    lSkill = enumParam1086;
                                case PreciousLoot(enumParam1087):
                                    lSkill = enumParam1087;
                                case Meta(enumParam1088):
                                    lSkill = enumParam1088;
                                case Perk(enumParam1089):
                                    lSkill = enumParam1089;
                                case Skin(enumParam1090):
                                    lSkill = enumParam1090;
                                case Head(enumParam1091):
                                    lSkill = enumParam1091;
                                case Aspect(enumParam1092):
                                    lSkill = enumParam1092;
                                case BossRushStatueUnlock(enumParam1093):
                                    lSkill = enumParam1093;
                            }
                            upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: lSkill, forgeLevel: upgradeLevel };
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind3) {
                                case Weapon(enumParam1094):
                                    lSkill = enumParam1094;
                                case Active(enumParam1095):
                                    lSkill = enumParam1095;
                                case Talisman(enumParam1096):
                                    lSkill = enumParam1096;
                                case BagItem(enumParam1097):
                                    lSkill = enumParam1097;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1098):
                                    lSkill = enumParam1098;
                                case PreciousLoot(enumParam1099):
                                    lSkill = enumParam1099;
                                case Meta(enumParam1100):
                                    lSkill = enumParam1100;
                                case Perk(enumParam1101):
                                    lSkill = enumParam1101;
                                case Skin(enumParam1102):
                                    lSkill = enumParam1102;
                                case Head(enumParam1103):
                                    lSkill = enumParam1103;
                                case Aspect(enumParam1104):
                                    lSkill = enumParam1104;
                                case BossRushStatueUnlock(enumParam1105):
                                    lSkill = enumParam1105;
                            }
                            upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: lSkill, forgeLevel: upgradeLevel2 };
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind4) {
                                case Weapon(enumParam1106):
                                    lSkill = enumParam1106;
                                case Active(enumParam1107):
                                    lSkill = enumParam1107;
                                case Talisman(enumParam1108):
                                    lSkill = enumParam1108;
                                case BagItem(enumParam1109):
                                    lSkill = enumParam1109;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1110):
                                    lSkill = enumParam1110;
                                case PreciousLoot(enumParam1111):
                                    lSkill = enumParam1111;
                                case Meta(enumParam1112):
                                    lSkill = enumParam1112;
                                case Perk(enumParam1113):
                                    lSkill = enumParam1113;
                                case Skin(enumParam1114):
                                    lSkill = enumParam1114;
                                case Head(enumParam1115):
                                    lSkill = enumParam1115;
                                case Aspect(enumParam1116):
                                    lSkill = enumParam1116;
                                case BossRushStatueUnlock(enumParam1117):
                                    lSkill = enumParam1117;
                            }
                            upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftSkill = { id: lSkill, forgeLevel: upgradeLevel3 };
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind5) {
                                case Weapon(enumParam1118):
                                    lSkill = enumParam1118;
                                case Active(enumParam1119):
                                    lSkill = enumParam1119;
                                case Talisman(enumParam1120):
                                    lSkill = enumParam1120;
                                case BagItem(enumParam1121):
                                    lSkill = enumParam1121;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1122):
                                    lSkill = enumParam1122;
                                case PreciousLoot(enumParam1123):
                                    lSkill = enumParam1123;
                                case Meta(enumParam1124):
                                    lSkill = enumParam1124;
                                case Perk(enumParam1125):
                                    lSkill = enumParam1125;
                                case Skin(enumParam1126):
                                    lSkill = enumParam1126;
                                case Head(enumParam1127):
                                    lSkill = enumParam1127;
                                case Aspect(enumParam1128):
                                    lSkill = enumParam1128;
                                case BossRushStatueUnlock(enumParam1129):
                                    lSkill = enumParam1129;
                            }
                            upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightSkill = { id: lSkill, forgeLevel: upgradeLevel4 };
                        }
                        ii5 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii5._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = ii5.kind;
                            switch (kind8) {
                                case Weapon(enumParam1130):
                                    lSkill = enumParam1130;
                                case Active(enumParam1131):
                                    lSkill = enumParam1131;
                                case Talisman(enumParam1132):
                                    lSkill = enumParam1132;
                                case BagItem(enumParam1133):
                                    lSkill = enumParam1133;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1134):
                                    lSkill = enumParam1134;
                                case PreciousLoot(enumParam1135):
                                    lSkill = enumParam1135;
                                case Meta(enumParam1136):
                                    lSkill = enumParam1136;
                                case Perk(enumParam1137):
                                    lSkill = enumParam1137;
                                case Skin(enumParam1138):
                                    lSkill = enumParam1138;
                                case Head(enumParam1139):
                                    lSkill = enumParam1139;
                                case Aspect(enumParam1140):
                                    lSkill = enumParam1140;
                                case BossRushStatueUnlock(enumParam1141):
                                    lSkill = enumParam1141;
                            }
                            ii5._itemData = dataItem7.byId.get(lSkill);
                        }
                        itemData6 = (cast ii5._itemData);
                        if ((itemData6.group == 4 || itemData6.group == 5 || itemData6.group == 6) && (ii5.hasTag("DualWeaponBase") || ii5.hasTag("DualWeaponOffhand"))) {
                            if (this.curSkillSelected == this.rWeapon) {
                                lWeapon = this.lWeapon;
                            } else {
                                lWeapon = this.rWeapon;
                            }
                            var ii6 = this.getItemAt(this.curX, this.curY).ii;
                            ii7 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii7._itemData == null) {
                                dataItem8 = Data.item;
                                kind9 = ii7.kind;
                                switch (kind9) {
                                    case Weapon(enumParam1142):
                                        lSkill = enumParam1142;
                                    case Active(enumParam1143):
                                        lSkill = enumParam1143;
                                    case Talisman(enumParam1144):
                                        lSkill = enumParam1144;
                                    case BagItem(enumParam1145):
                                        lSkill = enumParam1145;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1146):
                                        lSkill = enumParam1146;
                                    case PreciousLoot(enumParam1147):
                                        lSkill = enumParam1147;
                                    case Meta(enumParam1148):
                                        lSkill = enumParam1148;
                                    case Perk(enumParam1149):
                                        lSkill = enumParam1149;
                                    case Skin(enumParam1150):
                                        lSkill = enumParam1150;
                                    case Head(enumParam1151):
                                        lSkill = enumParam1151;
                                    case Aspect(enumParam1152):
                                        lSkill = enumParam1152;
                                    case BossRushStatueUnlock(enumParam1153):
                                        lSkill = enumParam1153;
                                }
                                ii7._itemData = dataItem8.byId.get(lSkill);
                            }
                            clone = ii6.clone(false, ii7._itemData.commonProps.item);
                            lWeapon.useItem(clone);
                            if (lWeapon == this.lWeapon) {
                                kind10 = clone.kind;
                                switch (kind10) {
                                    case Weapon(enumParam1154):
                                        lSkill = enumParam1154;
                                    case Active(enumParam1155):
                                        lSkill = enumParam1155;
                                    case Talisman(enumParam1156):
                                        lSkill = enumParam1156;
                                    case BagItem(enumParam1157):
                                        lSkill = enumParam1157;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1158):
                                        lSkill = enumParam1158;
                                    case PreciousLoot(enumParam1159):
                                        lSkill = enumParam1159;
                                    case Meta(enumParam1160):
                                        lSkill = enumParam1160;
                                    case Perk(enumParam1161):
                                        lSkill = enumParam1161;
                                    case Skin(enumParam1162):
                                        lSkill = enumParam1162;
                                    case Head(enumParam1163):
                                        lSkill = enumParam1163;
                                    case Aspect(enumParam1164):
                                        lSkill = enumParam1164;
                                    case BossRushStatueUnlock(enumParam1165):
                                        lSkill = enumParam1165;
                                }
                                upgradeLevel5 = clone.getUpgradeLevel();
                                this.cg.cgData.forcedLeftWeapon = { id: lSkill, forgeLevel: upgradeLevel5 };
                            }
                            if (lWeapon == this.rWeapon) {
                                kind11 = clone.kind;
                                switch (kind11) {
                                    case Weapon(enumParam1166):
                                        lSkill = enumParam1166;
                                    case Active(enumParam1167):
                                        lSkill = enumParam1167;
                                    case Talisman(enumParam1168):
                                        lSkill = enumParam1168;
                                    case BagItem(enumParam1169):
                                        lSkill = enumParam1169;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1170):
                                        lSkill = enumParam1170;
                                    case PreciousLoot(enumParam1171):
                                        lSkill = enumParam1171;
                                    case Meta(enumParam1172):
                                        lSkill = enumParam1172;
                                    case Perk(enumParam1173):
                                        lSkill = enumParam1173;
                                    case Skin(enumParam1174):
                                        lSkill = enumParam1174;
                                    case Head(enumParam1175):
                                        lSkill = enumParam1175;
                                    case Aspect(enumParam1176):
                                        lSkill = enumParam1176;
                                    case BossRushStatueUnlock(enumParam1177):
                                        lSkill = enumParam1177;
                                }
                                upgradeLevel6 = clone.getUpgradeLevel();
                                this.cg.cgData.forcedRightWeapon = { id: lSkill, forgeLevel: upgradeLevel6 };
                            }
                        }
                        this.curSkillSelected = null;
                    }
                    if (this.curSkillSelected == null) {
                        var value15 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        var value16 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        var value17 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        var value18 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        get6 = Lang.t.get("Retour", null);
                        this.createControlLabel([cast value15, cast value16, cast value17, cast value18, cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) }]);
                    } else {
                        var value19 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        var value20 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        get7 = Lang.t.get("Retour", null);
                        this.createControlLabel([cast value19, cast value20, cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) }]);
                    }
                }
            }
        };
        this.rWeapon = new Skill(3, this.equipmentFlow);
        if (cg.cgData.forcedRightWeapon != null) {
            var ii = tool.InventItem.fromItem(cg.cgData.forcedRightWeapon.id, null);
            var i = 0;
            var forcedRightWeaponForgeLevel: Int = cg.cgData.forcedRightWeapon.forgeLevel;
            while (i < forcedRightWeaponForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
            this.rWeapon.useItem(ii);
        }
        var rWeapon3: Skill = this.rWeapon;
        var value21: Float = Skill.ICONBG_SIZE + (rWeapon3.mainBg == null ? 0 : 2);
        var n3: Int = Std.int(rWeapon3.get_pixelScale() * value21);
        var rWeapon2: Skill = this.rWeapon;
        var dim:Float = Skill.ICONBG_SIZE + (rWeapon2.mainBg == null ? 0 : 12);     var value22: Float = rWeapon2.get_pixelScale() * dim;
        inter = new h2d.Interactive(n3, Std.int(value22), this.rWeapon, null);
        inter.onMove = function(e: hxd.Event) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var enumParam: String;
            var lSkill: Bool;
            if (this.curSkillSelected != null) {
                var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(enumParam39):
                            enumParam = enumParam39;
                        case Active(enumParam40):
                            enumParam = enumParam40;
                        case Talisman(enumParam41):
                            enumParam = enumParam41;
                        case BagItem(enumParam42):
                            enumParam = enumParam42;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam43):
                            enumParam = enumParam43;
                        case PreciousLoot(enumParam44):
                            enumParam = enumParam44;
                        case Meta(enumParam45):
                            enumParam = enumParam45;
                        case Perk(enumParam46):
                            enumParam = enumParam46;
                        case Skin(enumParam47):
                            enumParam = enumParam47;
                        case Head(enumParam48):
                            enumParam = enumParam48;
                        case Aspect(enumParam49):
                            enumParam = enumParam49;
                        case BossRushStatueUnlock(enumParam50):
                            enumParam = enumParam50;
                    }
                    ii2._itemData = dataItem.byId.get(enumParam);
                }
                var itemData: Rows.ItemRow2 = (cast ii2._itemData);
                lSkill = itemData.group == 4 || itemData.group == 5 || itemData.group == 6;
            } else {
                lSkill = false;
            }
            if (lSkill) {
                this.curSkillSelected = this.rWeapon;
            }
        };
        inter.onClick = function(e: hxd.Event) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var lSkill: String;
            var lSkill4: String;
            var flag: Bool;
            var ii3: tool.InventItem;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var itemData2: Rows.ItemRow2;
            var ii4: tool.InventItem;
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind4: tool.InventItemKind;
            var itemData3: Rows.ItemRow2;
            var skill: Skill;
            var rWeapon4: Skill;
            var curSkillSelectedIi: tool.InventItem;
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind5: tool.InventItemKind;
            var itemData4: Rows.ItemRow2;
            var flag2: Bool;
            var arg0CurSkillSelected: Skill;
            var rWeapon: Skill;
            var curSkillSelectedIi2: tool.InventItem;
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind6: tool.InventItemKind;
            var itemData5: Rows.ItemRow2;
            var flag3: Bool;
            var arg0CurSkillSelected2: Skill;
            var rWeapon3: Skill;
            var curSkillSelectedIi3: tool.InventItem;
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind7: tool.InventItemKind;
            var lSkill3: Rows.ItemRow2;
            var flag4: Bool;
            var arg0CurSkillSelected3: Skill;
            var rWeapon5: Skill;
            var value3: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value4: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value5: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value6: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get2: String;
            var fn: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value7: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value8: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get3: String;
            var fn2: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value9: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value10: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value11: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value12: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get4: String;
            var fn3: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var info: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value13: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value14: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get5: String;
            var fn4: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var info2: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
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
            var itemData6: Rows.ItemRow2;
            var lWeapon: Skill;
            var ii6: tool.InventItem;
            var ii7: tool.InventItem;
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind9: tool.InventItemKind;
            var clone: tool.InventItem;
            var kind10: tool.InventItemKind;
            var upgradeLevel5: Int;
            var kind11: tool.InventItemKind;
            var upgradeLevel6: Int;
            var value15: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value16: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value17: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value18: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get6: String;
            var fn5: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value19: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value20: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get7: String;
            var fn6: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            if (this.curSkillSelected != null) {
                var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(var14):
                            lSkill = var14;
                            lSkill4 = var14;
                        case Active(var61):
                            lSkill = var61;
                            lSkill4 = var61;
                        case Talisman(var62):
                            lSkill = var62;
                            lSkill4 = var62;
                        case BagItem(var63):
                            lSkill = var63;
                            lSkill4 = var63;
                        case __D_Passive:
                            lSkill4 = null;
                        case Consumable(var65):
                            lSkill = var65;
                            lSkill4 = var65;
                        case PreciousLoot(var66):
                            lSkill = var66;
                            lSkill4 = var66;
                        case Meta(var67):
                            lSkill = var67;
                            lSkill4 = var67;
                        case Perk(var68):
                            lSkill = var68;
                            lSkill4 = var68;
                        case Skin(var69):
                            lSkill = var69;
                            lSkill4 = var69;
                        case Head(var70):
                            lSkill = var70;
                            lSkill4 = var70;
                        case Aspect(var71):
                            lSkill = var71;
                            lSkill4 = var71;
                        case BossRushStatueUnlock(var72):
                            lSkill = var72;
                            lSkill4 = var72;
                    }
                    ii2._itemData = dataItem.byId.get(lSkill4);
                }
                var itemData7: Rows.ItemRow2 = (cast ii2._itemData);
                flag = itemData7.group == 4 || itemData7.group == 5 || itemData7.group == 6;
            } else {
                flag = false;
            }
            if (flag) {
                var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
                var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                switch (iiKind) {
                    case Weapon(var87):
                        lSkill = var87;
                        lSkill4 = var87;
                    case Active(var88):
                        lSkill = var88;
                        lSkill4 = var88;
                    case Talisman(var89):
                        lSkill = var89;
                        lSkill4 = var89;
                    case BagItem(var90):
                        lSkill = var90;
                        lSkill4 = var90;
                    case __D_Passive:
                        lSkill4 = null;
                    case Consumable(var92):
                        lSkill = var92;
                        lSkill4 = var92;
                    case PreciousLoot(lSkill2):
                        lSkill = lSkill2;
                        lSkill4 = lSkill2;
                    case Meta(var94):
                        lSkill = var94;
                        lSkill4 = var94;
                    case Perk(var95):
                        lSkill = var95;
                        lSkill4 = var95;
                    case Skin(var96):
                        lSkill = var96;
                        lSkill4 = var96;
                    case Head(var97):
                        lSkill = var97;
                        lSkill4 = var97;
                    case Aspect(var98):
                        lSkill = var98;
                        lSkill4 = var98;
                    case BossRushStatueUnlock(var99):
                        lSkill = var99;
                        lSkill4 = var99;
                }
                if (!userItemMeta.hasUnlockedItem(lSkill4)) {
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
                                    lSkill = enumParam1022;
                                case Active(enumParam1023):
                                    lSkill = enumParam1023;
                                case Talisman(enumParam1024):
                                    lSkill = enumParam1024;
                                case BagItem(enumParam1025):
                                    lSkill = enumParam1025;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1026):
                                    lSkill = enumParam1026;
                                case PreciousLoot(enumParam1027):
                                    lSkill = enumParam1027;
                                case Meta(enumParam1028):
                                    lSkill = enumParam1028;
                                case Perk(enumParam1029):
                                    lSkill = enumParam1029;
                                case Skin(enumParam1030):
                                    lSkill = enumParam1030;
                                case Head(enumParam1031):
                                    lSkill = enumParam1031;
                                case Aspect(enumParam1032):
                                    lSkill = enumParam1032;
                                case BossRushStatueUnlock(enumParam1033):
                                    lSkill = enumParam1033;
                            }
                            ii3._itemData = dataItem2.byId.get(lSkill);
                        }
                        itemData2 = (cast ii3._itemData);
                        if (itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) {
                            if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                                rWeapon4 = this.rWeapon;
                            } else {
                                rWeapon4 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon4;
                        } else {
                            ii4 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii4._itemData == null) {
                                dataItem3 = Data.item;
                                kind4 = ii4.kind;
                                switch (kind4) {
                                    case Weapon(enumParam1034):
                                        lSkill = enumParam1034;
                                    case Active(enumParam1035):
                                        lSkill = enumParam1035;
                                    case Talisman(enumParam1036):
                                        lSkill = enumParam1036;
                                    case BagItem(enumParam1037):
                                        lSkill = enumParam1037;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1038):
                                        lSkill = enumParam1038;
                                    case PreciousLoot(enumParam1039):
                                        lSkill = enumParam1039;
                                    case Meta(enumParam1040):
                                        lSkill = enumParam1040;
                                    case Perk(enumParam1041):
                                        lSkill = enumParam1041;
                                    case Skin(enumParam1042):
                                        lSkill = enumParam1042;
                                    case Head(enumParam1043):
                                        lSkill = enumParam1043;
                                    case Aspect(enumParam1044):
                                        lSkill = enumParam1044;
                                    case BossRushStatueUnlock(enumParam1045):
                                        lSkill = enumParam1045;
                                }
                                ii4._itemData = dataItem3.byId.get(lSkill);
                            }
                            itemData3 = (cast ii4._itemData);
                            if (itemData3.group == 0 || itemData3.group == 1 || itemData3.group == 2 || itemData3.group == 3) {
                                if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                    rWeapon4 = this.rSkill;
                                } else {
                                    rWeapon4 = this.lSkill;
                                }
                                this.curSkillSelected = rWeapon4;
                            }
                        }
                    } else {
                        var curSkillSelectedIi = this.curSkillSelected.ii;
                        if (curSkillSelectedIi != null) {
                            if (curSkillSelectedIi._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = curSkillSelectedIi.kind;
                                switch (kind5) {
                                    case Weapon(enumParam1046):
                                        lSkill = enumParam1046;
                                    case Active(enumParam1047):
                                        lSkill = enumParam1047;
                                    case Talisman(enumParam1048):
                                        lSkill = enumParam1048;
                                    case BagItem(enumParam1049):
                                        lSkill = enumParam1049;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1050):
                                        lSkill = enumParam1050;
                                    case PreciousLoot(enumParam1051):
                                        lSkill = enumParam1051;
                                    case Meta(enumParam1052):
                                        lSkill = enumParam1052;
                                    case Perk(enumParam1053):
                                        lSkill = enumParam1053;
                                    case Skin(enumParam1054):
                                        lSkill = enumParam1054;
                                    case Head(enumParam1055):
                                        lSkill = enumParam1055;
                                    case Aspect(enumParam1056):
                                        lSkill = enumParam1056;
                                    case BossRushStatueUnlock(enumParam1057):
                                        lSkill = enumParam1057;
                                }
                                curSkillSelectedIi._itemData = dataItem4.byId.get(lSkill);
                            }
                            itemData4 = (cast curSkillSelectedIi._itemData);
                            flag2 = (itemData4.group == 4 || itemData4.group == 5 || itemData4.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            var arg0CurSkillSelected = this.curSkillSelected;
                            if (arg0CurSkillSelected == this.lWeapon) {
                                rWeapon = this.rWeapon;
                            } else {
                                rWeapon = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon;
                            var curSkillSelectedIi2 = this.curSkillSelected.ii;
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
                                            lSkill = enumParam1058;
                                        case Active(enumParam1059):
                                            lSkill = enumParam1059;
                                        case Talisman(enumParam1060):
                                            lSkill = enumParam1060;
                                        case BagItem(enumParam1061):
                                            lSkill = enumParam1061;
                                        case __D_Passive:
                                            lSkill = null;
                                        case Consumable(enumParam1062):
                                            lSkill = enumParam1062;
                                        case PreciousLoot(enumParam1063):
                                            lSkill = enumParam1063;
                                        case Meta(enumParam1064):
                                            lSkill = enumParam1064;
                                        case Perk(enumParam1065):
                                            lSkill = enumParam1065;
                                        case Skin(enumParam1066):
                                            lSkill = enumParam1066;
                                        case Head(enumParam1067):
                                            lSkill = enumParam1067;
                                        case Aspect(enumParam1068):
                                            lSkill = enumParam1068;
                                        case BossRushStatueUnlock(enumParam1069):
                                            lSkill = enumParam1069;
                                    }
                                    curSkillSelectedIi2._itemData = dataItem5.byId.get(lSkill);
                                }
                                itemData5 = (cast curSkillSelectedIi2._itemData);
                                flag3 = (itemData5.group == 4 || itemData5.group == 5 || itemData5.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var arg0CurSkillSelected2 = this.curSkillSelected;
                                if (arg0CurSkillSelected2 == this.lWeapon) {
                                    rWeapon3 = this.rWeapon;
                                } else {
                                    rWeapon3 = this.lWeapon;
                                }
                                this.curSkillSelected = rWeapon3;
                                var curSkillSelectedIi3 = this.curSkillSelected.ii;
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
                                                lSkill = enumParam1070;
                                            case Active(enumParam1071):
                                                lSkill = enumParam1071;
                                            case Talisman(enumParam1072):
                                                lSkill = enumParam1072;
                                            case BagItem(enumParam1073):
                                                lSkill = enumParam1073;
                                            case __D_Passive:
                                                lSkill = null;
                                            case Consumable(enumParam1074):
                                                lSkill = enumParam1074;
                                            case PreciousLoot(enumParam1075):
                                                lSkill = enumParam1075;
                                            case Meta(enumParam1076):
                                                lSkill = enumParam1076;
                                            case Perk(enumParam1077):
                                                lSkill = enumParam1077;
                                            case Skin(enumParam1078):
                                                lSkill = enumParam1078;
                                            case Head(enumParam1079):
                                                lSkill = enumParam1079;
                                            case Aspect(enumParam1080):
                                                lSkill = enumParam1080;
                                            case BossRushStatueUnlock(enumParam1081):
                                                lSkill = enumParam1081;
                                        }
                                        curSkillSelectedIi3._itemData = dataItem6.byId.get(lSkill);
                                    }
                                    lSkill3 = (cast curSkillSelectedIi3._itemData);
                                    flag4 = (lSkill3.group == 4 || lSkill3.group == 5 || lSkill3.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                                } else {
                                    flag4 = false;
                                }
                                if (flag4) {
                                    var arg0CurSkillSelected3 = this.curSkillSelected;
                                    if (arg0CurSkillSelected3 == this.lWeapon) {
                                        rWeapon5 = this.rWeapon;
                                    } else {
                                        rWeapon5 = this.lWeapon;
                                    }
                                    this.curSkillSelected = rWeapon5;
                                    this.onReset();
                                    this.curSkillSelected = arg0CurSkillSelected3;
                                }
                                if (this.curSkillSelected == null) {
                                    var value3 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                    var value4 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                    var value5 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                    var value6 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                    get2 = Lang.t.get("Retour", null);
                                    this.createControlLabel([cast value3, cast value4, cast value5, cast value6, cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) }]);
                                } else {
                                    var value7 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                    var value8 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                    get3 = Lang.t.get("Retour", null);
                                    this.createControlLabel([cast value7, cast value8, cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) }]);
                                }
                                this.curSkillSelected = arg0CurSkillSelected2;
                            }
                            if (this.curSkillSelected == null) {
                                var value9 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                var value10 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                var value11 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                var value12 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                get4 = Lang.t.get("Retour", null);
                                this.createControlLabel([cast value9, cast value10, cast value11, cast value12, cast { acts: [16], label: (lSkill = get4), cond: (null : (Void -> Bool)) }]);
                            } else {
                                var value13 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                var value14 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                get5 = Lang.t.get("Retour", null);
                                this.createControlLabel([cast value13, cast value14, cast { acts: [16], label: (lSkill = get5), cond: (null : (Void -> Bool)) }]);
                            }
                            this.curSkillSelected = arg0CurSkillSelected;
                        }
                        this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                        if (this.curSkillSelected == this.lWeapon) {
                            iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind2) {
                                case Weapon(enumParam1082):
                                    lSkill = enumParam1082;
                                case Active(enumParam1083):
                                    lSkill = enumParam1083;
                                case Talisman(enumParam1084):
                                    lSkill = enumParam1084;
                                case BagItem(enumParam1085):
                                    lSkill = enumParam1085;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1086):
                                    lSkill = enumParam1086;
                                case PreciousLoot(enumParam1087):
                                    lSkill = enumParam1087;
                                case Meta(enumParam1088):
                                    lSkill = enumParam1088;
                                case Perk(enumParam1089):
                                    lSkill = enumParam1089;
                                case Skin(enumParam1090):
                                    lSkill = enumParam1090;
                                case Head(enumParam1091):
                                    lSkill = enumParam1091;
                                case Aspect(enumParam1092):
                                    lSkill = enumParam1092;
                                case BossRushStatueUnlock(enumParam1093):
                                    lSkill = enumParam1093;
                            }
                            upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: lSkill, forgeLevel: upgradeLevel };
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind3) {
                                case Weapon(enumParam1094):
                                    lSkill = enumParam1094;
                                case Active(enumParam1095):
                                    lSkill = enumParam1095;
                                case Talisman(enumParam1096):
                                    lSkill = enumParam1096;
                                case BagItem(enumParam1097):
                                    lSkill = enumParam1097;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1098):
                                    lSkill = enumParam1098;
                                case PreciousLoot(enumParam1099):
                                    lSkill = enumParam1099;
                                case Meta(enumParam1100):
                                    lSkill = enumParam1100;
                                case Perk(enumParam1101):
                                    lSkill = enumParam1101;
                                case Skin(enumParam1102):
                                    lSkill = enumParam1102;
                                case Head(enumParam1103):
                                    lSkill = enumParam1103;
                                case Aspect(enumParam1104):
                                    lSkill = enumParam1104;
                                case BossRushStatueUnlock(enumParam1105):
                                    lSkill = enumParam1105;
                            }
                            upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: lSkill, forgeLevel: upgradeLevel2 };
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind4) {
                                case Weapon(enumParam1106):
                                    lSkill = enumParam1106;
                                case Active(enumParam1107):
                                    lSkill = enumParam1107;
                                case Talisman(enumParam1108):
                                    lSkill = enumParam1108;
                                case BagItem(enumParam1109):
                                    lSkill = enumParam1109;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1110):
                                    lSkill = enumParam1110;
                                case PreciousLoot(enumParam1111):
                                    lSkill = enumParam1111;
                                case Meta(enumParam1112):
                                    lSkill = enumParam1112;
                                case Perk(enumParam1113):
                                    lSkill = enumParam1113;
                                case Skin(enumParam1114):
                                    lSkill = enumParam1114;
                                case Head(enumParam1115):
                                    lSkill = enumParam1115;
                                case Aspect(enumParam1116):
                                    lSkill = enumParam1116;
                                case BossRushStatueUnlock(enumParam1117):
                                    lSkill = enumParam1117;
                            }
                            upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftSkill = { id: lSkill, forgeLevel: upgradeLevel3 };
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind5) {
                                case Weapon(enumParam1118):
                                    lSkill = enumParam1118;
                                case Active(enumParam1119):
                                    lSkill = enumParam1119;
                                case Talisman(enumParam1120):
                                    lSkill = enumParam1120;
                                case BagItem(enumParam1121):
                                    lSkill = enumParam1121;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1122):
                                    lSkill = enumParam1122;
                                case PreciousLoot(enumParam1123):
                                    lSkill = enumParam1123;
                                case Meta(enumParam1124):
                                    lSkill = enumParam1124;
                                case Perk(enumParam1125):
                                    lSkill = enumParam1125;
                                case Skin(enumParam1126):
                                    lSkill = enumParam1126;
                                case Head(enumParam1127):
                                    lSkill = enumParam1127;
                                case Aspect(enumParam1128):
                                    lSkill = enumParam1128;
                                case BossRushStatueUnlock(enumParam1129):
                                    lSkill = enumParam1129;
                            }
                            upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightSkill = { id: lSkill, forgeLevel: upgradeLevel4 };
                        }
                        ii5 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii5._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = ii5.kind;
                            switch (kind8) {
                                case Weapon(enumParam1130):
                                    lSkill = enumParam1130;
                                case Active(enumParam1131):
                                    lSkill = enumParam1131;
                                case Talisman(enumParam1132):
                                    lSkill = enumParam1132;
                                case BagItem(enumParam1133):
                                    lSkill = enumParam1133;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1134):
                                    lSkill = enumParam1134;
                                case PreciousLoot(enumParam1135):
                                    lSkill = enumParam1135;
                                case Meta(enumParam1136):
                                    lSkill = enumParam1136;
                                case Perk(enumParam1137):
                                    lSkill = enumParam1137;
                                case Skin(enumParam1138):
                                    lSkill = enumParam1138;
                                case Head(enumParam1139):
                                    lSkill = enumParam1139;
                                case Aspect(enumParam1140):
                                    lSkill = enumParam1140;
                                case BossRushStatueUnlock(enumParam1141):
                                    lSkill = enumParam1141;
                            }
                            ii5._itemData = dataItem7.byId.get(lSkill);
                        }
                        itemData6 = (cast ii5._itemData);
                        if ((itemData6.group == 4 || itemData6.group == 5 || itemData6.group == 6) && (ii5.hasTag("DualWeaponBase") || ii5.hasTag("DualWeaponOffhand"))) {
                            if (this.curSkillSelected == this.rWeapon) {
                                lWeapon = this.lWeapon;
                            } else {
                                lWeapon = this.rWeapon;
                            }
                            var ii6 = this.getItemAt(this.curX, this.curY).ii;
                            ii7 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii7._itemData == null) {
                                dataItem8 = Data.item;
                                kind9 = ii7.kind;
                                switch (kind9) {
                                    case Weapon(enumParam1142):
                                        lSkill = enumParam1142;
                                    case Active(enumParam1143):
                                        lSkill = enumParam1143;
                                    case Talisman(enumParam1144):
                                        lSkill = enumParam1144;
                                    case BagItem(enumParam1145):
                                        lSkill = enumParam1145;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1146):
                                        lSkill = enumParam1146;
                                    case PreciousLoot(enumParam1147):
                                        lSkill = enumParam1147;
                                    case Meta(enumParam1148):
                                        lSkill = enumParam1148;
                                    case Perk(enumParam1149):
                                        lSkill = enumParam1149;
                                    case Skin(enumParam1150):
                                        lSkill = enumParam1150;
                                    case Head(enumParam1151):
                                        lSkill = enumParam1151;
                                    case Aspect(enumParam1152):
                                        lSkill = enumParam1152;
                                    case BossRushStatueUnlock(enumParam1153):
                                        lSkill = enumParam1153;
                                }
                                ii7._itemData = dataItem8.byId.get(lSkill);
                            }
                            clone = ii6.clone(false, ii7._itemData.commonProps.item);
                            lWeapon.useItem(clone);
                            if (lWeapon == this.lWeapon) {
                                kind10 = clone.kind;
                                switch (kind10) {
                                    case Weapon(enumParam1154):
                                        lSkill = enumParam1154;
                                    case Active(enumParam1155):
                                        lSkill = enumParam1155;
                                    case Talisman(enumParam1156):
                                        lSkill = enumParam1156;
                                    case BagItem(enumParam1157):
                                        lSkill = enumParam1157;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1158):
                                        lSkill = enumParam1158;
                                    case PreciousLoot(enumParam1159):
                                        lSkill = enumParam1159;
                                    case Meta(enumParam1160):
                                        lSkill = enumParam1160;
                                    case Perk(enumParam1161):
                                        lSkill = enumParam1161;
                                    case Skin(enumParam1162):
                                        lSkill = enumParam1162;
                                    case Head(enumParam1163):
                                        lSkill = enumParam1163;
                                    case Aspect(enumParam1164):
                                        lSkill = enumParam1164;
                                    case BossRushStatueUnlock(enumParam1165):
                                        lSkill = enumParam1165;
                                }
                                upgradeLevel5 = clone.getUpgradeLevel();
                                this.cg.cgData.forcedLeftWeapon = { id: lSkill, forgeLevel: upgradeLevel5 };
                            }
                            if (lWeapon == this.rWeapon) {
                                kind11 = clone.kind;
                                switch (kind11) {
                                    case Weapon(enumParam1166):
                                        lSkill = enumParam1166;
                                    case Active(enumParam1167):
                                        lSkill = enumParam1167;
                                    case Talisman(enumParam1168):
                                        lSkill = enumParam1168;
                                    case BagItem(enumParam1169):
                                        lSkill = enumParam1169;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1170):
                                        lSkill = enumParam1170;
                                    case PreciousLoot(enumParam1171):
                                        lSkill = enumParam1171;
                                    case Meta(enumParam1172):
                                        lSkill = enumParam1172;
                                    case Perk(enumParam1173):
                                        lSkill = enumParam1173;
                                    case Skin(enumParam1174):
                                        lSkill = enumParam1174;
                                    case Head(enumParam1175):
                                        lSkill = enumParam1175;
                                    case Aspect(enumParam1176):
                                        lSkill = enumParam1176;
                                    case BossRushStatueUnlock(enumParam1177):
                                        lSkill = enumParam1177;
                                }
                                upgradeLevel6 = clone.getUpgradeLevel();
                                this.cg.cgData.forcedRightWeapon = { id: lSkill, forgeLevel: upgradeLevel6 };
                            }
                        }
                        this.curSkillSelected = null;
                    }
                    if (this.curSkillSelected == null) {
                        var value15 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        var value16 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        var value17 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        var value18 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        get6 = Lang.t.get("Retour", null);
                        this.createControlLabel([cast value15, cast value16, cast value17, cast value18, cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) }]);
                    } else {
                        var value19 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        var value20 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        get7 = Lang.t.get("Retour", null);
                        this.createControlLabel([cast value19, cast value20, cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) }]);
                    }
                }
            }
        };
        this.equipmentFlow.addSpacing(Std.int(this.get_pixelScale() * 20.0));
        this.lSkill = new Skill(5, this.equipmentFlow);
        if (cg.cgData.forcedLeftSkill != null) {
            var ii = tool.InventItem.fromItem(cg.cgData.forcedLeftSkill.id, null);
            var i = 0;
            var forcedLeftSkillForgeLevel: Int = cg.cgData.forcedLeftSkill.forgeLevel;
            while (i < forcedLeftSkillForgeLevel) {
                i++;
                ii.addAffix("QualityUp");
            }
            this.lSkill.useItem(ii);
        }
        var lSkill3: Skill = this.lSkill;
        var value23: Float = Skill.ICONBG_SIZE + (lSkill3.mainBg == null ? 0 : 2);
        var n4: Int = Std.int(lSkill3.get_pixelScale() * value23);
        var lSkill2: Skill = this.lSkill;
        var dim:Float = Skill.ICONBG_SIZE + (lSkill2.mainBg == null ? 0 : 12);     var value24: Float = lSkill2.get_pixelScale() * dim;
        inter = new h2d.Interactive(n4, Std.int(value24), this.lSkill, null);
        inter.onMove = function(e: hxd.Event) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var enumParam: String;
            var lSkill: Bool;
            if (this.curSkillSelected != null) {
                var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(enumParam41):
                            enumParam = enumParam41;
                        case Active(enumParam42):
                            enumParam = enumParam42;
                        case Talisman(enumParam43):
                            enumParam = enumParam43;
                        case BagItem(enumParam44):
                            enumParam = enumParam44;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam45):
                            enumParam = enumParam45;
                        case PreciousLoot(enumParam46):
                            enumParam = enumParam46;
                        case Meta(enumParam47):
                            enumParam = enumParam47;
                        case Perk(enumParam48):
                            enumParam = enumParam48;
                        case Skin(enumParam49):
                            enumParam = enumParam49;
                        case Head(enumParam50):
                            enumParam = enumParam50;
                        case Aspect(enumParam51):
                            enumParam = enumParam51;
                        case BossRushStatueUnlock(enumParam52):
                            enumParam = enumParam52;
                    }
                    ii2._itemData = dataItem.byId.get(enumParam);
                }
                var itemData: Rows.ItemRow2 = (cast ii2._itemData);
                lSkill = itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3;
            } else {
                lSkill = false;
            }
            if (lSkill) {
                this.curSkillSelected = this.lSkill;
            }
        };
        inter.onClick = function(e: hxd.Event) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var lSkill: String;
            var lSkill4: String;
            var flag: Bool;
            var ii3: tool.InventItem;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var itemData8: Rows.ItemRow2;
            var ii4: tool.InventItem;
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind4: tool.InventItemKind;
            var itemData9: Rows.ItemRow2;
            var skill2: Skill;
            var rWeapon6: Skill;
            var curSkillSelectedIi: tool.InventItem;
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind5: tool.InventItemKind;
            var itemData10: Rows.ItemRow2;
            var flag5: Bool;
            var arg0CurSkillSelected: Skill;
            var rWeapon: Skill;
            var curSkillSelectedIi2: tool.InventItem;
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind6: tool.InventItemKind;
            var itemData11: Rows.ItemRow2;
            var rWeapon3: Bool;
            var arg0CurSkillSelected2: Skill;
            var rWeapon7: Skill;
            var curSkillSelectedIi3: tool.InventItem;
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind7: tool.InventItemKind;
            var itemData12: Rows.ItemRow2;
            var rWeapon5: Bool;
            var arg0CurSkillSelected3: Skill;
            var rWeapon8: Skill;
            var value3: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value4: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value5: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value6: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get2: String;
            var fn: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value25: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value26: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get3: String;
            var fn7: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value27: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value28: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value29: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value30: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get4: String;
            var fn8: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var info3: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value31: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value32: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get5: String;
            var fn9: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var info4: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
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
            var itemData13: Rows.ItemRow2;
            var lWeapon4: Skill;
            var ii6: tool.InventItem;
            var ii7: tool.InventItem;
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind9: tool.InventItemKind;
            var clone: tool.InventItem;
            var kind10: tool.InventItemKind;
            var upgradeLevel5: Int;
            var kind11: tool.InventItemKind;
            var upgradeLevel6: Int;
            var value33: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value34: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value35: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value36: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get6: String;
            var fn10: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value37: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value38: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get7: String;
            var fn11: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            if (this.curSkillSelected != null) {
                var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(var14):
                            lSkill = var14;
                            lSkill4 = var14;
                        case Active(var61):
                            lSkill = var61;
                            lSkill4 = var61;
                        case Talisman(var62):
                            lSkill = var62;
                            lSkill4 = var62;
                        case BagItem(var63):
                            lSkill = var63;
                            lSkill4 = var63;
                        case __D_Passive:
                            lSkill4 = null;
                        case Consumable(var65):
                            lSkill = var65;
                            lSkill4 = var65;
                        case PreciousLoot(var66):
                            lSkill = var66;
                            lSkill4 = var66;
                        case Meta(var67):
                            lSkill = var67;
                            lSkill4 = var67;
                        case Perk(var68):
                            lSkill = var68;
                            lSkill4 = var68;
                        case Skin(var69):
                            lSkill = var69;
                            lSkill4 = var69;
                        case Head(var70):
                            lSkill = var70;
                            lSkill4 = var70;
                        case Aspect(var71):
                            lSkill = var71;
                            lSkill4 = var71;
                        case BossRushStatueUnlock(var72):
                            lSkill = var72;
                            lSkill4 = var72;
                    }
                    ii2._itemData = dataItem.byId.get(lSkill4);
                }
                var itemData7: Rows.ItemRow2 = (cast ii2._itemData);
                flag = itemData7.group == 0 || itemData7.group == 1 || itemData7.group == 2 || itemData7.group == 3;
            } else {
                flag = false;
            }
            if (flag) {
                var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
                var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                switch (iiKind) {
                    case Weapon(var89):
                        lSkill = var89;
                        lSkill4 = var89;
                    case Active(var90):
                        lSkill = var90;
                        lSkill4 = var90;
                    case Talisman(var91):
                        lSkill = var91;
                        lSkill4 = var91;
                    case BagItem(var92):
                        lSkill = var92;
                        lSkill4 = var92;
                    case __D_Passive:
                        lSkill4 = null;
                    case Consumable(var94):
                        lSkill = var94;
                        lSkill4 = var94;
                    case PreciousLoot(var95):
                        lSkill = var95;
                        lSkill4 = var95;
                    case Meta(var96):
                        lSkill = var96;
                        lSkill4 = var96;
                    case Perk(var97):
                        lSkill = var97;
                        lSkill4 = var97;
                    case Skin(var98):
                        lSkill = var98;
                        lSkill4 = var98;
                    case Head(var99):
                        lSkill = var99;
                        lSkill4 = var99;
                    case Aspect(var100):
                        lSkill = var100;
                        lSkill4 = var100;
                    case BossRushStatueUnlock(rSkill2):
                        lSkill = rSkill2;
                        lSkill4 = rSkill2;
                }
                if (!userItemMeta.hasUnlockedItem(lSkill4)) {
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
                                    lSkill = enumParam1024;
                                case Active(enumParam1025):
                                    lSkill = enumParam1025;
                                case Talisman(enumParam1026):
                                    lSkill = enumParam1026;
                                case BagItem(enumParam1027):
                                    lSkill = enumParam1027;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1028):
                                    lSkill = enumParam1028;
                                case PreciousLoot(enumParam1029):
                                    lSkill = enumParam1029;
                                case Meta(enumParam1030):
                                    lSkill = enumParam1030;
                                case Perk(enumParam1031):
                                    lSkill = enumParam1031;
                                case Skin(enumParam1032):
                                    lSkill = enumParam1032;
                                case Head(enumParam1033):
                                    lSkill = enumParam1033;
                                case Aspect(enumParam1034):
                                    lSkill = enumParam1034;
                                case BossRushStatueUnlock(enumParam1035):
                                    lSkill = enumParam1035;
                            }
                            ii3._itemData = dataItem2.byId.get(lSkill);
                        }
                        itemData8 = (cast ii3._itemData);
                        if (itemData8.group == 4 || itemData8.group == 5 || itemData8.group == 6) {
                            if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                                rWeapon6 = this.rWeapon;
                            } else {
                                rWeapon6 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon6;
                        } else {
                            ii4 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii4._itemData == null) {
                                dataItem3 = Data.item;
                                kind4 = ii4.kind;
                                switch (kind4) {
                                    case Weapon(enumParam1036):
                                        lSkill = enumParam1036;
                                    case Active(enumParam1037):
                                        lSkill = enumParam1037;
                                    case Talisman(enumParam1038):
                                        lSkill = enumParam1038;
                                    case BagItem(enumParam1039):
                                        lSkill = enumParam1039;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1040):
                                        lSkill = enumParam1040;
                                    case PreciousLoot(enumParam1041):
                                        lSkill = enumParam1041;
                                    case Meta(enumParam1042):
                                        lSkill = enumParam1042;
                                    case Perk(enumParam1043):
                                        lSkill = enumParam1043;
                                    case Skin(enumParam1044):
                                        lSkill = enumParam1044;
                                    case Head(enumParam1045):
                                        lSkill = enumParam1045;
                                    case Aspect(enumParam1046):
                                        lSkill = enumParam1046;
                                    case BossRushStatueUnlock(enumParam1047):
                                        lSkill = enumParam1047;
                                }
                                ii4._itemData = dataItem3.byId.get(lSkill);
                            }
                            itemData9 = (cast ii4._itemData);
                            if (itemData9.group == 0 || itemData9.group == 1 || itemData9.group == 2 || itemData9.group == 3) {
                                if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                    rWeapon6 = this.rSkill;
                                } else {
                                    rWeapon6 = this.lSkill;
                                }
                                this.curSkillSelected = rWeapon6;
                            }
                        }
                    } else {
                        var curSkillSelectedIi = this.curSkillSelected.ii;
                        if (curSkillSelectedIi != null) {
                            if (curSkillSelectedIi._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = curSkillSelectedIi.kind;
                                switch (kind5) {
                                    case Weapon(enumParam1048):
                                        lSkill = enumParam1048;
                                    case Active(enumParam1049):
                                        lSkill = enumParam1049;
                                    case Talisman(enumParam1050):
                                        lSkill = enumParam1050;
                                    case BagItem(enumParam1051):
                                        lSkill = enumParam1051;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1052):
                                        lSkill = enumParam1052;
                                    case PreciousLoot(enumParam1053):
                                        lSkill = enumParam1053;
                                    case Meta(enumParam1054):
                                        lSkill = enumParam1054;
                                    case Perk(enumParam1055):
                                        lSkill = enumParam1055;
                                    case Skin(enumParam1056):
                                        lSkill = enumParam1056;
                                    case Head(enumParam1057):
                                        lSkill = enumParam1057;
                                    case Aspect(enumParam1058):
                                        lSkill = enumParam1058;
                                    case BossRushStatueUnlock(enumParam1059):
                                        lSkill = enumParam1059;
                                }
                                curSkillSelectedIi._itemData = dataItem4.byId.get(lSkill);
                            }
                            itemData10 = (cast curSkillSelectedIi._itemData);
                            flag5 = (itemData10.group == 4 || itemData10.group == 5 || itemData10.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var arg0CurSkillSelected = this.curSkillSelected;
                            if (arg0CurSkillSelected == this.lWeapon) {
                                rWeapon = this.rWeapon;
                            } else {
                                rWeapon = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon;
                            var curSkillSelectedIi2 = this.curSkillSelected.ii;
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
                                            lSkill = enumParam1060;
                                        case Active(enumParam1061):
                                            lSkill = enumParam1061;
                                        case Talisman(enumParam1062):
                                            lSkill = enumParam1062;
                                        case BagItem(enumParam1063):
                                            lSkill = enumParam1063;
                                        case __D_Passive:
                                            lSkill = null;
                                        case Consumable(enumParam1064):
                                            lSkill = enumParam1064;
                                        case PreciousLoot(enumParam1065):
                                            lSkill = enumParam1065;
                                        case Meta(enumParam1066):
                                            lSkill = enumParam1066;
                                        case Perk(enumParam1067):
                                            lSkill = enumParam1067;
                                        case Skin(enumParam1068):
                                            lSkill = enumParam1068;
                                        case Head(enumParam1069):
                                            lSkill = enumParam1069;
                                        case Aspect(enumParam1070):
                                            lSkill = enumParam1070;
                                        case BossRushStatueUnlock(enumParam1071):
                                            lSkill = enumParam1071;
                                    }
                                    curSkillSelectedIi2._itemData = dataItem5.byId.get(lSkill);
                                }
                                itemData11 = (cast curSkillSelectedIi2._itemData);
                                rWeapon3 = (itemData11.group == 4 || itemData11.group == 5 || itemData11.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                            } else {
                                rWeapon3 = false;
                            }
                            if (rWeapon3) {
                                var arg0CurSkillSelected2 = this.curSkillSelected;
                                if (arg0CurSkillSelected2 == this.lWeapon) {
                                    rWeapon7 = this.rWeapon;
                                } else {
                                    rWeapon7 = this.lWeapon;
                                }
                                this.curSkillSelected = rWeapon7;
                                var curSkillSelectedIi3 = this.curSkillSelected.ii;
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
                                                lSkill = enumParam1072;
                                            case Active(enumParam1073):
                                                lSkill = enumParam1073;
                                            case Talisman(enumParam1074):
                                                lSkill = enumParam1074;
                                            case BagItem(enumParam1075):
                                                lSkill = enumParam1075;
                                            case __D_Passive:
                                                lSkill = null;
                                            case Consumable(enumParam1076):
                                                lSkill = enumParam1076;
                                            case PreciousLoot(enumParam1077):
                                                lSkill = enumParam1077;
                                            case Meta(enumParam1078):
                                                lSkill = enumParam1078;
                                            case Perk(enumParam1079):
                                                lSkill = enumParam1079;
                                            case Skin(enumParam1080):
                                                lSkill = enumParam1080;
                                            case Head(enumParam1081):
                                                lSkill = enumParam1081;
                                            case Aspect(enumParam1082):
                                                lSkill = enumParam1082;
                                            case BossRushStatueUnlock(enumParam1083):
                                                lSkill = enumParam1083;
                                        }
                                        curSkillSelectedIi3._itemData = dataItem6.byId.get(lSkill);
                                    }
                                    itemData12 = (cast curSkillSelectedIi3._itemData);
                                    rWeapon5 = (itemData12.group == 4 || itemData12.group == 5 || itemData12.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                                } else {
                                    rWeapon5 = false;
                                }
                                if (rWeapon5) {
                                    var arg0CurSkillSelected3 = this.curSkillSelected;
                                    if (arg0CurSkillSelected3 == this.lWeapon) {
                                        rWeapon8 = this.rWeapon;
                                    } else {
                                        rWeapon8 = this.lWeapon;
                                    }
                                    this.curSkillSelected = rWeapon8;
                                    this.onReset();
                                    this.curSkillSelected = arg0CurSkillSelected3;
                                }
                                if (this.curSkillSelected == null) {
                                    var value3 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                    var value4 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                    var value5 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                    var value6 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                    get2 = Lang.t.get("Retour", null);
                                    this.createControlLabel([cast value3, cast value4, cast value5, cast value6, cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) }]);
                                } else {
                                    var value25 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                    var value26 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                    get3 = Lang.t.get("Retour", null);
                                    this.createControlLabel([cast value25, cast value26, cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) }]);
                                }
                                this.curSkillSelected = arg0CurSkillSelected2;
                            }
                            if (this.curSkillSelected == null) {
                                var value27 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                var value28 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                var value29 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                var value30 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                get4 = Lang.t.get("Retour", null);
                                this.createControlLabel([cast value27, cast value28, cast value29, cast value30, cast { acts: [16], label: (lSkill = get4), cond: (null : (Void -> Bool)) }]);
                            } else {
                                var value31 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                var value32 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                get5 = Lang.t.get("Retour", null);
                                this.createControlLabel([cast value31, cast value32, cast { acts: [16], label: (lSkill = get5), cond: (null : (Void -> Bool)) }]);
                            }
                            this.curSkillSelected = arg0CurSkillSelected;
                        }
                        this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                        if (this.curSkillSelected == this.lWeapon) {
                            iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind2) {
                                case Weapon(enumParam1084):
                                    lSkill = enumParam1084;
                                case Active(enumParam1085):
                                    lSkill = enumParam1085;
                                case Talisman(enumParam1086):
                                    lSkill = enumParam1086;
                                case BagItem(enumParam1087):
                                    lSkill = enumParam1087;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1088):
                                    lSkill = enumParam1088;
                                case PreciousLoot(enumParam1089):
                                    lSkill = enumParam1089;
                                case Meta(enumParam1090):
                                    lSkill = enumParam1090;
                                case Perk(enumParam1091):
                                    lSkill = enumParam1091;
                                case Skin(enumParam1092):
                                    lSkill = enumParam1092;
                                case Head(enumParam1093):
                                    lSkill = enumParam1093;
                                case Aspect(enumParam1094):
                                    lSkill = enumParam1094;
                                case BossRushStatueUnlock(enumParam1095):
                                    lSkill = enumParam1095;
                            }
                            upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: lSkill, forgeLevel: upgradeLevel };
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind3) {
                                case Weapon(enumParam1096):
                                    lSkill = enumParam1096;
                                case Active(enumParam1097):
                                    lSkill = enumParam1097;
                                case Talisman(enumParam1098):
                                    lSkill = enumParam1098;
                                case BagItem(enumParam1099):
                                    lSkill = enumParam1099;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1100):
                                    lSkill = enumParam1100;
                                case PreciousLoot(enumParam1101):
                                    lSkill = enumParam1101;
                                case Meta(enumParam1102):
                                    lSkill = enumParam1102;
                                case Perk(enumParam1103):
                                    lSkill = enumParam1103;
                                case Skin(enumParam1104):
                                    lSkill = enumParam1104;
                                case Head(enumParam1105):
                                    lSkill = enumParam1105;
                                case Aspect(enumParam1106):
                                    lSkill = enumParam1106;
                                case BossRushStatueUnlock(enumParam1107):
                                    lSkill = enumParam1107;
                            }
                            upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: lSkill, forgeLevel: upgradeLevel2 };
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind4) {
                                case Weapon(enumParam1108):
                                    lSkill = enumParam1108;
                                case Active(enumParam1109):
                                    lSkill = enumParam1109;
                                case Talisman(enumParam1110):
                                    lSkill = enumParam1110;
                                case BagItem(enumParam1111):
                                    lSkill = enumParam1111;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1112):
                                    lSkill = enumParam1112;
                                case PreciousLoot(enumParam1113):
                                    lSkill = enumParam1113;
                                case Meta(enumParam1114):
                                    lSkill = enumParam1114;
                                case Perk(enumParam1115):
                                    lSkill = enumParam1115;
                                case Skin(enumParam1116):
                                    lSkill = enumParam1116;
                                case Head(enumParam1117):
                                    lSkill = enumParam1117;
                                case Aspect(enumParam1118):
                                    lSkill = enumParam1118;
                                case BossRushStatueUnlock(enumParam1119):
                                    lSkill = enumParam1119;
                            }
                            upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftSkill = { id: lSkill, forgeLevel: upgradeLevel3 };
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind5) {
                                case Weapon(enumParam1120):
                                    lSkill = enumParam1120;
                                case Active(enumParam1121):
                                    lSkill = enumParam1121;
                                case Talisman(enumParam1122):
                                    lSkill = enumParam1122;
                                case BagItem(enumParam1123):
                                    lSkill = enumParam1123;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1124):
                                    lSkill = enumParam1124;
                                case PreciousLoot(enumParam1125):
                                    lSkill = enumParam1125;
                                case Meta(enumParam1126):
                                    lSkill = enumParam1126;
                                case Perk(enumParam1127):
                                    lSkill = enumParam1127;
                                case Skin(enumParam1128):
                                    lSkill = enumParam1128;
                                case Head(enumParam1129):
                                    lSkill = enumParam1129;
                                case Aspect(enumParam1130):
                                    lSkill = enumParam1130;
                                case BossRushStatueUnlock(enumParam1131):
                                    lSkill = enumParam1131;
                            }
                            upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightSkill = { id: lSkill, forgeLevel: upgradeLevel4 };
                        }
                        ii5 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii5._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = ii5.kind;
                            switch (kind8) {
                                case Weapon(enumParam1132):
                                    lSkill = enumParam1132;
                                case Active(enumParam1133):
                                    lSkill = enumParam1133;
                                case Talisman(enumParam1134):
                                    lSkill = enumParam1134;
                                case BagItem(enumParam1135):
                                    lSkill = enumParam1135;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1136):
                                    lSkill = enumParam1136;
                                case PreciousLoot(enumParam1137):
                                    lSkill = enumParam1137;
                                case Meta(enumParam1138):
                                    lSkill = enumParam1138;
                                case Perk(enumParam1139):
                                    lSkill = enumParam1139;
                                case Skin(enumParam1140):
                                    lSkill = enumParam1140;
                                case Head(enumParam1141):
                                    lSkill = enumParam1141;
                                case Aspect(enumParam1142):
                                    lSkill = enumParam1142;
                                case BossRushStatueUnlock(enumParam1143):
                                    lSkill = enumParam1143;
                            }
                            ii5._itemData = dataItem7.byId.get(lSkill);
                        }
                        itemData13 = (cast ii5._itemData);
                        if ((itemData13.group == 4 || itemData13.group == 5 || itemData13.group == 6) && (ii5.hasTag("DualWeaponBase") || ii5.hasTag("DualWeaponOffhand"))) {
                            if (this.curSkillSelected == this.rWeapon) {
                                lWeapon4 = this.lWeapon;
                            } else {
                                lWeapon4 = this.rWeapon;
                            }
                            var ii6 = this.getItemAt(this.curX, this.curY).ii;
                            ii7 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii7._itemData == null) {
                                dataItem8 = Data.item;
                                kind9 = ii7.kind;
                                switch (kind9) {
                                    case Weapon(enumParam1144):
                                        lSkill = enumParam1144;
                                    case Active(enumParam1145):
                                        lSkill = enumParam1145;
                                    case Talisman(enumParam1146):
                                        lSkill = enumParam1146;
                                    case BagItem(enumParam1147):
                                        lSkill = enumParam1147;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1148):
                                        lSkill = enumParam1148;
                                    case PreciousLoot(enumParam1149):
                                        lSkill = enumParam1149;
                                    case Meta(enumParam1150):
                                        lSkill = enumParam1150;
                                    case Perk(enumParam1151):
                                        lSkill = enumParam1151;
                                    case Skin(enumParam1152):
                                        lSkill = enumParam1152;
                                    case Head(enumParam1153):
                                        lSkill = enumParam1153;
                                    case Aspect(enumParam1154):
                                        lSkill = enumParam1154;
                                    case BossRushStatueUnlock(enumParam1155):
                                        lSkill = enumParam1155;
                                }
                                ii7._itemData = dataItem8.byId.get(lSkill);
                            }
                            clone = ii6.clone(false, ii7._itemData.commonProps.item);
                            lWeapon4.useItem(clone);
                            if (lWeapon4 == this.lWeapon) {
                                kind10 = clone.kind;
                                switch (kind10) {
                                    case Weapon(enumParam1156):
                                        lSkill = enumParam1156;
                                    case Active(enumParam1157):
                                        lSkill = enumParam1157;
                                    case Talisman(enumParam1158):
                                        lSkill = enumParam1158;
                                    case BagItem(enumParam1159):
                                        lSkill = enumParam1159;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1160):
                                        lSkill = enumParam1160;
                                    case PreciousLoot(enumParam1161):
                                        lSkill = enumParam1161;
                                    case Meta(enumParam1162):
                                        lSkill = enumParam1162;
                                    case Perk(enumParam1163):
                                        lSkill = enumParam1163;
                                    case Skin(enumParam1164):
                                        lSkill = enumParam1164;
                                    case Head(enumParam1165):
                                        lSkill = enumParam1165;
                                    case Aspect(enumParam1166):
                                        lSkill = enumParam1166;
                                    case BossRushStatueUnlock(enumParam1167):
                                        lSkill = enumParam1167;
                                }
                                upgradeLevel5 = clone.getUpgradeLevel();
                                this.cg.cgData.forcedLeftWeapon = { id: lSkill, forgeLevel: upgradeLevel5 };
                            }
                            if (lWeapon4 == this.rWeapon) {
                                kind11 = clone.kind;
                                switch (kind11) {
                                    case Weapon(enumParam1168):
                                        lSkill = enumParam1168;
                                    case Active(enumParam1169):
                                        lSkill = enumParam1169;
                                    case Talisman(enumParam1170):
                                        lSkill = enumParam1170;
                                    case BagItem(enumParam1171):
                                        lSkill = enumParam1171;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1172):
                                        lSkill = enumParam1172;
                                    case PreciousLoot(enumParam1173):
                                        lSkill = enumParam1173;
                                    case Meta(enumParam1174):
                                        lSkill = enumParam1174;
                                    case Perk(enumParam1175):
                                        lSkill = enumParam1175;
                                    case Skin(enumParam1176):
                                        lSkill = enumParam1176;
                                    case Head(enumParam1177):
                                        lSkill = enumParam1177;
                                    case Aspect(enumParam1178):
                                        lSkill = enumParam1178;
                                    case BossRushStatueUnlock(enumParam1179):
                                        lSkill = enumParam1179;
                                }
                                upgradeLevel6 = clone.getUpgradeLevel();
                                this.cg.cgData.forcedRightWeapon = { id: lSkill, forgeLevel: upgradeLevel6 };
                            }
                        }
                        this.curSkillSelected = null;
                    }
                    if (this.curSkillSelected == null) {
                        var value33 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        var value34 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        var value35 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        var value36 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        get6 = Lang.t.get("Retour", null);
                        this.createControlLabel([cast value33, cast value34, cast value35, cast value36, cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) }]);
                    } else {
                        var value37 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        var value38 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        get7 = Lang.t.get("Retour", null);
                        this.createControlLabel([cast value37, cast value38, cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) }]);
                    }
                }
            }
        };
        this.rSkill = new Skill(4, this.equipmentFlow);
        if (cg.cgData.forcedRightSkill != null) {
            var ii = tool.InventItem.fromItem(cg.cgData.forcedRightSkill.id, null);
            var i = 0;
            var forgeLevel2 = cg.cgData.forcedRightSkill.forgeLevel;
            while (i < forgeLevel2) {
                i++;
                ii.addAffix("QualityUp");
            }
            this.rSkill.useItem(ii);
        }
        var rSkill3: Skill = this.rSkill;
        var value39: Float = Skill.ICONBG_SIZE + (rSkill3.mainBg == null ? 0 : 2);
        var n5: Int = Std.int(rSkill3.get_pixelScale() * value39);
        var rSkill2: Skill = this.rSkill;
        var forgeLevel2:Float = Skill.ICONBG_SIZE + (rSkill2.mainBg == null ? 0 : 12);
        var value40: Float = rSkill2.get_pixelScale() * forgeLevel2;
        inter = new h2d.Interactive(n5, Std.int(value40), this.rSkill, null);
        inter.onMove = function(e: hxd.Event) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var enumParam: String;
            var lSkill: Bool;
            if (this.curSkillSelected != null) {
                var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(enumParam41):
                            enumParam = enumParam41;
                        case Active(enumParam42):
                            enumParam = enumParam42;
                        case Talisman(enumParam43):
                            enumParam = enumParam43;
                        case BagItem(enumParam44):
                            enumParam = enumParam44;
                        case __D_Passive:
                            enumParam = null;
                        case Consumable(enumParam45):
                            enumParam = enumParam45;
                        case PreciousLoot(enumParam46):
                            enumParam = enumParam46;
                        case Meta(enumParam47):
                            enumParam = enumParam47;
                        case Perk(enumParam48):
                            enumParam = enumParam48;
                        case Skin(enumParam49):
                            enumParam = enumParam49;
                        case Head(enumParam50):
                            enumParam = enumParam50;
                        case Aspect(enumParam51):
                            enumParam = enumParam51;
                        case BossRushStatueUnlock(enumParam52):
                            enumParam = enumParam52;
                    }
                    ii2._itemData = dataItem.byId.get(enumParam);
                }
                var itemData: Rows.ItemRow2 = (cast ii2._itemData);
                lSkill = itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3;
            } else {
                lSkill = false;
            }
            if (lSkill) {
                this.curSkillSelected = this.rSkill;
            }
        };
        inter.onClick = function(e: hxd.Event) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind2: tool.InventItemKind;
            var lSkill: String;
            var lSkill4: String;
            var flag: Bool;
            var ii3: tool.InventItem;
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind3: tool.InventItemKind;
            var itemData8: Rows.ItemRow2;
            var ii4: tool.InventItem;
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind4: tool.InventItemKind;
            var itemData9: Rows.ItemRow2;
            var skill2: Skill;
            var rWeapon6: Skill;
            var curSkillSelectedIi: tool.InventItem;
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind5: tool.InventItemKind;
            var itemData10: Rows.ItemRow2;
            var flag5: Bool;
            var arg0CurSkillSelected: Skill;
            var rWeapon: Skill;
            var curSkillSelectedIi2: tool.InventItem;
            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind6: tool.InventItemKind;
            var itemData11: Rows.ItemRow2;
            var rWeapon3: Bool;
            var arg0CurSkillSelected2: Skill;
            var rWeapon7: Skill;
            var curSkillSelectedIi3: tool.InventItem;
            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind7: tool.InventItemKind;
            var itemData12: Rows.ItemRow2;
            var rWeapon5: Bool;
            var arg0CurSkillSelected3: Skill;
            var rWeapon8: Skill;
            var value3: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value4: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value5: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value6: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get2: String;
            var fn: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value25: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value26: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get3: String;
            var fn7: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value27: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value28: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value29: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value30: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get4: String;
            var fn8: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var info3: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value31: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value32: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get5: String;
            var fn9: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var info4: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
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
            var itemData13: Rows.ItemRow2;
            var lWeapon4: Skill;
            var ii6: tool.InventItem;
            var ii7: tool.InventItem;
            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic>;
            var kind9: tool.InventItemKind;
            var clone: tool.InventItem;
            var kind10: tool.InventItemKind;
            var upgradeLevel5: Int;
            var kind11: tool.InventItemKind;
            var upgradeLevel6: Int;
            var value33: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value34: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value35: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value36: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get6: String;
            var fn10: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            var value37: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var value38: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
            var get7: String;
            var fn11: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
            if (this.curSkillSelected != null) {
                var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                if (ii2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = ii2.kind;
                    switch (kind2) {
                        case Weapon(var14):
                            lSkill = var14;
                            lSkill4 = var14;
                        case Active(var61):
                            lSkill = var61;
                            lSkill4 = var61;
                        case Talisman(var62):
                            lSkill = var62;
                            lSkill4 = var62;
                        case BagItem(var63):
                            lSkill = var63;
                            lSkill4 = var63;
                        case __D_Passive:
                            lSkill4 = null;
                        case Consumable(var65):
                            lSkill = var65;
                            lSkill4 = var65;
                        case PreciousLoot(var66):
                            lSkill = var66;
                            lSkill4 = var66;
                        case Meta(var67):
                            lSkill = var67;
                            lSkill4 = var67;
                        case Perk(var68):
                            lSkill = var68;
                            lSkill4 = var68;
                        case Skin(var69):
                            lSkill = var69;
                            lSkill4 = var69;
                        case Head(var70):
                            lSkill = var70;
                            lSkill4 = var70;
                        case Aspect(var71):
                            lSkill = var71;
                            lSkill4 = var71;
                        case BossRushStatueUnlock(var72):
                            lSkill = var72;
                            lSkill4 = var72;
                    }
                    ii2._itemData = dataItem.byId.get(lSkill4);
                }
                var itemData7: Rows.ItemRow2 = (cast ii2._itemData);
                flag = itemData7.group == 0 || itemData7.group == 1 || itemData7.group == 2 || itemData7.group == 3;
            } else {
                flag = false;
            }
            if (flag) {
                var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
                var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                switch (iiKind) {
                    case Weapon(var89):
                        lSkill = var89;
                        lSkill4 = var89;
                    case Active(var90):
                        lSkill = var90;
                        lSkill4 = var90;
                    case Talisman(var91):
                        lSkill = var91;
                        lSkill4 = var91;
                    case BagItem(var92):
                        lSkill = var92;
                        lSkill4 = var92;
                    case __D_Passive:
                        lSkill4 = null;
                    case Consumable(var94):
                        lSkill = var94;
                        lSkill4 = var94;
                    case PreciousLoot(var95):
                        lSkill = var95;
                        lSkill4 = var95;
                    case Meta(var96):
                        lSkill = var96;
                        lSkill4 = var96;
                    case Perk(var97):
                        lSkill = var97;
                        lSkill4 = var97;
                    case Skin(var98):
                        lSkill = var98;
                        lSkill4 = var98;
                    case Head(var99):
                        lSkill = var99;
                        lSkill4 = var99;
                    case Aspect(var100):
                        lSkill = var100;
                        lSkill4 = var100;
                    case BossRushStatueUnlock(rSkill2):
                        lSkill = rSkill2;
                        lSkill4 = rSkill2;
                }
                if (!userItemMeta.hasUnlockedItem(lSkill4)) {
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
                                    lSkill = enumParam1024;
                                case Active(enumParam1025):
                                    lSkill = enumParam1025;
                                case Talisman(enumParam1026):
                                    lSkill = enumParam1026;
                                case BagItem(enumParam1027):
                                    lSkill = enumParam1027;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1028):
                                    lSkill = enumParam1028;
                                case PreciousLoot(enumParam1029):
                                    lSkill = enumParam1029;
                                case Meta(enumParam1030):
                                    lSkill = enumParam1030;
                                case Perk(enumParam1031):
                                    lSkill = enumParam1031;
                                case Skin(enumParam1032):
                                    lSkill = enumParam1032;
                                case Head(enumParam1033):
                                    lSkill = enumParam1033;
                                case Aspect(enumParam1034):
                                    lSkill = enumParam1034;
                                case BossRushStatueUnlock(enumParam1035):
                                    lSkill = enumParam1035;
                            }
                            ii3._itemData = dataItem2.byId.get(lSkill);
                        }
                        itemData8 = (cast ii3._itemData);
                        if (itemData8.group == 4 || itemData8.group == 5 || itemData8.group == 6) {
                            if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                                rWeapon6 = this.rWeapon;
                            } else {
                                rWeapon6 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon6;
                        } else {
                            ii4 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii4._itemData == null) {
                                dataItem3 = Data.item;
                                kind4 = ii4.kind;
                                switch (kind4) {
                                    case Weapon(enumParam1036):
                                        lSkill = enumParam1036;
                                    case Active(enumParam1037):
                                        lSkill = enumParam1037;
                                    case Talisman(enumParam1038):
                                        lSkill = enumParam1038;
                                    case BagItem(enumParam1039):
                                        lSkill = enumParam1039;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1040):
                                        lSkill = enumParam1040;
                                    case PreciousLoot(enumParam1041):
                                        lSkill = enumParam1041;
                                    case Meta(enumParam1042):
                                        lSkill = enumParam1042;
                                    case Perk(enumParam1043):
                                        lSkill = enumParam1043;
                                    case Skin(enumParam1044):
                                        lSkill = enumParam1044;
                                    case Head(enumParam1045):
                                        lSkill = enumParam1045;
                                    case Aspect(enumParam1046):
                                        lSkill = enumParam1046;
                                    case BossRushStatueUnlock(enumParam1047):
                                        lSkill = enumParam1047;
                                }
                                ii4._itemData = dataItem3.byId.get(lSkill);
                            }
                            itemData9 = (cast ii4._itemData);
                            if (itemData9.group == 0 || itemData9.group == 1 || itemData9.group == 2 || itemData9.group == 3) {
                                if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                    rWeapon6 = this.rSkill;
                                } else {
                                    rWeapon6 = this.lSkill;
                                }
                                this.curSkillSelected = rWeapon6;
                            }
                        }
                    } else {
                        var curSkillSelectedIi = this.curSkillSelected.ii;
                        if (curSkillSelectedIi != null) {
                            if (curSkillSelectedIi._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = curSkillSelectedIi.kind;
                                switch (kind5) {
                                    case Weapon(enumParam1048):
                                        lSkill = enumParam1048;
                                    case Active(enumParam1049):
                                        lSkill = enumParam1049;
                                    case Talisman(enumParam1050):
                                        lSkill = enumParam1050;
                                    case BagItem(enumParam1051):
                                        lSkill = enumParam1051;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1052):
                                        lSkill = enumParam1052;
                                    case PreciousLoot(enumParam1053):
                                        lSkill = enumParam1053;
                                    case Meta(enumParam1054):
                                        lSkill = enumParam1054;
                                    case Perk(enumParam1055):
                                        lSkill = enumParam1055;
                                    case Skin(enumParam1056):
                                        lSkill = enumParam1056;
                                    case Head(enumParam1057):
                                        lSkill = enumParam1057;
                                    case Aspect(enumParam1058):
                                        lSkill = enumParam1058;
                                    case BossRushStatueUnlock(enumParam1059):
                                        lSkill = enumParam1059;
                                }
                                curSkillSelectedIi._itemData = dataItem4.byId.get(lSkill);
                            }
                            itemData10 = (cast curSkillSelectedIi._itemData);
                            flag5 = (itemData10.group == 4 || itemData10.group == 5 || itemData10.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var arg0CurSkillSelected = this.curSkillSelected;
                            if (arg0CurSkillSelected == this.lWeapon) {
                                rWeapon = this.rWeapon;
                            } else {
                                rWeapon = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon;
                            var curSkillSelectedIi2 = this.curSkillSelected.ii;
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
                                            lSkill = enumParam1060;
                                        case Active(enumParam1061):
                                            lSkill = enumParam1061;
                                        case Talisman(enumParam1062):
                                            lSkill = enumParam1062;
                                        case BagItem(enumParam1063):
                                            lSkill = enumParam1063;
                                        case __D_Passive:
                                            lSkill = null;
                                        case Consumable(enumParam1064):
                                            lSkill = enumParam1064;
                                        case PreciousLoot(enumParam1065):
                                            lSkill = enumParam1065;
                                        case Meta(enumParam1066):
                                            lSkill = enumParam1066;
                                        case Perk(enumParam1067):
                                            lSkill = enumParam1067;
                                        case Skin(enumParam1068):
                                            lSkill = enumParam1068;
                                        case Head(enumParam1069):
                                            lSkill = enumParam1069;
                                        case Aspect(enumParam1070):
                                            lSkill = enumParam1070;
                                        case BossRushStatueUnlock(enumParam1071):
                                            lSkill = enumParam1071;
                                    }
                                    curSkillSelectedIi2._itemData = dataItem5.byId.get(lSkill);
                                }
                                itemData11 = (cast curSkillSelectedIi2._itemData);
                                rWeapon3 = (itemData11.group == 4 || itemData11.group == 5 || itemData11.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                            } else {
                                rWeapon3 = false;
                            }
                            if (rWeapon3) {
                                var arg0CurSkillSelected2 = this.curSkillSelected;
                                if (arg0CurSkillSelected2 == this.lWeapon) {
                                    rWeapon7 = this.rWeapon;
                                } else {
                                    rWeapon7 = this.lWeapon;
                                }
                                this.curSkillSelected = rWeapon7;
                                var curSkillSelectedIi3 = this.curSkillSelected.ii;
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
                                                lSkill = enumParam1072;
                                            case Active(enumParam1073):
                                                lSkill = enumParam1073;
                                            case Talisman(enumParam1074):
                                                lSkill = enumParam1074;
                                            case BagItem(enumParam1075):
                                                lSkill = enumParam1075;
                                            case __D_Passive:
                                                lSkill = null;
                                            case Consumable(enumParam1076):
                                                lSkill = enumParam1076;
                                            case PreciousLoot(enumParam1077):
                                                lSkill = enumParam1077;
                                            case Meta(enumParam1078):
                                                lSkill = enumParam1078;
                                            case Perk(enumParam1079):
                                                lSkill = enumParam1079;
                                            case Skin(enumParam1080):
                                                lSkill = enumParam1080;
                                            case Head(enumParam1081):
                                                lSkill = enumParam1081;
                                            case Aspect(enumParam1082):
                                                lSkill = enumParam1082;
                                            case BossRushStatueUnlock(enumParam1083):
                                                lSkill = enumParam1083;
                                        }
                                        curSkillSelectedIi3._itemData = dataItem6.byId.get(lSkill);
                                    }
                                    itemData12 = (cast curSkillSelectedIi3._itemData);
                                    rWeapon5 = (itemData12.group == 4 || itemData12.group == 5 || itemData12.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                                } else {
                                    rWeapon5 = false;
                                }
                                if (rWeapon5) {
                                    var arg0CurSkillSelected3 = this.curSkillSelected;
                                    if (arg0CurSkillSelected3 == this.lWeapon) {
                                        rWeapon8 = this.rWeapon;
                                    } else {
                                        rWeapon8 = this.lWeapon;
                                    }
                                    this.curSkillSelected = rWeapon8;
                                    this.onReset();
                                    this.curSkillSelected = arg0CurSkillSelected3;
                                }
                                if (this.curSkillSelected == null) {
                                    var value3 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                    var value4 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                    var value5 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                    var value6 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                    get2 = Lang.t.get("Retour", null);
                                    this.createControlLabel([cast value3, cast value4, cast value5, cast value6, cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) }]);
                                } else {
                                    var value25 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                    var value26 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                    get3 = Lang.t.get("Retour", null);
                                    this.createControlLabel([cast value25, cast value26, cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) }]);
                                }
                                this.curSkillSelected = arg0CurSkillSelected2;
                            }
                            if (this.curSkillSelected == null) {
                                var value27 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                var value28 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                var value29 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                var value30 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                get4 = Lang.t.get("Retour", null);
                                this.createControlLabel([cast value27, cast value28, cast value29, cast value30, cast { acts: [16], label: (lSkill = get4), cond: (null : (Void -> Bool)) }]);
                            } else {
                                var value31 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                var value32 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                get5 = Lang.t.get("Retour", null);
                                this.createControlLabel([cast value31, cast value32, cast { acts: [16], label: (lSkill = get5), cond: (null : (Void -> Bool)) }]);
                            }
                            this.curSkillSelected = arg0CurSkillSelected;
                        }
                        this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                        if (this.curSkillSelected == this.lWeapon) {
                            iiKind2 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind2) {
                                case Weapon(enumParam1084):
                                    lSkill = enumParam1084;
                                case Active(enumParam1085):
                                    lSkill = enumParam1085;
                                case Talisman(enumParam1086):
                                    lSkill = enumParam1086;
                                case BagItem(enumParam1087):
                                    lSkill = enumParam1087;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1088):
                                    lSkill = enumParam1088;
                                case PreciousLoot(enumParam1089):
                                    lSkill = enumParam1089;
                                case Meta(enumParam1090):
                                    lSkill = enumParam1090;
                                case Perk(enumParam1091):
                                    lSkill = enumParam1091;
                                case Skin(enumParam1092):
                                    lSkill = enumParam1092;
                                case Head(enumParam1093):
                                    lSkill = enumParam1093;
                                case Aspect(enumParam1094):
                                    lSkill = enumParam1094;
                                case BossRushStatueUnlock(enumParam1095):
                                    lSkill = enumParam1095;
                            }
                            upgradeLevel = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: lSkill, forgeLevel: upgradeLevel };
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            iiKind3 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind3) {
                                case Weapon(enumParam1096):
                                    lSkill = enumParam1096;
                                case Active(enumParam1097):
                                    lSkill = enumParam1097;
                                case Talisman(enumParam1098):
                                    lSkill = enumParam1098;
                                case BagItem(enumParam1099):
                                    lSkill = enumParam1099;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1100):
                                    lSkill = enumParam1100;
                                case PreciousLoot(enumParam1101):
                                    lSkill = enumParam1101;
                                case Meta(enumParam1102):
                                    lSkill = enumParam1102;
                                case Perk(enumParam1103):
                                    lSkill = enumParam1103;
                                case Skin(enumParam1104):
                                    lSkill = enumParam1104;
                                case Head(enumParam1105):
                                    lSkill = enumParam1105;
                                case Aspect(enumParam1106):
                                    lSkill = enumParam1106;
                                case BossRushStatueUnlock(enumParam1107):
                                    lSkill = enumParam1107;
                            }
                            upgradeLevel2 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: lSkill, forgeLevel: upgradeLevel2 };
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            iiKind4 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind4) {
                                case Weapon(enumParam1108):
                                    lSkill = enumParam1108;
                                case Active(enumParam1109):
                                    lSkill = enumParam1109;
                                case Talisman(enumParam1110):
                                    lSkill = enumParam1110;
                                case BagItem(enumParam1111):
                                    lSkill = enumParam1111;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1112):
                                    lSkill = enumParam1112;
                                case PreciousLoot(enumParam1113):
                                    lSkill = enumParam1113;
                                case Meta(enumParam1114):
                                    lSkill = enumParam1114;
                                case Perk(enumParam1115):
                                    lSkill = enumParam1115;
                                case Skin(enumParam1116):
                                    lSkill = enumParam1116;
                                case Head(enumParam1117):
                                    lSkill = enumParam1117;
                                case Aspect(enumParam1118):
                                    lSkill = enumParam1118;
                                case BossRushStatueUnlock(enumParam1119):
                                    lSkill = enumParam1119;
                            }
                            upgradeLevel3 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftSkill = { id: lSkill, forgeLevel: upgradeLevel3 };
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            iiKind5 = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind5) {
                                case Weapon(enumParam1120):
                                    lSkill = enumParam1120;
                                case Active(enumParam1121):
                                    lSkill = enumParam1121;
                                case Talisman(enumParam1122):
                                    lSkill = enumParam1122;
                                case BagItem(enumParam1123):
                                    lSkill = enumParam1123;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1124):
                                    lSkill = enumParam1124;
                                case PreciousLoot(enumParam1125):
                                    lSkill = enumParam1125;
                                case Meta(enumParam1126):
                                    lSkill = enumParam1126;
                                case Perk(enumParam1127):
                                    lSkill = enumParam1127;
                                case Skin(enumParam1128):
                                    lSkill = enumParam1128;
                                case Head(enumParam1129):
                                    lSkill = enumParam1129;
                                case Aspect(enumParam1130):
                                    lSkill = enumParam1130;
                                case BossRushStatueUnlock(enumParam1131):
                                    lSkill = enumParam1131;
                            }
                            upgradeLevel4 = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightSkill = { id: lSkill, forgeLevel: upgradeLevel4 };
                        }
                        ii5 = this.getItemAt(this.curX, this.curY).ii;
                        if (ii5._itemData == null) {
                            dataItem7 = Data.item;
                            kind8 = ii5.kind;
                            switch (kind8) {
                                case Weapon(enumParam1132):
                                    lSkill = enumParam1132;
                                case Active(enumParam1133):
                                    lSkill = enumParam1133;
                                case Talisman(enumParam1134):
                                    lSkill = enumParam1134;
                                case BagItem(enumParam1135):
                                    lSkill = enumParam1135;
                                case __D_Passive:
                                    lSkill = null;
                                case Consumable(enumParam1136):
                                    lSkill = enumParam1136;
                                case PreciousLoot(enumParam1137):
                                    lSkill = enumParam1137;
                                case Meta(enumParam1138):
                                    lSkill = enumParam1138;
                                case Perk(enumParam1139):
                                    lSkill = enumParam1139;
                                case Skin(enumParam1140):
                                    lSkill = enumParam1140;
                                case Head(enumParam1141):
                                    lSkill = enumParam1141;
                                case Aspect(enumParam1142):
                                    lSkill = enumParam1142;
                                case BossRushStatueUnlock(enumParam1143):
                                    lSkill = enumParam1143;
                            }
                            ii5._itemData = dataItem7.byId.get(lSkill);
                        }
                        itemData13 = (cast ii5._itemData);
                        if ((itemData13.group == 4 || itemData13.group == 5 || itemData13.group == 6) && (ii5.hasTag("DualWeaponBase") || ii5.hasTag("DualWeaponOffhand"))) {
                            if (this.curSkillSelected == this.rWeapon) {
                                lWeapon4 = this.lWeapon;
                            } else {
                                lWeapon4 = this.rWeapon;
                            }
                            var ii6 = this.getItemAt(this.curX, this.curY).ii;
                            ii7 = this.getItemAt(this.curX, this.curY).ii;
                            if (ii7._itemData == null) {
                                dataItem8 = Data.item;
                                kind9 = ii7.kind;
                                switch (kind9) {
                                    case Weapon(enumParam1144):
                                        lSkill = enumParam1144;
                                    case Active(enumParam1145):
                                        lSkill = enumParam1145;
                                    case Talisman(enumParam1146):
                                        lSkill = enumParam1146;
                                    case BagItem(enumParam1147):
                                        lSkill = enumParam1147;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1148):
                                        lSkill = enumParam1148;
                                    case PreciousLoot(enumParam1149):
                                        lSkill = enumParam1149;
                                    case Meta(enumParam1150):
                                        lSkill = enumParam1150;
                                    case Perk(enumParam1151):
                                        lSkill = enumParam1151;
                                    case Skin(enumParam1152):
                                        lSkill = enumParam1152;
                                    case Head(enumParam1153):
                                        lSkill = enumParam1153;
                                    case Aspect(enumParam1154):
                                        lSkill = enumParam1154;
                                    case BossRushStatueUnlock(enumParam1155):
                                        lSkill = enumParam1155;
                                }
                                ii7._itemData = dataItem8.byId.get(lSkill);
                            }
                            clone = ii6.clone(false, ii7._itemData.commonProps.item);
                            lWeapon4.useItem(clone);
                            if (lWeapon4 == this.lWeapon) {
                                kind10 = clone.kind;
                                switch (kind10) {
                                    case Weapon(enumParam1156):
                                        lSkill = enumParam1156;
                                    case Active(enumParam1157):
                                        lSkill = enumParam1157;
                                    case Talisman(enumParam1158):
                                        lSkill = enumParam1158;
                                    case BagItem(enumParam1159):
                                        lSkill = enumParam1159;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1160):
                                        lSkill = enumParam1160;
                                    case PreciousLoot(enumParam1161):
                                        lSkill = enumParam1161;
                                    case Meta(enumParam1162):
                                        lSkill = enumParam1162;
                                    case Perk(enumParam1163):
                                        lSkill = enumParam1163;
                                    case Skin(enumParam1164):
                                        lSkill = enumParam1164;
                                    case Head(enumParam1165):
                                        lSkill = enumParam1165;
                                    case Aspect(enumParam1166):
                                        lSkill = enumParam1166;
                                    case BossRushStatueUnlock(enumParam1167):
                                        lSkill = enumParam1167;
                                }
                                upgradeLevel5 = clone.getUpgradeLevel();
                                this.cg.cgData.forcedLeftWeapon = { id: lSkill, forgeLevel: upgradeLevel5 };
                            }
                            if (lWeapon4 == this.rWeapon) {
                                kind11 = clone.kind;
                                switch (kind11) {
                                    case Weapon(enumParam1168):
                                        lSkill = enumParam1168;
                                    case Active(enumParam1169):
                                        lSkill = enumParam1169;
                                    case Talisman(enumParam1170):
                                        lSkill = enumParam1170;
                                    case BagItem(enumParam1171):
                                        lSkill = enumParam1171;
                                    case __D_Passive:
                                        lSkill = null;
                                    case Consumable(enumParam1172):
                                        lSkill = enumParam1172;
                                    case PreciousLoot(enumParam1173):
                                        lSkill = enumParam1173;
                                    case Meta(enumParam1174):
                                        lSkill = enumParam1174;
                                    case Perk(enumParam1175):
                                        lSkill = enumParam1175;
                                    case Skin(enumParam1176):
                                        lSkill = enumParam1176;
                                    case Head(enumParam1177):
                                        lSkill = enumParam1177;
                                    case Aspect(enumParam1178):
                                        lSkill = enumParam1178;
                                    case BossRushStatueUnlock(enumParam1179):
                                        lSkill = enumParam1179;
                                }
                                upgradeLevel6 = clone.getUpgradeLevel();
                                this.cg.cgData.forcedRightWeapon = { id: lSkill, forgeLevel: upgradeLevel6 };
                            }
                        }
                        this.curSkillSelected = null;
                    }
                    if (this.curSkillSelected == null) {
                        var value33 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        var value34 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        var value35 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        var value36 = { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        get6 = Lang.t.get("Retour", null);
                        this.createControlLabel([cast value33, cast value34, cast value35, cast value36, cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) }]);
                    } else {
                        var value37 = { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        var value38 = { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        get7 = Lang.t.get("Retour", null);
                        this.createControlLabel([cast value37, cast value38, cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) }]);
                    }
                }
            }
        };
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = cast 1;
        var zzSmooth2: Null<Bool> = null;     var equipmentFlow2: h2d.Object = this.equipmentFlow;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        var hSprite3: HSprite = new HSprite(Assets.ui, "arrowDown", 0);
        if (equipmentFlow2 != null) {
            equipmentFlow2.addChild(hSprite3);
        }
        var pivot4: SpritePivot = hSprite3.pivot;
        pivot4.centerFactorX = cast(centerFactorX2, Float);
        pivot4.centerFactorY = cast(centerFactorY2, Float);
        pivot4.usingFactor = true;
        pivot4.isUndefined = false;
        if (zzSmooth2 != null) {
            hSprite3.smooth = zzSmooth2;
        }
        this.curSkillArrow = hSprite3;
        this.equipmentFlow.getProperties(this.curSkillArrow).set_isAbsolute(true);
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = cast 1;
        var zzSmooth3: Null<Bool> = null;     var equipmentFlow3: h2d.Object = this.equipmentFlow;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        var hSprite4: HSprite = new HSprite(Assets.ui, "arrowDownEmpty", 0);
        if (equipmentFlow3 != null) {
            equipmentFlow3.addChild(hSprite4);
        }
        var pivot5: SpritePivot = hSprite4.pivot;
        pivot5.centerFactorX = cast(centerFactorX3, Float);
        pivot5.centerFactorY = cast(centerFactorY3, Float);
        pivot5.usingFactor = true;
        pivot5.isUndefined = false;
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
            f.set_verticalAlign(h2d.Flow.FlowAlign.Middle);
            f.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
            var zzSmooth4: Null<Bool> = null;
            var statusIcon: HSprite = new HSprite(Assets.ui, "locked", 0);
            if (f != null) {
                f.addChild(statusIcon);
            }
            var statusIconPivot: SpritePivot = statusIcon.pivot;
            statusIconPivot.centerFactorX = 0.0;
            statusIconPivot.centerFactorY = 0.0;
            statusIconPivot.usingFactor = true;
            statusIconPivot.isUndefined = false;
            if (zzSmooth4 != null) {
                statusIcon.smooth = zzSmooth4;
            }
            var pixelScale: Float = this.get_pixelScale();
            statusIcon.scaleX = pixelScale;
            statusIcon.scaleY = pixelScale;
            var minWidth: Int = Std.int(this.get_pixelScale() * 25.0);
            f.getProperties(statusIcon).minWidth = minWidth;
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
        var ctlRead: Array<Rows.ItemRow2> = cast Data.item.all;
        var all: Array<Rows.ItemRow2> = ctlRead.copy();
        var fn: ((Rows.ItemRow2, Rows.ItemRow2) -> Int) = (a, b) -> (this.cg.user.itemMeta.hasUnlockedItem(a.id) && !this.cg.user.itemMeta.hasUnlockedItem(b.id) ? -1 : 1);
        var fn2: ((Dynamic, Dynamic) -> Int);
        fn2 = fn;
        all.sort(fn2);
        for (s in all) {
            if (s.group == this.curGroup && s.droppable && !tool.DLC.itemIsPressHidden(s.id)) {
                this.hei = cy + 1;
                var cgUser: User = this.cg.user;

                var isLocked: Bool = !cgUser.itemMeta.hasUnlockedItem(s.id);
                f = new h2d.Flow(this.wrapperItem);
                var bmp: h2d.Drawable;
                if (isLocked) {
                    var zzSmooth: Null<Bool> = null;
                    var hSprite: HSprite = new HSprite(Assets.ui, "locked", 0, null);
                    if (f != null) {
                        f.addChild(hSprite);
                    }
                    var pivot: SpritePivot = hSprite.pivot;
                    pivot.centerFactorX = 0.0;
                    pivot.centerFactorY = 0.0;
                    pivot.usingFactor = true;
                    pivot.isUndefined = false;
                    if (zzSmooth != null) {
                        hSprite.smooth = zzSmooth;
                    }
                    bmp = hSprite;
                } else {
                    bmp = Icon.createItemIcon(s.id, f);
                }
                ii = tool.InventItem.fromItem(s.id, null);
                var i: Int = 0;
                var curForgeLevel: Int = this.curForgeLevel;
                while (i < curForgeLevel) {
                    i++;
                    ii.addAffix("QualityUp");
                }
                item = { f: f, ii: ii, cx: cx, cy: cy };
                this.items.push(item);
                f.onBeforeReflow = function(): Void {
                    var pixelScale: Float = this.get_pixelScale();
                    bmp.scaleX = pixelScale;
                    bmp.scaleY = pixelScale;
                };
                var inter: h2d.Interactive = new h2d.Interactive(24.0, 24.0, bmp, null);
                var onMove: ((hxd.Event) -> Void);
                var rpUI = this;
                var rpSelection = item;
                onMove = (this_) -> {
                    if (rpUI.curSkillSelected == null) {
                        rpUI.curX = rpSelection.cx;
                        rpUI.curY = rpSelection.cy;
                        rpUI.updateSelection();
                    }
                    return;
                };
                inter.onMove = onMove;
                inter.onClick = function(e: hxd.Event) {
        var hasUnlockedItem: String;
        var hasUnlockedItem3: String;
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        var itemData3: Rows.ItemRow2;
        var itemData4: Rows.ItemRow2;
        var itemData5: Rows.ItemRow2;
        var info: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info2: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info3: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info4: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var info5: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info6: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var nativeArray2: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var info7: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info8: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info9: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info10: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var nativeArray3: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var info11: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info12: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info13: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var nativeArray4: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var info14: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var itemData6: Rows.ItemRow2;
        var info15: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info16: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info17: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info18: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var nativeArray5: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var info19: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var info20: { var acts: Array<Int>; var cond: (Void -> Bool); var label: String; };
        var nativeArray6: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        if (this.curSkillSelected == null) {
            var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
            var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
            switch (iiKind) {
                case Weapon(var13):
                    hasUnlockedItem = var13;
                    hasUnlockedItem3 = var13;
                case Active(var61):
                    hasUnlockedItem = var61;
                    hasUnlockedItem3 = var61;
                case Talisman(hasUnlockedItem2):
                    hasUnlockedItem = hasUnlockedItem2;
                    hasUnlockedItem3 = hasUnlockedItem2;
                case BagItem(var63):
                    hasUnlockedItem = var63;
                    hasUnlockedItem3 = var63;
                case __D_Passive:
                    hasUnlockedItem3 = null;
                case Consumable(var65):
                    hasUnlockedItem = var65;
                    hasUnlockedItem3 = var65;
                case PreciousLoot(var66):
                    hasUnlockedItem = var66;
                    hasUnlockedItem3 = var66;
                case Meta(var67):
                    hasUnlockedItem = var67;
                    hasUnlockedItem3 = var67;
                case Perk(var68):
                    hasUnlockedItem = var68;
                    hasUnlockedItem3 = var68;
                case Skin(var69):
                    hasUnlockedItem = var69;
                    hasUnlockedItem3 = var69;
                case Head(var70):
                    hasUnlockedItem = var70;
                    hasUnlockedItem3 = var70;
                case Aspect(var71):
                    hasUnlockedItem = var71;
                    hasUnlockedItem3 = var71;
                case BossRushStatueUnlock(var72):
                    hasUnlockedItem = var72;
                    hasUnlockedItem3 = var72;
            }
            if (!userItemMeta.hasUnlockedItem(hasUnlockedItem3)) {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
            } else {
                Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                if (this.curSkillSelected == null) {
                    var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                    if (ii2._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind2: tool.InventItemKind = ii2.kind;
                        switch (kind2) {
                            case Weapon(enumParam989):
                                hasUnlockedItem = enumParam989;
                            case Active(enumParam990):
                                hasUnlockedItem = enumParam990;
                            case Talisman(enumParam991):
                                hasUnlockedItem = enumParam991;
                            case BagItem(enumParam992):
                                hasUnlockedItem = enumParam992;
                            case __D_Passive:
                                hasUnlockedItem = null;
                            case Consumable(enumParam993):
                                hasUnlockedItem = enumParam993;
                            case PreciousLoot(enumParam994):
                                hasUnlockedItem = enumParam994;
                            case Meta(enumParam995):
                                hasUnlockedItem = enumParam995;
                            case Perk(enumParam996):
                                hasUnlockedItem = enumParam996;
                            case Skin(enumParam997):
                                hasUnlockedItem = enumParam997;
                            case Head(enumParam998):
                                hasUnlockedItem = enumParam998;
                            case Aspect(enumParam999):
                                hasUnlockedItem = enumParam999;
                            case BossRushStatueUnlock(enumParam1000):
                                hasUnlockedItem = enumParam1000;
                        }
                        ii2._itemData = dataItem.byId.get(hasUnlockedItem);
                    }
                    itemData = (cast ii2._itemData);
                    if (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) {
                        var rWeapon: Skill;
                        if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                            rWeapon = this.rWeapon;
                        } else {
                            rWeapon = this.lWeapon;
                        }
                        this.curSkillSelected = rWeapon;
                    } else {
                        var ii3: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                        if (ii3._itemData == null) {
                            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind3: tool.InventItemKind = ii3.kind;
                            switch (kind3) {
                                case Weapon(enumParam1001):
                                    hasUnlockedItem = enumParam1001;
                                case Active(enumParam1002):
                                    hasUnlockedItem = enumParam1002;
                                case Talisman(enumParam1003):
                                    hasUnlockedItem = enumParam1003;
                                case BagItem(enumParam1004):
                                    hasUnlockedItem = enumParam1004;
                                case __D_Passive:
                                    hasUnlockedItem = null;
                                case Consumable(enumParam1005):
                                    hasUnlockedItem = enumParam1005;
                                case PreciousLoot(enumParam1006):
                                    hasUnlockedItem = enumParam1006;
                                case Meta(enumParam1007):
                                    hasUnlockedItem = enumParam1007;
                                case Perk(enumParam1008):
                                    hasUnlockedItem = enumParam1008;
                                case Skin(enumParam1009):
                                    hasUnlockedItem = enumParam1009;
                                case Head(enumParam1010):
                                    hasUnlockedItem = enumParam1010;
                                case Aspect(enumParam1011):
                                    hasUnlockedItem = enumParam1011;
                                case BossRushStatueUnlock(enumParam1012):
                                    hasUnlockedItem = enumParam1012;
                            }
                            ii3._itemData = dataItem2.byId.get(hasUnlockedItem);
                        }
                        itemData2 = (cast ii3._itemData);
                        if (itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3) {
                            var rSkill: Skill;
                            if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                rSkill = this.rSkill;
                            } else {
                                rSkill = this.lSkill;
                            }
                            this.curSkillSelected = rSkill;
                        }
                    }
                } else {
                    var curSkillSelectedIi: tool.InventItem = this.curSkillSelected.ii;
                    var flag: Bool;
                    if (curSkillSelectedIi != null) {
                        if (curSkillSelectedIi._itemData == null) {
                            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind4: tool.InventItemKind = curSkillSelectedIi.kind;
                            switch (kind4) {
                                case Weapon(enumParam1013):
                                    hasUnlockedItem = enumParam1013;
                                case Active(enumParam1014):
                                    hasUnlockedItem = enumParam1014;
                                case Talisman(enumParam1015):
                                    hasUnlockedItem = enumParam1015;
                                case BagItem(enumParam1016):
                                    hasUnlockedItem = enumParam1016;
                                case __D_Passive:
                                    hasUnlockedItem = null;
                                case Consumable(enumParam1017):
                                    hasUnlockedItem = enumParam1017;
                                case PreciousLoot(enumParam1018):
                                    hasUnlockedItem = enumParam1018;
                                case Meta(enumParam1019):
                                    hasUnlockedItem = enumParam1019;
                                case Perk(enumParam1020):
                                    hasUnlockedItem = enumParam1020;
                                case Skin(enumParam1021):
                                    hasUnlockedItem = enumParam1021;
                                case Head(enumParam1022):
                                    hasUnlockedItem = enumParam1022;
                                case Aspect(enumParam1023):
                                    hasUnlockedItem = enumParam1023;
                                case BossRushStatueUnlock(enumParam1024):
                                    hasUnlockedItem = enumParam1024;
                            }
                            curSkillSelectedIi._itemData = dataItem3.byId.get(hasUnlockedItem);
                        }
                        itemData3 = (cast curSkillSelectedIi._itemData);
                        flag = (itemData3.group == 4 || itemData3.group == 5 || itemData3.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                    } else {
                        flag = false;
                    }
                    if (flag) {
                        var arg0CurSkillSelected: Skill = this.curSkillSelected;
                        var rWeapon2: Skill;
                        if (arg0CurSkillSelected == this.lWeapon) {
                            rWeapon2 = this.rWeapon;
                        } else {
                            rWeapon2 = this.lWeapon;
                        }
                        this.curSkillSelected = rWeapon2;
                        var curSkillSelectedIi2: tool.InventItem = this.curSkillSelected.ii;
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
                        var flag2: Bool;
                        if (curSkillSelectedIi2 != null) {
                            if (curSkillSelectedIi2._itemData == null) {
                                var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind5: tool.InventItemKind = curSkillSelectedIi2.kind;
                                switch (kind5) {
                                    case Weapon(enumParam1025):
                                        hasUnlockedItem = enumParam1025;
                                    case Active(enumParam1026):
                                        hasUnlockedItem = enumParam1026;
                                    case Talisman(enumParam1027):
                                        hasUnlockedItem = enumParam1027;
                                    case BagItem(enumParam1028):
                                        hasUnlockedItem = enumParam1028;
                                    case __D_Passive:
                                        hasUnlockedItem = null;
                                    case Consumable(enumParam1029):
                                        hasUnlockedItem = enumParam1029;
                                    case PreciousLoot(enumParam1030):
                                        hasUnlockedItem = enumParam1030;
                                    case Meta(enumParam1031):
                                        hasUnlockedItem = enumParam1031;
                                    case Perk(enumParam1032):
                                        hasUnlockedItem = enumParam1032;
                                    case Skin(enumParam1033):
                                        hasUnlockedItem = enumParam1033;
                                    case Head(enumParam1034):
                                        hasUnlockedItem = enumParam1034;
                                    case Aspect(enumParam1035):
                                        hasUnlockedItem = enumParam1035;
                                    case BossRushStatueUnlock(enumParam1036):
                                        hasUnlockedItem = enumParam1036;
                                }
                                curSkillSelectedIi2._itemData = dataItem4.byId.get(hasUnlockedItem);
                            }
                            itemData4 = (cast curSkillSelectedIi2._itemData);
                            flag2 = (itemData4.group == 4 || itemData4.group == 5 || itemData4.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                        } else {
                            flag2 = false;
                        }
                        if (flag2) {
                            var arg0CurSkillSelected2: Skill = this.curSkillSelected;
                            var rWeapon3: Skill;
                            if (arg0CurSkillSelected2 == this.lWeapon) {
                                rWeapon3 = this.rWeapon;
                            } else {
                                rWeapon3 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon3;
                            var curSkillSelectedIi3: tool.InventItem = this.curSkillSelected.ii;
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
                            var flag3: Bool;
                            if (curSkillSelectedIi3 != null) {
                                if (curSkillSelectedIi3._itemData == null) {
                                    var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind6: tool.InventItemKind = curSkillSelectedIi3.kind;
                                    switch (kind6) {
                                        case Weapon(enumParam1037):
                                            hasUnlockedItem = enumParam1037;
                                        case Active(enumParam1038):
                                            hasUnlockedItem = enumParam1038;
                                        case Talisman(enumParam1039):
                                            hasUnlockedItem = enumParam1039;
                                        case BagItem(enumParam1040):
                                            hasUnlockedItem = enumParam1040;
                                        case __D_Passive:
                                            hasUnlockedItem = null;
                                        case Consumable(enumParam1041):
                                            hasUnlockedItem = enumParam1041;
                                        case PreciousLoot(enumParam1042):
                                            hasUnlockedItem = enumParam1042;
                                        case Meta(enumParam1043):
                                            hasUnlockedItem = enumParam1043;
                                        case Perk(enumParam1044):
                                            hasUnlockedItem = enumParam1044;
                                        case Skin(enumParam1045):
                                            hasUnlockedItem = enumParam1045;
                                        case Head(enumParam1046):
                                            hasUnlockedItem = enumParam1046;
                                        case Aspect(enumParam1047):
                                            hasUnlockedItem = enumParam1047;
                                        case BossRushStatueUnlock(enumParam1048):
                                            hasUnlockedItem = enumParam1048;
                                    }
                                    curSkillSelectedIi3._itemData = dataItem5.byId.get(hasUnlockedItem);
                                }
                                itemData5 = (cast curSkillSelectedIi3._itemData);
                                flag3 = (itemData5.group == 4 || itemData5.group == 5 || itemData5.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var arg0CurSkillSelected3: Skill = this.curSkillSelected;
                                var rWeapon4: Skill;
                                if (arg0CurSkillSelected3 == this.lWeapon) {
                                    rWeapon4 = this.rWeapon;
                                } else {
                                    rWeapon4 = this.lWeapon;
                                }
                                this.curSkillSelected = rWeapon4;
                                this.onReset();
                                this.curSkillSelected = arg0CurSkillSelected3;
                            }
                            if (this.curSkillSelected == null) {
                                info = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                                info2 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                                info3 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                                info4 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                                var get2: String = Lang.t.get("Retour", null);
                                nativeArray = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                nativeArray[0] = cast info;
                                nativeArray[1] = cast info2;
                                nativeArray[2] = cast info3;
                                nativeArray[3] = cast info4;
                                nativeArray[4] = cast { acts: [16], label: get2, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
                            } else {
                                info5 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                                info6 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                                var get3: String = Lang.t.get("Retour", null);
                                nativeArray2 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                nativeArray2[0] = cast info5;
                                nativeArray2[1] = cast info6;
                                nativeArray2[2] = cast { acts: [16], label: get3, cond: (null : (Void -> Bool)) };
                                this.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray2));
                            }
                            this.curSkillSelected = arg0CurSkillSelected2;
                        }
                        if (this.curSkillSelected == null) {
                            info7 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                            info8 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                            info9 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                            info10 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                            var get4: String = Lang.t.get("Retour", null);
                            nativeArray3 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            nativeArray3[0] = cast info7;
                            nativeArray3[1] = cast info8;
                            nativeArray3[2] = cast info9;
                            nativeArray3[3] = cast info10;
                            info11 = { acts: [16], label: { hasUnlockedItem = get4; get4; }, cond: null };
                            nativeArray3[4] = cast info11;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray3));
                        } else {
                            info12 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                            info13 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                            var get5: String = Lang.t.get("Retour", null);
                            nativeArray4 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            nativeArray4[0] = cast info12;
                            nativeArray4[1] = cast info13;
                            info14 = { acts: [16], label: { hasUnlockedItem = get5; get5; }, cond: null };
                            nativeArray4[2] = cast info14;
                            this.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray4));
                        }
                        this.curSkillSelected = arg0CurSkillSelected;
                    }
                    this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                    if (this.curSkillSelected == this.lWeapon) {
                        var iiKind2: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind2) {
                            case Weapon(enumParam1049):
                                hasUnlockedItem = enumParam1049;
                            case Active(enumParam1050):
                                hasUnlockedItem = enumParam1050;
                            case Talisman(enumParam1051):
                                hasUnlockedItem = enumParam1051;
                            case BagItem(enumParam1052):
                                hasUnlockedItem = enumParam1052;
                            case __D_Passive:
                                hasUnlockedItem = null;
                            case Consumable(enumParam1053):
                                hasUnlockedItem = enumParam1053;
                            case PreciousLoot(enumParam1054):
                                hasUnlockedItem = enumParam1054;
                            case Meta(enumParam1055):
                                hasUnlockedItem = enumParam1055;
                            case Perk(enumParam1056):
                                hasUnlockedItem = enumParam1056;
                            case Skin(enumParam1057):
                                hasUnlockedItem = enumParam1057;
                            case Head(enumParam1058):
                                hasUnlockedItem = enumParam1058;
                            case Aspect(enumParam1059):
                                hasUnlockedItem = enumParam1059;
                            case BossRushStatueUnlock(enumParam1060):
                                hasUnlockedItem = enumParam1060;
                        }
                        var upgradeLevel: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftWeapon = { id: hasUnlockedItem, forgeLevel: upgradeLevel };
                    }
                    if (this.curSkillSelected == this.rWeapon) {
                        var iiKind3: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind3) {
                            case Weapon(enumParam1061):
                                hasUnlockedItem = enumParam1061;
                            case Active(enumParam1062):
                                hasUnlockedItem = enumParam1062;
                            case Talisman(enumParam1063):
                                hasUnlockedItem = enumParam1063;
                            case BagItem(enumParam1064):
                                hasUnlockedItem = enumParam1064;
                            case __D_Passive:
                                hasUnlockedItem = null;
                            case Consumable(enumParam1065):
                                hasUnlockedItem = enumParam1065;
                            case PreciousLoot(enumParam1066):
                                hasUnlockedItem = enumParam1066;
                            case Meta(enumParam1067):
                                hasUnlockedItem = enumParam1067;
                            case Perk(enumParam1068):
                                hasUnlockedItem = enumParam1068;
                            case Skin(enumParam1069):
                                hasUnlockedItem = enumParam1069;
                            case Head(enumParam1070):
                                hasUnlockedItem = enumParam1070;
                            case Aspect(enumParam1071):
                                hasUnlockedItem = enumParam1071;
                            case BossRushStatueUnlock(enumParam1072):
                                hasUnlockedItem = enumParam1072;
                        }
                        var upgradeLevel2: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightWeapon = { id: hasUnlockedItem, forgeLevel: upgradeLevel2 };
                    }
                    if (this.curSkillSelected == this.lSkill) {
                        var iiKind4: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind4) {
                            case Weapon(enumParam1073):
                                hasUnlockedItem = enumParam1073;
                            case Active(enumParam1074):
                                hasUnlockedItem = enumParam1074;
                            case Talisman(enumParam1075):
                                hasUnlockedItem = enumParam1075;
                            case BagItem(enumParam1076):
                                hasUnlockedItem = enumParam1076;
                            case __D_Passive:
                                hasUnlockedItem = null;
                            case Consumable(enumParam1077):
                                hasUnlockedItem = enumParam1077;
                            case PreciousLoot(enumParam1078):
                                hasUnlockedItem = enumParam1078;
                            case Meta(enumParam1079):
                                hasUnlockedItem = enumParam1079;
                            case Perk(enumParam1080):
                                hasUnlockedItem = enumParam1080;
                            case Skin(enumParam1081):
                                hasUnlockedItem = enumParam1081;
                            case Head(enumParam1082):
                                hasUnlockedItem = enumParam1082;
                            case Aspect(enumParam1083):
                                hasUnlockedItem = enumParam1083;
                            case BossRushStatueUnlock(enumParam1084):
                                hasUnlockedItem = enumParam1084;
                        }
                        var upgradeLevel3: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedLeftSkill = { id: hasUnlockedItem, forgeLevel: upgradeLevel3 };
                    }
                    if (this.curSkillSelected == this.rSkill) {
                        var iiKind5: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                        switch (iiKind5) {
                            case Weapon(enumParam1085):
                                hasUnlockedItem = enumParam1085;
                            case Active(enumParam1086):
                                hasUnlockedItem = enumParam1086;
                            case Talisman(enumParam1087):
                                hasUnlockedItem = enumParam1087;
                            case BagItem(enumParam1088):
                                hasUnlockedItem = enumParam1088;
                            case __D_Passive:
                                hasUnlockedItem = null;
                            case Consumable(enumParam1089):
                                hasUnlockedItem = enumParam1089;
                            case PreciousLoot(enumParam1090):
                                hasUnlockedItem = enumParam1090;
                            case Meta(enumParam1091):
                                hasUnlockedItem = enumParam1091;
                            case Perk(enumParam1092):
                                hasUnlockedItem = enumParam1092;
                            case Skin(enumParam1093):
                                hasUnlockedItem = enumParam1093;
                            case Head(enumParam1094):
                                hasUnlockedItem = enumParam1094;
                            case Aspect(enumParam1095):
                                hasUnlockedItem = enumParam1095;
                            case BossRushStatueUnlock(enumParam1096):
                                hasUnlockedItem = enumParam1096;
                        }
                        var upgradeLevel4: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                        this.cg.cgData.forcedRightSkill = { id: hasUnlockedItem, forgeLevel: upgradeLevel4 };
                    }
                    var ii4: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                    if (ii4._itemData == null) {
                        var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                        var kind7: tool.InventItemKind = ii4.kind;
                        switch (kind7) {
                            case Weapon(enumParam1097):
                                hasUnlockedItem = enumParam1097;
                            case Active(enumParam1098):
                                hasUnlockedItem = enumParam1098;
                            case Talisman(enumParam1099):
                                hasUnlockedItem = enumParam1099;
                            case BagItem(enumParam1100):
                                hasUnlockedItem = enumParam1100;
                            case __D_Passive:
                                hasUnlockedItem = null;
                            case Consumable(enumParam1101):
                                hasUnlockedItem = enumParam1101;
                            case PreciousLoot(enumParam1102):
                                hasUnlockedItem = enumParam1102;
                            case Meta(enumParam1103):
                                hasUnlockedItem = enumParam1103;
                            case Perk(enumParam1104):
                                hasUnlockedItem = enumParam1104;
                            case Skin(enumParam1105):
                                hasUnlockedItem = enumParam1105;
                            case Head(enumParam1106):
                                hasUnlockedItem = enumParam1106;
                            case Aspect(enumParam1107):
                                hasUnlockedItem = enumParam1107;
                            case BossRushStatueUnlock(enumParam1108):
                                hasUnlockedItem = enumParam1108;
                        }
                        ii4._itemData = dataItem6.byId.get(hasUnlockedItem);
                    }
                    itemData6 = (cast ii4._itemData);
                    if ((itemData6.group == 4 || itemData6.group == 5 || itemData6.group == 6) && (ii4.hasTag("DualWeaponBase") || ii4.hasTag("DualWeaponOffhand"))) {
                        var lWeapon: Skill;
                        if (this.curSkillSelected == this.rWeapon) {
                            lWeapon = this.lWeapon;
                        } else {
                            lWeapon = this.rWeapon;
                        }
                        var ii5: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                        var ii6: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                        if (ii6._itemData == null) {
                            var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind8: tool.InventItemKind = ii6.kind;
                            switch (kind8) {
                                case Weapon(enumParam1109):
                                    hasUnlockedItem = enumParam1109;
                                case Active(enumParam1110):
                                    hasUnlockedItem = enumParam1110;
                                case Talisman(enumParam1111):
                                    hasUnlockedItem = enumParam1111;
                                case BagItem(enumParam1112):
                                    hasUnlockedItem = enumParam1112;
                                case __D_Passive:
                                    hasUnlockedItem = null;
                                case Consumable(enumParam1113):
                                    hasUnlockedItem = enumParam1113;
                                case PreciousLoot(enumParam1114):
                                    hasUnlockedItem = enumParam1114;
                                case Meta(enumParam1115):
                                    hasUnlockedItem = enumParam1115;
                                case Perk(enumParam1116):
                                    hasUnlockedItem = enumParam1116;
                                case Skin(enumParam1117):
                                    hasUnlockedItem = enumParam1117;
                                case Head(enumParam1118):
                                    hasUnlockedItem = enumParam1118;
                                case Aspect(enumParam1119):
                                    hasUnlockedItem = enumParam1119;
                                case BossRushStatueUnlock(enumParam1120):
                                    hasUnlockedItem = enumParam1120;
                            }
                            ii6._itemData = dataItem7.byId.get(hasUnlockedItem);
                        }
                        var clone: tool.InventItem = ii5.clone(false, ii6._itemData.commonProps.item);
                        lWeapon.useItem(clone);
                        if (lWeapon == this.lWeapon) {
                            var kind9: tool.InventItemKind = clone.kind;
                            switch (kind9) {
                                case Weapon(enumParam1121):
                                    hasUnlockedItem = enumParam1121;
                                case Active(enumParam1122):
                                    hasUnlockedItem = enumParam1122;
                                case Talisman(enumParam1123):
                                    hasUnlockedItem = enumParam1123;
                                case BagItem(enumParam1124):
                                    hasUnlockedItem = enumParam1124;
                                case __D_Passive:
                                    hasUnlockedItem = null;
                                case Consumable(enumParam1125):
                                    hasUnlockedItem = enumParam1125;
                                case PreciousLoot(enumParam1126):
                                    hasUnlockedItem = enumParam1126;
                                case Meta(enumParam1127):
                                    hasUnlockedItem = enumParam1127;
                                case Perk(enumParam1128):
                                    hasUnlockedItem = enumParam1128;
                                case Skin(enumParam1129):
                                    hasUnlockedItem = enumParam1129;
                                case Head(enumParam1130):
                                    hasUnlockedItem = enumParam1130;
                                case Aspect(enumParam1131):
                                    hasUnlockedItem = enumParam1131;
                                case BossRushStatueUnlock(enumParam1132):
                                    hasUnlockedItem = enumParam1132;
                            }
                            var upgradeLevel5: Int = clone.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: hasUnlockedItem, forgeLevel: upgradeLevel5 };
                        }
                        if (lWeapon == this.rWeapon) {
                            var kind10: tool.InventItemKind = clone.kind;
                            switch (kind10) {
                                case Weapon(enumParam1133):
                                    hasUnlockedItem = enumParam1133;
                                case Active(enumParam1134):
                                    hasUnlockedItem = enumParam1134;
                                case Talisman(enumParam1135):
                                    hasUnlockedItem = enumParam1135;
                                case BagItem(enumParam1136):
                                    hasUnlockedItem = enumParam1136;
                                case __D_Passive:
                                    hasUnlockedItem = null;
                                case Consumable(enumParam1137):
                                    hasUnlockedItem = enumParam1137;
                                case PreciousLoot(enumParam1138):
                                    hasUnlockedItem = enumParam1138;
                                case Meta(enumParam1139):
                                    hasUnlockedItem = enumParam1139;
                                case Perk(enumParam1140):
                                    hasUnlockedItem = enumParam1140;
                                case Skin(enumParam1141):
                                    hasUnlockedItem = enumParam1141;
                                case Head(enumParam1142):
                                    hasUnlockedItem = enumParam1142;
                                case Aspect(enumParam1143):
                                    hasUnlockedItem = enumParam1143;
                                case BossRushStatueUnlock(enumParam1144):
                                    hasUnlockedItem = enumParam1144;
                            }
                            var upgradeLevel6: Int = clone.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: hasUnlockedItem, forgeLevel: upgradeLevel6 };
                        }
                    }
                    this.curSkillSelected = null;
                }
                if (this.curSkillSelected == null) {
                    info15 = { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: null };
                    info16 = { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: null };
                    info17 = { acts: [20], label: Lang.t.get("Tout retirer", null), cond: null };
                    info18 = { acts: [14], label: Lang.t.get("Choisir", null), cond: null };
                    var get6: String = Lang.t.get("Retour", null);
                    nativeArray5 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                    nativeArray5[0] = cast info15;
                    nativeArray5[1] = cast info16;
                    nativeArray5[2] = cast info17;
                    nativeArray5[3] = cast info18;
                    nativeArray5[4] = cast { acts: [16], label: get6, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray5));
                } else {
                    info19 = { acts: [20], label: Lang.t.get("Retirer", null), cond: null };
                    info20 = { acts: [14], label: Lang.t.get("Valider", null), cond: null };
                    var get7: String = Lang.t.get("Retour", null);
                    nativeArray6 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                    nativeArray6[0] = cast info19;
                    nativeArray6[1] = cast info20;
                    nativeArray6[2] = cast { acts: [16], label: get7, cond: (null : (Void -> Bool)) };
                    this.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray6));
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
        this.updateScrollingBox();
        this.selectionSG.set_width(Std.int((this.getItemAt(this.curX, this.curY).f.get_outerWidth() + Std.int(this.get_pixelScale() * 10.0)) / this.get_pixelScale()));
        this.selectionSG.set_height(Std.int((this.getItemAt(this.curX, this.curY).f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0)) / this.get_pixelScale()));
        var pos: h2d.col.Point = Main.ME.localToGlobal(this.getItemAt(this.curX, this.curY).f, cast 0, cast 0);
        var selectionSG4: h2d.ScaleGrid = this.selectionSG;
        var x: Float = pos.x - Std.int(this.get_pixelScale() * 5.0);
        selectionSG4.x = x;
        var selectionSG5: h2d.ScaleGrid = this.selectionSG;
        var y: Float = pos.y - Std.int(this.get_pixelScale() * 5.0);
        selectionSG5.y = y;
        var itemDesc2: NewItemDesc = this.itemDesc;
        var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
        var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
        var enumParam: String;
        switch (iiKind) {
            case Weapon(enumParam154):
                enumParam = enumParam154;
            case Active(enumParam155):
                enumParam = enumParam155;
            case Talisman(enumParam156):
                enumParam = enumParam156;
            case BagItem(enumParam157):
                enumParam = enumParam157;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam158):
                enumParam = enumParam158;
            case PreciousLoot(enumParam159):
                enumParam = enumParam159;
            case Meta(enumParam160):
                enumParam = enumParam160;
            case Perk(enumParam161):
                enumParam = enumParam161;
            case Skin(enumParam162):
                enumParam = enumParam162;
            case Head(enumParam163):
                enumParam = enumParam163;
            case Aspect(enumParam164):
                enumParam = enumParam164;
            case BossRushStatueUnlock(enumParam165):
                enumParam = enumParam165;
        }
        itemDesc2.setItem(userItemMeta.hasUnlockedItem(enumParam) ? this.getItemAt(this.curX, this.curY).ii : null);
        var itemDesc3: NewItemDesc = this.itemDesc;
        var customStageWidth: Int;
        if (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0) {
            customStageWidth = Pkg_libs_Process.CUSTOM_STAGE_WIDTH;
        } else {
            customStageWidth = hxd.Window.getInstance().get_width();
        }
        var x2: Int = Std.int(customStageWidth * 0.5 + Std.int(this.get_pixelScale() * 20.0));
        itemDesc3.x = x2;
        var itemDesc4: NewItemDesc = this.itemDesc;
        itemDesc4.y = this.fbItems.y;
        var equipmentFlow2: h2d.Flow = this.equipmentFlow;
        var x3: Float = this.itemDesc.x + (Std.int(this.itemDesc.wid - this.equipmentFlow.get_outerWidth()) >> 1);
        equipmentFlow2.x = x3;
        var equipmentFlow3: h2d.Flow = this.equipmentFlow;
        var y2: Float = this.itemDesc.y + this.itemDesc.hei + Std.int(this.get_pixelScale() * 50.0);
        equipmentFlow3.y = y2;
    }

    public function updateScrollingBox(): Void {
        var ratio: Float = this.getItemAt(this.curX, this.curY).cy / (this.hei - 1);
        var sliderScroller: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller2: UIBox = this.boxScroller;
        var x: Float = boxScrollerX + (boxScroller2.wid + Std.int(boxScroller2.padH * boxScroller2.get_pixelScale()) * 2 >> 1);
        var boxScrollerY: Float = this.boxScroller.y;
        var boxScroller3: UIBox = this.boxScroller;
        var y2: Float = boxScrollerY + Std.int((boxScroller3.hei + Std.int(boxScroller3.padV * boxScroller3.get_pixelScale()) * 2) * ratio);
        sliderScroller.posChanged = true;
        @:bypassAccessor sliderScroller.x = x;
        sliderScroller.posChanged = true;
        @:bypassAccessor sliderScroller.y = y2;
        if (this.items.length <= 35) {
            var wrapperItem2: h2d.Object = this.wrapperItem;
            var maskHeight: Int = this.mask.height;
            var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
            var y3: Int = Std.int(maskHeight - (bounds.yMax - bounds.yMin)) >> 1;
            wrapperItem2.posChanged = true;
            @:bypassAccessor wrapperItem2.y = y3;
        } else {
            var maskHeight2: Int = this.mask.height;
            var bounds2: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
            var minY: Int = Std.int(maskHeight2 - (bounds2.yMax - bounds2.yMin)) - Std.int(this.get_pixelScale() * 5.0);
            var maxY: Int = Std.int(this.get_pixelScale() * 5.0);
            var y: Int = -Std.int(this.getItemAt(this.curX, this.curY).f.y) + Std.int(this.get_pixelScale() * 125.0);
            var wrapperItem3: h2d.Object = this.wrapperItem;
            wrapperItem3.posChanged = true;
            var minY2: Int;
            if (y < minY) {
                minY2 = minY;
            } else {
                if (maxY < y) {
                    minY2 = maxY;
                } else {
                    minY2 = y;
                }
            }
            @:bypassAccessor wrapperItem3.y = minY2;
        }
    }

    public function selectSkill(): Void {
        var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
        var enumParam: String;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        if (ii2._itemData == null) {
            dataItem = Data.item;
            kind = ii2.kind;
            switch (kind) {
                case Weapon(enumParam75):
                    enumParam = enumParam75;
                case Active(enumParam76):
                    enumParam = enumParam76;
                case Talisman(enumParam77):
                    enumParam = enumParam77;
                case BagItem(enumParam78):
                    enumParam = enumParam78;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam79):
                    enumParam = enumParam79;
                case PreciousLoot(enumParam80):
                    enumParam = enumParam80;
                case Meta(enumParam81):
                    enumParam = enumParam81;
                case Perk(enumParam82):
                    enumParam = enumParam82;
                case Skin(enumParam83):
                    enumParam = enumParam83;
                case Head(enumParam84):
                    enumParam = enumParam84;
                case Aspect(enumParam85):
                    enumParam = enumParam85;
                case BossRushStatueUnlock(enumParam86):
                    enumParam = enumParam86;
            }
            ii2._itemData = dataItem.byId.get(enumParam);
        }
        var itemData = ii2._itemData;
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            var ii3: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii3._itemData == null) {
                dataItem = Data.item;
                kind = ii3.kind;
                switch (kind) {
                    case Weapon(enumParam87):
                        enumParam = enumParam87;
                    case Active(enumParam88):
                        enumParam = enumParam88;
                    case Talisman(enumParam89):
                        enumParam = enumParam89;
                    case BagItem(enumParam90):
                        enumParam = enumParam90;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam91):
                        enumParam = enumParam91;
                    case PreciousLoot(enumParam92):
                        enumParam = enumParam92;
                    case Meta(enumParam93):
                        enumParam = enumParam93;
                    case Perk(enumParam94):
                        enumParam = enumParam94;
                    case Skin(enumParam95):
                        enumParam = enumParam95;
                    case Head(enumParam96):
                        enumParam = enumParam96;
                    case Aspect(enumParam97):
                        enumParam = enumParam97;
                    case BossRushStatueUnlock(enumParam98):
                        enumParam = enumParam98;
                }
                ii3._itemData = dataItem.byId.get(enumParam);
            }
            var itemData2 = ii3._itemData;
            if (itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3) {
                this.curSkillSelected = this.curSkillSelected == this.lSkill ? this.rSkill : this.lSkill;
            }
        } else {
            this.curSkillSelected = this.curSkillSelected == this.lWeapon ? this.rWeapon : this.lWeapon;
        }
    }

    public function onReset(): Void {
        var enumParam: String;
        var flag: Bool;
        var rWeapon: Skill;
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
                        enumParam = enumParam221;
                    case Active(enumParam222):
                        enumParam = enumParam222;
                    case Talisman(enumParam223):
                        enumParam = enumParam223;
                    case BagItem(enumParam224):
                        enumParam = enumParam224;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam225):
                        enumParam = enumParam225;
                    case PreciousLoot(enumParam226):
                        enumParam = enumParam226;
                    case Meta(enumParam227):
                        enumParam = enumParam227;
                    case Perk(enumParam228):
                        enumParam = enumParam228;
                    case Skin(enumParam229):
                        enumParam = enumParam229;
                    case Head(enumParam230):
                        enumParam = enumParam230;
                    case Aspect(enumParam231):
                        enumParam = enumParam231;
                    case BossRushStatueUnlock(enumParam232):
                        enumParam = enumParam232;
                }
                ii._itemData = dataItem.byId.get(enumParam);
            }
            var itemData: Rows.ItemRow2 = (cast ii._itemData);
            flag = (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && (ii.hasTag("DualWeaponBase") || ii.hasTag("DualWeaponOffhand"));
        } else {
            flag = false;
        }
        if (flag) {
            var swap: Skill = this.curSkillSelected;
            if (swap == this.lWeapon) {
                rWeapon = this.rWeapon;
            } else {
                rWeapon = this.lWeapon;
            }
            this.curSkillSelected = rWeapon;
            this.onReset();
            this.curSkillSelected = swap;
        }
        if (this.curSkillSelected == null) {
            var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
            nativeArray[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
            nativeArray[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
            nativeArray[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
            nativeArray[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
            nativeArray[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
        } else {
            var nativeArray2: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
            nativeArray2[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
            nativeArray2[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
            nativeArray2[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray2));
        }
    }

    public override function onResize(): Void {
        super.onResize();
        var blackBG2: HSprite = this.blackBG;
        var customStageWidth: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        blackBG2.scaleX = customStageWidth;
        var blackBG3: HSprite = this.blackBG;
        var customStageHeight: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        blackBG3.scaleY = customStageHeight;
        if (this.curSkillSelected == null) {
            var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
            nativeArray[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
            nativeArray[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
            nativeArray[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
            nativeArray[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
            nativeArray[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
        } else {
            var nativeArray2: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }> = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
            nativeArray2[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
            nativeArray2[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
            nativeArray2[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray2));
        }
        this.equipmentFlow.set_horizontalSpacing(Std.int(this.get_pixelScale() * 5.0));
        this.equipmentFlow.reflow();
        var curSkillArrow: HSprite = this.curSkillArrow;
        var pixelScale: Float = this.get_pixelScale();
        curSkillArrow.scaleX = pixelScale;
        curSkillArrow.scaleY = pixelScale;
        var dualSkillArrow: HSprite = this.dualSkillArrow;
        var pixelScale2: Float = this.get_pixelScale();
        dualSkillArrow.scaleX = pixelScale2;
        dualSkillArrow.scaleY = pixelScale2;
        var selectionSG2: h2d.ScaleGrid = this.selectionSG;
        var pixelScale3: Float = this.get_pixelScale();
        selectionSG2.scaleX = pixelScale3;
        selectionSG2.scaleY = pixelScale3;
        for (i in this.items) {
            i.f.reflow();
            var iF: h2d.Flow;
            iF = i.f;
            var x: Float;
            x = (i.cx : Int) * (i.f.get_outerWidth() + Std.int(this.get_pixelScale() * 10.0));
            var y: Float;
            y = (i.cy : Int) * (i.f.get_outerHeight() + Std.int(this.get_pixelScale() * 10.0));
            iF.x = x;
            iF.y = y;
        }
        this.lWeapon.onResize();
        this.rWeapon.onResize();
        this.lSkill.onResize();
        this.rSkill.onResize();
        this.fbItems.set_minWidth(this.fbItems.set_maxWidth(Std.int(this.get_pixelScale() * 200.0)));
        this.fbItems.set_minHeight(this.fbItems.set_maxHeight(Std.int(this.get_pixelScale() * 250.0)));
        this.fbItems.reflow();
        var fbItems2: FlowBox = this.fbItems;
        var customStageWidth2: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var fbItemsBox: UIBox = this.fbItems.box;
        var wid: Int = fbItemsBox.wid;
        var value: Float = fbItemsBox.padH * fbItemsBox.get_pixelScale();
        var x2: Int = Std.int(customStageWidth2 * 0.5 - (wid + Std.int(value) * 2) - Std.int(this.get_pixelScale() * 20.0));
        fbItems2.x = x2;
        var fbItems3: FlowBox = this.fbItems;
        var customStageHeight2: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var fbItemsBox3: UIBox = this.fbItems.box;
        var y2: Int = Std.int(customStageHeight2 - (fbItemsBox3.hei + Std.int(fbItemsBox3.padV * fbItemsBox3.get_pixelScale()) * 2)) >> 1;
        fbItems3.y = y2;
        var fbItemsBox4: UIBox = this.fbItems.box;
        var n: Int = fbItemsBox4.wid + Std.int(fbItemsBox4.padH * fbItemsBox4.get_pixelScale()) * 2;
        var n2: Int = Std.int(this.get_pixelScale() * 20.0);
        this.mask.width = n + n2;
        var fbItemsBox2: UIBox = this.fbItems.box;
        var n3: Int = fbItemsBox2.hei + Std.int(fbItemsBox2.padV * fbItemsBox2.get_pixelScale()) * 2;
        var n4: Int = Std.int(this.get_pixelScale() * 10.0);
        this.mask.height = n3 - n4;
        var mask2: h2d.Mask = this.mask;
        mask2.x = this.fbItems.x;
        var mask3: h2d.Mask = this.mask;
        var y3: Float = this.fbItems.y + Std.int(this.get_pixelScale() * 5.0);
        mask3.y = y3;
        var wrapperItem2: h2d.Object = this.wrapperItem;
        var y4: Int = Std.int(this.get_pixelScale() * 5.0);
        wrapperItem2.y = y4;
        var wrapperItem3: h2d.Object = this.wrapperItem;
        var x3: Int = Std.int(this.get_pixelScale() * 25.0);
        wrapperItem3.x = x3;
        var inter2: h2d.Interactive = this.inter;
        var maskWidth: Int = this.mask.width;
        inter2.width = maskWidth;
        var inter3: h2d.Interactive = this.inter;
        var maskHeight: Int = this.mask.height;
        inter3.height = maskHeight;
        var value2: Float = this.mask.height - Std.int(this.get_pixelScale() * 20.0);
        var bounds: h2d.col.Bounds = this.wrapperItem.getBounds(null, null);
        var value3: Float = bounds.yMax - bounds.yMin;
        var scrollerHeight: Float = (value2 < value3 ? value2 : value3);
        this.boxScroller.onResize(Std.int(this.get_pixelScale() * 10.0), scrollerHeight);
        var boxScroller2: UIBox = this.boxScroller;
        var x4: Float = Std.int(this.get_pixelScale() * 5.0);
        var y5: Int = Std.int(this.mask.height - scrollerHeight) >> 1;
        boxScroller2.x = x4;
        boxScroller2.y = y5;
        var sliderScroller2: HSprite = this.sliderScroller;
        var pixelScale4: Float = this.get_pixelScale();
        sliderScroller2.scaleX = pixelScale4;
        sliderScroller2.scaleY = pixelScale4;
        var sliderScroller3: HSprite = this.sliderScroller;
        var boxScrollerX: Float = this.boxScroller.x;
        var boxScroller3: UIBox = this.boxScroller;
        var x5: Float = boxScrollerX + (boxScroller3.wid + Std.int(boxScroller3.padH * boxScroller3.get_pixelScale()) * 2 >> 1);
        sliderScroller3.x = x5;
        sliderScroller3.y = this.boxScroller.y;
        this.itemDesc.onResize();
        this.selectItem(0, 0);
        this.title.onResize();
        var title3: Text = this.title;
        var customStageWidth3: Int = (Pkg_libs_Process.CUSTOM_STAGE_WIDTH > 0 ? Pkg_libs_Process.CUSTOM_STAGE_WIDTH : hxd.Window.getInstance().get_width());
        var title2: Text = this.title;
        var x6: Float = customStageWidth3 - Std.int(title2.get_textWidth() * title2.scaleX) >> 1;
        var customStageHeight3: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value4: Float = customStageHeight3 * 0.025;
        var value5: Int = Std.int(value4);
        title3.x = x6;
        title3.y = value5;
        this.flowHelp.reflow();
        var flowHelp: h2d.Flow = this.flowHelp;
        var x7: Float = Std.int(this.fbItems.x - this.flowHelp.get_outerWidth()) >> 1;
        var customStageHeight4: Int = (Pkg_libs_Process.CUSTOM_STAGE_HEIGHT > 0 ? Pkg_libs_Process.CUSTOM_STAGE_HEIGHT : hxd.Window.getInstance().get_height());
        var value6: Float = customStageHeight4 - this.flowHelp.get_outerHeight();
        var y6: Int = Std.int(value6) >> 1;
        flowHelp.x = x7;
        flowHelp.y = y6;
    }

    public override function onDispose(): Void {
        super.onDispose();
        this.cg.unblur();
        this.cg.updatePreset();
        this.controller.dispose();
    }

    public override function update(): Void {
        var enumParam: String;
        var nativeArray: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray2: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray3: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray4: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray5: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray6: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray7: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray8: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray9: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray10: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray11: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray12: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray13: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray14: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray15: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray16: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray17: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray18: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray19: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        var nativeArray20: hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>;
        super.update();
        if (this.curSkillSelected == null) {
            var controller2: tool.Controller.ControllerAccess = this.controller;
            var isPressedDir: Bool = controller2.isPressedDir(13);
            if (isPressedDir) {
                this.selectItem(1, 0);
            } else {
                var controller3: tool.Controller.ControllerAccess = this.controller;
                var isPressedDir2: Bool = controller3.isPressedDir(11);
                if (isPressedDir2) {
                    this.selectItem(-1, 0);
                } else {
                    var controller4: tool.Controller.ControllerAccess = this.controller;
                    var isPressedDir3: Bool = controller4.isPressedDir(10);
                    if (isPressedDir3) {
                        this.selectItem(0, -1);
                    } else {
                        var controller5: tool.Controller.ControllerAccess = this.controller;
                        var isPressedDir4: Bool = controller5.isPressedDir(12);
                        if (isPressedDir4) {
                            this.selectItem(0, 1);
                        }
                    }
                }
            }
            var controller9: tool.Controller.ControllerAccess = this.controller;
            var isPressed: Bool = controller9.isPressed(14);
            if (isPressed) {
                var userItemMeta: tool.ItemMetaManager = this.cg.user.itemMeta;
                var enumParam2:String;
                var iiKind: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                switch (iiKind) {
                    case Weapon(var554):
                        enumParam2 = var554;
                        enumParam = var554;
                    case Active(var555):
                        enumParam2 = var555;
                        enumParam = var555;
                    case Talisman(var556):
                        enumParam2 = var556;
                        enumParam = var556;
                    case BagItem(var557):
                        enumParam2 = var557;
                        enumParam = var557;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(var559):
                        enumParam2 = var559;
                        enumParam = var559;
                    case PreciousLoot(var560):
                        enumParam2 = var560;
                        enumParam = var560;
                    case Meta(var561):
                        enumParam2 = var561;
                        enumParam = var561;
                    case Perk(var562):
                        enumParam2 = var562;
                        enumParam = var562;
                    case Skin(var563):
                        enumParam2 = var563;
                        enumParam = var563;
                    case Head(var564):
                        enumParam2 = var564;
                        enumParam = var564;
                    case Aspect(var565):
                        enumParam2 = var565;
                        enumParam = var565;
                    case BossRushStatueUnlock(var566):
                        enumParam2 = var566;
                        enumParam = var566;
                }
                if (!userItemMeta.hasUnlockedItem(enumParam2)) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                } else {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    if (this.curSkillSelected == null) {
                        var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                        if (ii2._itemData == null) {
                            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind2: tool.InventItemKind = ii2.kind;
                            switch (kind2) {
                                case Weapon(enumParam4158):
                                    enumParam = enumParam4158;
                                case Active(enumParam4159):
                                    enumParam = enumParam4159;
                                case Talisman(enumParam4160):
                                    enumParam = enumParam4160;
                                case BagItem(enumParam4161):
                                    enumParam = enumParam4161;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4162):
                                    enumParam = enumParam4162;
                                case PreciousLoot(enumParam4163):
                                    enumParam = enumParam4163;
                                case Meta(enumParam4164):
                                    enumParam = enumParam4164;
                                case Perk(enumParam4165):
                                    enumParam = enumParam4165;
                                case Skin(enumParam4166):
                                    enumParam = enumParam4166;
                                case Head(enumParam4167):
                                    enumParam = enumParam4167;
                                case Aspect(enumParam4168):
                                    enumParam = enumParam4168;
                                case BossRushStatueUnlock(enumParam4169):
                                    enumParam = enumParam4169;
                            }
                            ii2._itemData = dataItem.byId.get(enumParam);
                        }
                        var itemData = ii2._itemData;
                        if (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) {
                            var rWeapon2: Skill;
                            if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                                rWeapon2 = this.rWeapon;
                            } else {
                                rWeapon2 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon2;
                        } else {
                            var ii3: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                            if (ii3._itemData == null) {
                                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind3: tool.InventItemKind = ii3.kind;
                                switch (kind3) {
                                    case Weapon(enumParam4170):
                                        enumParam = enumParam4170;
                                    case Active(enumParam4171):
                                        enumParam = enumParam4171;
                                    case Talisman(enumParam4172):
                                        enumParam = enumParam4172;
                                    case BagItem(enumParam4173):
                                        enumParam = enumParam4173;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4174):
                                        enumParam = enumParam4174;
                                    case PreciousLoot(enumParam4175):
                                        enumParam = enumParam4175;
                                    case Meta(enumParam4176):
                                        enumParam = enumParam4176;
                                    case Perk(enumParam4177):
                                        enumParam = enumParam4177;
                                    case Skin(enumParam4178):
                                        enumParam = enumParam4178;
                                    case Head(enumParam4179):
                                        enumParam = enumParam4179;
                                    case Aspect(enumParam4180):
                                        enumParam = enumParam4180;
                                    case BossRushStatueUnlock(enumParam4181):
                                        enumParam = enumParam4181;
                                }
                                ii3._itemData = dataItem2.byId.get(enumParam);
                            }
                            var itemData2 = ii3._itemData;
                            if (itemData2.group == 0 || itemData2.group == 1 || itemData2.group == 2 || itemData2.group == 3) {
                                var rSkill: Skill;
                                if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                    rSkill = this.rSkill;
                                } else {
                                    rSkill = this.lSkill;
                                }
                                this.curSkillSelected = rSkill;
                            }
                        }
                    } else {
                        var curSkillSelectedIi: tool.InventItem = this.curSkillSelected.ii;
                        var flag: Bool;
                        if (curSkillSelectedIi != null) {
                            if (curSkillSelectedIi._itemData == null) {
                                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind4: tool.InventItemKind = curSkillSelectedIi.kind;
                                switch (kind4) {
                                    case Weapon(enumParam4182):
                                        enumParam = enumParam4182;
                                    case Active(enumParam4183):
                                        enumParam = enumParam4183;
                                    case Talisman(enumParam4184):
                                        enumParam = enumParam4184;
                                    case BagItem(enumParam4185):
                                        enumParam = enumParam4185;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4186):
                                        enumParam = enumParam4186;
                                    case PreciousLoot(enumParam4187):
                                        enumParam = enumParam4187;
                                    case Meta(enumParam4188):
                                        enumParam = enumParam4188;
                                    case Perk(enumParam4189):
                                        enumParam = enumParam4189;
                                    case Skin(enumParam4190):
                                        enumParam = enumParam4190;
                                    case Head(enumParam4191):
                                        enumParam = enumParam4191;
                                    case Aspect(enumParam4192):
                                        enumParam = enumParam4192;
                                    case BossRushStatueUnlock(enumParam4193):
                                        enumParam = enumParam4193;
                                }
                                curSkillSelectedIi._itemData = dataItem3.byId.get(enumParam);
                            }
                            var itemData3 = curSkillSelectedIi._itemData;
                            flag = (itemData3.group == 4 || itemData3.group == 5 || itemData3.group == 6) && (curSkillSelectedIi.hasTag("DualWeaponBase") || curSkillSelectedIi.hasTag("DualWeaponOffhand"));
                        } else {
                            flag = false;
                        }
                        if (flag) {
                            var curSkillSelected2: Skill = this.curSkillSelected;
                            var rWeapon: Skill;
                            if (curSkillSelected2 == this.lWeapon) {
                                rWeapon = this.rWeapon;
                            } else {
                                rWeapon = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon;
                            var curSkillSelectedIi2: tool.InventItem = this.curSkillSelected.ii;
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
                            var flag2: Bool;
                            if (curSkillSelectedIi2 != null) {
                                if (curSkillSelectedIi2._itemData == null) {
                                    var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind5: tool.InventItemKind = curSkillSelectedIi2.kind;
                                    switch (kind5) {
                                        case Weapon(enumParam4194):
                                            enumParam = enumParam4194;
                                        case Active(enumParam4195):
                                            enumParam = enumParam4195;
                                        case Talisman(enumParam4196):
                                            enumParam = enumParam4196;
                                        case BagItem(enumParam4197):
                                            enumParam = enumParam4197;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam4198):
                                            enumParam = enumParam4198;
                                        case PreciousLoot(enumParam4199):
                                            enumParam = enumParam4199;
                                        case Meta(enumParam4200):
                                            enumParam = enumParam4200;
                                        case Perk(enumParam4201):
                                            enumParam = enumParam4201;
                                        case Skin(enumParam4202):
                                            enumParam = enumParam4202;
                                        case Head(enumParam4203):
                                            enumParam = enumParam4203;
                                        case Aspect(enumParam4204):
                                            enumParam = enumParam4204;
                                        case BossRushStatueUnlock(enumParam4205):
                                            enumParam = enumParam4205;
                                    }
                                    curSkillSelectedIi2._itemData = dataItem4.byId.get(enumParam);
                                }
                                var itemData4 = curSkillSelectedIi2._itemData;
                                flag2 = (itemData4.group == 4 || itemData4.group == 5 || itemData4.group == 6) && (curSkillSelectedIi2.hasTag("DualWeaponBase") || curSkillSelectedIi2.hasTag("DualWeaponOffhand"));
                            } else {
                                flag2 = false;
                            }
                            if (flag2) {
                                var curSkillSelected3: Skill = this.curSkillSelected;
                                var rWeapon3: Skill;
                                if (curSkillSelected3 == this.lWeapon) {
                                    rWeapon3 = this.rWeapon;
                                } else {
                                    rWeapon3 = this.lWeapon;
                                }
                                this.curSkillSelected = rWeapon3;
                                var curSkillSelectedIi3: tool.InventItem = this.curSkillSelected.ii;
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
                                var flag3: Bool;
                                if (curSkillSelectedIi3 != null) {
                                    if (curSkillSelectedIi3._itemData == null) {
                                        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind6: tool.InventItemKind = curSkillSelectedIi3.kind;
                                        switch (kind6) {
                                            case Weapon(enumParam4206):
                                                enumParam = enumParam4206;
                                            case Active(enumParam4207):
                                                enumParam = enumParam4207;
                                            case Talisman(enumParam4208):
                                                enumParam = enumParam4208;
                                            case BagItem(enumParam4209):
                                                enumParam = enumParam4209;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam4210):
                                                enumParam = enumParam4210;
                                            case PreciousLoot(enumParam4211):
                                                enumParam = enumParam4211;
                                            case Meta(enumParam4212):
                                                enumParam = enumParam4212;
                                            case Perk(enumParam4213):
                                                enumParam = enumParam4213;
                                            case Skin(enumParam4214):
                                                enumParam = enumParam4214;
                                            case Head(enumParam4215):
                                                enumParam = enumParam4215;
                                            case Aspect(enumParam4216):
                                                enumParam = enumParam4216;
                                            case BossRushStatueUnlock(enumParam4217):
                                                enumParam = enumParam4217;
                                        }
                                        curSkillSelectedIi3._itemData = dataItem5.byId.get(enumParam);
                                    }
                                    var itemData5 = curSkillSelectedIi3._itemData;
                                    flag3 = (itemData5.group == 4 || itemData5.group == 5 || itemData5.group == 6) && (curSkillSelectedIi3.hasTag("DualWeaponBase") || curSkillSelectedIi3.hasTag("DualWeaponOffhand"));
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var curSkillSelected4: Skill = this.curSkillSelected;
                                    var rWeapon4: Skill;
                                    if (curSkillSelected4 == this.lWeapon) {
                                        rWeapon4 = this.rWeapon;
                                    } else {
                                        rWeapon4 = this.lWeapon;
                                    }
                                    this.curSkillSelected = rWeapon4;
                                    this.onReset();
                                    this.curSkillSelected = curSkillSelected4;
                                }
                                if (this.curSkillSelected == null) {
                                    nativeArray = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                    nativeArray[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                    nativeArray[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                    nativeArray[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                    nativeArray[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                    nativeArray[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                    super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray));
                                } else {
                                    nativeArray2 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                    nativeArray2[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                    nativeArray2[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                    nativeArray2[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                    super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray2));
                                }
                                this.curSkillSelected = curSkillSelected3;
                            }
                            if (this.curSkillSelected == null) {
                                nativeArray3 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                nativeArray3[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                nativeArray3[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                nativeArray3[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                nativeArray3[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                nativeArray3[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray3));
                            } else {
                                nativeArray4 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                nativeArray4[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                nativeArray4[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                nativeArray4[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray4));
                            }
                            this.curSkillSelected = curSkillSelected2;
                        }
                        this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                        if (this.curSkillSelected == this.lWeapon) {
                            var iiKind2: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind2) {
                                case Weapon(enumParam4218):
                                    enumParam = enumParam4218;
                                case Active(enumParam4219):
                                    enumParam = enumParam4219;
                                case Talisman(enumParam4220):
                                    enumParam = enumParam4220;
                                case BagItem(enumParam4221):
                                    enumParam = enumParam4221;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4222):
                                    enumParam = enumParam4222;
                                case PreciousLoot(enumParam4223):
                                    enumParam = enumParam4223;
                                case Meta(enumParam4224):
                                    enumParam = enumParam4224;
                                case Perk(enumParam4225):
                                    enumParam = enumParam4225;
                                case Skin(enumParam4226):
                                    enumParam = enumParam4226;
                                case Head(enumParam4227):
                                    enumParam = enumParam4227;
                                case Aspect(enumParam4228):
                                    enumParam = enumParam4228;
                                case BossRushStatueUnlock(enumParam4229):
                                    enumParam = enumParam4229;
                            }
                            var upgradeLevel: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: enumParam, forgeLevel: upgradeLevel };
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            var iiKind3: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind3) {
                                case Weapon(enumParam4230):
                                    enumParam = enumParam4230;
                                case Active(enumParam4231):
                                    enumParam = enumParam4231;
                                case Talisman(enumParam4232):
                                    enumParam = enumParam4232;
                                case BagItem(enumParam4233):
                                    enumParam = enumParam4233;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4234):
                                    enumParam = enumParam4234;
                                case PreciousLoot(enumParam4235):
                                    enumParam = enumParam4235;
                                case Meta(enumParam4236):
                                    enumParam = enumParam4236;
                                case Perk(enumParam4237):
                                    enumParam = enumParam4237;
                                case Skin(enumParam4238):
                                    enumParam = enumParam4238;
                                case Head(enumParam4239):
                                    enumParam = enumParam4239;
                                case Aspect(enumParam4240):
                                    enumParam = enumParam4240;
                                case BossRushStatueUnlock(enumParam4241):
                                    enumParam = enumParam4241;
                            }
                            var upgradeLevel2: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: enumParam, forgeLevel: upgradeLevel2 };
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            var iiKind4: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind4) {
                                case Weapon(enumParam4242):
                                    enumParam = enumParam4242;
                                case Active(enumParam4243):
                                    enumParam = enumParam4243;
                                case Talisman(enumParam4244):
                                    enumParam = enumParam4244;
                                case BagItem(enumParam4245):
                                    enumParam = enumParam4245;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4246):
                                    enumParam = enumParam4246;
                                case PreciousLoot(enumParam4247):
                                    enumParam = enumParam4247;
                                case Meta(enumParam4248):
                                    enumParam = enumParam4248;
                                case Perk(enumParam4249):
                                    enumParam = enumParam4249;
                                case Skin(enumParam4250):
                                    enumParam = enumParam4250;
                                case Head(enumParam4251):
                                    enumParam = enumParam4251;
                                case Aspect(enumParam4252):
                                    enumParam = enumParam4252;
                                case BossRushStatueUnlock(enumParam4253):
                                    enumParam = enumParam4253;
                            }
                            var upgradeLevel3: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftSkill = { id: enumParam, forgeLevel: upgradeLevel3 };
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            var iiKind5: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind5) {
                                case Weapon(enumParam4254):
                                    enumParam = enumParam4254;
                                case Active(enumParam4255):
                                    enumParam = enumParam4255;
                                case Talisman(enumParam4256):
                                    enumParam = enumParam4256;
                                case BagItem(enumParam4257):
                                    enumParam = enumParam4257;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4258):
                                    enumParam = enumParam4258;
                                case PreciousLoot(enumParam4259):
                                    enumParam = enumParam4259;
                                case Meta(enumParam4260):
                                    enumParam = enumParam4260;
                                case Perk(enumParam4261):
                                    enumParam = enumParam4261;
                                case Skin(enumParam4262):
                                    enumParam = enumParam4262;
                                case Head(enumParam4263):
                                    enumParam = enumParam4263;
                                case Aspect(enumParam4264):
                                    enumParam = enumParam4264;
                                case BossRushStatueUnlock(enumParam4265):
                                    enumParam = enumParam4265;
                            }
                            var upgradeLevel4: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightSkill = { id: enumParam, forgeLevel: upgradeLevel4 };
                        }
                        var ii4: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                        if (ii4._itemData == null) {
                            var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind7: tool.InventItemKind = ii4.kind;
                            switch (kind7) {
                                case Weapon(enumParam4266):
                                    enumParam = enumParam4266;
                                case Active(enumParam4267):
                                    enumParam = enumParam4267;
                                case Talisman(enumParam4268):
                                    enumParam = enumParam4268;
                                case BagItem(enumParam4269):
                                    enumParam = enumParam4269;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4270):
                                    enumParam = enumParam4270;
                                case PreciousLoot(enumParam4271):
                                    enumParam = enumParam4271;
                                case Meta(enumParam4272):
                                    enumParam = enumParam4272;
                                case Perk(enumParam4273):
                                    enumParam = enumParam4273;
                                case Skin(enumParam4274):
                                    enumParam = enumParam4274;
                                case Head(enumParam4275):
                                    enumParam = enumParam4275;
                                case Aspect(enumParam4276):
                                    enumParam = enumParam4276;
                                case BossRushStatueUnlock(enumParam4277):
                                    enumParam = enumParam4277;
                            }
                            ii4._itemData = dataItem6.byId.get(enumParam);
                        }
                        var itemData6 = ii4._itemData;
                        if ((itemData6.group == 4 || itemData6.group == 5 || itemData6.group == 6) && (ii4.hasTag("DualWeaponBase") || ii4.hasTag("DualWeaponOffhand"))) {
                            var lWeapon: Skill;
                            if (this.curSkillSelected == this.rWeapon) {
                                lWeapon = this.lWeapon;
                            } else {
                                lWeapon = this.rWeapon;
                            }
                            var ii5: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                            var ii6: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                            if (ii6._itemData == null) {
                                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind8: tool.InventItemKind = ii6.kind;
                                switch (kind8) {
                                    case Weapon(enumParam4278):
                                        enumParam = enumParam4278;
                                    case Active(enumParam4279):
                                        enumParam = enumParam4279;
                                    case Talisman(enumParam4280):
                                        enumParam = enumParam4280;
                                    case BagItem(enumParam4281):
                                        enumParam = enumParam4281;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4282):
                                        enumParam = enumParam4282;
                                    case PreciousLoot(enumParam4283):
                                        enumParam = enumParam4283;
                                    case Meta(enumParam4284):
                                        enumParam = enumParam4284;
                                    case Perk(enumParam4285):
                                        enumParam = enumParam4285;
                                    case Skin(enumParam4286):
                                        enumParam = enumParam4286;
                                    case Head(enumParam4287):
                                        enumParam = enumParam4287;
                                    case Aspect(enumParam4288):
                                        enumParam = enumParam4288;
                                    case BossRushStatueUnlock(enumParam4289):
                                        enumParam = enumParam4289;
                                }
                                ii6._itemData = dataItem7.byId.get(enumParam);
                            }
                            var clone2: tool.InventItem = ii5.clone(false, ii6._itemData.commonProps.item);
                            lWeapon.useItem(clone2);
                            if (lWeapon == this.lWeapon) {
                                var kind9: tool.InventItemKind = clone2.kind;
                                switch (kind9) {
                                    case Weapon(enumParam4290):
                                        enumParam = enumParam4290;
                                    case Active(enumParam4291):
                                        enumParam = enumParam4291;
                                    case Talisman(enumParam4292):
                                        enumParam = enumParam4292;
                                    case BagItem(enumParam4293):
                                        enumParam = enumParam4293;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4294):
                                        enumParam = enumParam4294;
                                    case PreciousLoot(enumParam4295):
                                        enumParam = enumParam4295;
                                    case Meta(enumParam4296):
                                        enumParam = enumParam4296;
                                    case Perk(enumParam4297):
                                        enumParam = enumParam4297;
                                    case Skin(enumParam4298):
                                        enumParam = enumParam4298;
                                    case Head(enumParam4299):
                                        enumParam = enumParam4299;
                                    case Aspect(enumParam4300):
                                        enumParam = enumParam4300;
                                    case BossRushStatueUnlock(enumParam4301):
                                        enumParam = enumParam4301;
                                }
                                var upgradeLevel5: Int = clone2.getUpgradeLevel();
                                this.cg.cgData.forcedLeftWeapon = { id: enumParam, forgeLevel: upgradeLevel5 };
                            }
                            if (lWeapon == this.rWeapon) {
                                var kind10: tool.InventItemKind = clone2.kind;
                                switch (kind10) {
                                    case Weapon(enumParam4302):
                                        enumParam = enumParam4302;
                                    case Active(enumParam4303):
                                        enumParam = enumParam4303;
                                    case Talisman(enumParam4304):
                                        enumParam = enumParam4304;
                                    case BagItem(enumParam4305):
                                        enumParam = enumParam4305;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4306):
                                        enumParam = enumParam4306;
                                    case PreciousLoot(enumParam4307):
                                        enumParam = enumParam4307;
                                    case Meta(enumParam4308):
                                        enumParam = enumParam4308;
                                    case Perk(enumParam4309):
                                        enumParam = enumParam4309;
                                    case Skin(enumParam4310):
                                        enumParam = enumParam4310;
                                    case Head(enumParam4311):
                                        enumParam = enumParam4311;
                                    case Aspect(enumParam4312):
                                        enumParam = enumParam4312;
                                    case BossRushStatueUnlock(enumParam4313):
                                        enumParam = enumParam4313;
                                }
                                var upgradeLevel6: Int = clone2.getUpgradeLevel();
                                this.cg.cgData.forcedRightWeapon = { id: enumParam, forgeLevel: upgradeLevel6 };
                            }
                        }
                        this.curSkillSelected = null;
                    }
                    if (this.curSkillSelected == null) {
                        nativeArray5 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                        nativeArray5[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        nativeArray5[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        nativeArray5[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        nativeArray5[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        nativeArray5[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray5));
                    } else {
                        nativeArray6 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                        nativeArray6[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        nativeArray6[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        nativeArray6[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray6));
                    }
                }
            } else {
                var controller10: tool.Controller.ControllerAccess = this.controller;
                var isPressed2: Bool = controller10.isPressed(21);
                if (isPressed2) {
                    this.curForgeLevel++;
                    if (this.curForgeLevel > 3) {
                        this.curForgeLevel = 0;
                    }
                    this.showGroup();
                    this.onResize();
                } else {
                    var controller11: tool.Controller.ControllerAccess = this.controller;
                    var isPressed3: Bool = controller11.isPressed(20);
                    if (isPressed3) {
                        this.lWeapon.useItem(null);
                        this.rWeapon.useItem(null);
                        this.lSkill.useItem(null);
                        this.rSkill.useItem(null);
                        this.cg.cgData.forcedLeftWeapon = null;
                        this.cg.cgData.forcedRightWeapon = null;
                        this.cg.cgData.forcedLeftSkill = null;
                        this.cg.cgData.forcedRightSkill = null;
                        if (this.curSkillSelected == null) {
                            nativeArray7 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            nativeArray7[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                            nativeArray7[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                            nativeArray7[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                            nativeArray7[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                            nativeArray7[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray7));
                        } else {
                            nativeArray8 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            nativeArray8[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                            nativeArray8[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                            nativeArray8[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray8));
                        }
                    } else {
                        var controller6: tool.Controller.ControllerAccess = this.controller;
                        var isPressed4: Bool = controller6.isPressed(23);
                        if (isPressed4) {
                            var indexOf2: Int = this.arItemGroups.indexOf(this.curGroup, null);
                            this.curGroup = this.arItemGroups[(indexOf2 < this.arItemGroups.length - 1 ? indexOf2 + 1 : 0)];
                            this.showGroup();
                            this.curX = 0;
                            this.curY = 0;
                            this.onResize();
                        } else {
                            var controller7: tool.Controller.ControllerAccess = this.controller;
                            var isPressed5: Bool = controller7.isPressed(22);
                            if (isPressed5) {
                                var indexOf3: Int = this.arItemGroups.indexOf(this.curGroup, null);
                                this.curGroup = this.arItemGroups[indexOf3 > 0 ? indexOf3 - 1 : this.arItemGroups.length - 1];
                                this.showGroup();
                                this.curX = 0;
                                this.curY = 0;
                                this.onResize();
                            } else {
                                var controller8: tool.Controller.ControllerAccess = this.controller;
                                var isPressed6: Bool = controller8.isPressed(16);
                                if (isPressed6) {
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
            var isPressedDir5: Bool = controller12.isPressedDir(13);
            var isPressedDir6: Bool;
            if (!isPressedDir5) {
                var controller13: tool.Controller.ControllerAccess = this.controller;
                isPressedDir6 = controller13.isPressedDir(11);
            } else {
                isPressedDir6 = true;
            }
            if (isPressedDir6) {
                this.selectSkill();
            }
            var controller14: tool.Controller.ControllerAccess = this.controller;
            var isPressed7: Bool = controller14.isPressed(14);
            if (isPressed7) {
                var userItemMeta2: tool.ItemMetaManager = this.cg.user.itemMeta;
                var enumParam2:String;
                var iiKind6: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                switch (iiKind6) {
                    case Weapon(var2425):
                        enumParam2 = var2425;
                        enumParam = var2425;
                    case Active(var2426):
                        enumParam2 = var2426;
                        enumParam = var2426;
                    case Talisman(var2427):
                        enumParam2 = var2427;
                        enumParam = var2427;
                    case BagItem(var2428):
                        enumParam2 = var2428;
                        enumParam = var2428;
                    case __D_Passive:
                        enumParam2 = null;
                    case Consumable(var2430):
                        enumParam2 = var2430;
                        enumParam = var2430;
                    case PreciousLoot(var2431):
                        enumParam2 = var2431;
                        enumParam = var2431;
                    case Meta(var2432):
                        enumParam2 = var2432;
                        enumParam = var2432;
                    case Perk(var2433):
                        enumParam2 = var2433;
                        enumParam = var2433;
                    case Skin(var2434):
                        enumParam2 = var2434;
                        enumParam = var2434;
                    case Head(var2435):
                        enumParam2 = var2435;
                        enumParam = var2435;
                    case Aspect(var2436):
                        enumParam2 = var2436;
                        enumParam = var2436;
                    case BossRushStatueUnlock(var2437):
                        enumParam2 = var2437;
                        enumParam = var2437;
                }
                if (!userItemMeta2.hasUnlockedItem(enumParam2)) {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_error2.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                } else {
                    Audio.ME.playUIEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/ui/menu_click1.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
                    if (this.curSkillSelected == null) {
                        var ii7: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                        if (ii7._itemData == null) {
                            var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind11: tool.InventItemKind = ii7.kind;
                            switch (kind11) {
                                case Weapon(enumParam4314):
                                    enumParam = enumParam4314;
                                case Active(enumParam4315):
                                    enumParam = enumParam4315;
                                case Talisman(enumParam4316):
                                    enumParam = enumParam4316;
                                case BagItem(enumParam4317):
                                    enumParam = enumParam4317;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4318):
                                    enumParam = enumParam4318;
                                case PreciousLoot(enumParam4319):
                                    enumParam = enumParam4319;
                                case Meta(enumParam4320):
                                    enumParam = enumParam4320;
                                case Perk(enumParam4321):
                                    enumParam = enumParam4321;
                                case Skin(enumParam4322):
                                    enumParam = enumParam4322;
                                case Head(enumParam4323):
                                    enumParam = enumParam4323;
                                case Aspect(enumParam4324):
                                    enumParam = enumParam4324;
                                case BossRushStatueUnlock(enumParam4325):
                                    enumParam = enumParam4325;
                            }
                            ii7._itemData = dataItem8.byId.get(enumParam);
                        }
                        var itemData7 = ii7._itemData;
                        if (itemData7.group == 4 || itemData7.group == 5 || itemData7.group == 6) {
                            var rWeapon5: Skill;
                            if (this.lWeapon.ii != null && this.rWeapon.ii == null) {
                                rWeapon5 = this.rWeapon;
                            } else {
                                rWeapon5 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon5;
                        } else {
                            var ii8: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                            if (ii8._itemData == null) {
                                var dataItem9: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind12: tool.InventItemKind = ii8.kind;
                                switch (kind12) {
                                    case Weapon(enumParam4326):
                                        enumParam = enumParam4326;
                                    case Active(enumParam4327):
                                        enumParam = enumParam4327;
                                    case Talisman(enumParam4328):
                                        enumParam = enumParam4328;
                                    case BagItem(enumParam4329):
                                        enumParam = enumParam4329;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4330):
                                        enumParam = enumParam4330;
                                    case PreciousLoot(enumParam4331):
                                        enumParam = enumParam4331;
                                    case Meta(enumParam4332):
                                        enumParam = enumParam4332;
                                    case Perk(enumParam4333):
                                        enumParam = enumParam4333;
                                    case Skin(enumParam4334):
                                        enumParam = enumParam4334;
                                    case Head(enumParam4335):
                                        enumParam = enumParam4335;
                                    case Aspect(enumParam4336):
                                        enumParam = enumParam4336;
                                    case BossRushStatueUnlock(enumParam4337):
                                        enumParam = enumParam4337;
                                }
                                ii8._itemData = dataItem9.byId.get(enumParam);
                            }
                            var itemData8 = ii8._itemData;
                            if (itemData8.group == 0 || itemData8.group == 1 || itemData8.group == 2 || itemData8.group == 3) {
                                var rSkill2: Skill;
                                if (this.lSkill.ii != null && this.rSkill.ii == null) {
                                    rSkill2 = this.rSkill;
                                } else {
                                    rSkill2 = this.lSkill;
                                }
                                this.curSkillSelected = rSkill2;
                            }
                        }
                    } else {
                        var curSkillSelectedIi4: tool.InventItem = this.curSkillSelected.ii;
                        var flag4: Bool;
                        if (curSkillSelectedIi4 != null) {
                            if (curSkillSelectedIi4._itemData == null) {
                                var dataItem10: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind13: tool.InventItemKind = curSkillSelectedIi4.kind;
                                switch (kind13) {
                                    case Weapon(enumParam4338):
                                        enumParam = enumParam4338;
                                    case Active(enumParam4339):
                                        enumParam = enumParam4339;
                                    case Talisman(enumParam4340):
                                        enumParam = enumParam4340;
                                    case BagItem(enumParam4341):
                                        enumParam = enumParam4341;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4342):
                                        enumParam = enumParam4342;
                                    case PreciousLoot(enumParam4343):
                                        enumParam = enumParam4343;
                                    case Meta(enumParam4344):
                                        enumParam = enumParam4344;
                                    case Perk(enumParam4345):
                                        enumParam = enumParam4345;
                                    case Skin(enumParam4346):
                                        enumParam = enumParam4346;
                                    case Head(enumParam4347):
                                        enumParam = enumParam4347;
                                    case Aspect(enumParam4348):
                                        enumParam = enumParam4348;
                                    case BossRushStatueUnlock(enumParam4349):
                                        enumParam = enumParam4349;
                                }
                                curSkillSelectedIi4._itemData = dataItem10.byId.get(enumParam);
                            }
                            var itemData9 = curSkillSelectedIi4._itemData;
                            flag4 = (itemData9.group == 4 || itemData9.group == 5 || itemData9.group == 6) && (curSkillSelectedIi4.hasTag("DualWeaponBase") || curSkillSelectedIi4.hasTag("DualWeaponOffhand"));
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            var curSkillSelected5: Skill = this.curSkillSelected;
                            var rWeapon6: Skill;
                            if (curSkillSelected5 == this.lWeapon) {
                                rWeapon6 = this.rWeapon;
                            } else {
                                rWeapon6 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon6;
                            var curSkillSelectedIi5: tool.InventItem = this.curSkillSelected.ii;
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
                            var flag5: Bool;
                            if (curSkillSelectedIi5 != null) {
                                if (curSkillSelectedIi5._itemData == null) {
                                    var dataItem11: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                    var kind14: tool.InventItemKind = curSkillSelectedIi5.kind;
                                    switch (kind14) {
                                        case Weapon(enumParam4350):
                                            enumParam = enumParam4350;
                                        case Active(enumParam4351):
                                            enumParam = enumParam4351;
                                        case Talisman(enumParam4352):
                                            enumParam = enumParam4352;
                                        case BagItem(enumParam4353):
                                            enumParam = enumParam4353;
                                        case __D_Passive:
                                            enumParam = null;
                                        case Consumable(enumParam4354):
                                            enumParam = enumParam4354;
                                        case PreciousLoot(enumParam4355):
                                            enumParam = enumParam4355;
                                        case Meta(enumParam4356):
                                            enumParam = enumParam4356;
                                        case Perk(enumParam4357):
                                            enumParam = enumParam4357;
                                        case Skin(enumParam4358):
                                            enumParam = enumParam4358;
                                        case Head(enumParam4359):
                                            enumParam = enumParam4359;
                                        case Aspect(enumParam4360):
                                            enumParam = enumParam4360;
                                        case BossRushStatueUnlock(enumParam4361):
                                            enumParam = enumParam4361;
                                    }
                                    curSkillSelectedIi5._itemData = dataItem11.byId.get(enumParam);
                                }
                                var itemData10 = curSkillSelectedIi5._itemData;
                                flag5 = (itemData10.group == 4 || itemData10.group == 5 || itemData10.group == 6) && (curSkillSelectedIi5.hasTag("DualWeaponBase") || curSkillSelectedIi5.hasTag("DualWeaponOffhand"));
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var curSkillSelected6: Skill = this.curSkillSelected;
                                var rWeapon7: Skill;
                                if (curSkillSelected6 == this.lWeapon) {
                                    rWeapon7 = this.rWeapon;
                                } else {
                                    rWeapon7 = this.lWeapon;
                                }
                                this.curSkillSelected = rWeapon7;
                                var curSkillSelectedIi6: tool.InventItem = this.curSkillSelected.ii;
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
                                var flag6: Bool;
                                if (curSkillSelectedIi6 != null) {
                                    if (curSkillSelectedIi6._itemData == null) {
                                        var dataItem12: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                        var kind15: tool.InventItemKind = curSkillSelectedIi6.kind;
                                        switch (kind15) {
                                            case Weapon(enumParam4362):
                                                enumParam = enumParam4362;
                                            case Active(enumParam4363):
                                                enumParam = enumParam4363;
                                            case Talisman(enumParam4364):
                                                enumParam = enumParam4364;
                                            case BagItem(enumParam4365):
                                                enumParam = enumParam4365;
                                            case __D_Passive:
                                                enumParam = null;
                                            case Consumable(enumParam4366):
                                                enumParam = enumParam4366;
                                            case PreciousLoot(enumParam4367):
                                                enumParam = enumParam4367;
                                            case Meta(enumParam4368):
                                                enumParam = enumParam4368;
                                            case Perk(enumParam4369):
                                                enumParam = enumParam4369;
                                            case Skin(enumParam4370):
                                                enumParam = enumParam4370;
                                            case Head(enumParam4371):
                                                enumParam = enumParam4371;
                                            case Aspect(enumParam4372):
                                                enumParam = enumParam4372;
                                            case BossRushStatueUnlock(enumParam4373):
                                                enumParam = enumParam4373;
                                        }
                                        curSkillSelectedIi6._itemData = dataItem12.byId.get(enumParam);
                                    }
                                    var itemData11 = curSkillSelectedIi6._itemData;
                                    flag6 = (itemData11.group == 4 || itemData11.group == 5 || itemData11.group == 6) && (curSkillSelectedIi6.hasTag("DualWeaponBase") || curSkillSelectedIi6.hasTag("DualWeaponOffhand"));
                                } else {
                                    flag6 = false;
                                }
                                if (flag6) {
                                    var curSkillSelected7: Skill = this.curSkillSelected;
                                    var rWeapon8: Skill;
                                    if (curSkillSelected7 == this.lWeapon) {
                                        rWeapon8 = this.rWeapon;
                                    } else {
                                        rWeapon8 = this.lWeapon;
                                    }
                                    this.curSkillSelected = rWeapon8;
                                    this.onReset();
                                    this.curSkillSelected = curSkillSelected7;
                                }
                                if (this.curSkillSelected == null) {
                                    nativeArray9 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                    nativeArray9[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                    nativeArray9[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                    nativeArray9[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                    nativeArray9[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                    nativeArray9[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                    super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray9));
                                } else {
                                    nativeArray10 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                    nativeArray10[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                    nativeArray10[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                    nativeArray10[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                    super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray10));
                                }
                                this.curSkillSelected = curSkillSelected6;
                            }
                            if (this.curSkillSelected == null) {
                                nativeArray11 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                                nativeArray11[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                                nativeArray11[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                                nativeArray11[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                                nativeArray11[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                                nativeArray11[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray11));
                            } else {
                                nativeArray12 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                                nativeArray12[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                                nativeArray12[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                                nativeArray12[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                                super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray12));
                            }
                            this.curSkillSelected = curSkillSelected5;
                        }
                        this.curSkillSelected.useItem(this.getItemAt(this.curX, this.curY).ii);
                        if (this.curSkillSelected == this.lWeapon) {
                            var iiKind7: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind7) {
                                case Weapon(enumParam4374):
                                    enumParam = enumParam4374;
                                case Active(enumParam4375):
                                    enumParam = enumParam4375;
                                case Talisman(enumParam4376):
                                    enumParam = enumParam4376;
                                case BagItem(enumParam4377):
                                    enumParam = enumParam4377;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4378):
                                    enumParam = enumParam4378;
                                case PreciousLoot(enumParam4379):
                                    enumParam = enumParam4379;
                                case Meta(enumParam4380):
                                    enumParam = enumParam4380;
                                case Perk(enumParam4381):
                                    enumParam = enumParam4381;
                                case Skin(enumParam4382):
                                    enumParam = enumParam4382;
                                case Head(enumParam4383):
                                    enumParam = enumParam4383;
                                case Aspect(enumParam4384):
                                    enumParam = enumParam4384;
                                case BossRushStatueUnlock(enumParam4385):
                                    enumParam = enumParam4385;
                            }
                            var upgradeLevel7: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftWeapon = { id: enumParam, forgeLevel: upgradeLevel7 };
                        }
                        if (this.curSkillSelected == this.rWeapon) {
                            var iiKind8: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind8) {
                                case Weapon(enumParam4386):
                                    enumParam = enumParam4386;
                                case Active(enumParam4387):
                                    enumParam = enumParam4387;
                                case Talisman(enumParam4388):
                                    enumParam = enumParam4388;
                                case BagItem(enumParam4389):
                                    enumParam = enumParam4389;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4390):
                                    enumParam = enumParam4390;
                                case PreciousLoot(enumParam4391):
                                    enumParam = enumParam4391;
                                case Meta(enumParam4392):
                                    enumParam = enumParam4392;
                                case Perk(enumParam4393):
                                    enumParam = enumParam4393;
                                case Skin(enumParam4394):
                                    enumParam = enumParam4394;
                                case Head(enumParam4395):
                                    enumParam = enumParam4395;
                                case Aspect(enumParam4396):
                                    enumParam = enumParam4396;
                                case BossRushStatueUnlock(enumParam4397):
                                    enumParam = enumParam4397;
                            }
                            var upgradeLevel8: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightWeapon = { id: enumParam, forgeLevel: upgradeLevel8 };
                        }
                        if (this.curSkillSelected == this.lSkill) {
                            var iiKind9: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind9) {
                                case Weapon(enumParam4398):
                                    enumParam = enumParam4398;
                                case Active(enumParam4399):
                                    enumParam = enumParam4399;
                                case Talisman(enumParam4400):
                                    enumParam = enumParam4400;
                                case BagItem(enumParam4401):
                                    enumParam = enumParam4401;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4402):
                                    enumParam = enumParam4402;
                                case PreciousLoot(enumParam4403):
                                    enumParam = enumParam4403;
                                case Meta(enumParam4404):
                                    enumParam = enumParam4404;
                                case Perk(enumParam4405):
                                    enumParam = enumParam4405;
                                case Skin(enumParam4406):
                                    enumParam = enumParam4406;
                                case Head(enumParam4407):
                                    enumParam = enumParam4407;
                                case Aspect(enumParam4408):
                                    enumParam = enumParam4408;
                                case BossRushStatueUnlock(enumParam4409):
                                    enumParam = enumParam4409;
                            }
                            var upgradeLevel9: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedLeftSkill = { id: enumParam, forgeLevel: upgradeLevel9 };
                        }
                        if (this.curSkillSelected == this.rSkill) {
                            var iiKind10: tool.InventItemKind = this.getItemAt(this.curX, this.curY).ii.kind;
                            switch (iiKind10) {
                                case Weapon(enumParam4410):
                                    enumParam = enumParam4410;
                                case Active(enumParam4411):
                                    enumParam = enumParam4411;
                                case Talisman(enumParam4412):
                                    enumParam = enumParam4412;
                                case BagItem(enumParam4413):
                                    enumParam = enumParam4413;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4414):
                                    enumParam = enumParam4414;
                                case PreciousLoot(enumParam4415):
                                    enumParam = enumParam4415;
                                case Meta(enumParam4416):
                                    enumParam = enumParam4416;
                                case Perk(enumParam4417):
                                    enumParam = enumParam4417;
                                case Skin(enumParam4418):
                                    enumParam = enumParam4418;
                                case Head(enumParam4419):
                                    enumParam = enumParam4419;
                                case Aspect(enumParam4420):
                                    enumParam = enumParam4420;
                                case BossRushStatueUnlock(enumParam4421):
                                    enumParam = enumParam4421;
                            }
                            var upgradeLevel10: Int = this.getItemAt(this.curX, this.curY).ii.getUpgradeLevel();
                            this.cg.cgData.forcedRightSkill = { id: enumParam, forgeLevel: upgradeLevel10 };
                        }
                        var ii9: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                        if (ii9._itemData == null) {
                            var dataItem13: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var kind16: tool.InventItemKind = ii9.kind;
                            switch (kind16) {
                                case Weapon(enumParam4422):
                                    enumParam = enumParam4422;
                                case Active(enumParam4423):
                                    enumParam = enumParam4423;
                                case Talisman(enumParam4424):
                                    enumParam = enumParam4424;
                                case BagItem(enumParam4425):
                                    enumParam = enumParam4425;
                                case __D_Passive:
                                    enumParam = null;
                                case Consumable(enumParam4426):
                                    enumParam = enumParam4426;
                                case PreciousLoot(enumParam4427):
                                    enumParam = enumParam4427;
                                case Meta(enumParam4428):
                                    enumParam = enumParam4428;
                                case Perk(enumParam4429):
                                    enumParam = enumParam4429;
                                case Skin(enumParam4430):
                                    enumParam = enumParam4430;
                                case Head(enumParam4431):
                                    enumParam = enumParam4431;
                                case Aspect(enumParam4432):
                                    enumParam = enumParam4432;
                                case BossRushStatueUnlock(enumParam4433):
                                    enumParam = enumParam4433;
                            }
                            ii9._itemData = dataItem13.byId.get(enumParam);
                        }
                        var itemData12 = ii9._itemData;
                        if ((itemData12.group == 4 || itemData12.group == 5 || itemData12.group == 6) && (ii9.hasTag("DualWeaponBase") || ii9.hasTag("DualWeaponOffhand"))) {
                            var lWeapon2: Skill;
                            if (this.curSkillSelected == this.rWeapon) {
                                lWeapon2 = this.lWeapon;
                            } else {
                                lWeapon2 = this.rWeapon;
                            }
                            var ii10: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                            var ii11: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
                            if (ii11._itemData == null) {
                                var dataItem14: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind17: tool.InventItemKind = ii11.kind;
                                switch (kind17) {
                                    case Weapon(enumParam4434):
                                        enumParam = enumParam4434;
                                    case Active(enumParam4435):
                                        enumParam = enumParam4435;
                                    case Talisman(enumParam4436):
                                        enumParam = enumParam4436;
                                    case BagItem(enumParam4437):
                                        enumParam = enumParam4437;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4438):
                                        enumParam = enumParam4438;
                                    case PreciousLoot(enumParam4439):
                                        enumParam = enumParam4439;
                                    case Meta(enumParam4440):
                                        enumParam = enumParam4440;
                                    case Perk(enumParam4441):
                                        enumParam = enumParam4441;
                                    case Skin(enumParam4442):
                                        enumParam = enumParam4442;
                                    case Head(enumParam4443):
                                        enumParam = enumParam4443;
                                    case Aspect(enumParam4444):
                                        enumParam = enumParam4444;
                                    case BossRushStatueUnlock(enumParam4445):
                                        enumParam = enumParam4445;
                                }
                                ii11._itemData = dataItem14.byId.get(enumParam);
                            }
                            var clone3: tool.InventItem = ii10.clone(false, ii11._itemData.commonProps.item);
                            lWeapon2.useItem(clone3);
                            if (lWeapon2 == this.lWeapon) {
                                var kind18: tool.InventItemKind = clone3.kind;
                                switch (kind18) {
                                    case Weapon(enumParam4446):
                                        enumParam = enumParam4446;
                                    case Active(enumParam4447):
                                        enumParam = enumParam4447;
                                    case Talisman(enumParam4448):
                                        enumParam = enumParam4448;
                                    case BagItem(enumParam4449):
                                        enumParam = enumParam4449;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4450):
                                        enumParam = enumParam4450;
                                    case PreciousLoot(enumParam4451):
                                        enumParam = enumParam4451;
                                    case Meta(enumParam4452):
                                        enumParam = enumParam4452;
                                    case Perk(enumParam4453):
                                        enumParam = enumParam4453;
                                    case Skin(enumParam4454):
                                        enumParam = enumParam4454;
                                    case Head(enumParam4455):
                                        enumParam = enumParam4455;
                                    case Aspect(enumParam4456):
                                        enumParam = enumParam4456;
                                    case BossRushStatueUnlock(enumParam4457):
                                        enumParam = enumParam4457;
                                }
                                var upgradeLevel11: Int = clone3.getUpgradeLevel();
                                this.cg.cgData.forcedLeftWeapon = { id: enumParam, forgeLevel: upgradeLevel11 };
                            }
                            if (lWeapon2 == this.rWeapon) {
                                var kind19: tool.InventItemKind = clone3.kind;
                                switch (kind19) {
                                    case Weapon(enumParam4458):
                                        enumParam = enumParam4458;
                                    case Active(enumParam4459):
                                        enumParam = enumParam4459;
                                    case Talisman(enumParam4460):
                                        enumParam = enumParam4460;
                                    case BagItem(enumParam4461):
                                        enumParam = enumParam4461;
                                    case __D_Passive:
                                        enumParam = null;
                                    case Consumable(enumParam4462):
                                        enumParam = enumParam4462;
                                    case PreciousLoot(enumParam4463):
                                        enumParam = enumParam4463;
                                    case Meta(enumParam4464):
                                        enumParam = enumParam4464;
                                    case Perk(enumParam4465):
                                        enumParam = enumParam4465;
                                    case Skin(enumParam4466):
                                        enumParam = enumParam4466;
                                    case Head(enumParam4467):
                                        enumParam = enumParam4467;
                                    case Aspect(enumParam4468):
                                        enumParam = enumParam4468;
                                    case BossRushStatueUnlock(enumParam4469):
                                        enumParam = enumParam4469;
                                }
                                var upgradeLevel12: Int = clone3.getUpgradeLevel();
                                this.cg.cgData.forcedRightWeapon = { id: enumParam, forgeLevel: upgradeLevel12 };
                            }
                        }
                        this.curSkillSelected = null;
                    }
                    if (this.curSkillSelected == null) {
                        nativeArray13 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                        nativeArray13[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        nativeArray13[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        nativeArray13[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        nativeArray13[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        nativeArray13[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray13));
                    } else {
                        nativeArray14 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                        nativeArray14[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        nativeArray14[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        nativeArray14[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray14));
                    }
                }
            } else {
                var controller15: tool.Controller.ControllerAccess = this.controller;
                var isPressed8: Bool = controller15.isPressed(20);
                if (isPressed8) {
                    var curSkillSelectedIi7: tool.InventItem = this.curSkillSelected.ii;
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
                    var flag7: Bool;
                    if (curSkillSelectedIi7 != null) {
                        if (curSkillSelectedIi7._itemData == null) {
                            var dataItem15: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                            var enumParam2:String;
                            var kind20: tool.InventItemKind = curSkillSelectedIi7.kind;
                            switch (kind20) {
                                case Weapon(enumParam4470):
                                    enumParam2 = enumParam4470;
                                case Active(enumParam4471):
                                    enumParam2 = enumParam4471;
                                case Talisman(enumParam4472):
                                    enumParam2 = enumParam4472;
                                case BagItem(enumParam4473):
                                    enumParam2 = enumParam4473;
                                case __D_Passive:
                                    enumParam2 = null;
                                case Consumable(enumParam4474):
                                    enumParam2 = enumParam4474;
                                case PreciousLoot(enumParam4475):
                                    enumParam2 = enumParam4475;
                                case Meta(enumParam4476):
                                    enumParam2 = enumParam4476;
                                case Perk(enumParam4477):
                                    enumParam2 = enumParam4477;
                                case Skin(enumParam4478):
                                    enumParam2 = enumParam4478;
                                case Head(enumParam4479):
                                    enumParam2 = enumParam4479;
                                case Aspect(enumParam4480):
                                    enumParam2 = enumParam4480;
                                case BossRushStatueUnlock(enumParam4481):
                                    enumParam2 = enumParam4481;
                            }
                            curSkillSelectedIi7._itemData = dataItem15.byId.get(enumParam2);
                        }
                        var itemData13 = curSkillSelectedIi7._itemData;
                        flag7 = (itemData13.group == 4 || itemData13.group == 5 || itemData13.group == 6) && (curSkillSelectedIi7.hasTag("DualWeaponBase") || curSkillSelectedIi7.hasTag("DualWeaponOffhand"));
                    } else {
                        flag7 = false;
                    }
                    if (flag7) {
                        var curSkillSelected8: Skill = this.curSkillSelected;
                        var rWeapon9: Skill;
                        if (curSkillSelected8 == this.lWeapon) {
                            rWeapon9 = this.rWeapon;
                        } else {
                            rWeapon9 = this.lWeapon;
                        }
                        this.curSkillSelected = rWeapon9;
                        var curSkillSelectedIi8: tool.InventItem = this.curSkillSelected.ii;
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
                        var flag8: Bool;
                        if (curSkillSelectedIi8 != null) {
                            if (curSkillSelectedIi8._itemData == null) {
                                var dataItem16: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var enumParam2:String;
                                var kind21: tool.InventItemKind = curSkillSelectedIi8.kind;
                                switch (kind21) {
                                    case Weapon(enumParam4482):
                                        enumParam2 = enumParam4482;
                                    case Active(enumParam4483):
                                        enumParam2 = enumParam4483;
                                    case Talisman(enumParam4484):
                                        enumParam2 = enumParam4484;
                                    case BagItem(enumParam4485):
                                        enumParam2 = enumParam4485;
                                    case __D_Passive:
                                        enumParam2 = null;
                                    case Consumable(enumParam4486):
                                        enumParam2 = enumParam4486;
                                    case PreciousLoot(enumParam4487):
                                        enumParam2 = enumParam4487;
                                    case Meta(enumParam4488):
                                        enumParam2 = enumParam4488;
                                    case Perk(enumParam4489):
                                        enumParam2 = enumParam4489;
                                    case Skin(enumParam4490):
                                        enumParam2 = enumParam4490;
                                    case Head(enumParam4491):
                                        enumParam2 = enumParam4491;
                                    case Aspect(enumParam4492):
                                        enumParam2 = enumParam4492;
                                    case BossRushStatueUnlock(enumParam4493):
                                        enumParam2 = enumParam4493;
                                }
                                curSkillSelectedIi8._itemData = dataItem16.byId.get(enumParam2);
                            }
                            var itemData14 = curSkillSelectedIi8._itemData;
                            flag8 = (itemData14.group == 4 || itemData14.group == 5 || itemData14.group == 6) && (curSkillSelectedIi8.hasTag("DualWeaponBase") || curSkillSelectedIi8.hasTag("DualWeaponOffhand"));
                        } else {
                            flag8 = false;
                        }
                        if (flag8) {
                            var curSkillSelected9: Skill = this.curSkillSelected;
                            var rWeapon10: Skill;
                            if (curSkillSelected9 == this.lWeapon) {
                                rWeapon10 = this.rWeapon;
                            } else {
                                rWeapon10 = this.lWeapon;
                            }
                            this.curSkillSelected = rWeapon10;
                            this.onReset();
                            this.curSkillSelected = curSkillSelected9;
                        }
                        if (this.curSkillSelected == null) {
                            nativeArray15 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            nativeArray15[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                            nativeArray15[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                            nativeArray15[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                            nativeArray15[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                            nativeArray15[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray15));
                        } else {
                            nativeArray16 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            nativeArray16[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                            nativeArray16[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                            nativeArray16[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray16));
                        }
                        this.curSkillSelected = curSkillSelected8;
                    }
                    if (this.curSkillSelected == null) {
                        nativeArray17 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                        nativeArray17[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                        nativeArray17[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                        nativeArray17[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                        nativeArray17[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                        nativeArray17[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray17));
                    } else {
                        nativeArray18 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                        nativeArray18[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                        nativeArray18[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                        nativeArray18[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                        super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray18));
                    }
                } else {
                    var controller16: tool.Controller.ControllerAccess = this.controller;
                    var isPressed9: Bool = controller16.isPressed(16);
                    if (isPressed9) {
                        this.curSkillSelected = null;
                        if (this.curSkillSelected == null) {
                            nativeArray19 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(5);
                            nativeArray19[0] = cast { acts: [22, 23], label: Lang.t.get("Changer de groupe d'objet", null), cond: (null : (Void -> Bool)) };
                            nativeArray19[1] = cast { acts: [21], label: Lang.t.get("Changer la qualité", null), cond: (null : (Void -> Bool)) };
                            nativeArray19[2] = cast { acts: [20], label: Lang.t.get("Tout retirer", null), cond: (null : (Void -> Bool)) };
                            nativeArray19[3] = cast { acts: [14], label: Lang.t.get("Choisir", null), cond: (null : (Void -> Bool)) };
                            nativeArray19[4] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray19));
                        } else {
                            nativeArray20 = new hl.NativeArray<{ var acts: Array<Int>; var cond: (Void -> Bool); var label: String; var onAdd: ((ControlLabel) -> Void); }>(3);
                            nativeArray20[0] = cast { acts: [20], label: Lang.t.get("Retirer", null), cond: (null : (Void -> Bool)) };
                            nativeArray20[1] = cast { acts: [14], label: Lang.t.get("Valider", null), cond: (null : (Void -> Bool)) };
                            nativeArray20[2] = cast { acts: [16], label: Lang.t.get("Retour", null), cond: (null : (Void -> Bool)) };
                            super.createControlLabel(cast hl.types.ArrayObj.alloc(nativeArray20));
                        }
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind: tool.InventItemKind;
        var enumParam: String;
        var flag: Bool;
        var flag2: Bool;
        var otherWeaponSkill: Skill;
        var alpha: Float;
        super.postUpdate();
        this.curSkillArrow.set_visible(this.curSkillSelected != null);
        if (this.curSkillSelected != null) {
            var curSkillArrow: HSprite = this.curSkillArrow;
            var curSkillSelectedX: Float = this.curSkillSelected.x;
            var curSkillSelected: Skill = this.curSkillSelected;
            var value: Float = Skill.ICONBG_SIZE + (curSkillSelected.mainBg == null ? 0 : 2);
            var x: Float = curSkillSelectedX + (Std.int(curSkillSelected.get_pixelScale() * value) >> 1);
            var n: Int = -Std.int(this.get_pixelScale() * 5.0);
            var value2: Float = Math.cos(this.ftime / 10.0);
            var y: Float = n + value2 * Std.int(this.get_pixelScale() * 3.0);
            curSkillArrow.x = x;
            curSkillArrow.y = y;
        }
        var dualSkillArrow3: HSprite = this.dualSkillArrow;
        if (this.curSkillSelected != null) {
            var ii2: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii2._itemData == null) {
                dataItem = Data.item;
                kind = ii2.kind;
                switch (kind) {
                    case Weapon(enumParam190):
                        enumParam = enumParam190;
                    case Active(enumParam191):
                        enumParam = enumParam191;
                    case Talisman(enumParam192):
                        enumParam = enumParam192;
                    case BagItem(enumParam193):
                        enumParam = enumParam193;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam194):
                        enumParam = enumParam194;
                    case PreciousLoot(enumParam195):
                        enumParam = enumParam195;
                    case Meta(enumParam196):
                        enumParam = enumParam196;
                    case Perk(enumParam197):
                        enumParam = enumParam197;
                    case Skin(enumParam198):
                        enumParam = enumParam198;
                    case Head(enumParam199):
                        enumParam = enumParam199;
                    case Aspect(enumParam200):
                        enumParam = enumParam200;
                    case BossRushStatueUnlock(enumParam201):
                        enumParam = enumParam201;
                }
                ii2._itemData = dataItem.byId.get(enumParam);
            }
            var itemData: Rows.ItemRow2 = (cast ii2._itemData);
            flag = (itemData.group == 4 || itemData.group == 5 || itemData.group == 6) && (ii2.hasTag("DualWeaponBase") || ii2.hasTag("DualWeaponOffhand"));
        } else {
            flag = false;
        }
        dualSkillArrow3.set_visible(flag);
        if (this.curSkillSelected != null) {
            var ii3: tool.InventItem = this.getItemAt(this.curX, this.curY).ii;
            if (ii3._itemData == null) {
                dataItem = Data.item;
                kind = ii3.kind;
                switch (kind) {
                    case Weapon(enumParam202):
                        enumParam = enumParam202;
                    case Active(enumParam203):
                        enumParam = enumParam203;
                    case Talisman(enumParam204):
                        enumParam = enumParam204;
                    case BagItem(enumParam205):
                        enumParam = enumParam205;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam206):
                        enumParam = enumParam206;
                    case PreciousLoot(enumParam207):
                        enumParam = enumParam207;
                    case Meta(enumParam208):
                        enumParam = enumParam208;
                    case Perk(enumParam209):
                        enumParam = enumParam209;
                    case Skin(enumParam210):
                        enumParam = enumParam210;
                    case Head(enumParam211):
                        enumParam = enumParam211;
                    case Aspect(enumParam212):
                        enumParam = enumParam212;
                    case BossRushStatueUnlock(enumParam213):
                        enumParam = enumParam213;
                }
                ii3._itemData = dataItem.byId.get(enumParam);
            }
            var itemData2: Rows.ItemRow2 = (cast ii3._itemData);
            flag2 = (itemData2.group == 4 || itemData2.group == 5 || itemData2.group == 6) && (ii3.hasTag("DualWeaponBase") || ii3.hasTag("DualWeaponOffhand"));
        } else {
            flag2 = false;
        }
        if (flag2) {
            if (this.curSkillSelected == this.rWeapon) {
                otherWeaponSkill = this.lWeapon;
            } else {
                otherWeaponSkill = this.rWeapon;
            }
            var dualSkillArrow2: HSprite = this.dualSkillArrow;
            var otherWeaponSkillX: Float = otherWeaponSkill.x;
            var value3: Float = Skill.ICONBG_SIZE + (otherWeaponSkill.mainBg == null ? 0 : 2);
            var x2: Float = otherWeaponSkillX + (Std.int(otherWeaponSkill.get_pixelScale() * value3) >> 1);
            var n2: Int = -Std.int(this.get_pixelScale() * 5.0);
            var value4: Float = Math.cos(this.ftime / 10.0);
            var y2: Float = n2 + value4 * Std.int(this.get_pixelScale() * 3.0);
            dualSkillArrow2.x = x2;
            dualSkillArrow2.y = y2;
        }
        if (this.curSkillSelected != null) {
            alpha = 1.0;
        } else {
            var value5: Float = this.ftime * 0.1;
            var str: String = "co_blinkCursorSpeed";
            var v02: Null<Float> = (cast Data.gui.byId.get(str) : { @:optional var biome: String; @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var v0: Null<Float>; }).v0;
            if (v02 == null) {
                throw "Castle - GUI : there is no float value for " + str;
            }
            alpha = 0.8 + 0.2 * Math.cos(value5 * cast(v02, Float));
        }
        this.selectionSG.alpha = alpha;
    }
}
