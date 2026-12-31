// This file has been completely decompiled.
package en.inter;

import level.GameplayMod;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import shader.NormalMap;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;

class ItemAltar extends en.Interactive {
    public static var __eclids: Array<Int> = [56468, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var isEnabled: Bool;
    public var icon: Icon;
    public var linked: Bool;
    public var link: HSprite;
    public var linkGlow: HSprite;
    public var off: HSprite;
    public var offsetAlpha: Float = 0.4;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        super(lvl, x, y);
        this.item = i;
        this.xr = 0.5;
        this.isEnabled = true;
        this.hei = 38.400000000000006;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var itemData: Rows.ItemRow2;
        var flag: Bool;
        var flag2: Bool;
        var affix: Rows.AffixRow;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomBack: Int = Const.DP_ROOM_BACK;
        super.initSprite(assetsGameElements, "steleWeapon", 0.5, cast 1, dpRoomBack, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        super.createConfLight("ItemAltar").offY = -5.0;
        super.setGlowColor(6808827, 2847654, null, null);
        if (this.isEnabled) {
            var itemKind: tool.InventItemKind = this.item.kind;
            var str: String;
            switch (itemKind) {
                case Weapon(var69):
                    str = var69;
                case Active(var70):
                    str = var70;
                case Talisman(var71):
                    str = var71;
                case BagItem(var72):
                    str = var72;
                case __D_Passive:
                    str = null;
                case Consumable(var74):
                    str = var74;
                case PreciousLoot(var75):
                    str = var75;
                case Meta(var76):
                    str = var76;
                case Perk(var77):
                    str = var77;
                case Skin(var78):
                    str = var78;
                case Head(var79):
                    str = var79;
                case Aspect(var80):
                    str = var80;
                case BossRushStatueUnlock(var81):
                    str = var81;
            }
            this.icon = Icon.createItemIcon(str, null);
            this.icon.setCenterRatio(0.5, 0.5);
            var item4: tool.InventItem = this.item;
            var itemData2: Rows.ItemRow2 = (cast item4.getItemData());
            if (itemData2.group != 4 && itemData2.group != 5 && itemData2.group != 6) {
                var item3: tool.InventItem = this.item;
                itemData = (cast item3.getItemData());
                flag = itemData.group == 0 || itemData.group == 1 || itemData.group == 2 || itemData.group == 3;
            } else {
                flag = true;
            }
            if (!flag) {
                var item5: tool.InventItem = this.item;
                flag2 = item5.getItemData().group == 7;
            } else {
                flag2 = true;
            }
            if (flag2) {
                var bmp: h2d.Bitmap = null;
                if (this.item.hasAffix("QuadDamage")) {
                    bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectQuad"), null);
                } else {
                    if (this.item.hasAffix("DoubleDamage")) {
                        bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectDouble"), null);
                    } else {
                        if (this.item.hasAffix("Leech")) {
                            bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectLeech"), null);
                        } else {
                            for (a in this.item.affixes) {
                                var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                                affix = dataAffix.byId.get(a);
                                if (affix.group == 3 && !cast(affix.commonProps.isBadAffix, Bool)) {
                                    bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectStar"), null);
                                    break;
                                }
                            }
                        }
                    }
                }
                if (bmp != null) {
                    var bmpTile: h2d.Tile = bmp.tile;
                    bmpTile.dx = -Std.int(0.0 * bmpTile.width);
                    bmpTile.dy = -Std.int(bmpTile.height);
                    bmp.x = -11.0;
                    bmp.y = 11.0;
                    this.icon.addChild(bmp);
                }
            }
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.isEnabled) {
            var minimap: MiniMap = HUD.ME.minimap;
            var item: h2d.Tile;
            var enumParam: String;
            switch (this.item.kind) {
                case Weapon(var10):
                    enumParam = var10;
                    item = Assets.getItem(var10);
                case Active(var18):
                    enumParam = var18;
                    item = Assets.getItem(var18);
                case Talisman(var20):
                    enumParam = var20;
                    item = Assets.getItem(var20);
                case BagItem(var22):
                    enumParam = var22;
                    item = Assets.getItem(var22);
                case __D_Passive:
                    item = null;
                case Consumable(var25):
                    enumParam = var25;
                    item = Assets.getItem(var25);
                case PreciousLoot(var27):
                    enumParam = var27;
                    item = Assets.getItem(var27);
                case Meta(var29):
                    enumParam = var29;
                    item = Assets.getItem(var29);
                case Perk(var31):
                    enumParam = var31;
                    item = Assets.getItem(var31);
                case Skin(var33):
                    enumParam = var33;
                    item = Assets.getItem(var33);
                case Head(var35):
                    enumParam = var35;
                    item = Assets.getItem(var35);
                case Aspect(var37):
                    enumParam = var37;
                    item = Assets.getItem(var37);
                case BossRushStatueUnlock(var39):
                    enumParam = var39;
                    item = Assets.getItem(var39);
            }
            minimap.track(this, null, null, null, null, item, null, this.item.getKindId());
        } else {
            HUD.ME.minimap.stopTracking(this);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.link != null) {
            this.link.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.linkGlow != null) {
            this.linkGlow.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.off != null) {
            this.off.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.isEnabled && this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public function drawLink(a: en.inter.ItemAltar, b: en.inter.ItemAltar): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        a.linked = true;
        b.linked = true;
        var n: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n == null) {
            n = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "steleWeaponLink", n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(centerFactorX, Float);
        pivot2.centerFactorY = cast(centerFactorY, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        a.link = hSprite;
        a.link.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(a.link, a.curLayer);
        var n2: Null<Int> = 0;
        var centerFactorX2: Null<Float> = 0.5;
        var centerFactorY2: Null<Float> = 0.5;
        if (centerFactorY2 == null) {
            centerFactorY2 = 0.0;
        }
        if (centerFactorX2 == null) {
            centerFactorX2 = 0.0;
        }
        if (n2 == null) {
            n2 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "steleWeaponLinkGlow", n2);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(centerFactorX2, Float);
        pivot3.centerFactorY = cast(centerFactorY2, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (__dcNs != null) {
            hSprite2.smooth = __dcNs;
        }
        a.linkGlow = hSprite2;
        this._level.scroller.addChildAt(a.linkGlow, a.curLayer);
        super.setGlowColor(895743, null, null, a.linkGlow);
        var aLinkGlow: HSprite = a.linkGlow;
        var aLink: HSprite = a.link;
        aLink.posChanged = true;
        aLinkGlow.posChanged = true;
        var value: Float = (a.cx + a.xr) * 24.0 + (b.cx + b.xr) * 24.0;
        @:bypassAccessor aLinkGlow.x = @:bypassAccessor aLink.x = value * 0.5;
        var aLinkGlow2: HSprite = a.linkGlow;
        var aLink2: HSprite = a.link;
        aLink2.posChanged = true;
        aLinkGlow2.posChanged = true;
        var value2: Float = (a.cy + a.yr) * 24.0 - a.hei * 0.5 + ((b.cy + b.yr) * 24.0 - b.hei * 0.5);
        @:bypassAccessor aLinkGlow2.y = @:bypassAccessor aLink2.y = value2 * 0.5 - 6.0;
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var n3: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = levelMap.infos.flagsProps;
        var hasFlag: Bool;
        if (null != null) {
            hasFlag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                hasFlag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n3 != null) {
                    hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(n3, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        hasFlag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && levelMap.infos.group != 3 && levelMap.infos.group != 1) {
            var level2: pr.Level = this._level;
            var x: Int = Std.int(0.5 * (a.cx + b.cx));
            var perma: Null<Bool> = true;
            if (perma == null) {
                perma = false;
            }
            (new en.inter.DarknessRemover(level2, x, a.cy, cast 6, perma)).init();
        }
    }

    public function getHighestSellValue(): Int {
        var highest: Int = (this.item.canBeSold(null) ? this.item.getSellValue(null) : 0);
        for (is in (cast this._level.entitiesByClass.get(56468) : Array<en.inter.ItemAltar>)) {
            var cellToRoom2: Int;
            if (this._level == null) {
                cellToRoom2 = -1;
            } else {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                cellToRoom2 = cellToRoom;
            }
            var cellToRoom: Int;
            if (is._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = (is._level == null ? null : is._level.map);
                var isCx: Int;
                isCx = is.cx;
                var isCy: Int;
                isCy = is.cy;
                var cellToRoom2: Int = (isCx >= 0 && isCx < levelMap2.wid && isCy >= 0 && isCy < levelMap2.hei ? levelMap2.cellToRoom[isCx + isCy * levelMap2.wid] : -1);
                cellToRoom = cellToRoom2;
            }
            if (cellToRoom2 == cellToRoom && is.cy == this.cy && is.item.canBeSold(null) && highest < is.item.getSellValue(null)) {
                highest = is.item.getSellValue(null);
            }
        }
        return highest;
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.isEnabled) {
            var e: Tooltip = super.createLargeTip(null);
            e.set_uMaxWid(200.0);
            e.clampInScreen = true;
            var item: tool.InventItem = this.item;
            var highestSellValue: Null<Int> = (this.item.canBeSold(null) && !this._level.game.isScoring() ? this.getHighestSellValue() : null);
            e.newItem(item, null, highestSellValue);
            this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
        }
    }

    public override function removeLargeTip(instant: Bool = false): Void {
        super.removeLargeTip(instant);
        this._level.game.hud.hideCanBeEquippedHighlight();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (super.canBeActivated(by) && this.isEnabled) {
            if (by._level != null && (by._level == null ? null : by._level.map) != null) {
                var groundMap: LevelMap = (by._level == null ? null : by._level.map);
                var groundX: Int = by.cx;
                var groundY: Int = by.cy + 1;
                if (!(groundMap.hasColl(groundX, groundY) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0)) {
                    if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                        var slopeMap: LevelMap = (by._level == null ? null : by._level.map);
                        var slopeX: Int = by.cx;
                        var slopeY: Int = by.cy;
                        flag = slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        var levelMap: LevelMap;
        if (flag) {
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            if (!(levelMap.hasColl(cx2, cy2))) {
                var flag2: Bool = false;
                var n: Null<Int> = null;
                var by2: Entity = by;
                var hasColl: Bool;
                if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                    var levelMap2: LevelMap;
                    if (by._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = by._level.map;
                    }
                    var cx3: Int;
                    cx3 = this.cx;
                    var cy3: Int;
                    cy3 = this.cy;
                    hasColl = levelMap2.hasColl(cx3, cy3);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    if (!by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>))) {
                        return by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
                    }
                    return true;
                }
                var byCx: Int = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var byCenterCy: Int = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (n != null) {
                    var n6: Int = byCx;
                    var n7: Int = byCenterCy;
                    var n8: Int = cx;
                    var n9: Int = centerCy;
                    var levelMap4: LevelMap;
                    if (by._level == null) {
                        levelMap4 = null;
                    } else {
                        levelMap4 = by._level.map;
                    }
                    var levelMap3: LevelMap;
                    var flag3: Bool;
                    if (!(byCx >= 0 && byCx < levelMap4.wid && byCenterCy >= 0 && byCenterCy < levelMap4.hei) || levelMap4.hasColl(byCx, byCenterCy) && levelMap4.collisions[byCx + byCenterCy * levelMap4.wid] & 4 == 0) {
                        if (flag2) {
                            if (by._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = by._level.map;
                            }
                            if (byCx >= 0 && byCx < levelMap3.wid && byCenterCy >= 0 && byCenterCy < levelMap3.hei) {
                                if (levelMap3.collisions[byCx + byCenterCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(byCx, byCenterCy + 1)) {
                                        var rtIndex = byCenterCy - 1;
                                        flag3 = byCx >= 0 && byCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[byCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag3 = true;
                                    }
                                } else {
                                    flag3 = false;
                                }
                            } else {
                                flag3 = false;
                            }
                        } else {
                            flag3 = false;
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (!flag3) {
                        var levelMap5: LevelMap;
                        if (by._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = by._level.map;
                        }
                        var n10: Int;
                        n10 = cast(n, Int);
                        var cellIdx: Int;
                        cellIdx = byCx + byCenterCy * levelMap5.wid;
                        if (cellIdx >= levelMap5.fastSpots.length) {
                            flag4 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap5.fastSpots[cellIdx];
                            if (fastSpot != null && (n10 > 31 ? fastSpot.high : fastSpot.low) & 1 << n10 != 0) { flag4 = true; } else { flag4 = false; }
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (flag4) {
                        var levelMap7: LevelMap;
                        if (by._level == null) {
                            levelMap7 = null;
                        } else {
                            levelMap7 = by._level.map;
                        }
                        var levelMap6: LevelMap;
                        var flag6: Bool;
                        if (!(cx >= 0 && cx < levelMap7.wid && centerCy >= 0 && centerCy < levelMap7.hei) || levelMap7.hasColl(cx, centerCy) && levelMap7.collisions[cx + centerCy * levelMap7.wid] & 4 == 0) {
                            if (flag2) {
                                if (by._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = by._level.map;
                                }
                                if (cx >= 0 && cx < levelMap6.wid && centerCy >= 0 && centerCy < levelMap6.hei) {
                                    if (levelMap6.collisions[cx + centerCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(cx, centerCy + 1)) {
                                            var rtIndex = centerCy - 1;
                                            flag6 = cx >= 0 && cx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[cx + (rtIndex) * levelMap6.wid] & 512 != 0;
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
                        var flag7: Bool;
                        if (!flag6) {
                            var levelMap8: LevelMap;
                            if (by._level == null) {
                                levelMap8 = null;
                            } else {
                                levelMap8 = by._level.map;
                            }
                            var n12: Int;
                            n12 = cast(n, Int);
                            var cellIdx: Int;
                            cellIdx = cx + centerCy * levelMap8.wid;
                            if (cellIdx >= levelMap8.fastSpots.length) {
                                flag7 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap8.fastSpots[cellIdx];
                                if (fastSpot2 != null && (n12 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << n12 != 0) { flag7 = true; } else { flag7 = false; }
                            }
                        } else {
                            flag7 = true;
                        }
                        flag5 = !flag7;
                    } else {
                        flag5 = true;
                    }
                    if (flag5) {
                        return false;
                    }
                    var diff: Int = centerCy - byCenterCy;
                    var diff2: Int = cx - byCx;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var flag8: Bool = absDiff > absDiff2;
                    if (flag8) {
                        n6 = byCenterCy;
                        n7 = byCx;
                        n8 = centerCy;
                        n9 = cx;
                    }
                    if (n8 < n6) {
                        var n18: Int;
                        n18 = n6;
                        n6 = n8;
                        n8 = n18;
                        var n19: Int;
                        n19 = n7;
                        n7 = n9;
                        n9 = n19;
                    }
                    var diff3: Int = n8 - n6;
                    var diff4: Int = n9 - n7;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var n24: Int = Math.floor(diff3 / 2.0);
                    var n25: Int = n7;
                    var n26: Int = (n7 < n9 ? 1 : -1);
                    var result: Bool = true;
                    if (flag8) {
                        for (i in n6...(n8 + 1)) {
                            var levelMap9: LevelMap;
                            if (by2._level == null) {
                                levelMap9 = null;
                            } else {
                                levelMap9 = by2._level.map;
                            }
                            var levelMap10: LevelMap;
                            var flag9: Bool;
                            if (!(n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei) || (n25 >= 0 && n25 < levelMap9.wid && i >= 0 && i < levelMap9.hei ? levelMap9.collisions[n25 + i * levelMap9.wid] & 1 != 0 : true) && levelMap9.collisions[n25 + i * levelMap9.wid] & 4 == 0) {
                                if (flag2) {
                                    if (by2._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = by2._level.map;
                                    }
                                    if (n25 >= 0 && n25 < levelMap10.wid && i >= 0 && i < levelMap10.hei) {
                                        if (levelMap10.collisions[n25 + i * levelMap10.wid] & 8 != 0) {
                                            if (levelMap10.hasColl(n25, i + 1)) {
                                                var rtIndex = i - 1;
                                                flag9 = n25 >= 0 && n25 < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[n25 + (rtIndex) * levelMap10.wid] & 512 != 0;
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
                                var levelMap11: LevelMap;
                                if (by2._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = by2._level.map;
                                }
                                var n27: Int;
                                n27 = cast(n, Int);
                                var cellIdx: Int;
                                cellIdx = n25 + i * levelMap11.wid;
                                if (cellIdx >= levelMap11.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot3: SpotFlags;
                                    fastSpot3 = levelMap11.fastSpots[cellIdx];
                                    if (fastSpot3 != null && (n27 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << n27 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            if (!flag10) {
                                result = false;
                                break;
                            }
                            var diff: Int;
                            diff = n24 - absDiff4;
                            n24 = diff;
                            if (diff < 0) {
                                n25 += n26;
                                n24 += diff3;
                            }
                        }
                    } else {
                        for (i2 in n6...(n8 + 1)) {
                            var levelMap12: LevelMap;
                            if (by2._level == null) {
                                levelMap12 = null;
                            } else {
                                levelMap12 = by2._level.map;
                            }
                            var levelMap13: LevelMap;
                            var flag11: Bool;
                            if (!(i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei) || (i2 >= 0 && i2 < levelMap12.wid && n25 >= 0 && n25 < levelMap12.hei ? levelMap12.collisions[i2 + n25 * levelMap12.wid] & 1 != 0 : true) && levelMap12.collisions[i2 + n25 * levelMap12.wid] & 4 == 0) {
                                if (flag2) {
                                    if (by2._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = by2._level.map;
                                    }
                                    if (i2 >= 0 && i2 < levelMap13.wid && n25 >= 0 && n25 < levelMap13.hei) {
                                        if (levelMap13.collisions[i2 + n25 * levelMap13.wid] & 8 != 0) {
                                            if (levelMap13.hasColl(i2, n25 + 1)) {
                                                var rtIndex = n25 - 1;
                                                flag11 = i2 >= 0 && i2 < levelMap13.wid && rtIndex >= 0 && rtIndex < levelMap13.hei && levelMap13.collisions[i2 + (rtIndex) * levelMap13.wid] & 512 != 0;
                                            } else {
                                                flag11 = true;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = false;
                                }
                            } else {
                                flag11 = true;
                            }
                            var flag12: Bool;
                            if (!flag11) {
                                var levelMap14: LevelMap;
                                if (by2._level == null) {
                                    levelMap14 = null;
                                } else {
                                    levelMap14 = by2._level.map;
                                }
                                var n30: Int;
                                n30 = cast(n, Int);
                                var cellIdx: Int;
                                cellIdx = i2 + n25 * levelMap14.wid;
                                if (cellIdx >= levelMap14.fastSpots.length) {
                                    flag12 = false;
                                } else {
                                    var fastSpot4: SpotFlags;
                                    fastSpot4 = levelMap14.fastSpots[cellIdx];
                                    if (fastSpot4 != null && (n30 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << n30 != 0) { flag12 = true; } else { flag12 = false; }
                                }
                            } else {
                                flag12 = true;
                            }
                            if (!flag12) {
                                result = false;
                                break;
                            }
                            var diff: Int;
                            diff = n24 - absDiff4;
                            n24 = diff;
                            if (diff < 0) {
                                n25 += n26;
                                n24 += diff3;
                            }
                        }
                    }
                    return result;
                }
                var n33: Int = byCx;
                var n34: Int = byCenterCy;
                var n35: Int = cx;
                var n36: Int = centerCy;
                var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (flag2 ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                var diff: Int;
                var absDiff4: Int;
                if (!(isPositionEmptyWithoutOneWay(byCx, byCenterCy) && isPositionEmptyWithoutOneWay(cx, centerCy))) {
                    return false;
                } else {
                    var diff2: Int = centerCy - byCenterCy;
                    diff = cx - byCx;
                    absDiff4 = (diff2 < 0 ? -diff2 : diff2);
                }
                var absDiff: Int = (diff < 0 ? -diff : diff);
                var flag13: Bool = absDiff4 > absDiff;
                if (flag13) {
                    n33 = byCenterCy;
                    n34 = byCx;
                    n35 = centerCy;
                    n36 = cx;
                }
                if (n35 < n33) {
                    var n41: Int = n33;
                    n33 = n35;
                    n35 = n41;
                    var n42: Int = n34;
                    n34 = n36;
                    n36 = n42;
                }
                var diff2: Int = n35 - n33;
                var diff3: Int = n36 - n34;
                var absDiff2: Int = (diff3 < 0 ? -diff3 : diff3);
                var absDiff3: Int = Math.floor(absDiff2);
                var n47: Int = Math.floor(diff2 / 2.0);
                var n48: Int = n34;
                var n49: Int = (n34 < n36 ? 1 : -1);
                var result2: Bool = true;
                if (flag13) {
                    for (i3 in n33...(n35 + 1)) {
                        if (!isPositionEmptyWithoutOneWay(n48, i3)) {
                            result2 = false;
                            break;
                        }
                        var diff: Int;
                        diff = n47 - absDiff3;
                        n47 = diff;
                        if (diff < 0) {
                            n48 += n49;
                            n47 += diff2;
                        }
                    }
                } else {
                    for (i4 in n33...(n35 + 1)) {
                        if (!isPositionEmptyWithoutOneWay(i4, n48)) {
                            result2 = false;
                            break;
                        }
                        var diff: Int;
                        diff = n47 - absDiff3;
                        n47 = diff;
                        if (diff < 0) {
                            n48 += n49;
                            n47 += diff2;
                        }
                    }
                }
                return result2;
            }
            return true;
        }
        return false;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.icon != null) {
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
            this.icon = null;
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (!this.isEnabled) {
            return;
        }
        if (lp) {
            if (this.item.canBeSold(null) && !this._level.game.isScoring()) {
                this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_sell, cast 1, null, null);
                this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                var _createMoney: ((Int) -> Void);
                _createMoney = (v) -> {
        var e: en.Loot = en.Loot.create(LootType.MoneyGem(v), this._level, this.cx, this.cy);
        e.allocateTo(by);
        e.dx = (0.03 + Math.random() * 0.12) * (Std.random(2) * 2 - 1);
        e.dy = -(0.2 + Math.random() * 0.39999999999999997);
        return;
    };
                var v: Int;
                v = this.getHighestSellValue();
                super.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: v }), 16760576);
                var stacks: Int;
                stacks = (v < 6 ? v : 6);
                var value: Float;
                value = v / stacks;
                var stack: Int;
                stack = Const.getIdealMobTier(Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))));
                while (v > 0) {
                    _createMoney(v < stack ? v : stack);
                    v -= stack;
                    if (v <= 0) {
                        break;
                    }
                }
                by.onItemRecycling(this.item);
                this.disable(true);
            } else {
                super.popError(Lang.t.get("Impossible de vendre cet objet.",null), null);
            }
        } else {
            if (!this.item.isUsefulFor(by)) {
                super.popError(Lang.t.get("Pas utile pour l'instant",null), null);
            } else {
                this.removeLargeTip(true);
                if (this.item.hasTag("Key")) {
                    this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_key, 0.5, null, null);
                }
                by.pickItem(this, this.item, null);
            }
        }
    }

    public function disable(isPicked: Bool): Void {
        if (!this.isEnabled) {
            return;
        }
        if (this.icon != null) {
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
        this.isEnabled = false;
        if (this.link != null) {
            var fx2: Fx = this._level.fx;
            var linkX: Float = this.link.x;
            var linkY: Float = this.link.y;
            var link2: HSprite = this.link;
            var iPoint: h2d.col.IPoint;
            if (!link2.destroyed && link2.lib != null && link2.groupName != null && link2.frameData != null) {
                var frameData: FrameData;
                frameData = link2.frameData;
                link2.rawTile.setPosition(frameData.x, frameData.y);
                link2.rawTile.setSize(frameData.wid, frameData.hei);
                var realX2: Float;
                realX2 = frameData.realX;
                var realY2: Float;
                realY2 = frameData.realY;
                var realWid: Float;
                realWid = frameData.realWid;
                var realHei: Float;
                realHei = frameData.realHei;
                iPoint = new h2d.col.IPoint();
                var pv: SpritePivot = link2.pivot;
                if (!pv.isUndefined && !pv.usingFactor) {
                    iPoint.x = -Std.int(link2.pivot.coordX + realX2);
                    iPoint.y = -Std.int(link2.pivot.coordY + realY2);
                } else {
                    var pv2: SpritePivot = link2.pivot;
                    if (!pv2.isUndefined && pv2.usingFactor) {
                        iPoint.x = -Std.int(realWid * link2.pivot.centerFactorX + realX2);
                        iPoint.y = -Std.int(realHei * link2.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                var rawTileWidth: Float;
                rawTileWidth = link2.rawTile.width;
                var rawTileHeight: Float;
                rawTileHeight = link2.rawTile.height;
                iPoint = new h2d.col.IPoint();
                var pv3: SpritePivot = link2.pivot;
                if (!pv3.isUndefined && !pv3.usingFactor) {
                    iPoint.x = -Std.int(link2.pivot.coordX);
                    iPoint.y = -Std.int(link2.pivot.coordY);
                } else {
                    var pv4: SpritePivot = link2.pivot;
                    if (!pv4.isUndefined && pv4.usingFactor) {
                        iPoint.x = -Std.int(rawTileWidth * link2.pivot.centerFactorX);
                        iPoint.y = -Std.int(rawTileHeight * link2.pivot.centerFactorY);
                    }
                }
            }
            link2.rawTile.dx = iPoint.x;
            link2.rawTile.dy = iPoint.y;
            fx2.itemAltarLinkDestroyed(linkX, linkY, link2.rawTile.width * this.link.scaleX);
            var link3: HSprite = this.link;
            if (link3 != null && link3.parent != null) {
                link3.parent.removeChild(link3);
            }
            this.link = null;
            var linkGlow: HSprite = this.linkGlow;
            if (linkGlow != null && linkGlow.parent != null) {
                linkGlow.parent.removeChild(linkGlow);
            }
            this.linkGlow = null;
            this._level.fx.customMask(6808827, 0.35, 0.04, 0.1, 0.15000000000000002, null);
        }
        super.removeAllLights(false);
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = cast 1;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "steleWeaponOff", 0, null);
        var offPivot0: SpritePivot = hSprite.pivot;
        var offPivot1: SpritePivot = hSprite.pivot;
        var offPivot2: SpritePivot = hSprite.pivot;
        var offPivot3: SpritePivot = hSprite.pivot;
        offPivot0.centerFactorX = cast(centerFactorX, Float);
        offPivot1.centerFactorY = cast(centerFactorY, Float);
        offPivot2.usingFactor = true;
        offPivot3.isUndefined = false;
        this.off = hSprite;
        this._level.scroller.addChildAt(this.off, this.curLayer);
        var offNrmShader: NormalMap = new NormalMap(ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        (cast this.off.addShader(offNrmShader) : NormalMap);
        this.off.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.off, "MainProps");
        if (!isPicked) {
            this._level.fx.itemAltarDisabled(super.get_headX(), super.get_headY(), 16711680);
            Audio.ME.playUIEvent(hxd.Res.sfx.gpfeedback.daily_itemdisappear, null);
        } else {
            if (!this.item.hasTag("TierUpgrade")) {
                this._level.fx.itemAltarPicked(super.get_headX(), super.get_headY(), this.item, 33023);
            }
            for (is in (cast this._level.entitiesByClass.get(56468) : Array<en.inter.ItemAltar>)) {
                var cellToRoom2: Int;
                if (this._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (is._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap2: LevelMap = (is._level == null ? null : is._level.map);
                    var isCx: Int;
                    isCx = is.cx;
                    var isCy: Int;
                    isCy = is.cy;
                    var cellToRoom2: Int = (isCx >= 0 && isCx < levelMap2.wid && isCy >= 0 && isCy < levelMap2.hei ? levelMap2.cellToRoom[isCx + isCy * levelMap2.wid] : -1);
                    cellToRoom = cellToRoom2;
                }
                if (cellToRoom2 == cellToRoom && is.cy == this.cy) {
                    is.disable(false);
                }
            }
        }
        this.minimapTracking();
    }

    public override function preUpdate(): Void {
        var rtSelf = this;
        super.preUpdate();
        if (!this.linked) {
            var itemAltars: Array<en.inter.ItemAltar> = ([] : Array<en.inter.ItemAltar>);
            for (item in (cast this._level.entitiesByClass.get(56468) : Array<en.inter.ItemAltar>)) {
                var cellToRoom2: Int;
                if (rtSelf._level == null) {
                    cellToRoom2 = -1;
                } else {
                    var levelMap: LevelMap;
                    if (rtSelf._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = rtSelf._level.map;
                    }
                    var cx2: Int;
                    cx2 = rtSelf.cx;
                    var cy2: Int;
                    cy2 = rtSelf.cy;
                    var cellToRoom: Int;
                    if (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei) {
                        cellToRoom = levelMap.cellToRoom[cx2 + cy2 * levelMap.wid];
                    } else {
                        cellToRoom = -1;
                    }
                    cellToRoom2 = cellToRoom;
                }
                var cellToRoom: Int;
                if (item._level == null) {
                    cellToRoom = -1;
                } else {
                    var levelMap2: LevelMap;
                    if (item._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = item._level.map;
                    }
                    var cx3: Int;
                    cx3 = item.cx;
                    var cy3: Int;
                    cy3 = item.cy;
                    var cellToRoom2: Int;
                    if (cx3 >= 0 && cx3 < levelMap2.wid && cy3 >= 0 && cy3 < levelMap2.hei) {
                        cellToRoom2 = levelMap2.cellToRoom[cx3 + cy3 * levelMap2.wid];
                    } else {
                        cellToRoom2 = -1;
                    }
                    cellToRoom = cellToRoom2;
                }
                if (cellToRoom2 == cellToRoom && !item.linked && item.cy == rtSelf.cy) {
                    itemAltars.push(item);
                }
            }
            var all: Array<en.inter.ItemAltar> = itemAltars;
            if (all.length == 1 && itemAltars[0] == this) {
                this.linked = true;
            } else {
                itemAltars.sort((a: en.inter.ItemAltar, b: en.inter.ItemAltar) -> Reflect.compare(a.cx, b.cx));
                for (i in 0...itemAltars.length - 1) {
                    this.drawLink(all[i], all[i + 1]);
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var canRecycle: Bool;
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
            canRecycle = this._level.game.data.cgData.numRecycling > 0;
        } else {
            var user: User = (this._level == null ? null : this._level.game.user);
            canRecycle = user.itemMeta.canRecycle();
        }
        this.needsLongPress = canRecycle;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.x = (this.cx + this.xr) * 24.0;
            var icon3: Icon = this.icon;
            var y: Float = super.get_headY() - 8.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 20.0) * 3.0;
            icon3.y = y;
        }
        if (this.isEnabled && !this.cd.hasSetS("fxAura", 0.03, false)) {
            this._level.fx.itemUpgradeAura(this, this.icon.x, this.icon.y + 24.0, this.item);
        }
        if (this.link != null) {
            var value: Float = 1.0 - this.offsetAlpha;
            var dx: Float = Math.cos(Std.int(pr.Game.ME.ftime) / 40.0) * this.offsetAlpha;
            this.link.alpha = this.linkGlow.alpha = value + dx;
        }
        if (this.off != null) {
            var off: HSprite = this.off;
            off.x = this.spr.x;
            off.y = this.spr.y;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.ItemAltar.__eclids;
    }
}
