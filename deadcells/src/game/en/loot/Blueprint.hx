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
        var levelMap: LevelMap;
        var flag: Bool;
        var levelMap2: LevelMap;
        var levelMap3: LevelMap;
        var levelMap4: LevelMap;
        var fastSpot: SpotFlags;
        var n: Int;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var levelMap7: LevelMap;
        var fastSpot2: SpotFlags;
        var n2: Int;
        var n3: Int;
        var n4: Int;
        var levelMap8: LevelMap;
        var wid2: Int;
        var flag3: Bool;
        var wid3: Int;
        var levelMap9: LevelMap;
        var levelMap10: LevelMap;
        var wid4: Int;
        var fastSpot3: SpotFlags;
        var n5: Int;
        var n6: Int;
        var levelMap11: LevelMap;
        var wid5: Int;
        var flag5: Bool;
        var wid6: Int;
        var levelMap12: LevelMap;
        var levelMap13: LevelMap;
        var wid7: Int;
        var fastSpot4: SpotFlags;
        var n7: Int;
        var n8: Int;
        var n9: Int;
        var n10: Int;
        var levelMap14: LevelMap;
        var flag7: Bool;
        if (!this.magneting) {
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = by;
            var hasColl: Bool;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                if (by._level == null) {
                    levelMap = null;
                } else {
                    levelMap = by._level.map;
                }
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            } else {
                var n11: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var n12: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var n13: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n14: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n15: Int = n11;
                    var n16: Int = n12;
                    var n17: Int = n13;
                    var n18: Int = n14;
                    if (by._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = by._level.map;
                    }
                    var flag2: Bool;
                    if (!(n11 >= 0 && n11 < levelMap2.wid && n12 >= 0 && n12 < levelMap2.hei) || levelMap2.hasColl(n11, n12) && levelMap2.collisions[n11 + n12 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            if (by._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = by._level.map;
                            }
                            if (n11 >= 0 && n11 < levelMap3.wid && n12 >= 0 && n12 < levelMap3.hei) {
                                if (levelMap3.collisions[n11 + n12 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n11, n12 + 1)) {
                                        var rtIndex = n12 - 1;
                                        flag2 = n11 >= 0 && n11 < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n11 + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    var flag4: Bool;
                    if (!flag2) {
                        if (by._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = by._level.map;
                        }
                        var rtLimit2: Int = cast(rtLimit, Int);
                        var n19: Int = n11 + n12 * levelMap4.wid;
                        if (n19 >= levelMap4.fastSpots.length) {
                            flag4 = false;
                        } else {
                            fastSpot = levelMap4.fastSpots[n19];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag8: Bool;
                    if (flag4) {
                        if (by._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = by._level.map;
                        }
                        var flag9: Bool;
                        if (!(n13 >= 0 && n13 < levelMap5.wid && n14 >= 0 && n14 < levelMap5.hei) || levelMap5.hasColl(n13, n14) && levelMap5.collisions[n13 + n14 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (by._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = by._level.map;
                                }
                                if (n13 >= 0 && n13 < levelMap6.wid && n14 >= 0 && n14 < levelMap6.hei) {
                                    if (levelMap6.collisions[n13 + n14 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n13, n14 + 1)) {
                                            var rtIndex = n14 - 1;
                                            flag9 = n13 >= 0 && n13 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n13 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag9 = true;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = false;
                                }
                            } else {
                                flag9 = false;
                            }
                        } else {
                            flag9 = true;
                        }
                        var flag10: Bool;
                        if (!flag9) {
                            if (by._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = by._level.map;
                            }
                            var rtLimit3: Int = cast(rtLimit, Int);
                            var n20: Int = n13 + n14 * levelMap7.wid;
                            if (n20 >= levelMap7.fastSpots.length) {
                                flag10 = false;
                            } else {
                                fastSpot2 = levelMap7.fastSpots[n20];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                            }
                        } else {
                            flag10 = true;
                        }
                        flag8 = !flag10;
                    } else {
                        flag8 = true;
                    }
                    if (flag8) {
                        flag = false;
                    } else {
                        var n21: Int = n14 - n12;
                        var n22: Int = n13 - n11;
                        var n23: Int = (n21 < 0 ? -n21 : n21);
                        var n24: Int = (n22 < 0 ? -n22 : n22);
                        var flag11: Bool = n23 > n24;
                        if (flag11) {
                            n15 = n12;
                            n16 = n11;
                            n17 = n14;
                            n18 = n13;
                        }
                        if (n17 < n15) {
                            var n25: Int = n15;
                            n15 = n17;
                            n17 = n25;
                            var n26: Int = n16;
                            n16 = n18;
                            n18 = n26;
                        }
                        var n27: Int = n17 - n15;
                        var n3: Int = n18 - n16;
                        var n28: Int = (n3 < 0 ? -n3 : n3);
                        var n29: Int = Math.floor(n28);
                        var n30: Int = Math.floor(n27 / 2.0);
                        var n31: Int = n16;
                        var n32: Int = (n16 < n18 ? 1 : -1);
                        var flag12: Bool = true;
                        if (flag11) {
                            for (i in n15...(n17 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var flag6: Bool;
                                if (!(n31 >= 0 && n31 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n31 >= 0 && n31 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n31 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n31 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n31 >= 0 && n31 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n31 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n31, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag6 = n31 >= 0 && n31 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n31 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag6 = true;
                                                }
                                            } else {
                                                flag6 = false;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = true;
                                }
                                var flag13: Bool;
                                if (!flag6) {
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int = cast(rtLimit, Int);
                                    var n33: Int = n31 + i * levelMap10.wid;
                                    if (n33 >= levelMap10.fastSpots.length) {
                                        flag13 = false;
                                    } else {
                                        fastSpot3 = levelMap10.fastSpots[n33];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag13 = true; } else { flag13 = false; }
                                    }
                                } else {
                                    flag13 = true;
                                }
                                if (!flag13) {
                                    flag12 = false;
                                    break;
                                }
                                var n34: Int = n30 - n29;
                                n30 = n34;
                                if (n34 < 0) {
                                    n31 += n32;
                                    n30 += n27;
                                }
                            }
                        } else {
                            for (i2 in n15...(n17 + 1)) {
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var flag14: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n31 >= 0 && n31 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n31 >= 0 && n31 < levelMap11.hei ? levelMap11.collisions[i2 + n31 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n31 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n31 >= 0 && n31 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n31 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n31 + 1)) {
                                                    var rtIndex = n31 - 1;
                                                    flag14 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag14 = true;
                                                }
                                            } else {
                                                flag14 = false;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                } else {
                                    flag14 = true;
                                }
                                var flag15: Bool;
                                if (!flag14) {
                                    if (rtOwner._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = rtOwner._level.map;
                                    }
                                    var rtLimit5: Int = cast(rtLimit, Int);
                                    var n35: Int = i2 + n31 * levelMap13.wid;
                                    if (n35 >= levelMap13.fastSpots.length) {
                                        flag15 = false;
                                    } else {
                                        fastSpot4 = levelMap13.fastSpots[n35];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag15 = true; } else { flag15 = false; }
                                    }
                                } else {
                                    flag15 = true;
                                }
                                if (!flag15) {
                                    flag12 = false;
                                    break;
                                }
                                var n36: Int = n30 - n29;
                                n30 = n36;
                                if (n36 < 0) {
                                    n31 += n32;
                                    n30 += n27;
                                }
                            }
                        }
                        flag = flag12;
                    }
                } else {
                    var n37: Int = n11;
                    var n38: Int = n12;
                    var n39: Int = n13;
                    var n40: Int = n14;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(n11, n12) && isPositionEmptyWithoutOneWay(n13, n14))) {
                        flag = false;
                    } else {
                        var n41: Int = n14 - n12;
                        var n42: Int = n13 - n11;
                        var n43: Int = (n41 < 0 ? -n41 : n41);
                        var n44: Int = (n42 < 0 ? -n42 : n42);
                        var flag16: Bool = n43 > n44;
                        if (flag16) {
                            n37 = n12;
                            n38 = n11;
                            n39 = n14;
                            n40 = n13;
                        }
                        if (n39 < n37) {
                            var n45: Int = n37;
                            n37 = n39;
                            n39 = n45;
                            var n46: Int = n38;
                            n38 = n40;
                            n40 = n46;
                        }
                        var n47: Int = n39 - n37;
                        var n8: Int = n40 - n38;
                        var n48: Int = (n8 < 0 ? -n8 : n8);
                        var n49: Int = Math.floor(n48);
                        var n50: Int = Math.floor(n47 / 2.0);
                        var n51: Int = n38;
                        var n52: Int = (n38 < n40 ? 1 : -1);
                        var flag17: Bool = true;
                        if (flag16) {
                            for (i3 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n51, i3)) {
                                    flag17 = false;
                                    break;
                                }
                                var n53: Int = n50 - n49;
                                n50 = n53;
                                if (n53 < 0) {
                                    n51 += n52;
                                    n50 += n47;
                                }
                            }
                        } else {
                            for (i4 in n37...(n39 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n51)) {
                                    flag17 = false;
                                    break;
                                }
                                var n54: Int = n50 - n49;
                                n50 = n54;
                                if (n54 < 0) {
                                    n51 += n52;
                                    n50 += n47;
                                }
                            }
                        }
                        flag = flag17;
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
            if (this._level == null) {
                levelMap14 = null;
            } else {
                levelMap14 = this._level.map;
            }
            var byCx: Int = by.cx;
            var byCy: Int = by.cy;
            flag7 = !(levelMap14.hasColl(byCx, byCy));
        } else {
            flag7 = false;
        }
        if (flag7) {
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
        var icon: Icon = this.icon;
        if (icon != null && icon.parent != null) {
            icon.parent.removeChild(icon);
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
        var spr: HSprite = this.spr;
        var bobY: Float = spr.y + (-4.0 + Math.cos(this.__uid + pr.Game.ME.ftime * 0.03) * 2.0);
        spr.y = bobY;
        var icon2: Icon = this.icon;
        icon2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        icon2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - 3.0;
        var flag: Bool;
        if (this.active) {
            flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        if (flag && !this.cd._hasSetF(146800640, 0.06 * this.cd.baseFps, false)) {
            this._level.fx.blueprintShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.rarity != null && (cast Data.blueprintDrop.byId.get(this.rarity) : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance <= (cast Data.blueprintDrop.byId.get("Rare") : { var chance: Float; var color: Int; var icon: Rows.ItemRowIcon; var id: String; }).chance) ? 15967534 : 2462669);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var value: Float;
        var value2: Float;
        var pt: h2d.col.IPoint;
        if (((this._level == null ? null : this._level.map)).hasColl(this.cx, this.cy) && !this.cd.fastCheck.exists(465567744)) {
            this.cd._setF(465567744, this.cd.baseFps, false);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, 15) : Array<h2d.col.IPoint>));
            dh.remove(function(element1) return !!(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y)));
            dh.score(function(element2) return ((this._level == null ? null : this._level.map)).hasColl(element2.x, (element2.y + 1)) ? 5.0 : 0.0);
            dh.score(function(element3) {
                var value3: Float = this.cx + this.xr;
                var y1: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value4: Float = element3.x + 0.5;
                var y2: Float = element3.y + 0.5;
                return -Math.sqrt((value3 - value4) * (value3 - value4) + (y1 - y2) * (y1 - y2));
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
        var flag: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
        if (flag && !this.cd._hasSetF(467664896, 0.35 * this.cd.baseFps, false)) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 47977) : Array<en.Interactive>)) {
                var flag2: Bool;
                if (this.cx == e.cx && this.cy == e.cy) {
                    var flag3: Bool = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var sx: Int = e.cx; var sy: Int = e.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
                    flag2 = !flag3;
                } else {
                    flag2 = true;
                }
                if (!flag2) {
                    if (e.affects[31].length <= 0) {
                        continue;
                    }
                    super.bump(this.dir * 0.25 * (0.9 + Math.random() * 0.20000000000000007), -0.15, null);
                    e.cd._setF(467664896, 0.4 * e.cd.baseFps, false);
                    this.cd._setF(467664896, 0.1 * this.cd.baseFps, false);
                }
            }
        }
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var spotK: Int = 12;
        var n: Int = this.cx + (this.cy - 8) * levelMap.wid;
        var flag4: Bool;
        if (n >= levelMap.fastSpots.length) {
            flag4 = false;
        } else {
            var fastSpot: SpotFlags = levelMap.fastSpots[n];
            if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { flag4 = true; } else { flag4 = false; }
        }
        if (flag4) {
            var dh1: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.lastStablePt.cx, this.lastStablePt.cy, 8) : Array<h2d.col.IPoint>));
            dh1.remove(function(element1) return !!(((this._level == null ? null : this._level.map)).hasColl(element1.x, element1.y)));
            dh1.score(function(element2) {
                var value5: Float = this.cx + this.xr;
                var value6: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value7: Float = element2.x + 0.5;
                var value8: Float = element2.y + 0.5;
                return -Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8));
            });
            dh1.score(function(element3) return ((this._level == null ? null : this._level.map)).hasColl(element3.x, (element3.y + 1)) ? 10.0 : 0.0);
            dh1.score(function(element4) {
                element4;
                return Math.random() * 2.0;
            });
            pt = dh1.getBest();
            if (pt != null) {
                var rtMotionSelf = this;
                var dir: Int = (rtMotionSelf.dir * -1 >= 0 ? 1 : -1);
                if (rtMotionSelf.onDirChange != null && rtMotionSelf.dir != dir) {
                    rtMotionSelf.onDirChange(dir);
                }
                @:bypassAccessor rtMotionSelf.dir = dir;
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
