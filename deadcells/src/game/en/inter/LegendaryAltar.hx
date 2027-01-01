// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Weapon;
import en.Active;

class LegendaryAltar extends en.Interactive {
    public static var __eclids: Array<Int> = [14296, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var locked: Bool;
    public var icon: Icon;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem) {
        super(lvl, x, y);
        for (z in lvl.getEntities(en.inter.ZDoor)) {
            if (z.get_pf() == super.get_pf() && z.cx + 1 >= this.cx && this.cx >= z.cx - 1) {
                var wantedDir: Int = (z.cx < this.cx ? 1 : -1);
                var pf: Platform = super.get_pf();
                var cx2: Int = this.cx;
                var n: Int = (wantedDir == -1 ? cx2 - pf.left : pf.left + pf.wid - 1 - cx2);
                if (n > 3) {
                    this.cx += 3 * wantedDir;
                } else {
                    var pf2: Platform = super.get_pf();
                    var cx3: Int = this.cx;
                    var n2: Int = (-wantedDir == -1 ? cx3 - pf2.left : pf2.left + pf2.wid - 1 - cx3);
                    if (n2 > 3) {
                        this.cx -= 3 * wantedDir;
                    }
                }
                break;
            }
        }
        this.hasGravity = false;
        this.activationPriority = 5.0;
        this.item = i;
        this.xr = 0.5;
        this.hei = 38.400000000000006;
        this.onScreenPadding = 720;
        this.locked = true;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var itemData: Data.Item;
        var affix: Data.Affix;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpRoomWalls: Null<Int>;
        if (this.item == null) {
            dpRoomWalls = Const.DP_ROOM_WALLS;
        } else {
            dpRoomWalls = Const.DP_ROOM_MAIN_BACK;
        }
        super.initSprite(assetsGameElements, "steleLegendary", 0.5, cast 1, dpRoomWalls, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.gameElements_n));
        this.spr.blendMode = h2d.BlendMode.None;
        this._level.lDisp.applyLayerConf(this.spr, "MainProps");
        if (this.item != null) {
            super.createConfLight("LegendaryAltar").offY = -5.0;
        }
        if (this.item != null) {
            super.setGlowColor(16776036, 16746266, null, null);
            var itemKind: tool.InventItemKind = this.item.kind;
            var str: String;
            switch (itemKind) {
                case Weapon(var73):
                    str = var73;
                case Active(var74):
                    str = var74;
                case Talisman(var75):
                    str = var75;
                case BagItem(var76):
                    str = var76;
                case __D_Passive:
                    str = null;
                case Consumable(var78):
                    str = var78;
                case PreciousLoot(var79):
                    str = var79;
                case Meta(var80):
                    str = var80;
                case Perk(var81):
                    str = var81;
                case Skin(var82):
                    str = var82;
                case Head(var83):
                    str = var83;
                case Aspect(var84):
                    str = var84;
                case BossRushStatueUnlock(var85):
                    str = var85;
            }
            this.icon = Icon.createItemIcon(str, null);
            this.icon.setCenterRatio(0.5, 0.5);
            var item4: tool.InventItem = this.item;
            var itemData2: Data.Item = (item4.getItemData());
            var flag: Bool;
            if (itemData2.group != Data.Item_group.Melee && itemData2.group != Data.Item_group.Ranged && itemData2.group != Data.Item_group.Shield) {
                var item3: tool.InventItem = this.item;
                itemData = (item3.getItemData());
                flag = itemData.group == Data.Item_group.DeployedTrap || itemData.group == Data.Item_group.Grenade || itemData.group == Data.Item_group.SideKick || itemData.group == Data.Item_group.Power;
            } else {
                flag = true;
            }
            if (flag || this.item.getItemData().group == Data.Item_group.Talisman) {
                var bmp: h2d.Bitmap = null;
                if (this.item.hasAffix("QuadDamage")) {
                    bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectQuad"), null);
                } else {
                    if (this.item.hasAffix("DoubleDamage")) {
                        bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectDouble"), null);
                    } else {
                        if (this.item.hasAffix("Leech")) {
                            bmp = new h2d.Bitmap(Assets.gameElements.getTile("affectleech"), null);
                        } else {
                            for (a in this.item.affixes) {
                                var dataAffix: cdb.Types.IndexId<Dynamic, Dynamic> = Data.affix;
                                affix = dataAffix.byId.get(a);
                                if (affix.group == Data.Affix_group.Advanced && !cast(affix.commonProps.isBadAffix, Bool)) {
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
        } else {
            super.setGlowColor(12648734, 6096448, null, null);
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.item != null) {
            var enumParam: String;
            var item: h2d.Tile;
            var minimap: MiniMap = HUD.ME.minimap;
            var itemKind: tool.InventItemKind = this.item.kind;
            switch (itemKind) {
                case Weapon(var9):
                    enumParam = var9;
                    item = Assets.getItem(var9);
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
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        if (this.icon != null) {
            this._level.scroller.addChildAt(this.icon, this.curLayer);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this.item != null && !this.locked) {
            var e: Tooltip = super.createLargeTip(null);
            e.set_uMaxWid(200.0);
            e.clampInScreen = true;
            var item: tool.InventItem = this.item;
            var sellValue: Null<Int> = (this.item.canBeSold(null) && !this._level.game.isScoring() ? this.item.getSellValue(null) : null);
            e.newItem(item, null, sellValue);
            this._level.game.hud.showCanBeEquippedHighlightFor(this.item);
        }
    }

    public override function removeLargeTip(instant: Bool = false): Void {
        super.removeLargeTip(instant);
        this._level.game.hud.hideCanBeEquippedHighlight();
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var flag: Bool;
        if (super.canBeActivated(by) && this.item != null) {
            if (by._level != null) {
                var levelMap: LevelMap = by.getLevelMap();
                if (levelMap != null) {
                    var levelMap2: LevelMap = by.getLevelMap();
                    var byCx: Int = by.cx;
                    var belowByCy: Int = by.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(byCx, belowByCy)) && by.yr >= by.getLevelMap().getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            levelMap3 = by.getLevelMap();
                            cx = by.cx;
                            cy = by.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var flag3: Bool;
            flag3 = by.sightCheck(this);
        var levelMap17: LevelMap;
        if (!flag3) {
            levelMap17 = this.getLevelMap();
        } else {
            return true;
        }
        var cx3: Int = this.cx;
        var cy3: Int = this.cy;
        var collision: Int;
        if (cx3 >= 0 && cx3 < levelMap17.wid && cy3 >= 0 && cy3 < levelMap17.hei) {
            collision = levelMap17.collisions[cx3 + cy3 * levelMap17.wid];
        } else {
            return true;
        }
        return collision & 1 != 0;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (this.item == null) {
            return;
        }
        if (this.locked) {
            super.popError(Lang.t._("Eliminez les ennemis proches d'abord"), null);
            return;
        }
        if (lp) {
            if (this.item.canBeSold(null) && !this._level.game.isScoring()) {
                this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_sell, cast 1, null, null);
                this._level.fx.itemSold((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
                var _createMoney: ((Int) -> Void) = (v) -> {
        var e: en.Loot = en.Loot.create(LootType.MoneyGem(v), this._level, this.cx, this.cy);
        e.allocateTo(by);
        e.dx = (0.03 + Math.random() * 0.12) * (Std.random(2) * 2 - 1);
        e.dy = -(0.2 + Math.random() * 0.39999999999999997);
        return;
    };
                var v: Int = this.item.getSellValue(null);
                super.popText(Lang.t.get("+::n:: {iconCoin@img}", { _n: v }), 16760576);
                var stacks: Int = (v < 6 ? v : 6);
                var value: Float = v / stacks;
                var stack: Int = Const.getIdealMobTier(Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0))));
                while (v > 0) {
                    _createMoney(v < stack ? v : stack);
                    var diff: Int = v - stack;
                    v = diff;
                    if (diff <= 0) {
                        break;
                    }
                }
                by.onItemRecycling(this.item);
                this.onPick();
            } else {
                super.popError(Lang.t._("Impossible de vendre cet objet."), null);
            }
        } else {
            if (!this.item.isUsefulFor(by)) {
                super.popError(Lang.t._("Pas utile pour l'instant"), null);
            } else {
                this.removeLargeTip(true);
                if (this.item.hasTag("Key")) {
                    this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_key, 0.5, null, null);
                }
                by.pickItem(this, this.item, null);
            }
        }
    }

    public function onPick(): Void {
        if (this.item == null) {
            return;
        }
        if (!this.item.hasTag("TierUpgrade")) {
            this._level.fx.itemAltarPicked(super.get_headX(), super.get_headY(), this.item, 16760576);
        }
        for (is in this._level.getEntities(en.inter.ItemAltar)) {
            var cellToRoom2: Int;
            if (this._level == null) {
                cellToRoom2 = -1;
            } else {
                var levelMap: LevelMap = this.getLevelMap();
                var cx2: Int = this.cx;
                var cy2: Int = this.cy;
                var cellToRoom: Int = (cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.cellToRoom[cx2 + cy2 * levelMap.wid] : -1);
                cellToRoom2 = cellToRoom;
            }
            var cellToRoom: Int;
            if (is._level == null) {
                cellToRoom = -1;
            } else {
                var levelMap2: LevelMap = is.getLevelMap();
                var isCx: Int = is.cx;
                var isCy: Int = is.cy;
                var cellToRoom2: Int = (isCx >= 0 && isCx < levelMap2.wid && isCy >= 0 && isCy < levelMap2.hei ? levelMap2.cellToRoom[isCx + isCy * levelMap2.wid] : -1);
                cellToRoom = cellToRoom2;
            }
            if (cellToRoom2 == cellToRoom) {
                is.disable(false);
            }
        }
        super.setGlowColor(7405585, 0, null, null);
        if (this.icon != null) {
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
            this.icon = null;
        }
        this.setDepth(Const.DP_ROOM_WALLS);
        this.item = null;
        super.removeAllLights(false);
        this.minimapTracking();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            icon2.x = (this.cx + this.xr) * 24.0;
            var icon3: Icon = this.icon;
            var y: Float = super.get_headY() - 8.0 + Math.cos(Std.int(pr.Game.ME.ftime) / 20.0);
            icon3.y = y;
            this.icon.alpha = (this.locked ? 0.5 : 1.0);
        }
        if (this.item != null && !this.locked) {
            if (!this.cd.hasSetS("auraFx", 0.09, false)) {
                this._level.fx.itemTierAura(this.icon.x, this.icon.y, this.item);
            }
            if (!this.cd.hasSetS("fxAura", 0.03, false)) {
                this._level.fx.itemUpgradeAura(this, this.icon.x, this.icon.y + 24.0, this.item);
            }
        }
        if (this.locked && !this.cd.hasSetS("bubbleFx", 0.06, false)) {
            this._level.fx.legendaryAltarBubble(super.get_headX(), super.get_headY() - 8.0, 16641932, 24.0);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var canRecycle: Bool;
        if (this._level.game.data.cgData != null && this._level.game.data.cgData.numRecycling >= 0) {
            canRecycle = this._level.game.data.cgData.numRecycling > 0;
        } else {
            var user: User = this.getUser();
            canRecycle = user.itemMeta.canRecycle();
        }
        this.needsLongPress = canRecycle;
        var noSetS: Bool = this.item != null && !this.cd.hasSetS("lockCheck", 0.12, false);
        if (noSetS) {
            this.locked = false;
            var d2: Float = cast Const.value0("LegendaryAltarRange");
            d2 *= d2;
            for (e in this._level.getEntities(en.Mob)) {
                var flag2: Bool;
                if (e.life > 0 && !e.destroyed && Std.is(e, en.Mob) && !e.elite && e._team == this._level.teamMob && !e.hidden) {
                    var distSq: Float;
                    if (e == null) {
                        distSq = 99999.0;
                    } else {
                        var sequenceScale: Float = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (e.cx + e.xr);
                        var centerY: Float = this.cy + this.yr - sequenceScale * this.hei - (e.cy + e.yr - sequenceScale * e.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    flag2 = distSq <= d2;
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    this.locked = true;
                    this._level.fx.legendaryAltarLink(super.get_headX(), super.get_headY() - 8.0, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, Math.random() * 0.2, 15695888, 2107752);
                    e.setAffectS(120, 0.4, Const.value0("LegendaryAltarDmgReduction"), null);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.LegendaryAltar.__eclids;
    }
}
