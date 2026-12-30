// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import ui.LogManager;
import ui.icon.Icon;

class Blueprint extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, k: String): en.loot.Blueprint {
        var e: en.loot.Blueprint = new en.loot.Blueprint(lvl, x, y, k);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [60887, 35645, 38538];

    @:s public var itemId: String;
    public var icon: Icon;
    @:s public var rarity: String;
    public var active: Bool = true;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String) {
        super(lvl, x, y);
        this.itemId = k;
        var r: String = Cdb.getBlueprintRarity(k);
        this.rarity = (r != null ? r : "Always");
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = false;
        this.tailColor = 16749082;
        this.magnetMaxDurationS = 1.0;
        this.activationPriority = 9.0;
        super.lockFor(0.8 + Math.random() * 0.3999999999999999);
        this.hei = 33.599999999999994;
        this.radius = 19.200000000000003;
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
        this.needSightToMagnet = true;
        this.dx = 0.0;
        this.dy = -0.35;
        super.lockFor(99999.0);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var8: LevelMap;
        var var87: Bool;
        var var128: LevelMap;
        var var15: LevelMap;
        var var214: LevelMap;
        var var40: SpotFlags;
        var var224: Int;
        var var230: LevelMap;
        var var34: LevelMap;
        var var321: LevelMap;
        var var331: SpotFlags;
        var var335: Int;
        var var353: Int;
        var var51: Int;
        var var363: LevelMap;
        var wid2: Int;
        var var382: Bool;
        var wid3: Int;
        var var396: LevelMap;
        var var450: LevelMap;
        var wid4: Int;
        var var460: SpotFlags;
        var var464: Int;
        var var476: Int;
        var var479: LevelMap;
        var wid5: Int;
        var var501: Bool;
        var wid6: Int;
        var var515: LevelMap;
        var var572: LevelMap;
        var wid7: Int;
        var var583: SpotFlags;
        var var587: Int;
        var var614: Int;
        var var628: Int;
        var var638: Int;
        var var648: LevelMap;
        var var669: Bool;
        if (!this.magneting) {
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = by;
            var var12: Bool;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                if (by._level == null) {
                    var8 = null;
                } else {
                    var8 = by._level.map;
                }
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var12 = var8.hasColl(cx2, cy2);
            } else {
                var12 = false;
            }
            if (var12) {
                var87 = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            } else {
                var var94: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var var105: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var var114: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var125: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var126: Int = var94;
                    var var28: Int = var105;
                    var var29: Int = var114;
                    var var30: Int = var125;
                    if (by._level == null) {
                        var128 = null;
                    } else {
                        var128 = by._level.map;
                    }
                    var var36: Bool;
                    if (!(var94 >= 0 && var94 < var128.wid && var105 >= 0 && var105 < var128.hei) || var128.hasColl(var94, var105) && var128.collisions[var94 + var105 * var128.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if (by._level == null) {
                                var15 = null;
                            } else {
                                var15 = by._level.map;
                            }
                            if (var94 >= 0 && var94 < var15.wid && var105 >= 0 && var105 < var15.hei) {
                                if (var15.collisions[var94 + var105 * var15.wid] & 8 != 0) {
                                    if (var15.hasColl(var94, var105 + 1)) {
                                        var rtIndex = var105 - 1;
                                        var36 = var94 >= 0 && var94 < var15.wid && rtIndex >= 0 && rtIndex < var15.hei && var15.collisions[var94 + (rtIndex) * var15.wid] & 512 != 0;
                                    } else {
                                        var36 = true;
                                    }
                                } else {
                                    var36 = false;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = true;
                    }
                    var var39: Bool;
                    if (!var36) {
                        if (by._level == null) {
                            var214 = null;
                        } else {
                            var214 = by._level.map;
                        }
                        var var216: Int = cast(rtLimit0, Int);
                        var var219: Int = var94 + var105 * var214.wid;
                        if (var219 >= var214.fastSpots.length) {
                            var39 = false;
                        } else {
                            var40 = var214.fastSpots[var219];
                            if (var40 != null && (var216 > 31 ? var40.high : var40.low) & 1 << var216 != 0) { var39 = true; } else { var39 = false; }
                        }
                    } else {
                        var39 = true;
                    }
                    var var340: Bool;
                    if (var39) {
                        if (by._level == null) {
                            var230 = null;
                        } else {
                            var230 = by._level.map;
                        }
                        var var43: Bool;
                        if (!(var114 >= 0 && var114 < var230.wid && var125 >= 0 && var125 < var230.hei) || var230.hasColl(var114, var125) && var230.collisions[var114 + var125 * var230.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if (by._level == null) {
                                    var34 = null;
                                } else {
                                    var34 = by._level.map;
                                }
                                if (var114 >= 0 && var114 < var34.wid && var125 >= 0 && var125 < var34.hei) {
                                    if (var34.collisions[var114 + var125 * var34.wid] & 8 != 0) {
                                        if (var34.hasColl(var114, var125 + 1)) {
                                            var rtIndex = var125 - 1;
                                            var43 = var114 >= 0 && var114 < var34.wid && rtIndex >= 0 && rtIndex < var34.hei && var34.collisions[var114 + (rtIndex) * var34.wid] & 512 != 0;
                                        } else {
                                            var43 = true;
                                        }
                                    } else {
                                        var43 = false;
                                    }
                                } else {
                                    var43 = false;
                                }
                            } else {
                                var43 = false;
                            }
                        } else {
                            var43 = true;
                        }
                        var var44: Bool;
                        if (!var43) {
                            if (by._level == null) {
                                var321 = null;
                            } else {
                                var321 = by._level.map;
                            }
                            var var323: Int = cast(rtLimit0, Int);
                            var var326: Int = var114 + var125 * var321.wid;
                            if (var326 >= var321.fastSpots.length) {
                                var44 = false;
                            } else {
                                var331 = var321.fastSpots[var326];
                                if (var331 != null && (var323 > 31 ? var331.high : var331.low) & 1 << var323 != 0) { var44 = true; } else { var44 = false; }
                            }
                        } else {
                            var44 = true;
                        }
                        var340 = !var44;
                    } else {
                        var340 = true;
                    }
                    if (var340) {
                        var87 = false;
                    } else {
                        var var343: Int = var125 - var105;
                        var var344: Int = var114 - var94;
                        var var346: Int = (var343 < 0 ? -var343 : var343);
                        var var348: Int = (var344 < 0 ? -var344 : var344);
                        var var349: Bool = var346 > var348;
                        if (var349) {
                            var126 = var105;
                            var28 = var94;
                            var29 = var125;
                            var30 = var114;
                        }
                        if (var29 < var126) {
                            var var350: Int = var126;
                            var126 = var29;
                            var29 = var350;
                            var var351: Int = var28;
                            var28 = var30;
                            var30 = var351;
                        }
                        var var352: Int = var29 - var126;
                        var var353: Int = var30 - var28;
                        var var355T: Int = (var353 < 0 ? -var353 : var353);
                        var var355: Int = Math.floor(var355T);
                        var var359: Int = Math.floor(var352 / 2.0);
                        var var48: Int = var28;
                        var var49: Int = (var28 < var30 ? 1 : -1);
                        var var360: Bool = true;
                        if (var349) {
                            for (var361 in var126...(var29 + 1)) {
                                if (rtOwner0._level == null) {
                                    var363 = null;
                                } else {
                                    var363 = rtOwner0._level.map;
                                }
                                var var57: Bool;
                                if (!(var48 >= 0 && var48 < var363.wid && var361 >= 0 && var361 < var363.hei) || (var48 >= 0 && var48 < var363.wid && var361 >= 0 && var361 < var363.hei ? var363.collisions[var48 + var361 * var363.wid] & 1 != 0 : true) && var363.collisions[var48 + var361 * var363.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            var396 = null;
                                        } else {
                                            var396 = rtOwner0._level.map;
                                        }
                                        if (var48 >= 0 && var48 < var396.wid && var361 >= 0 && var361 < var396.hei) {
                                            if (var396.collisions[var48 + var361 * var396.wid] & 8 != 0) {
                                                if (var396.hasColl(var48, var361 + 1)) {
                                                    var rtIndex = var361 - 1;
                                                    var57 = var48 >= 0 && var48 < var396.wid && rtIndex >= 0 && rtIndex < var396.hei && var396.collisions[var48 + (rtIndex) * var396.wid] & 512 != 0;
                                                } else {
                                                    var57 = true;
                                                }
                                            } else {
                                                var57 = false;
                                            }
                                        } else {
                                            var57 = false;
                                        }
                                    } else {
                                        var57 = false;
                                    }
                                } else {
                                    var57 = true;
                                }
                                var var59: Bool;
                                if (!var57) {
                                    if (rtOwner0._level == null) {
                                        var450 = null;
                                    } else {
                                        var450 = rtOwner0._level.map;
                                    }
                                    var var452: Int = cast(rtLimit0, Int);
                                    var var455: Int = var48 + var361 * var450.wid;
                                    if (var455 >= var450.fastSpots.length) {
                                        var59 = false;
                                    } else {
                                        var460 = var450.fastSpots[var455];
                                        if (var460 != null && (var452 > 31 ? var460.high : var460.low) & 1 << var452 != 0) { var59 = true; } else { var59 = false; }
                                    }
                                } else {
                                    var59 = true;
                                }
                                if (!var59) {
                                    var360 = false;
                                    break;
                                }
                                var var470: Int = var359 - var355;
                                var359 = var470;
                                if (var470 < 0) {
                                    var48 += var49;
                                    var359 += var352;
                                }
                            }
                        } else {
                            for (var477 in var126...(var29 + 1)) {
                                if (rtOwner0._level == null) {
                                    var479 = null;
                                } else {
                                    var479 = rtOwner0._level.map;
                                }
                                var var570: Bool;
                                if (!(var477 >= 0 && var477 < var479.wid && var48 >= 0 && var48 < var479.hei) || (var477 >= 0 && var477 < var479.wid && var48 >= 0 && var48 < var479.hei ? var479.collisions[var477 + var48 * var479.wid] & 1 != 0 : true) && var479.collisions[var477 + var48 * var479.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            var515 = null;
                                        } else {
                                            var515 = rtOwner0._level.map;
                                        }
                                        if (var477 >= 0 && var477 < var515.wid && var48 >= 0 && var48 < var515.hei) {
                                            if (var515.collisions[var477 + var48 * var515.wid] & 8 != 0) {
                                                if (var515.hasColl(var477, var48 + 1)) {
                                                    var rtIndex = var48 - 1;
                                                    var570 = var477 >= 0 && var477 < var515.wid && rtIndex >= 0 && rtIndex < var515.hei && var515.collisions[var477 + (rtIndex) * var515.wid] & 512 != 0;
                                                } else {
                                                    var570 = true;
                                                }
                                            } else {
                                                var570 = false;
                                            }
                                        } else {
                                            var570 = false;
                                        }
                                    } else {
                                        var570 = false;
                                    }
                                } else {
                                    var570 = true;
                                }
                                var var580: Bool;
                                if (!var570) {
                                    if (rtOwner0._level == null) {
                                        var572 = null;
                                    } else {
                                        var572 = rtOwner0._level.map;
                                    }
                                    var var574: Int = cast(rtLimit0, Int);
                                    var var577: Int = var477 + var48 * var572.wid;
                                    if (var577 >= var572.fastSpots.length) {
                                        var580 = false;
                                    } else {
                                        var583 = var572.fastSpots[var577];
                                        if (var583 != null && (var574 > 31 ? var583.high : var583.low) & 1 << var574 != 0) { var580 = true; } else { var580 = false; }
                                    }
                                } else {
                                    var580 = true;
                                }
                                if (!var580) {
                                    var360 = false;
                                    break;
                                }
                                var var593: Int = var359 - var355;
                                var359 = var593;
                                if (var593 < 0) {
                                    var48 += var49;
                                    var359 += var352;
                                }
                            }
                        }
                        var87 = var360;
                    }
                } else {
                    var var597: Int = var94;
                    var var598: Int = var105;
                    var var599: Int = var114;
                    var var600: Int = var125;
                    var var60: ((Int, Int) -> Bool) = (rtFlag0 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                    if (!(var60(var94, var105) && var60(var114, var125))) {
                        var87 = false;
                    } else {
                        var var604: Int = var125 - var105;
                        var var605: Int = var114 - var94;
                        var var607: Int = (var604 < 0 ? -var604 : var604);
                        var var609: Int = (var605 < 0 ? -var605 : var605);
                        var var610: Bool = var607 > var609;
                        if (var610) {
                            var597 = var105;
                            var598 = var94;
                            var599 = var125;
                            var600 = var114;
                        }
                        if (var599 < var597) {
                            var var611: Int = var597;
                            var597 = var599;
                            var599 = var611;
                            var var612: Int = var598;
                            var598 = var600;
                            var600 = var612;
                        }
                        var var613: Int = var599 - var597;
                        var var614: Int = var600 - var598;
                        var var618T: Int = (var614 < 0 ? -var614 : var614);
                        var var618: Int = Math.floor(var618T);
                        var var622: Int = Math.floor(var613 / 2.0);
                        var var623: Int = var598;
                        var var624: Int = (var598 < var600 ? 1 : -1);
                        var var625: Bool = true;
                        if (var610) {
                            for (var629 in var597...(var599 + 1)) {
                                if (!var60(var623, var629)) {
                                    var625 = false;
                                    break;
                                }
                                var var632: Int = var622 - var618;
                                var622 = var632;
                                if (var632 < 0) {
                                    var623 += var624;
                                    var622 += var613;
                                }
                            }
                        } else {
                            for (var639 in var597...(var599 + 1)) {
                                if (!var60(var639, var623)) {
                                    var625 = false;
                                    break;
                                }
                                var var642: Int = var622 - var618;
                                var622 = var642;
                                if (var642 < 0) {
                                    var623 += var624;
                                    var622 += var613;
                                }
                            }
                        }
                        var87 = var625;
                    }
                }
            }
        } else {
            var87 = false;
        }
        if (var87) {
            if (this._level == null) {
                var648 = null;
            } else {
                var648 = this._level.map;
            }
            var byCx: Int = by.cx;
            var byCy: Int = by.cy;
            var669 = !(var648.hasColl(byCx, byCy));
        } else {
            var669 = false;
        }
        if (var669) {
            return this.active;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.pickUp(by);
        by.lockControlsS(0.2);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Ramasser", null), null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        var icon2: Icon = this.icon;
        if (icon2 != null && icon2.parent != null) {
            icon2.parent.removeChild(icon2);
        }
        this.icon = null;
    }

    public override function onDropAsLoot(): Void {
        super.onDropAsLoot();
        this._level.fx.blueprintPop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.rarity != null && (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance <= (cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance ? 15967534 : 2462669);
        Audio.ME.playUIEvent(this.rarity != null && (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance <= (cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/drop_blueprint_rare.wav", hxd.res.Sound); }) : hxd.res.Sound) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/inter/drop_blueprint.wav", hxd.res.Sound); }) : hxd.res.Sound), null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, this.getBackgroundImage(), 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        this.icon = Icon.createItemIcon(this.itemId, null);
        this._level.scroller.addChildAt(this.icon, Const.DP_FOREGROUND);
        this.icon.setCenterRatio(0.5, cast 1);
    }

    public function getBackgroundImage(): String {
        if (this.rarity != null) {
            var chance2: Float = (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance;
            if ((cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance >= chance2) {
                return "scrollRare";
            }
        }
        return "scroll";
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        h.setHeadMode(tool.HeadMode.Electric(15834369, 2462669), 0.5, null);
        this._level.fx.pickUpUpgrade(h, 15834369, null);
        if (h.pickBlueprint(this.itemId)) {
            HUD.ME.onBlueprintPick(this.itemId, super.get_globalSprX(), super.get_globalSprY());
            var audioRecv = Audio.ME;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playUIEvent((cast loader.loadCache("sfx/inter/pick_blueprint.wav", hxd.res.Sound) : hxd.res.Sound), null);
            var ii: tool.InventItem = tool.InventItem.fromItem(this.itemId, null);
            this._level.game.log.blueprint(this.itemId, this.rarity, ii.hasTag("InstantBlueprint"), this._level.game.isScoring() && (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "Boss");
        } else {
            h.popError(GetText.inlineL113(Lang.t, "Schéma déjà obtenu (::name::)", { _name: Lang.t.get((cast Data.item.byId.get(this.itemId) : Rows.ItemRow2).name, null) }), null);
        }
        if (this._level.game.isScoring() && (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).rType == "Boss") {
            this._level.game.cd._setCd(125829120, 3.0 * this._level.game.cd.baseFps, false, null);
        }
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var bobY: Float = spr2.y + (-4.0 + Math.cos(this.__uid + pr.Game.ME.ftime * 0.03) * 2.0);
        spr2.y = bobY;
        var icon2: Icon = this.icon;
        icon2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        icon2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 3.0;
        var var24: Bool;
        if (this.active) {
            var24 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            var24 = false;
        }
        if (var24 && !this.cd._hasSetF(146800640, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.blueprintShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.rarity != null && (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance <= (cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance) ? 15967534 : 2462669);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var18: Float;
        var var36: Float;
        var pt: h2d.col.IPoint;
        if (((this._level == null ? null : this._level.map)).hasColl(this.cx, this.cy) && !this.cd.fastCheck.exists(465567744)) {
            this.cd._setF(465567744, this.cd.baseFps, false);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, 15) : Array<h2d.col.IPoint>));
            dh.remove(function(element1) return !!(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y)));
            dh.score(function(element2) return ((this._level == null ? null : this._level.map)).hasColl(element2.x, (element2.y + 1)) ? 5.0 : 0.0);
            dh.score(function(element3) {
                var var199: Float = this.cx + this.xr;
                var y1: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var206: Float = element3.x + 0.5;
                var y2: Float = element3.y + 0.5;
                return -Math.sqrt((var199 - var206) * (var199 - var206) + (y1 - y2) * (y1 - y2));
            });
            dh.score(function(element4) return this._level.game.hero != null && this._level.game.hero.sightCheckCase(element4.x, element4.y, (null : Null<Int>)) ? 3.0 : 0.0);
            pt = dh.getBest();
            if (pt != null) {
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                if (this._level.game.hero != null) {
                    super.setPosCase(this._level.game.hero.cx, this._level.game.hero.cy, null, null);
                }
            }
        }
        var var326: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
        if (var326 && !this.cd._hasSetF(467664896, 0.35 * this.cd.baseFps, false)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
                var var439: Bool;
                if (this.cx == e.cx && this.cy == e.cy) {
                    var var438: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var sx: Int = e.cx; var sy: Int = e.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
                    var439 = !var438;
                } else {
                    var439 = true;
                }
                if (!var439) {
                    if (e.affects[31].length <= 0) {
                        continue;
                    }
                    super.bump(this.dir * 0.25 * (0.9 + Math.random() * 0.20000000000000007), -0.15, null);
                    e.cd._setF(467664896, 0.4 * e.cd.baseFps, false);
                    this.cd._setF(467664896, 0.1 * this.cd.baseFps, false);
                }
            }
        }
        var var518: LevelMap = (this._level == null ? null : this._level.map);
        var spotK: Int = 12;
        var var527: Int = this.cx + (this.cy - 8) * var518.wid;
        var var530: Bool;
        if (var527 >= var518.fastSpots.length) {
            var530 = false;
        } else {
            var var56: SpotFlags = var518.fastSpots[var527];
            if (var56 != null && (spotK > 31 ? var56.high : var56.low) & 1 << spotK != 0) { var530 = true; } else { var530 = false; }
        }
        if (var530) {
            var dh1: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.lastStablePt.cx, this.lastStablePt.cy, 8) : Array<h2d.col.IPoint>));
            dh1.remove(function(element1) return !!(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y)));
            dh1.score(function(element2) {
                var var610: Float = this.cx + this.xr;
                var var618: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var622: Float = element2.x + 0.5;
                var var625: Float = element2.y + 0.5;
                return -Math.sqrt((var610 - var622) * (var610 - var622) + (var618 - var625) * (var618 - var625));
            });
            dh1.score(function(element3) return ((this._level == null ? null : this._level.map)).hasColl(element3.x, (element3.y + 1)) ? 10.0 : 0.0);
            dh1.score(function(element4) {
                element4;
                return Math.random() * 2.0;
            });
            pt = dh1.getBest();
            if (pt != null) {
                var rtMotionSelf = this;
                var var718: Int = (rtMotionSelf.dir * -1 >= 0 ? 1 : -1);
                if (rtMotionSelf.onDirChange != null && rtMotionSelf.dir != var718) {
                    rtMotionSelf.onDirChange(var718);
                }
                @:bypassAccessor rtMotionSelf.dir = var718;
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.Blueprint.__eclids;
    }

}
