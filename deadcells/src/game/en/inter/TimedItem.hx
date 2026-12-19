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
        if (this.icon != null) {
            var var24: Bool;
            if (this.visible) {
                var var10: Bool;
                if (this.frozenTime == null) {
                    var var21: Float;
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
        var var38: Bool;
        if (this.frozenTime == null) {
            var var34: Float = this.limitS - this._level.game.data.gameTimeS;
            var38 = (var34 < 0.0 ? 0.0 : var34) > 0.0;
        } else {
            var38 = true;
        }
        var var14: Int;
        if (var38 && this.item != null) {
            var14 = Const.DP_ROOM_MAIN;
        } else {
            var14 = Const.DP_ROOM_BACK;
        }
        this.setDepth(var14);
        var var51: Bool;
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
        super.onFocus();
        if (this.item == null && this.frozenTime != null) {
            return;
        }
        var var10: Bool;
        if (this.frozenTime == null) {
            var var24: Float = this.limitS - this._level.game.data.gameTimeS;
            var10 = (var24 < 0.0 ? 0.0 : var24) > 0.0;
        } else {
            var10 = true;
        }
        if (var10 && this.item != null) {
            var e: Tooltip = super.createLargeTip(null);
            var item2: tool.InventItem = this.item;
            var var14: Null<Int>;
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
        if (this.item == null && this.frozenTime != null) {
            return false;
        }
        var var22: Bool;
        if (super.canBeActivated(by)) {
            if (by._level != null) {
                var var7: LevelMap;
                if (by._level == null) {
                    var7 = null;
                } else {
                    var7 = by._level.map;
                }
                if (var7 != null) {
                    var var72: LevelMap;
                    if (by._level == null) {
                        var72 = null;
                    } else {
                        var72 = by._level.map;
                    }
                    var byCx: Int;
                    byCx = by.cx;
                    var var74: Int;
                    var74 = by.cy + 1;
                    var var98: LevelMap;
                    var var100: Int;
                    var var101: Int;
                    if (byCx < 0 || byCx >= var72.wid || var74 < 0 || var74 >= var72.hei || var72.collisions[byCx + var74 * var72.wid] & 1 != 0) {
                        var byYr: Float;
                        byYr = by.yr;
                        var var12: LevelMap;
                        if (by._level == null) {
                            var12 = null;
                        } else {
                            var12 = by._level.map;
                        }
                        var groundYr: Float;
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
        var var116: Bool;
        var var26: Null<Int>;
        var var27: Entity;
        var var31: Bool;
        if (var22) {
            var116 = false;
            var26 = null;
            var27 = by;
            if (!Std.is(this, en.inter.Door) && !Std.is(this, en.active.EtheralDoorSocle)) {
                var31 = false;
            } else {
                var var119: LevelMap;
                if (by._level == null) {
                    var119 = null;
                } else {
                    var119 = by._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var31 = cx2 < 0 || cx2 >= var119.wid || cy2 < 0 || cy2 >= var119.hei || var119.collisions[cx2 + cy2 * var119.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        var var151: Bool;
        if (var31) {
            var151 = by.sightCheckCase(this.cx - 1, this.cy, false, null) || by.sightCheckCase(this.cx + 1, this.cy, false, null);
        } else {
            var var160: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
            var var171: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
            var var180: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
            var var191: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
            if (var26 != null) {
                var var192: Int;
                var192 = var160;
                var var193: Int;
                var193 = var171;
                var var194: Int;
                var194 = var180;
                var var39: Int;
                var39 = var191;
                var var196: LevelMap;
                if (by._level == null) {
                    var196 = null;
                } else {
                    var196 = by._level.map;
                }
                var var229: LevelMap;
                var var44: Bool;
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
                var var47: Bool;
                if (!var44) {
                    var var283: LevelMap;
                    if (by._level == null) {
                        var283 = null;
                    } else {
                        var283 = by._level.map;
                    }
                    var var285: Int;
                    var285 = cast(var26, Int);
                    var var288: Int;
                    var288 = var160 + var171 * var283.wid;
                    if (var288 >= var283.fastSpots.length) {
                        var47 = false;
                    } else {
                        var var48: SpotFlags;
                        var48 = var283.fastSpots[var288];
                        if (var48 != null) {
                            var var293: Int;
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
                var var409: Bool;
                if (var47) {
                    var var299: LevelMap;
                    if (by._level == null) {
                        var299 = null;
                    } else {
                        var299 = by._level.map;
                    }
                    var var24: LevelMap;
                    var var50: Bool;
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
                    var var51: Bool;
                    if (!var50) {
                        var var390: LevelMap;
                        if (by._level == null) {
                            var390 = null;
                        } else {
                            var390 = by._level.map;
                        }
                        var var392: Int;
                        var392 = cast(var26, Int);
                        var var395: Int;
                        var395 = var180 + var191 * var390.wid;
                        if (var395 >= var390.fastSpots.length) {
                            var51 = false;
                        } else {
                            var var400: SpotFlags;
                            var400 = var390.fastSpots[var395];
                            if (var400 != null) {
                                var var404: Int;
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
                    var var412: Int;
                    var412 = var191 - var171;
                    var var413: Int;
                    var413 = var180 - var160;
                    var var415: Int;
                    var415 = (var412 < 0 ? -var412 : var412);
                    var var417: Int;
                    var417 = (var413 < 0 ? -var413 : var413);
                    var var418: Bool;
                    var418 = var415 > var417;
                    if (var415 > var417) {
                        var192 = var171;
                        var193 = var160;
                        var194 = var191;
                        var39 = var180;
                    }
                    if (var194 < var192) {
                        var var419: Int;
                        var419 = var192;
                        var192 = var194;
                        var194 = var419;
                        var var420: Int;
                        var420 = var193;
                        var193 = var39;
                        var39 = var420;
                    }
                    var var421: Int;
                    var421 = var194 - var192;
                    var var422: Int;
                    var422 = var39 - var193;
                    var var424: Int;
                    var424 = Math.floor((var39 - var193 < 0 ? -var422 : var422));
                    var var428: Int;
                    var428 = Math.floor(var421 / 2.0);
                    var var55: Int;
                    var55 = var193;
                    var var56: Int;
                    var56 = (var193 < var39 ? 1 : -1);
                    var var429: Bool;
                    var429 = true;
                    if (var418) {
                        var var58: Int;
                        var58 = var194 + 1;
                        for (var430 in var192...var58) {
                            var var432: LevelMap;
                            if (var27._level == null) {
                                var432 = null;
                            } else {
                                var432 = var27._level.map;
                            }
                            var var465: LevelMap;
                            var var64: Bool;
                            if (var55 >= 0 && var55 < var432.wid && var430 >= 0 && var430 < var432.hei) {
                                var var451: Bool;
                                if (var55 >= 0 && var55 < var432.wid && var430 >= 0 && var430 < var432.hei) {
                                    var wid2: Int;
                                    wid2 = var432.wid;
                                    var451 = var432.collisions[var55 + var430 * var432.wid] & 1 != 0;
                                } else {
                                    var451 = true;
                                }
                                if (var451) {
                                    var wid3: Int;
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
                            var var66: Bool;
                            if (!var64) {
                                var var519: LevelMap;
                                if (var27._level == null) {
                                    var519 = null;
                                } else {
                                    var519 = var27._level.map;
                                }
                                var var521: Int;
                                var521 = cast(var26, Int);
                                var wid4: Int;
                                wid4 = var519.wid;
                                var var524: Int;
                                var524 = var55 + var430 * var519.wid;
                                if (var524 >= var519.fastSpots.length) {
                                    var66 = false;
                                } else {
                                    var var529: SpotFlags;
                                    var529 = var519.fastSpots[var524];
                                    if (var529 != null) {
                                        var var533: Int;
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
                            var var539: Int;
                            var539 = var428 - var424;
                            var428 = var539;
                            if (var539 < 0) {
                                var55 += var56;
                                var428 += var421;
                            }
                        }
                    } else {
                        var var545: Int;
                        var545 = var194 + 1;
                        for (var546 in var192...var545) {
                            var var548: LevelMap;
                            if (var27._level == null) {
                                var548 = null;
                            } else {
                                var548 = var27._level.map;
                            }
                            var var584: LevelMap;
                            var var639: Bool;
                            if (var546 >= 0 && var546 < var548.wid && var55 >= 0 && var55 < var548.hei) {
                                var var570: Bool;
                                if (var546 >= 0 && var546 < var548.wid && var55 >= 0 && var55 < var548.hei) {
                                    var wid5: Int;
                                    wid5 = var548.wid;
                                    var570 = var548.collisions[var546 + var55 * var548.wid] & 1 != 0;
                                } else {
                                    var570 = true;
                                }
                                if (var570) {
                                    var wid6: Int;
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
                            var var649: Bool;
                            if (!var639) {
                                var var641: LevelMap;
                                if (var27._level == null) {
                                    var641 = null;
                                } else {
                                    var641 = var27._level.map;
                                }
                                var var643: Int;
                                var643 = cast(var26, Int);
                                var wid7: Int;
                                wid7 = var641.wid;
                                var var646: Int;
                                var646 = var546 + var55 * var641.wid;
                                if (var646 >= var641.fastSpots.length) {
                                    var649 = false;
                                } else {
                                    var var652: SpotFlags;
                                    var652 = var641.fastSpots[var646];
                                    if (var652 != null) {
                                        var var656: Int;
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
                            var var662: Int;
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
                var var666: Int;
                var666 = var160;
                var var667: Int;
                var667 = var171;
                var var668: Int;
                var668 = var180;
                var var669: Int;
                var669 = var191;
                var var67: ((Int, Int) -> Bool);
                if (var116) {
                    var67 = by.isPositionEmptyWithoutOneWay;
                } else {
                    var67 = by.isPositionEmpty;
                }
                if (var67(var160, var171) && var67(var180, var191)) {
                    var var673: Int;
                    var673 = var191 - var171;
                    var var674: Int;
                    var674 = var180 - var160;
                    var var676: Int;
                    var676 = (var673 < 0 ? -var673 : var673);
                    var var678: Int;
                    var678 = (var674 < 0 ? -var674 : var674);
                    var var679: Bool;
                    var679 = var676 > var678;
                    if (var676 > var678) {
                        var666 = var171;
                        var667 = var160;
                        var668 = var191;
                        var669 = var180;
                    }
                    if (var668 < var666) {
                        var var680: Int;
                        var680 = var666;
                        var666 = var668;
                        var668 = var680;
                        var var681: Int;
                        var681 = var667;
                        var667 = var669;
                        var669 = var681;
                    }
                    var var682: Int;
                    var682 = var668 - var666;
                    var var683: Int;
                    var683 = var669 - var667;
                    var var687: Int;
                    var687 = Math.floor((var669 - var667 < 0 ? -var683 : var683));
                    var var691: Int;
                    var691 = Math.floor(var682 / 2.0);
                    var var692: Int;
                    var692 = var667;
                    var var693: Int;
                    var693 = (var667 < var669 ? 1 : -1);
                    var var694: Bool;
                    var694 = true;
                    if (var679) {
                        var var697: Int;
                        var697 = var668 + 1;
                        for (var698 in var666...var697) {
                            if (!var67(var692, var698)) {
                                var694 = false;
                                break;
                            }
                            var var701: Int;
                            var701 = var691 - var687;
                            var691 = var701;
                            if (var701 < 0) {
                                var692 += var693;
                                var691 += var682;
                            }
                        }
                    } else {
                        var var707: Int;
                        var707 = var668 + 1;
                        for (var708 in var666...var707) {
                            if (!var67(var708, var692)) {
                                var694 = false;
                                break;
                            }
                            var var711: Int;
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
        var var716: LevelMap;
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
        var var729: Int;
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
                byCd._setF(226492416, var65 / by.cd.baseFps * 0.7 * byCd2.baseFps, false);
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
            var var11: Bool;
            if (this.frozenTime == null) {
                var var36: Float;
                var36 = this.limitS - this._level.game.data.gameTimeS;
                var11 = (var36 < 0.0 ? 0.0 : var36) > 0.0;
            } else {
                var11 = true;
            }
            if (var11 && this.item != null && this.item != null) {
                var item3: tool.InventItem;
                item3 = this.item;
                if (item3._itemData == null) {
                    var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                    dataItem = Data.item;
                    var kind2: tool.InventItemKind;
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
        super.fixedUpdate();
        var var2: Bool;
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
            var2 = this._level.game.data.cgData.numRecycling > 0;
        } else {
            var var10: User;
            if (this._level == null) {
                var10 = null;
            } else {
                var10 = this._level.game.user;
            }
            var2 = var10.itemMeta.canRecycle();
        }
        this.needsLongPress = var2;
        this.permanentLT.offY = -10.0 * this._level.scroller.scaleY;
        var var16: Bool;
        if (this.frozenTime == null) {
            var var117: Float = this.limitS - this._level.game.data.gameTimeS;
            var16 = (var117 < 0.0 ? 0.0 : var117) > 0.0;
        } else {
            var16 = true;
        }
        if (var16 && this.item != null && this.frozenTime == null) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 60929) : Array<en.Hero>)) {
                var var127: Float;
                if (e == null) {
                    var127 = 99999.0;
                } else {
                    var var129: Float;
                    if (e == null) {
                        var129 = 99999.0;
                    } else {
                        var cx3: Int;
                        cx3 = this.cx;
                        var cx2: Float;
                        cx2 = this.cx;
                        var xr2: Float;
                        xr2 = this.xr;
                        var var132: Float;
                        var132 = cx2 + this.xr;
                        var eCx: Int;
                        eCx = e.cx;
                        var eCx2: Float;
                        eCx2 = e.cx;
                        var eXr: Float;
                        eXr = e.xr;
                        var var136: Float;
                        var136 = var132 - (eCx2 + e.xr);
                        var cy2: Int;
                        cy2 = this.cy;
                        var cy3: Float;
                        cy3 = this.cy;
                        var yr2: Float;
                        yr2 = this.yr;
                        var var140: Float;
                        var140 = cy3 + this.yr;
                        var hei2: Float;
                        hei2 = this.hei;
                        var var142: Float;
                        var142 = var140 - 0.020833333333333332 * this.hei;
                        var eCy: Int;
                        eCy = e.cy;
                        var eCy2: Float;
                        eCy2 = e.cy;
                        var eYr: Float;
                        eYr = e.yr;
                        var var146: Float;
                        var146 = eCy2 + e.yr;
                        var eHei: Float;
                        eHei = e.hei;
                        var var148: Float;
                        var148 = var146 - 0.020833333333333332 * e.hei;
                        var129 = var136 * var136 + (var142 - var148) * (var142 - var148);
                    }
                    var127 = Math.sqrt(var129);
                }
                var var184: Bool;
                if (var127 <= 5.0) {
                    var var37: Bool;
                    if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                        var37 = false;
                    } else {
                        var var36: LevelMap;
                        if (this._level == null) {
                            var36 = null;
                        } else {
                            var36 = this._level.map;
                        }
                        var eCx3: Int;
                        eCx3 = e.cx;
                        var eCy3: Int;
                        eCy3 = e.cy;
                        if (eCx3 >= 0 && eCx3 < var36.wid && eCy3 >= 0 && eCy3 < var36.hei) {
                            var wid2: Int;
                            wid2 = var36.wid;
                            var37 = var36.collisions[eCx3 + eCy3 * var36.wid] & 1 != 0;
                        } else {
                            var37 = true;
                        }
                    }
                    if (var37) {
                        var eCx4: Int;
                        eCx4 = e.cx;
                        var var174: Int;
                        var174 = e.cx - 1;
                        var eCy4: Int;
                        eCy4 = e.cy;
                        var184 = super.sightCheckCase(var174, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                    } else {
                        var cx4: Int;
                        cx4 = this.cx;
                        var cx5: Float;
                        cx5 = this.cx;
                        var xr3: Float;
                        xr3 = this.xr;
                        var var193: Int;
                        var193 = Std.int((cx5 + this.xr) * 24.0 / 24.0);
                        var cy4: Int;
                        cy4 = this.cy;
                        var cy5: Float;
                        cy5 = this.cy;
                        var yr3: Float;
                        yr3 = this.yr;
                        var var199: Float;
                        var199 = (cy5 + this.yr) * 24.0;
                        var hei3: Float;
                        hei3 = this.hei;
                        var var206: Int;
                        var206 = Std.int((var199 - this.hei * 0.5) / 24.0);
                        var eCx5: Int;
                        eCx5 = e.cx;
                        var eCx6: Float;
                        eCx6 = e.cx;
                        var eXr2: Float;
                        eXr2 = e.xr;
                        var var215: Int;
                        var215 = Std.int((eCx6 + e.xr) * 24.0 / 24.0);
                        var eCy5: Int;
                        eCy5 = e.cy;
                        var eCy6: Float;
                        eCy6 = e.cy;
                        var eYr2: Float;
                        eYr2 = e.yr;
                        var var221: Float;
                        var221 = (eCy6 + e.yr) * 24.0;
                        var eHei2: Float;
                        eHei2 = e.hei;
                        var var228: Int;
                        var228 = Std.int((var221 - e.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var229: Int;
                            var229 = var193;
                            var var47: Int;
                            var47 = var206;
                            var var48: Int;
                            var48 = var215;
                            var var49: Int;
                            var49 = var228;
                            var var231: LevelMap;
                            if (this._level == null) {
                                var231 = null;
                            } else {
                                var231 = this._level.map;
                            }
                            var var40: LevelMap;
                            var var55: Bool;
                            if (var193 >= 0 && var193 < var231.wid && var206 >= 0 && var206 < var231.hei) {
                                var var250: Bool;
                                if (var193 >= 0 && var193 < var231.wid && var206 >= 0 && var206 < var231.hei) {
                                    var wid3: Int;
                                    wid3 = var231.wid;
                                    var250 = var231.collisions[var193 + var206 * var231.wid] & 1 != 0;
                                } else {
                                    var250 = true;
                                }
                                if (var250) {
                                    var wid5: Int;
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
                            var var57: Bool;
                            if (!var55) {
                                var var317: LevelMap;
                                if (this._level == null) {
                                    var317 = null;
                                } else {
                                    var317 = this._level.map;
                                }
                                var var319: Int;
                                var319 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var317.wid;
                                var var322: Int;
                                var322 = var193 + var206 * var317.wid;
                                if (var322 >= var317.fastSpots.length) {
                                    var57 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var317.fastSpots;
                                    var var58: SpotFlags;
                                    var58 = var317.fastSpots[var322];
                                    if (var58 != null) {
                                        var var329: Int;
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
                            var var445: Bool;
                            if (var57) {
                                var var335: LevelMap;
                                if (this._level == null) {
                                    var335 = null;
                                } else {
                                    var335 = this._level.map;
                                }
                                var var53: LevelMap;
                                var var59: Bool;
                                if (var215 >= 0 && var215 < var335.wid && var228 >= 0 && var228 < var335.hei) {
                                    var var357: Bool;
                                    if (var215 >= 0 && var215 < var335.wid && var228 >= 0 && var228 < var335.hei) {
                                        var wid7: Int;
                                        wid7 = var335.wid;
                                        var357 = var335.collisions[var215 + var228 * var335.wid] & 1 != 0;
                                    } else {
                                        var357 = true;
                                    }
                                    if (var357) {
                                        var wid8: Int;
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
                                var var60: Bool;
                                if (!var59) {
                                    var var426: LevelMap;
                                    if (this._level == null) {
                                        var426 = null;
                                    } else {
                                        var426 = this._level.map;
                                    }
                                    var var428: Int;
                                    var428 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var426.wid;
                                    var var431: Int;
                                    var431 = var215 + var228 * var426.wid;
                                    if (var431 >= var426.fastSpots.length) {
                                        var60 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var426.fastSpots;
                                        var var436: SpotFlags;
                                        var436 = var426.fastSpots[var431];
                                        if (var436 != null) {
                                            var var440: Int;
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
                                var var448: Int;
                                var448 = var228 - var206;
                                var var449: Int;
                                var449 = var215 - var193;
                                var var451: Int;
                                var451 = (var448 < 0 ? -var448 : var448);
                                var var453: Int;
                                var453 = (var449 < 0 ? -var449 : var449);
                                var var454: Bool;
                                var454 = var451 > var453;
                                if (var451 > var453) {
                                    var229 = var206;
                                    var47 = var193;
                                    var48 = var228;
                                    var49 = var215;
                                }
                                if (var48 < var229) {
                                    var var455: Int;
                                    var455 = var229;
                                    var229 = var48;
                                    var48 = var455;
                                    var var456: Int;
                                    var456 = var47;
                                    var47 = var49;
                                    var49 = var456;
                                }
                                var var457: Int;
                                var457 = var48 - var229;
                                var var458: Int;
                                var458 = var49 - var47;
                                var var460: Int;
                                var460 = Math.floor((var49 - var47 < 0 ? -var458 : var458));
                                var var464: Int;
                                var464 = Math.floor(var457 / 2.0);
                                var var64: Int;
                                var64 = var47;
                                var var65: Int;
                                var65 = (var47 < var49 ? 1 : -1);
                                var var465: Bool;
                                var465 = true;
                                if (var454) {
                                    var var67: Int;
                                    var67 = var48 + 1;
                                    for (var466 in var229...var67) {
                                        var var468: LevelMap;
                                        if (this._level == null) {
                                            var468 = null;
                                        } else {
                                            var468 = this._level.map;
                                        }
                                        var var501: LevelMap;
                                        var var73: Bool;
                                        if (var64 >= 0 && var64 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                                            var var487: Bool;
                                            if (var64 >= 0 && var64 < var468.wid && var466 >= 0 && var466 < var468.hei) {
                                                var wid4: Int;
                                                wid4 = var468.wid;
                                                var487 = var468.collisions[var64 + var466 * var468.wid] & 1 != 0;
                                            } else {
                                                var487 = true;
                                            }
                                            if (var487) {
                                                var wid10: Int;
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
                                        var var75: Bool;
                                        if (!var73) {
                                            var var555: LevelMap;
                                            if (this._level == null) {
                                                var555 = null;
                                            } else {
                                                var555 = this._level.map;
                                            }
                                            var var557: Int;
                                            var557 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var555.wid;
                                            var var560: Int;
                                            var560 = var64 + var466 * var555.wid;
                                            if (var560 >= var555.fastSpots.length) {
                                                var75 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var555.fastSpots;
                                                var var565: SpotFlags;
                                                var565 = var555.fastSpots[var560];
                                                if (var565 != null) {
                                                    var var569: Int;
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
                                        var var575: Int;
                                        var575 = var464 - var460;
                                        var464 = var575;
                                        if (var575 < 0) {
                                            var64 += var65;
                                            var464 += var457;
                                        }
                                    }
                                } else {
                                    var var581: Int;
                                    var581 = var48 + 1;
                                    for (var582 in var229...var581) {
                                        var var584: LevelMap;
                                        if (this._level == null) {
                                            var584 = null;
                                        } else {
                                            var584 = this._level.map;
                                        }
                                        var var620: LevelMap;
                                        var var675: Bool;
                                        if (var582 >= 0 && var582 < var584.wid && var64 >= 0 && var64 < var584.hei) {
                                            var var606: Bool;
                                            if (var582 >= 0 && var582 < var584.wid && var64 >= 0 && var64 < var584.hei) {
                                                var wid12: Int;
                                                wid12 = var584.wid;
                                                var606 = var584.collisions[var582 + var64 * var584.wid] & 1 != 0;
                                            } else {
                                                var606 = true;
                                            }
                                            if (var606) {
                                                var wid13: Int;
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
                                        var var685: Bool;
                                        if (!var675) {
                                            var var677: LevelMap;
                                            if (this._level == null) {
                                                var677 = null;
                                            } else {
                                                var677 = this._level.map;
                                            }
                                            var var679: Int;
                                            var679 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var677.wid;
                                            var var682: Int;
                                            var682 = var582 + var64 * var677.wid;
                                            if (var682 >= var677.fastSpots.length) {
                                                var685 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var677.fastSpots;
                                                var var688: SpotFlags;
                                                var688 = var677.fastSpots[var682];
                                                if (var688 != null) {
                                                    var var692: Int;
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
                                        var var698: Int;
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
                            var var702: Int;
                            var702 = var193;
                            var var703: Int;
                            var703 = var206;
                            var var704: Int;
                            var704 = var215;
                            var var705: Int;
                            var705 = var228;
                            var var76: ((Int, Int) -> Bool);
                            if (false) {
                                var76 = this.isPositionEmptyWithoutOneWay;
                            } else {
                                var76 = this.isPositionEmpty;
                            }
                            if (var76(var193, var206) && var76(var215, var228)) {
                                var var709: Int;
                                var709 = var228 - var206;
                                var var710: Int;
                                var710 = var215 - var193;
                                var var712: Int;
                                var712 = (var709 < 0 ? -var709 : var709);
                                var var714: Int;
                                var714 = (var710 < 0 ? -var710 : var710);
                                var var715: Bool;
                                var715 = var712 > var714;
                                if (var712 > var714) {
                                    var702 = var206;
                                    var703 = var193;
                                    var704 = var228;
                                    var705 = var215;
                                }
                                if (var704 < var702) {
                                    var var716: Int;
                                    var716 = var702;
                                    var702 = var704;
                                    var704 = var716;
                                    var var717: Int;
                                    var717 = var703;
                                    var703 = var705;
                                    var705 = var717;
                                }
                                var var718: Int;
                                var718 = var704 - var702;
                                var var719: Int;
                                var719 = var705 - var703;
                                var var723: Int;
                                var723 = Math.floor((var705 - var703 < 0 ? -var719 : var719));
                                var var727: Int;
                                var727 = Math.floor(var718 / 2.0);
                                var var728: Int;
                                var728 = var703;
                                var var729: Int;
                                var729 = (var703 < var705 ? 1 : -1);
                                var var730: Bool;
                                var730 = true;
                                if (var715) {
                                    var var733: Int;
                                    var733 = var704 + 1;
                                    for (var734 in var702...var733) {
                                        if (!var76(var728, var734)) {
                                            var730 = false;
                                            break;
                                        }
                                        var var737: Int;
                                        var737 = var727 - var723;
                                        var727 = var737;
                                        if (var737 < 0) {
                                            var728 += var729;
                                            var727 += var718;
                                        }
                                    }
                                } else {
                                    var var743: Int;
                                    var743 = var704 + 1;
                                    for (var744 in var702...var743) {
                                        if (!var76(var744, var728)) {
                                            var730 = false;
                                            break;
                                        }
                                        var var747: Int;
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
                    var var752: pr.Level;
                    var752 = this._level;
                    var fx2: Fx;
                    fx2 = this._level.fx;
                    var icon2: Icon;
                    icon2 = this.icon;
                    var iconX: Float;
                    iconX = this.icon.x;
                    var icon3: Icon;
                    icon3 = this.icon;
                    fx2.timedItemReached(iconX, this.icon.y, 11067136);
                    var var758: pr.Level;
                    var758 = this._level;
                    var game2: pr.Game;
                    game2 = this._level.game;
                    var data2: tool.GameData;
                    data2 = game2.data;
                    var var762: Float;
                    var762 = this.limitS - game2.data.gameTimeS;
                    this.frozenTime = (var762 < 0.0 ? 0.0 : var762) + 1.0;
                    this.updateRender();
                    var var768: pr.Level;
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
                if (!this.cd._hasSetF(606076928, 99999.0 * this.cd.baseFps, false)) {
                    this._level.fx.timedItemMissed(this.icon.x, this.icon.y, 12657182);
                    this.item = null;
                    var icon4: Icon;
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
                var bytesAlignBuffer2: hl.Bytes;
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
