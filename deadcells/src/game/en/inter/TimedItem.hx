// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;
class TimedItem extends en.Interactive {
    public static var __eclids: Array<Int> = [20707, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.TimedItem);

    public var item: tool.InventItem;
    public var icon: Icon;
    public var floatCpt: Float;
    public var limitS: Float;
    public var frozenTime: Null<Float>;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, sec: Float) {
        var var15: String = "";
        var var14: String = "";
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var23: Bool;
        this.item = i;
        super(lvl, x, y);
        this.limitS = sec;
        this.floatCpt = 0.0;
        this.hei = 31.200000000000003;
        this.radius = 14.399999999999999;
        super.disableAllPhysics();
        this.xr = 0.5;
        this.yr = 1.0;
        var itemKind: tool.InventItemKind = this.item.kind;
        switch (itemKind) {
            case Weapon(var13):
                var15 = var13;
                var14 = var13;
            case Active(var29):
                var15 = var29;
                var14 = var29;
            case Talisman(var30):
                var15 = var30;
                var14 = var30;
            case BagItem(var31):
                var15 = var31;
                var14 = var31;
            case __D_Passive:
                var14 = null;
            case Consumable(var33):
                var15 = var33;
                var14 = var33;
            case PreciousLoot(var34):
                var15 = var34;
                var14 = var34;
            case Meta(var35):
                var15 = var35;
                var14 = var35;
            case Perk(var36):
                var15 = var36;
                var14 = var36;
            case Skin(var37):
                var15 = var37;
                var14 = var37;
            case Head(var38):
                var15 = var38;
                var14 = var38;
            case Aspect(var39):
                var15 = var39;
                var14 = var39;
            case BossRushStatueUnlock(var40):
                var15 = var40;
                var14 = var40;
        }
        if (var14 != null) {
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                dataItem = Data.item;
                kind2 = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam64):
                        var15 = enumParam64;
                    case Active(enumParam65):
                        var15 = enumParam65;
                    case Talisman(enumParam66):
                        var15 = enumParam66;
                    case BagItem(enumParam67):
                        var15 = enumParam67;
                    case __D_Passive:
                        var15 = null;
                    case Consumable(enumParam68):
                        var15 = enumParam68;
                    case PreciousLoot(enumParam69):
                        var15 = enumParam69;
                    case Meta(enumParam70):
                        var15 = enumParam70;
                    case Perk(enumParam71):
                        var15 = enumParam71;
                    case Skin(enumParam72):
                        var15 = enumParam72;
                    case Head(enumParam73):
                        var15 = enumParam73;
                    case Aspect(enumParam74):
                        var15 = enumParam74;
                    case BossRushStatueUnlock(enumParam75):
                        var15 = enumParam75;
                }
                item2._itemData = dataItem.byId.get(var15);
            }
            var23 = cast(item2._itemData.commonProps.highActivationPriority, Bool);
        } else {
            var23 = false;
        }
        if (var23) {
            this.activationPriority = 10.0;
        } else {
            this.activationPriority = 1.0;
        }
        super.setAffectS(31, 99999.0);
    }

    public override function initGfx(): Void {
        var var17: String = "";
        super.initGfx();
        super.initSprite(Assets.gameElements, "steleWeapon", 0.5, cast 1, null, null, null, null);
        this.spr.blendMode = h2d.BlendMode.None;
        if (this.item != null) {
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(enumParam52):
                    var17 = enumParam52;
                case Active(enumParam53):
                    var17 = enumParam53;
                case Talisman(enumParam54):
                    var17 = enumParam54;
                case BagItem(enumParam55):
                    var17 = enumParam55;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam56):
                    var17 = enumParam56;
                case PreciousLoot(enumParam57):
                    var17 = enumParam57;
                case Meta(enumParam58):
                    var17 = enumParam58;
                case Perk(enumParam59):
                    var17 = enumParam59;
                case Skin(enumParam60):
                    var17 = enumParam60;
                case Head(enumParam61):
                    var17 = enumParam61;
                case Aspect(enumParam62):
                    var17 = enumParam62;
                case BossRushStatueUnlock(enumParam63):
                    var17 = enumParam63;
            }
            this.icon = Icon.createItemIcon(var17, null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
        this.updateRender();
        super.setPermanentLightTip(Lang.t.untranslated(""), null, Direction.Up);
    }

    public function updateRender(): Void {
        var var21: Float;
        var var10: Bool;
        var var24: Bool;
        var var38: Bool;
        var var14: Int;
        var var51: Bool;
        if (this.icon != null) {
            if (this.visible) {
                if (this.frozenTime == null) {
                    var21 = this.limitS - this._level.game.data.gameTimeS;
                    var10 = (var21 < 0.0 ? 0.0 : var21) > 0.0;
                } else {
                    var10 = true;
                }
                var24 = var10 && this.item != null;
            } else {
                var24 = false;
            }
            this.icon.set_visible(var24);
        }
        if (this.frozenTime == null) {
            var var34: Float = this.limitS - this._level.game.data.gameTimeS;
            var38 = (var34 < 0.0 ? 0.0 : var34) > 0.0;
        } else {
            var38 = true;
        }
        if (var38 && this.item != null) {
            var14 = Const.DP_ROOM_MAIN;
        } else {
            var14 = Const.DP_ROOM_BACK;
        }
        this.setDepth(var14);
        if (this.frozenTime == null) {
            var var47: Float = this.limitS - this._level.game.data.gameTimeS;
            var51 = (var47 < 0.0 ? 0.0 : var47) > 0.0;
        } else {
            var51 = true;
        }
        if (!var51 || this.item == null) {
            this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function minimapTracking(): Void {
        var var8: Bool;
        var var20: String = "";
        var var18: h2d.Tile = cast null;
        var var27: String;
        var var26: String = "";
        var var84: String;
        var var93: String;
        var var102: String;
        var var112: String;
        var var121: String;
        var var130: String;
        var var139: String;
        var var148: String;
        var var157: String;
        var var166: String;
        var var175: String;
        super.minimapTracking();
        if (this.frozenTime == null) {
            var var45: Float = this.limitS - this._level.game.data.gameTimeS;
            var8 = (var45 < 0.0 ? 0.0 : var45) > 0.0;
        } else {
            var8 = true;
        }
        if (var8 && this.item != null) {
            var minimap2: MiniMap = HUD.ME.minimap;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var17):
                    var20 = var17;
                    var18 = Assets.getItem(var17);
                case Active(var49):
                    var20 = var49;
                    var18 = Assets.getItem(var49);
                case Talisman(var51):
                    var20 = var51;
                    var18 = Assets.getItem(var51);
                case BagItem(var53):
                    var20 = var53;
                    var18 = Assets.getItem(var53);
                case __D_Passive:
                    var18 = null;
                case Consumable(var56):
                    var20 = var56;
                    var18 = Assets.getItem(var56);
                case PreciousLoot(var58):
                    var20 = var58;
                    var18 = Assets.getItem(var58);
                case Meta(var60):
                    var20 = var60;
                    var18 = Assets.getItem(var60);
                case Perk(var62):
                    var20 = var62;
                    var18 = Assets.getItem(var62);
                case Skin(var64):
                    var20 = var64;
                    var18 = Assets.getItem(var64);
                case Head(var66):
                    var20 = var66;
                    var18 = Assets.getItem(var66);
                case Aspect(var68):
                    var20 = var68;
                    var18 = Assets.getItem(var68);
                case BossRushStatueUnlock(var70):
                    var20 = var70;
                    var18 = Assets.getItem(var70);
            }
            var item2: tool.InventItem = this.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var27 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var27 = "";
                    }
                    var26 = (var20 : LocaleString).add(var27);
                case Active(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var84 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var84 = "";
                    }
                    var26 = (var20 : LocaleString).add(var84);
                case Talisman(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var93 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var93 = "";
                    }
                    var26 = (var20 : LocaleString).add(var93);
                case BagItem(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var102 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var102 = "";
                    }
                    var26 = (var20 : LocaleString).add(var102);
                case __D_Passive:
                    var20 = "";
                    var26 = "";
                case Consumable(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var112 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var112 = "";
                    }
                    var26 = (var20 : LocaleString).add(var112);
                case PreciousLoot(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var121 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var121 = "";
                    }
                    var26 = (var20 : LocaleString).add(var121);
                case Meta(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var130 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var130 = "";
                    }
                    var26 = (var20 : LocaleString).add(var130);
                case Perk(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var139 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var139 = "";
                    }
                    var26 = (var20 : LocaleString).add(var139);
                case Skin(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var148 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var148 = "";
                    }
                    var26 = (var20 : LocaleString).add(var148);
                case Head(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var157 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var157 = "";
                    }
                    var26 = (var20 : LocaleString).add(var157);
                case Aspect(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var166 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var166 = "";
                    }
                    var26 = (var20 : LocaleString).add(var166);
                case BossRushStatueUnlock(_):
                    var20 = item2.getOnlyName(false);
                    if (item2.hasLevels()) {
                        var175 = (" " : LocaleString).add(item2.getNameSuffix());
                    } else {
                        var175 = "";
                    }
                    var26 = (var20 : LocaleString).add(var175);
            }
            var itemKind2: tool.InventItemKind = this.item.kind;
            switch (itemKind2) {
                case Weapon(enumParam194):
                    var20 = enumParam194;
                case Active(enumParam195):
                    var20 = enumParam195;
                case Talisman(enumParam196):
                    var20 = enumParam196;
                case BagItem(enumParam197):
                    var20 = enumParam197;
                case __D_Passive:
                    var20 = null;
                case Consumable(enumParam198):
                    var20 = enumParam198;
                case PreciousLoot(enumParam199):
                    var20 = enumParam199;
                case Meta(enumParam200):
                    var20 = enumParam200;
                case Perk(enumParam201):
                    var20 = enumParam201;
                case Skin(enumParam202):
                    var20 = enumParam202;
                case Head(enumParam203):
                    var20 = enumParam203;
                case Aspect(enumParam204):
                    var20 = enumParam204;
                case BossRushStatueUnlock(enumParam205):
                    var20 = enumParam205;
            }
            minimap2.track(this, null, null, null, null, var18, var26, var20);
        }
    }

    public override function onFocus(): Void {
        var var10: Bool;
        var var14: Null<Int>;
        super.onFocus();
        if (this.item == null && this.frozenTime != null) {
            return;
        }
        if (this.frozenTime == null) {
            var var24: Float = this.limitS - this._level.game.data.gameTimeS;
            var10 = (var24 < 0.0 ? 0.0 : var24) > 0.0;
        } else {
            var10 = true;
        }
        if (var10 && this.item != null) {
            var e: Tooltip = super.createLargeTip(null);
            var item2: tool.InventItem = this.item;
            if (this.item != null && this.item.canBeSold(null) && !this._level.game.isScoring()) {
                var14 = this.item.getSellValue(null);
            } else {
                var14 = null;
            }
            e.newItem(item2, null, var14);
        } else {
            var e1: LightTip = super.createLightTip(null);
            e1.setDelayS(1.0);
            e1.addActivate(GetText.inlineL113(Lang.t, "Examiner", null), null, null);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            if (icon2 != null && icon2.parent != null) {
                icon2.parent.removeChild(icon2);
            }
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var7: LevelMap;
        var var72: LevelMap;
        var byCx: Int;
        var var74: Int;
        var byYr: Float;
        var var12: LevelMap;
        var groundYr: Float;
        var var22: Bool;
        var var98: LevelMap;
        var var100: Int;
        var var101: Int;
        var var116: Bool;
        var var26: Null<Int>;
        var var27: Entity;
        var var31: Bool;
        var var119: LevelMap;
        var cx2: Int;
        var cy2: Int;
        var var151: Bool;
        var var192: Int;
        var var193: Int;
        var var194: Int;
        var var39: Int;
        var var196: LevelMap;
        var var229: LevelMap;
        var var44: Bool;
        var var283: LevelMap;
        var var285: Int;
        var var288: Int;
        var var47: Bool;
        var var48: SpotFlags;
        var var293: Int;
        var var299: LevelMap;
        var var24: LevelMap;
        var var50: Bool;
        var var390: LevelMap;
        var var392: Int;
        var var395: Int;
        var var51: Bool;
        var var400: SpotFlags;
        var var404: Int;
        var var409: Bool;
        var var412: Int;
        var var413: Int;
        var var415: Int;
        var var417: Int;
        var var418: Bool;
        var var419: Int;
        var var420: Int;
        var var421: Int;
        var var422: Int;
        var var424: Int;
        var var428: Int;
        var var55: Int;
        var var56: Int;
        var var429: Bool;
        var var58: Int;
        var var432: LevelMap;
        var wid2: Int;
        var var451: Bool;
        var wid3: Int;
        var var465: LevelMap;
        var var64: Bool;
        var var519: LevelMap;
        var var521: Int;
        var wid4: Int;
        var var524: Int;
        var var66: Bool;
        var var529: SpotFlags;
        var var533: Int;
        var var539: Int;
        var var545: Int;
        var var548: LevelMap;
        var wid5: Int;
        var var570: Bool;
        var wid6: Int;
        var var584: LevelMap;
        var var639: Bool;
        var var641: LevelMap;
        var var643: Int;
        var wid7: Int;
        var var646: Int;
        var var649: Bool;
        var var652: SpotFlags;
        var var656: Int;
        var var662: Int;
        var var666: Int;
        var var667: Int;
        var var668: Int;
        var var669: Int;
        var var67: ((Int, Int) -> Bool);
        var var673: Int;
        var var674: Int;
        var var676: Int;
        var var678: Int;
        var var679: Bool;
        var var680: Int;
        var var681: Int;
        var var682: Int;
        var var683: Int;
        var var687: Int;
        var var691: Int;
        var var692: Int;
        var var693: Int;
        var var694: Bool;
        var var697: Int;
        var var701: Int;
        var var707: Int;
        var var711: Int;
        var var716: LevelMap;
        var var729: Int;
        if (this.item == null && this.frozenTime != null) {
            return false;
        }
        if (super.canBeActivated(by)) {
            if (by._level != null) {
                if (by._level == null) {
                    var7 = null;
                } else {
                    var7 = by._level.map;
                }
                if (var7 != null) {
                    if (by._level == null) {
                        var72 = null;
                    } else {
                        var72 = by._level.map;
                    }
                    byCx = by.cx;
                    var74 = by.cy + 1;
                    if (byCx < 0 || byCx >= var72.wid || var74 < 0 || var74 >= var72.hei || var72.collisions[byCx + var74 * var72.wid] & 1 != 0) {
                        byYr = by.yr;
                        if (by._level == null) {
                            var12 = null;
                        } else {
                            var12 = by._level.map;
                        }
                        groundYr = var12.getGroundYr(by.cx, by.cy, by.xr, by.yr);
                        if (byYr >= groundYr && by.dy == 0.0) {
                            var22 = true;
                        } else {
                            if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                                if (by._level == null) {
                                    var98 = null;
                                } else {
                                    var98 = by._level.map;
                                }
                                var100 = by.cx;
                                var101 = by.cy;
                                var22 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                            } else {
                                var22 = false;
                            }
                        }
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var98 = null;
                            } else {
                                var98 = by._level.map;
                            }
                            var100 = by.cx;
                            var101 = by.cy;
                            var22 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                        } else {
                            var22 = false;
                        }
                    }
                } else {
                    var22 = false;
                }
            } else {
                var22 = false;
            }
        } else {
            var22 = false;
        }
        if (var22) {
            var116 = false;
            var26 = null;
            var27 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var31 = false;
            } else {
                if (by._level == null) {
                    var119 = null;
                } else {
                    var119 = by._level.map;
                }
                cx2 = this.cx;
                cy2 = this.cy;
                var31 = cx2 < 0 || cx2 >= var119.wid || cy2 < 0 || cy2 >= var119.hei || var119.collisions[cx2 + cy2 * var119.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var31) {
            var151 = by.sightCheckCase(this.cx - 1, this.cy, false, null) || by.sightCheckCase(this.cx + 1, this.cy, false, null);
        } else {
            var var160: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
            var var171: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
            var var180: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var191: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (var26 != null) {
                var192 = var160;
                var193 = var171;
                var194 = var180;
                var39 = var191;
                if (by._level == null) {
                    var196 = null;
                } else {
                    var196 = by._level.map;
                }
                if (var160 >= 0 && var160 < var196.wid && var171 >= 0 && var171 < var196.hei) {
                    if (var160 < 0 || var160 >= var196.wid || var171 < 0 || var171 >= var196.hei || var196.collisions[var160 + var171 * var196.wid] & 1 != 0 && var196.collisions[var160 + var171 * var196.wid] & 4 == 0) {
                        if (var116) {
                            if (by._level == null) {
                                var229 = null;
                            } else {
                                var229 = by._level.map;
                            }
                            if (var160 >= 0 && var160 < var229.wid && var171 >= 0 && var171 < var229.hei) {
                                if (var229.collisions[var160 + var171 * var229.wid] & 8 != 0) {
                                    if (var160 < 0 || var160 >= var229.wid || var171 + 1 < 0 || var171 + 1 >= var229.hei || var229.collisions[var160 + (var171 + 1) * var229.wid] & 1 != 0) {
                                        var44 = var160 >= 0 && var160 < var229.wid && var171 - 1 >= 0 && var171 - 1 < var229.hei && var229.collisions[var160 + (var171 - 1) * var229.wid] & 512 != 0;
                                    } else {
                                        var44 = true;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = true;
                    }
                } else {
                    if (var116) {
                        if (by._level == null) {
                            var229 = null;
                        } else {
                            var229 = by._level.map;
                        }
                        if (var160 >= 0 && var160 < var229.wid && var171 >= 0 && var171 < var229.hei) {
                            if (var229.collisions[var160 + var171 * var229.wid] & 8 != 0) {
                                if (var160 < 0 || var160 >= var229.wid || var171 + 1 < 0 || var171 + 1 >= var229.hei || var229.collisions[var160 + (var171 + 1) * var229.wid] & 1 != 0) {
                                    var44 = var160 >= 0 && var160 < var229.wid && var171 - 1 >= 0 && var171 - 1 < var229.hei && var229.collisions[var160 + (var171 - 1) * var229.wid] & 512 != 0;
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else {
                        var44 = false;
                    }
                }
                if (!var44) {
                    if (by._level == null) {
                        var283 = null;
                    } else {
                        var283 = by._level.map;
                    }
                    var285 = cast(var26, Int);
                    var288 = var160 + var171 * var283.wid;
                    if (var288 >= var283.fastSpots.length) {
                        var47 = false;
                    } else {
                        var48 = var283.fastSpots[var288];
                        if (var48 != null) {
                            if (var285 > 31) {
                                var293 = var48.high;
                            } else {
                                var293 = var48.low;
                            }
                            var47 = var293 & 1 << var285 != 0;
                        } else {
                            var47 = false;
                        }
                    }
                } else {
                    var47 = true;
                }
                if (var47) {
                    if (by._level == null) {
                        var299 = null;
                    } else {
                        var299 = by._level.map;
                    }
                    if (var180 >= 0 && var180 < var299.wid && var191 >= 0 && var191 < var299.hei) {
                        if (var180 < 0 || var180 >= var299.wid || var191 < 0 || var191 >= var299.hei || var299.collisions[var180 + var191 * var299.wid] & 1 != 0 && var299.collisions[var180 + var191 * var299.wid] & 4 == 0) {
                            if (var116) {
                                if (by._level == null) {
                                    var24 = null;
                                } else {
                                    var24 = by._level.map;
                                }
                                if (var180 >= 0 && var180 < var24.wid && var191 >= 0 && var191 < var24.hei) {
                                    if (var24.collisions[var180 + var191 * var24.wid] & 8 != 0) {
                                        if (var180 < 0 || var180 >= var24.wid || var191 + 1 < 0 || var191 + 1 >= var24.hei || var24.collisions[var180 + (var191 + 1) * var24.wid] & 1 != 0) {
                                            var50 = var180 >= 0 && var180 < var24.wid && var191 - 1 >= 0 && var191 - 1 < var24.hei && var24.collisions[var180 + (var191 - 1) * var24.wid] & 512 != 0;
                                        } else {
                                            var50 = true;
                                        }
                                    } else {
                                        var50 = false;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = true;
                        }
                    } else {
                        if (var116) {
                            if (by._level == null) {
                                var24 = null;
                            } else {
                                var24 = by._level.map;
                            }
                            if (var180 >= 0 && var180 < var24.wid && var191 >= 0 && var191 < var24.hei) {
                                if (var24.collisions[var180 + var191 * var24.wid] & 8 != 0) {
                                    if (var180 < 0 || var180 >= var24.wid || var191 + 1 < 0 || var191 + 1 >= var24.hei || var24.collisions[var180 + (var191 + 1) * var24.wid] & 1 != 0) {
                                        var50 = var180 >= 0 && var180 < var24.wid && var191 - 1 >= 0 && var191 - 1 < var24.hei && var24.collisions[var180 + (var191 - 1) * var24.wid] & 512 != 0;
                                    } else {
                                        var50 = true;
                                    }
                                } else {
                                    var50 = false;
                                }
                            } else {
                                var50 = false;
                            }
                        } else {
                            var50 = false;
                        }
                    }
                    if (!var50) {
                        if (by._level == null) {
                            var390 = null;
                        } else {
                            var390 = by._level.map;
                        }
                        var392 = cast(var26, Int);
                        var395 = var180 + var191 * var390.wid;
                        if (var395 >= var390.fastSpots.length) {
                            var51 = false;
                        } else {
                            var400 = var390.fastSpots[var395];
                            if (var400 != null) {
                                if (var392 > 31) {
                                    var404 = var400.high;
                                } else {
                                    var404 = var400.low;
                                }
                                var51 = var404 & 1 << var392 != 0;
                            } else {
                                var51 = false;
                            }
                        }
                    } else {
                        var51 = true;
                    }
                    var409 = !var51;
                } else {
                    var409 = true;
                }
                if (var409) {
                    var151 = false;
                } else {
                    var412 = var191 - var171;
                    var413 = var180 - var160;
                    var415 = (var412 < 0 ? -var412 : var412);
                    var417 = (var413 < 0 ? -var413 : var413);
                    var418 = var415 > var417;
                    if (var415 > var417) {
                        var192 = var171;
                        var193 = var160;
                        var194 = var191;
                        var39 = var180;
                    }
                    if (var194 < var192) {
                        var419 = var192;
                        var192 = var194;
                        var194 = var419;
                        var420 = var193;
                        var193 = var39;
                        var39 = var420;
                    }
                    var421 = var194 - var192;
                    var422 = var39 - var193;
                    var424 = Math.floor((var39 - var193 < 0 ? -var422 : var422));
                    var428 = Math.floor(var421 / 2.0);
                    var55 = var193;
                    var56 = (var193 < var39 ? 1 : -1);
                    var429 = true;
                    if (var418) {
                        var58 = var194 + 1;
                        for (var430 in var192...var58) {
                            if (var27._level == null) {
                                var432 = null;
                            } else {
                                var432 = var27._level.map;
                            }
                            if (var55 >= 0 && var55 < var432.wid && var430 >= 0 && var430 < var432.hei) {
                                if (var55 >= 0 && var55 < var432.wid && var430 >= 0 && var430 < var432.hei) {
                                    wid2 = var432.wid;
                                    var451 = var432.collisions[var55 + var430 * var432.wid] & 1 != 0;
                                } else {
                                    var451 = true;
                                }
                                if (var451) {
                                    wid3 = var432.wid;
                                    if (var432.collisions[var55 + var430 * var432.wid] & 4 == 0) {
                                        if (var116) {
                                            if (var27._level == null) {
                                                var465 = null;
                                            } else {
                                                var465 = var27._level.map;
                                            }
                                            if (var55 >= 0 && var55 < var465.wid && var430 >= 0 && var430 < var465.hei) {
                                                if (var465.collisions[var55 + var430 * var465.wid] & 8 != 0) {
                                                    if (var55 < 0 || var55 >= var465.wid || var430 + 1 < 0 || var430 + 1 >= var465.hei || var465.collisions[var55 + (var430 + 1) * var465.wid] & 1 != 0) {
                                                        var64 = var55 >= 0 && var55 < var465.wid && var430 - 1 >= 0 && var430 - 1 < var465.hei && var465.collisions[var55 + (var430 - 1) * var465.wid] & 512 != 0;
                                                    } else {
                                                        var64 = true;
                                                    }
                                                } else {
                                                    var64 = false;
                                                }
                                            } else {
                                                var64 = false;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = true;
                                    }
                                } else {
                                    var64 = true;
                                }
                            } else {
                                if (var116) {
                                    if (var27._level == null) {
                                        var465 = null;
                                    } else {
                                        var465 = var27._level.map;
                                    }
                                    if (var55 >= 0 && var55 < var465.wid && var430 >= 0 && var430 < var465.hei) {
                                        if (var465.collisions[var55 + var430 * var465.wid] & 8 != 0) {
                                            if (var55 < 0 || var55 >= var465.wid || var430 + 1 < 0 || var430 + 1 >= var465.hei || var465.collisions[var55 + (var430 + 1) * var465.wid] & 1 != 0) {
                                                var64 = var55 >= 0 && var55 < var465.wid && var430 - 1 >= 0 && var430 - 1 < var465.hei && var465.collisions[var55 + (var430 - 1) * var465.wid] & 512 != 0;
                                            } else {
                                                var64 = true;
                                            }
                                        } else {
                                            var64 = false;
                                        }
                                    } else {
                                        var64 = false;
                                    }
                                } else {
                                    var64 = false;
                                }
                            }
                            if (!var64) {
                                if (var27._level == null) {
                                    var519 = null;
                                } else {
                                    var519 = var27._level.map;
                                }
                                var521 = cast(var26, Int);
                                wid4 = var519.wid;
                                var524 = var55 + var430 * var519.wid;
                                if (var524 >= var519.fastSpots.length) {
                                    var66 = false;
                                } else {
                                    var529 = var519.fastSpots[var524];
                                    if (var529 != null) {
                                        if (var521 > 31) {
                                            var533 = var529.high;
                                        } else {
                                            var533 = var529.low;
                                        }
                                        var66 = var533 & 1 << var521 != 0;
                                    } else {
                                        var66 = false;
                                    }
                                }
                            } else {
                                var66 = true;
                            }
                            if (!var66) {
                                var429 = false;
                                break;
                            }
                            var539 = var428 - var424;
                            var428 = var539;
                            if (var539 < 0) {
                                var55 += var56;
                                var428 += var421;
                            }
                        }
                    } else {
                        var545 = var194 + 1;
                        for (var546 in var192...var545) {
                            if (var27._level == null) {
                                var548 = null;
                            } else {
                                var548 = var27._level.map;
                            }
                            if (var546 >= 0 && var546 < var548.wid && var55 >= 0 && var55 < var548.hei) {
                                if (var546 >= 0 && var546 < var548.wid && var55 >= 0 && var55 < var548.hei) {
                                    wid5 = var548.wid;
                                    var570 = var548.collisions[var546 + var55 * var548.wid] & 1 != 0;
                                } else {
                                    var570 = true;
                                }
                                if (var570) {
                                    wid6 = var548.wid;
                                    if (var548.collisions[var546 + var55 * var548.wid] & 4 == 0) {
                                        if (var116) {
                                            if (var27._level == null) {
                                                var584 = null;
                                            } else {
                                                var584 = var27._level.map;
                                            }
                                            if (var546 >= 0 && var546 < var584.wid && var55 >= 0 && var55 < var584.hei) {
                                                if (var584.collisions[var546 + var55 * var584.wid] & 8 != 0) {
                                                    if (var546 < 0 || var546 >= var584.wid || var55 + 1 < 0 || var55 + 1 >= var584.hei || var584.collisions[var546 + (var55 + 1) * var584.wid] & 1 != 0) {
                                                        var639 = var546 >= 0 && var546 < var584.wid && var55 - 1 >= 0 && var55 - 1 < var584.hei && var584.collisions[var546 + (var55 - 1) * var584.wid] & 512 != 0;
                                                    } else {
                                                        var639 = true;
                                                    }
                                                } else {
                                                    var639 = false;
                                                }
                                            } else {
                                                var639 = false;
                                            }
                                        } else {
                                            var639 = false;
                                        }
                                    } else {
                                        var639 = true;
                                    }
                                } else {
                                    var639 = true;
                                }
                            } else {
                                if (var116) {
                                    if (var27._level == null) {
                                        var584 = null;
                                    } else {
                                        var584 = var27._level.map;
                                    }
                                    if (var546 >= 0 && var546 < var584.wid && var55 >= 0 && var55 < var584.hei) {
                                        if (var584.collisions[var546 + var55 * var584.wid] & 8 != 0) {
                                            if (var546 < 0 || var546 >= var584.wid || var55 + 1 < 0 || var55 + 1 >= var584.hei || var584.collisions[var546 + (var55 + 1) * var584.wid] & 1 != 0) {
                                                var639 = var546 >= 0 && var546 < var584.wid && var55 - 1 >= 0 && var55 - 1 < var584.hei && var584.collisions[var546 + (var55 - 1) * var584.wid] & 512 != 0;
                                            } else {
                                                var639 = true;
                                            }
                                        } else {
                                            var639 = false;
                                        }
                                    } else {
                                        var639 = false;
                                    }
                                } else {
                                    var639 = false;
                                }
                            }
                            if (!var639) {
                                if (var27._level == null) {
                                    var641 = null;
                                } else {
                                    var641 = var27._level.map;
                                }
                                var643 = cast(var26, Int);
                                wid7 = var641.wid;
                                var646 = var546 + var55 * var641.wid;
                                if (var646 >= var641.fastSpots.length) {
                                    var649 = false;
                                } else {
                                    var652 = var641.fastSpots[var646];
                                    if (var652 != null) {
                                        if (var643 > 31) {
                                            var656 = var652.high;
                                        } else {
                                            var656 = var652.low;
                                        }
                                        var649 = var656 & 1 << var643 != 0;
                                    } else {
                                        var649 = false;
                                    }
                                }
                            } else {
                                var649 = true;
                            }
                            if (!var649) {
                                var429 = false;
                                break;
                            }
                            var662 = var428 - var424;
                            var428 = var662;
                            if (var662 < 0) {
                                var55 += var56;
                                var428 += var421;
                            }
                        }
                    }
                    var151 = var429;
                }
            } else {
                var666 = var160;
                var667 = var171;
                var668 = var180;
                var669 = var191;
                if (var116) {
                    var67 = by.isPositionEmptyWithoutOneWay;
                } else {
                    var67 = by.isPositionEmpty;
                }
                if (var67(var160, var171) && var67(var180, var191)) {
                    var673 = var191 - var171;
                    var674 = var180 - var160;
                    var676 = (var673 < 0 ? -var673 : var673);
                    var678 = (var674 < 0 ? -var674 : var674);
                    var679 = var676 > var678;
                    if (var676 > var678) {
                        var666 = var171;
                        var667 = var160;
                        var668 = var191;
                        var669 = var180;
                    }
                    if (var668 < var666) {
                        var680 = var666;
                        var666 = var668;
                        var668 = var680;
                        var681 = var667;
                        var667 = var669;
                        var669 = var681;
                    }
                    var682 = var668 - var666;
                    var683 = var669 - var667;
                    var687 = Math.floor((var669 - var667 < 0 ? -var683 : var683));
                    var691 = Math.floor(var682 / 2.0);
                    var692 = var667;
                    var693 = (var667 < var669 ? 1 : -1);
                    var694 = true;
                    if (var679) {
                        var697 = var668 + 1;
                        for (var698 in var666...var697) {
                            if (!var67(var692, var698)) {
                                var694 = false;
                                break;
                            }
                            var701 = var691 - var687;
                            var691 = var701;
                            if (var701 < 0) {
                                var692 += var693;
                                var691 += var682;
                            }
                        }
                    } else {
                        var707 = var668 + 1;
                        for (var708 in var666...var707) {
                            if (!var67(var708, var692)) {
                                var694 = false;
                                break;
                            }
                            var711 = var691 - var687;
                            var691 = var711;
                            if (var711 < 0) {
                                var692 += var693;
                                var691 += var682;
                            }
                        }
                    }
                    var151 = var694;
                } else {
                    var151 = false;
                }
            }
        }
        if (!var151) {
            if (this._level == null) {
                var716 = null;
            } else {
                var716 = this._level.map;
            }
        } else {
            return true;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        if (cx3 >= 0 && cx3 < var716.wid && cy3 >= 0 && cy3 < var716.hei) {
            var729 = var716.collisions[cx3 + cy3 * var716.wid];
        } else {
            return true;
        }
        return var729 & 1 != 0;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var10: Bool;
        var _createMoney: ((Int) -> Void);
        var v: Int;
        var stacks: Int;
        var var131: Float;
        var stack: Int;
        var var49: Int;
        var var138: Int;
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var65: Float;
        var var77: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this.frozenTime == null) {
            var var52: Float = this.limitS - this._level.game.data.gameTimeS;
            var10 = (var52 < 0.0 ? 0.0 : var52) > 0.0;
        } else {
            var10 = true;
        }
        if (var10 && this.item != null) {
            if (lp) {
                if (this.item != null && this.item.canBeSold(null) && !this._level.game.isScoring()) {
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_sell.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
                    this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                    _createMoney = (this_) -> {
        var e: en.Loot = en.Loot.create(LootType.MoneyGem(this_), this._level, this.cx, this.cy);
        e.allocateTo(by);
        e.dx = (0.03 + Math.random() * 0.12) * (Std.random(2) * 2 - 1);
        e.dy = -(0.2 + Math.random() * 0.39999999999999997);
        return;
    };
                    v = this.item.getSellValue(null);
                    stacks = (v < 6 ? v : 6);
                    var131 = v / stacks;
                    stack = Const.getIdealMobTier(Std.int((var131 > 0.0 ? var131 + 0.5 : (var131 < 0.0 ? var131 - 0.5 : 0.0))));
                    while (v > 0) {
                        if (v < stack) {
                            var49 = v;
                        } else {
                            var49 = stack;
                        }
                        _createMoney(var49);
                        var138 = v - stack;
                        v = var138;
                        if (var138 <= 0) {
                            break;
                        }
                    }
                    by.onItemRecycling(this.item);
                    super.destroy();
                } else {
                    super.popError(GetText.inlineL113(Lang.t, "Impossible de vendre cet objet.", null), null);
                }
            } else {
                if (!this.item.isUsefulFor(by)) {
                    super.popError(GetText.inlineL113(Lang.t, "Pas utile pour l'instant", null), null);
                } else {
                    by.pickItem(this, this.item, function(ok: Bool) {
        if (ok) {
            this.removeAllAffects(31);
            this.item = null;
            var arg0Icon: Icon = this.icon;
            if (arg0Icon != null && arg0Icon.parent != null) {
                arg0Icon.parent.removeChild(arg0Icon);
            }
            this.icon = null;
            this.updateRender();
        }
    });
                }
            }
            return;
        }
        var var62: String = GetText.inlineL113(Lang.t, "Ce qui se trouvait sur cet autel a disparu il y a ::t::...", { _t: Lang.ftime(this._level.game.data.gameTimeS - this.limitS, true, null) });
        if (by.life > 0 && !by.destroyed) {
            by.say(var62, null, null, null);
            if (by.lastSay != null) {
                byCd = by.cd;
                byCd2 = by.cd;
                get2 = by.cd.fastCheck.get(226492416);
                if (get2 == null) {
                    var65 = 0.0;
                } else {
                    var65 = get2.frames;
                }
                var77 = Math.ffloor(var65 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                get3 = byCd.fastCheck.get(226492416);
                if (get3 == null || !(var77 < get3.frames) || !false) {
                    if (var77 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            byCd.cdList.remove(get3);
                            get3.frames = 0.0;
                            byCd.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var77;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(226492416, var77);
                            byCd.fastCheck.set(226492416, cdInst);
                            byCd.cdList.push(cdInst);
                        }
                    }
                }
                by.lastSay.hideBg();
                by.lastSay.tf.set_textColor(16777215);
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.isOutOfGame) {
            if (this.icon != null) {
                this.icon.set_visible(false);
            }
        } else {
            this.updateRender();
        }
    }

    public override function postUpdate(): Void {
        var var36: Float;
        var var11: Bool;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var21: String = "";
        var item2: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var77: Bool;
        var icon3: Icon;
        var var88: Float;
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.posChanged = true;
            icon2.x = this.spr.x;
            icon2.posChanged = true;
            icon2.y = this.spr.y - 38.0;
            if (this.frozenTime == null) {
                var36 = this.limitS - this._level.game.data.gameTimeS;
                var11 = (var36 < 0.0 ? 0.0 : var36) > 0.0;
            } else {
                var11 = true;
            }
            if (var11 && this.item != null && this.item != null) {
                item3 = this.item;
                if (item3._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item3.kind;
                    switch (kind2) {
                        case Weapon(enumParam102):
                            var21 = enumParam102;
                        case Active(enumParam103):
                            var21 = enumParam103;
                        case Talisman(enumParam104):
                            var21 = enumParam104;
                        case BagItem(enumParam105):
                            var21 = enumParam105;
                        case __D_Passive:
                            var21 = null;
                        case Consumable(enumParam106):
                            var21 = enumParam106;
                        case PreciousLoot(enumParam107):
                            var21 = enumParam107;
                        case Meta(enumParam108):
                            var21 = enumParam108;
                        case Perk(enumParam109):
                            var21 = enumParam109;
                        case Skin(enumParam110):
                            var21 = enumParam110;
                        case Head(enumParam111):
                            var21 = enumParam111;
                        case Aspect(enumParam112):
                            var21 = enumParam112;
                        case BossRushStatueUnlock(enumParam113):
                            var21 = enumParam113;
                    }
                    item3._itemData = dataItem.byId.get(var21);
                }
                if (item3._itemData != null) {
                    item2 = this.item;
                    if (item2._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item2.kind;
                        switch (kind3) {
                            case Weapon(enumParam114):
                                var21 = enumParam114;
                            case Active(enumParam115):
                                var21 = enumParam115;
                            case Talisman(enumParam116):
                                var21 = enumParam116;
                            case BagItem(enumParam117):
                                var21 = enumParam117;
                            case __D_Passive:
                                var21 = null;
                            case Consumable(enumParam118):
                                var21 = enumParam118;
                            case PreciousLoot(enumParam119):
                                var21 = enumParam119;
                            case Meta(enumParam120):
                                var21 = enumParam120;
                            case Perk(enumParam121):
                                var21 = enumParam121;
                            case Skin(enumParam122):
                                var21 = enumParam122;
                            case Head(enumParam123):
                                var21 = enumParam123;
                            case Aspect(enumParam124):
                                var21 = enumParam124;
                            case BossRushStatueUnlock(enumParam125):
                                var21 = enumParam125;
                        }
                        item2._itemData = dataItem2.byId.get(var21);
                    }
                    var77 = item2._itemData.commonProps.disableFloatAnim != true;
                } else {
                    var77 = true;
                }
            } else {
                var77 = false;
            }
            if (var77) {
                icon3 = this.icon;
                var88 = icon3.y + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
                icon3.posChanged = true;
                icon3.y = var88;
                this.floatCpt += super.get_tmod();
            }
            var icon4: Icon = this.icon;
            icon4.posChanged = true;
            icon4.scaleX = this.spr.scaleX;
            var icon5: Icon = this.icon;
            icon5.posChanged = true;
            icon5.scaleY = this.spr.scaleY;
        }
    }

    public override function fixedUpdate(): Void {
        var var2: Bool;
        var var10: User;
        var var16: Bool;
        var var127: Float;
        var var129: Float;
        var cx3: Int;
        var cx2: Float;
        var xr2: Float;
        var var132: Float;
        var eCx: Int;
        var eCx2: Float;
        var eXr: Float;
        var var136: Float;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var140: Float;
        var hei2: Float;
        var var142: Float;
        var eCy: Int;
        var eCy2: Float;
        var eYr: Float;
        var var146: Float;
        var eHei: Float;
        var var148: Float;
        var var37: Bool;
        var var36: LevelMap;
        var eCx3: Int;
        var eCy3: Int;
        var wid2: Int;
        var eCx4: Int;
        var var174: Int;
        var eCy4: Int;
        var var184: Bool;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var193: Int;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var199: Float;
        var hei3: Float;
        var var206: Int;
        var eCx5: Int;
        var eCx6: Float;
        var eXr2: Float;
        var var215: Int;
        var eCy5: Int;
        var eCy6: Float;
        var eYr2: Float;
        var var221: Float;
        var eHei2: Float;
        var var228: Int;
        var var229: Int;
        var var47: Int;
        var var48: Int;
        var var49: Int;
        var var231: LevelMap;
        var wid3: Int;
        var var250: Bool;
        var wid5: Int;
        var var40: LevelMap;
        var var55: Bool;
        var var317: LevelMap;
        var var319: Int;
        var wid6: Int;
        var var322: Int;
        var var57: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var58: SpotFlags;
        var var329: Int;
        var var335: LevelMap;
        var wid7: Int;
        var var357: Bool;
        var wid8: Int;
        var var53: LevelMap;
        var var59: Bool;
        var var426: LevelMap;
        var var428: Int;
        var wid9: Int;
        var var431: Int;
        var var60: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var436: SpotFlags;
        var var440: Int;
        var var445: Bool;
        var var448: Int;
        var var449: Int;
        var var451: Int;
        var var453: Int;
        var var454: Bool;
        var var455: Int;
        var var456: Int;
        var var457: Int;
        var var458: Int;
        var var460: Int;
        var var464: Int;
        var var64: Int;
        var var65: Int;
        var var465: Bool;
        var var67: Int;
        var var468: LevelMap;
        var wid4: Int;
        var var487: Bool;
        var wid10: Int;
        var var501: LevelMap;
        var var73: Bool;
        var var555: LevelMap;
        var var557: Int;
        var wid11: Int;
        var var560: Int;
        var var75: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var565: SpotFlags;
        var var569: Int;
        var var575: Int;
        var var581: Int;
        var var584: LevelMap;
        var wid12: Int;
        var var606: Bool;
        var wid13: Int;
        var var620: LevelMap;
        var var675: Bool;
        var var677: LevelMap;
        var var679: Int;
        var wid14: Int;
        var var682: Int;
        var var685: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var688: SpotFlags;
        var var692: Int;
        var var698: Int;
        var var702: Int;
        var var703: Int;
        var var704: Int;
        var var705: Int;
        var var76: ((Int, Int) -> Bool);
        var var709: Int;
        var var710: Int;
        var var712: Int;
        var var714: Int;
        var var715: Bool;
        var var716: Int;
        var var717: Int;
        var var718: Int;
        var var719: Int;
        var var723: Int;
        var var727: Int;
        var var728: Int;
        var var729: Int;
        var var730: Bool;
        var var733: Int;
        var var737: Int;
        var var743: Int;
        var var747: Int;
        var var752: pr.Level;
        var fx2: Fx;
        var icon2: Icon;
        var iconX: Float;
        var icon3: Icon;
        var var758: pr.Level;
        var game2: pr.Game;
        var data2: tool.GameData;
        var var762: Float;
        var var768: pr.Level;
        var cd2: tool.Cooldown;
        var var802: Float;
        var var806: Bool;
        var var811: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var icon4: Icon;
        super.fixedUpdate();
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
            var2 = this._level.game.data.cgData.numRecycling > 0;
        } else {
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.game.user;
            }
            var2 = var10.itemMeta.canRecycle();
        }
        this.needsLongPress = var2;
        this.permanentLT.offY = -10.0 * this._level.scroller.scaleY;
        if (this.frozenTime == null) {
            var var117: Float = this.limitS - this._level.game.data.gameTimeS;
            var16 = (var117 < 0.0 ? 0.0 : var117) > 0.0;
        } else {
            var16 = true;
        }
        if (var16 && this.item != null && this.frozenTime == null) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                if (e == null) {
                    var127 = 99999.0;
                } else {
                    if (e == null) {
                        var129 = 99999.0;
                    } else {
                        cx3 = this.cx;
                        cx2 = this.cx;
                        xr2 = this.xr;
                        var132 = cx2 + this.xr;
                        eCx = e.cx;
                        eCx2 = e.cx;
                        eXr = e.xr;
                        var136 = var132 - (eCx2 + e.xr);
                        cy2 = this.cy;
                        cy3 = this.cy;
                        yr2 = this.yr;
                        var140 = cy3 + this.yr;
                        hei2 = this.hei;
                        var142 = var140 - 0.020833333333333332 * this.hei;
                        eCy = e.cy;
                        eCy2 = e.cy;
                        eYr = e.yr;
                        var146 = eCy2 + e.yr;
                        eHei = e.hei;
                        var148 = var146 - 0.020833333333333332 * e.hei;
                        var129 = var136 * var136 + (var142 - var148) * (var142 - var148);
                    }
                    var127 = Math.sqrt(var129);
                }
                if (var127 <= 5.0) {
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var37 = false;
                    } else {
                        if (this._level == null) {
                            var36 = null;
                        } else {
                            var36 = this._level.map;
                        }
                        eCx3 = e.cx;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var36.wid && eCy3 >= 0 && eCy3 < var36.hei) {
                            wid2 = var36.wid;
                            var37 = var36.collisions[eCx3 + eCy3 * var36.wid] & 1 != 0;
                        } else {
                            var37 = true;
                        }
                    }
                    if (var37) {
                        eCx4 = e.cx;
                        var174 = e.cx - 1;
                        eCy4 = e.cy;
                        var184 = super.sightCheckCase(var174, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        cx4 = this.cx;
                        cx5 = this.cx;
                        xr3 = this.xr;
                        var193 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        cy4 = this.cy;
                        cy5 = this.cy;
                        yr3 = this.yr;
                        var199 = (cy5 + this.yr) * 24.0;
                        hei3 = this.hei;
                        var206 = Std.int((var199 - this.hei * 0.5) / 24.0);
                        eCx5 = e.cx;
                        eCx6 = e.cx;
                        eXr2 = e.xr;
                        var215 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        eCy5 = e.cy;
                        eCy6 = e.cy;
                        eYr2 = e.yr;
                        var221 = (eCy6 + e.yr) * 24.0;
                        eHei2 = e.hei;
                        var228 = Std.int((var221 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var229 = var193;
                            var47 = var206;
                            var48 = var215;
                            var49 = var228;
                            if (this._level == null) {
                                var231 = null;
                            } else {
                                var231 = this._level.map;
                            }
                            if (var193 >= 0 && var193 < var231.wid && var206 >= 0 && var206 < var231.hei) {
                                if (var193 >= 0 && var193 < var231.wid && var206 >= 0 && var206 < var231.hei) {
                                    wid3 = var231.wid;
                                    var250 = var231.collisions[var193 + var206 * var231.wid] & 1 != 0;
                                } else {
                                    var250 = true;
                                }
                                if (var250) {
                                    wid5 = var231.wid;
                                    if (var231.collisions[var193 + var206 * var231.wid] & 4 == 0) {
                                        if (false) {
                                            if (this._level == null) {
                                                var40 = null;
                                            } else {
                                                var40 = this._level.map;
                                            }
                                            if (var193 >= 0 && var193 < var40.wid && var206 >= 0 && var206 < var40.hei) {
                                                if (var40.collisions[var193 + var206 * var40.wid] & 8 != 0) {
                                                    if (var193 < 0 || var193 >= var40.wid || var206 + 1 < 0 || var206 + 1 >= var40.hei || var40.collisions[var193 + (var206 + 1) * var40.wid] & 1 != 0) {
                                                        var55 = var193 >= 0 && var193 < var40.wid && var206 - 1 >= 0 && var206 - 1 < var40.hei && var40.collisions[var193 + (var206 - 1) * var40.wid] & 512 != 0;
                                                    } else {
                                                        var55 = true;
                                                    }
                                                } else {
                                                    var55 = false;
                                                }
                                            } else {
                                                var55 = false;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = true;
                                    }
                                } else {
                                    var55 = true;
                                }
                            } else {
                                if (false) {
                                    if (this._level == null) {
                                        var40 = null;
                                    } else {
                                        var40 = this._level.map;
                                    }
                                    if (var193 >= 0 && var193 < var40.wid && var206 >= 0 && var206 < var40.hei) {
                                        if (var40.collisions[var193 + var206 * var40.wid] & 8 != 0) {
                                            if (var193 < 0 || var193 >= var40.wid || var206 + 1 < 0 || var206 + 1 >= var40.hei || var40.collisions[var193 + (var206 + 1) * var40.wid] & 1 != 0) {
                                                var55 = var193 >= 0 && var193 < var40.wid && var206 - 1 >= 0 && var206 - 1 < var40.hei && var40.collisions[var193 + (var206 - 1) * var40.wid] & 512 != 0;
                                            } else {
                                                var55 = true;
                                            }
                                        } else {
                                            var55 = false;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = false;
                                }
                            }
                            if (!var55) {
                                if (this._level == null) {
                                    var317 = null;
                                } else {
                                    var317 = this._level.map;
                                }
                                var319 = cast(null, Int);
                                wid6 = var317.wid;
                                var322 = var193 + var206 * var317.wid;
                                if (var322 >= var317.fastSpots.length) {
                                    var57 = false;
                                } else {
                                    fastSpots2 = cast var317.fastSpots;
                                    var58 = var317.fastSpots[var322];
                                    if (var58 != null) {
                                        if (var319 > 31) {
                                            var329 = var58.high;
                                        } else {
                                            var329 = var58.low;
                                        }
                                        var57 = var329 & 1 << var319 != 0;
                                    } else {
                                        var57 = false;
                                    }
                                }
                            } else {
                                var57 = true;
                            }
                            if (var57) {
                                if (this._level == null) {
                                    var335 = null;
                                } else {
                                    var335 = this._level.map;
                                }
                                if (var215 >= 0 && var215 < var335.wid && var228 >= 0 && var228 < var335.hei) {
                                    if (var215 >= 0 && var215 < var335.wid && var228 >= 0 && var228 < var335.hei) {
                                        wid7 = var335.wid;
                                        var357 = var335.collisions[var215 + var228 * var335.wid] & 1 != 0;
                                    } else {
                                        var357 = true;
                                    }
                                    if (var357) {
                                        wid8 = var335.wid;
                                        if (var335.collisions[var215 + var228 * var335.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var53 = null;
                                                } else {
                                                    var53 = this._level.map;
                                                }
                                                if (var215 >= 0 && var215 < var53.wid && var228 >= 0 && var228 < var53.hei) {
                                                    if (var53.collisions[var215 + var228 * var53.wid] & 8 != 0) {
                                                        if (var215 < 0 || var215 >= var53.wid || var228 + 1 < 0 || var228 + 1 >= var53.hei || var53.collisions[var215 + (var228 + 1) * var53.wid] & 1 != 0) {
                                                            var59 = var215 >= 0 && var215 < var53.wid && var228 - 1 >= 0 && var228 - 1 < var53.hei && var53.collisions[var215 + (var228 - 1) * var53.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var53 = null;
                                        } else {
                                            var53 = this._level.map;
                                        }
                                        if (var215 >= 0 && var215 < var53.wid && var228 >= 0 && var228 < var53.hei) {
                                            if (var53.collisions[var215 + var228 * var53.wid] & 8 != 0) {
                                                if (var215 < 0 || var215 >= var53.wid || var228 + 1 < 0 || var228 + 1 >= var53.hei || var53.collisions[var215 + (var228 + 1) * var53.wid] & 1 != 0) {
                                                    var59 = var215 >= 0 && var215 < var53.wid && var228 - 1 >= 0 && var228 - 1 < var53.hei && var53.collisions[var215 + (var228 - 1) * var53.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                if (!var59) {
                                    if (this._level == null) {
                                        var426 = null;
                                    } else {
                                        var426 = this._level.map;
                                    }
                                    var428 = cast(null, Int);
                                    wid9 = var426.wid;
                                    var431 = var215 + var228 * var426.wid;
                                    if (var431 >= var426.fastSpots.length) {
                                        var60 = false;
                                    } else {
                                        fastSpots3 = cast var426.fastSpots;
                                        var436 = var426.fastSpots[var431];
                                        if (var436 != null) {
                                            if (var428 > 31) {
                                                var440 = var436.high;
                                            } else {
                                                var440 = var436.low;
                                            }
                                            var60 = var440 & 1 << var428 != 0;
                                        } else {
                                            var60 = false;
                                        }
                                    }
                                } else {
                                    var60 = true;
                                }
                                var445 = !var60;
                            } else {
                                var445 = true;
                            }
                            if (var445) {
                                var184 = false;
                            } else {
                                var448 = var228 - var206;
                                var449 = var215 - var193;
                                var451 = (var448 < 0 ? -var448 : var448);
                                var453 = (var449 < 0 ? -var449 : var449);
                                var454 = var451 > var453;
                                if (var451 > var453) {
                                    var229 = var206;
                                    var47 = var193;
                                    var48 = var228;
                                    var49 = var215;
                                }
                                if (var48 < var229) {
                                    var455 = var229;
                                    var229 = var48;
                                    var48 = var455;
                                    var456 = var47;
                                    var47 = var49;
                                    var49 = var456;
                                }
                                var457 = var48 - var229;
                                var458 = var49 - var47;
                                var460 = Math.floor((var49 - var47 < 0 ? -var458 : var458));
                                var464 = Math.floor(var457 / 2.0);
                                var64 = var47;
                                var65 = (var47 < var49 ? 1 : -1);
                                var465 = true;
                                if (var454) {
                                    var67 = var48 + 1;
                                    for (var466 in var229...var67) {
                                        if (this._level == null) {
                                            var468 = null;
                                        } else {
                                            var468 = this._level.map;
                                        }
                                        if (var64 >= 0 && var64 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                                            if (var64 >= 0 && var64 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                                                wid4 = var468.wid;
                                                var487 = var468.collisions[var64 + var466 * var468.wid] & 1 != 0;
                                            } else {
                                                var487 = true;
                                            }
                                            if (var487) {
                                                wid10 = var468.wid;
                                                if (var468.collisions[var64 + var466 * var468.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var501 = null;
                                                        } else {
                                                            var501 = this._level.map;
                                                        }
                                                        if (var64 >= 0 && var64 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                                                            if (var501.collisions[var64 + var466 * var501.wid] & 8 != 0) {
                                                                if (var64 < 0 || var64 >= var501.wid || var466 + 1 < 0 || var466 + 1 >= var501.hei || var501.collisions[var64 + (var466 + 1) * var501.wid] & 1 != 0) {
                                                                    var73 = var64 >= 0 && var64 < var501.wid && var466 - 1 >= 0 && var466 - 1 < var501.hei && var501.collisions[var64 + (var466 - 1) * var501.wid] & 512 != 0;
                                                                } else {
                                                                    var73 = true;
                                                                }
                                                            } else {
                                                                var73 = false;
                                                            }
                                                        } else {
                                                            var73 = false;
                                                        }
                                                    } else {
                                                        var73 = false;
                                                    }
                                                } else {
                                                    var73 = true;
                                                }
                                            } else {
                                                var73 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var501 = null;
                                                } else {
                                                    var501 = this._level.map;
                                                }
                                                if (var64 >= 0 && var64 < var501.wid && var466 >= 0 && var466 < var501.hei) {
                                                    if (var501.collisions[var64 + var466 * var501.wid] & 8 != 0) {
                                                        if (var64 < 0 || var64 >= var501.wid || var466 + 1 < 0 || var466 + 1 >= var501.hei || var501.collisions[var64 + (var466 + 1) * var501.wid] & 1 != 0) {
                                                            var73 = var64 >= 0 && var64 < var501.wid && var466 - 1 >= 0 && var466 - 1 < var501.hei && var501.collisions[var64 + (var466 - 1) * var501.wid] & 512 != 0;
                                                        } else {
                                                            var73 = true;
                                                        }
                                                    } else {
                                                        var73 = false;
                                                    }
                                                } else {
                                                    var73 = false;
                                                }
                                            } else {
                                                var73 = false;
                                            }
                                        }
                                        if (!var73) {
                                            if (this._level == null) {
                                                var555 = null;
                                            } else {
                                                var555 = this._level.map;
                                            }
                                            var557 = cast(null, Int);
                                            wid11 = var555.wid;
                                            var560 = var64 + var466 * var555.wid;
                                            if (var560 >= var555.fastSpots.length) {
                                                var75 = false;
                                            } else {
                                                fastSpots4 = cast var555.fastSpots;
                                                var565 = var555.fastSpots[var560];
                                                if (var565 != null) {
                                                    if (var557 > 31) {
                                                        var569 = var565.high;
                                                    } else {
                                                        var569 = var565.low;
                                                    }
                                                    var75 = var569 & 1 << var557 != 0;
                                                } else {
                                                    var75 = false;
                                                }
                                            }
                                        } else {
                                            var75 = true;
                                        }
                                        if (!var75) {
                                            var465 = false;
                                            break;
                                        }
                                        var575 = var464 - var460;
                                        var464 = var575;
                                        if (var575 < 0) {
                                            var64 += var65;
                                            var464 += var457;
                                        }
                                    }
                                } else {
                                    var581 = var48 + 1;
                                    for (var582 in var229...var581) {
                                        if (this._level == null) {
                                            var584 = null;
                                        } else {
                                            var584 = this._level.map;
                                        }
                                        if (var582 >= 0 && var582 < var584.wid && var64 >= 0 && var64 < var584.hei) {
                                            if (var582 >= 0 && var582 < var584.wid && var64 >= 0 && var64 < var584.hei) {
                                                wid12 = var584.wid;
                                                var606 = var584.collisions[var582 + var64 * var584.wid] & 1 != 0;
                                            } else {
                                                var606 = true;
                                            }
                                            if (var606) {
                                                wid13 = var584.wid;
                                                if (var584.collisions[var582 + var64 * var584.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (this._level == null) {
                                                            var620 = null;
                                                        } else {
                                                            var620 = this._level.map;
                                                        }
                                                        if (var582 >= 0 && var582 < var620.wid && var64 >= 0 && var64 < var620.hei) {
                                                            if (var620.collisions[var582 + var64 * var620.wid] & 8 != 0) {
                                                                if (var582 < 0 || var582 >= var620.wid || var64 + 1 < 0 || var64 + 1 >= var620.hei || var620.collisions[var582 + (var64 + 1) * var620.wid] & 1 != 0) {
                                                                    var675 = var582 >= 0 && var582 < var620.wid && var64 - 1 >= 0 && var64 - 1 < var620.hei && var620.collisions[var582 + (var64 - 1) * var620.wid] & 512 != 0;
                                                                } else {
                                                                    var675 = true;
                                                                }
                                                            } else {
                                                                var675 = false;
                                                            }
                                                        } else {
                                                            var675 = false;
                                                        }
                                                    } else {
                                                        var675 = false;
                                                    }
                                                } else {
                                                    var675 = true;
                                                }
                                            } else {
                                                var675 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (this._level == null) {
                                                    var620 = null;
                                                } else {
                                                    var620 = this._level.map;
                                                }
                                                if (var582 >= 0 && var582 < var620.wid && var64 >= 0 && var64 < var620.hei) {
                                                    if (var620.collisions[var582 + var64 * var620.wid] & 8 != 0) {
                                                        if (var582 < 0 || var582 >= var620.wid || var64 + 1 < 0 || var64 + 1 >= var620.hei || var620.collisions[var582 + (var64 + 1) * var620.wid] & 1 != 0) {
                                                            var675 = var582 >= 0 && var582 < var620.wid && var64 - 1 >= 0 && var64 - 1 < var620.hei && var620.collisions[var582 + (var64 - 1) * var620.wid] & 512 != 0;
                                                        } else {
                                                            var675 = true;
                                                        }
                                                    } else {
                                                        var675 = false;
                                                    }
                                                } else {
                                                    var675 = false;
                                                }
                                            } else {
                                                var675 = false;
                                            }
                                        }
                                        if (!var675) {
                                            if (this._level == null) {
                                                var677 = null;
                                            } else {
                                                var677 = this._level.map;
                                            }
                                            var679 = cast(null, Int);
                                            wid14 = var677.wid;
                                            var682 = var582 + var64 * var677.wid;
                                            if (var682 >= var677.fastSpots.length) {
                                                var685 = false;
                                            } else {
                                                fastSpots5 = cast var677.fastSpots;
                                                var688 = var677.fastSpots[var682];
                                                if (var688 != null) {
                                                    if (var679 > 31) {
                                                        var692 = var688.high;
                                                    } else {
                                                        var692 = var688.low;
                                                    }
                                                    var685 = var692 & 1 << var679 != 0;
                                                } else {
                                                    var685 = false;
                                                }
                                            }
                                        } else {
                                            var685 = true;
                                        }
                                        if (!var685) {
                                            var465 = false;
                                            break;
                                        }
                                        var698 = var464 - var460;
                                        var464 = var698;
                                        if (var698 < 0) {
                                            var64 += var65;
                                            var464 += var457;
                                        }
                                    }
                                }
                                var184 = var465;
                            }
                        } else {
                            var702 = var193;
                            var703 = var206;
                            var704 = var215;
                            var705 = var228;
                            if (false) {
                                var76 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var76 = this.isPositionEmpty;
                            }
                            if (var76(var193, var206) && var76(var215, var228)) {
                                var709 = var228 - var206;
                                var710 = var215 - var193;
                                var712 = (var709 < 0 ? -var709 : var709);
                                var714 = (var710 < 0 ? -var710 : var710);
                                var715 = var712 > var714;
                                if (var712 > var714) {
                                    var702 = var206;
                                    var703 = var193;
                                    var704 = var228;
                                    var705 = var215;
                                }
                                if (var704 < var702) {
                                    var716 = var702;
                                    var702 = var704;
                                    var704 = var716;
                                    var717 = var703;
                                    var703 = var705;
                                    var705 = var717;
                                }
                                var718 = var704 - var702;
                                var719 = var705 - var703;
                                var723 = Math.floor((var705 - var703 < 0 ? -var719 : var719));
                                var727 = Math.floor(var718 / 2.0);
                                var728 = var703;
                                var729 = (var703 < var705 ? 1 : -1);
                                var730 = true;
                                if (var715) {
                                    var733 = var704 + 1;
                                    for (var734 in var702...var733) {
                                        if (!var76(var728, var734)) {
                                            var730 = false;
                                            break;
                                        }
                                        var737 = var727 - var723;
                                        var727 = var737;
                                        if (var737 < 0) {
                                            var728 += var729;
                                            var727 += var718;
                                        }
                                    }
                                } else {
                                    var743 = var704 + 1;
                                    for (var744 in var702...var743) {
                                        if (!var76(var744, var728)) {
                                            var730 = false;
                                            break;
                                        }
                                        var747 = var727 - var723;
                                        var727 = var747;
                                        if (var747 < 0) {
                                            var728 += var729;
                                            var727 += var718;
                                        }
                                    }
                                }
                                var184 = var730;
                            } else {
                                var184 = false;
                            }
                        }
                    }
                } else {
                    var184 = false;
                }
                if (var184) {
                    var752 = this._level;
                    fx2 = this._level.fx;
                    icon2 = this.icon;
                    iconX = this.icon.x;
                    icon3 = this.icon;
                    fx2.timedItemReached(iconX, this.icon.y, 11067136);
                    var758 = this._level;
                    game2 = this._level.game;
                    data2 = game2.data;
                    var762 = this.limitS - game2.data.gameTimeS;
                    this.frozenTime = (var762 < 0.0 ? 0.0 : var762) + 1.0;
                    this.updateRender();
                    var768 = this._level;
                    var audioRecv = this._level.lAudio;
                    var loader: hxd.res.Loader = hxd.Res.get_loader();
                    audioRecv.playEvent((cast loader.loadCache("sfx/inter/rune_ping.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
                    break;
                }
            }
        }
        var var778: Float = this.limitS - this._level.game.data.gameTimeS;
        var remain: Float = (var778 < 0.0 ? 0.0 : var778) + 1.0;
        if (this.frozenTime != null) {
            if (this.item != null) {
                this.pText.set_text(Lang.ftime(cast(this.frozenTime, Float), null, null));
                this.pText.set_textColor(9226015);
            } else {
                this.pText.set_text(Lang.t.untranslated(""));
            }
        } else {
            if (this._level.game.data.gameTimeS >= this.limitS) {
                cd2 = this.cd;
                var802 = 99999.0 * this.cd.baseFps;
                if (cd2.fastCheck.exists(606076928)) {
                    var806 = true;
                } else {
                    var811 = Math.ffloor(var802 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(606076928);
                    if (get2 == null || !(var811 < get2.frames) || !false) {
                        if (var811 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var811;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(606076928, var811);
                                cd2.fastCheck.set(606076928, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var806 = false;
                }
                if (!var806) {
                    this._level.fx.timedItemMissed(this.icon.x, this.icon.y, 12657182);
                    this.item = null;
                    icon4 = this.icon;
                    if (icon4 != null && icon4.parent != null) {
                        icon4.parent.removeChild(icon4);
                    }
                    this.icon = null;
                    this.updateRender();
                }
                this.pText.set_text(Lang.t.untranslated(""));
            } else {
                this.pText.set_text(Lang.ftime(remain, null, null));
                this.pText.set_textColor((remain > 10.0 ? 16777215 : 16711680));
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.TimedItem.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.TimedItem.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var bytesAlignBuffer2: hl.Bytes;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var limitS2: Float = this.limitS;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), limitS2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, limitS2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        if (this.frozenTime == null) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 1;
            var frozenTime2: Float = cast(this.frozenTime, Float);
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            if ((@:privateAccess out5.pos) & 3 == 0) {
                (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), frozenTime2);
            } else {
                bytesAlignBuffer2 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer2.setF32(0, frozenTime2);
                ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out5.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("limitS");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("frozenTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.TimedItem.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.limitS = float;
        if (__ctx.input.get(__ctx.inPos++) == 0) {
            this.frozenTime = null;
        } else {
            var float2: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            this.frozenTime = float2;
        }
    }
}
