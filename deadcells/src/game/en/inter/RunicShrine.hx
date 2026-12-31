// This file has been completely decompiled.
package en.inter;

import cine.TierItemFound;
import cine.TwitchUpItemFound;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.data.GetText.LocaleString;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.Tooltip;
import ui.hud.MiniMap;
import ui.icon.Icon;
import tool.Cooldown.Weapon;
import en.Active;

class RunicShrine extends en.Interactive {
    public static var __eclids: Array<Int> = [29284, 47977, 38538];

    @:s public var item: tool.InventItem;
    @:s public var floatCpt: Float;
    @:s public var neededRunes: Int;
    @:s public var isSealed: Bool;
    public var icon: Icon;
    public var glowingCells: HSprite;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, neededRunes: Int) {
        this.item = i;
        super(lvl, x, y);
        this.xr = 0.5;
        this.floatCpt = 0.0;
        this.hei = 72.0;
        this.radius = 24.0;
        super.disableAllPhysics();
        this.activationPriority = 1.0;
        this.neededRunes = neededRunes;
        var user: User = (this._level == null ? null : this._level.game.user);
        this.isSealed = user.br_numActivated() < neededRunes;
        super.setAffectS(80, 99999.0);
    }

    public override function initGfx(): Void {
        var __dcNp: Null<h2d.Object> = null;
        var __dcNs: Null<Bool> = null;
        super.initGfx();
        var k: String = (this.neededRunes > 3 ? "altarScroll4" : "altarScroll3");
        super.initSprite(Assets.gameElements, k, 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        if (this.isSealed) {
            this._level.lDisp.applyLayerConf(this.spr, "MainBackWalls");
        }
        if (this.item != null && !this.isSealed) {
            this.icon = Icon.createItemIcon(this.item.getKindId(), null);
            this.icon.setCenterRatio(0.5, cast 1);
            this._level.scroller.addChildAt(this.icon, Const.DP_ROOM_MAIN_BACK);
            if (this.isSealed) {
                this._level.lDisp.applyLayerConf(this.icon, "MainBackWalls");
            } else {
                super.createLight(this.getColor(), 2.5, cast 4, 0.6);
            }
        }
        this._level.scroller.over(this.spr);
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
        var hSprite: HSprite = new HSprite(Assets.gameElements, (this.neededRunes > 3 ? "altarScrollCells4" : "altarScrollCells3"), n);
        if (__dcNp != null) {
            __dcNp.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (__dcNs != null) {
            hSprite.smooth = __dcNs;
        }
        this.glowingCells = hSprite;
        this._level.scroller.addChildAt(this.glowingCells, this.curLayer);
        this.glowingCells.blendMode = h2d.BlendMode.Add;
        this.glowingCells.set_visible(!this.isSealed);
    }

    public function getColor(): Int {
        var kindId: String;
        if (this.item == null) {
            return 2386126;
        }
        kindId = this.item.getKindId();
        if (kindId == null) {
            return 2386126;
        }
        switch (kindId) {
            case "AllUp", "AnyUp":
                return 15167512;
            case "BSUp":
                return 9553754;
            case "BTUp":
                return 13521802;
            case "BrutalityUp":
                return 14231096;
            case "SurvivalUp":
                return 11258166;
            case "TSUp":
                return 5990828;
            case "TacticUp":
                return 3500490;
            default:
                return 2386126;
        }
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.item != null && !this.isSealed) {
            var minimap:MiniMap = HUD.ME.minimap;
            var kind:String;
            var tile:h2d.Tile;
            var text:String;
            switch (this.item.kind) {
                case Weapon(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Active(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Talisman(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case BagItem(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case __D_Passive:
                    tile = null;
                case Consumable(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case PreciousLoot(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Meta(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Perk(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Skin(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Head(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case Aspect(k):
                    kind = k;
                    tile = Assets.getItem(k);
                case BossRushStatueUnlock(k):
                    kind = k;
                    tile = Assets.getItem(k);
            }
            var item:tool.InventItem = this.item;
            var neutral = false;
            var suffix:String;
            switch (item.kind) {
                case Weapon(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Active(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Talisman(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case BagItem(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case __D_Passive:
                    kind = "";
                    text = "";
                case Consumable(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case PreciousLoot(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Meta(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Perk(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Skin(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Head(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case Aspect(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
                case BossRushStatueUnlock(_):
                    kind = item.getOnlyName(neutral);
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    text = (kind : LocaleString).add(suffix);
            }
            switch (this.item.kind) {
                case Weapon(k):
                    kind = k;
                case Active(k):
                    kind = k;
                case Talisman(k):
                    kind = k;
                case BagItem(k):
                    kind = k;
                case __D_Passive:
                    kind = null;
                case Consumable(k):
                    kind = k;
                case PreciousLoot(k):
                    kind = k;
                case Meta(k):
                    kind = k;
                case Perk(k):
                    kind = k;
                case Skin(k):
                    kind = k;
                case Head(k):
                    kind = k;
                case Aspect(k):
                    kind = k;
                case BossRushStatueUnlock(k):
                    kind = k;
            }
            minimap.track(this, null, null, null, null, tile, text, kind);
        }
    }

    public override function onFocus(): Void {
        var str: String;
        super.onFocus();
        if (this.item != null && !this.isSealed) {
            var e: Tooltip = super.createLargeTip(cast 20);
            var item: tool.InventItem = this.item;
            var neutral = false;
            var kind: tool.InventItemKind = item.kind;
            switch (kind) {
                case Weapon(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Active(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Talisman(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case BagItem(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case __D_Passive:
                    str = "";
                case Consumable(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case PreciousLoot(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Meta(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Perk(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Skin(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Head(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case Aspect(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
                case BossRushStatueUnlock(_):
                    var onlyName = item.getOnlyName(neutral);
                    var suffix: String;
                    if (item.hasLevels()) {
                        suffix = (" " : LocaleString).add(item.getNameSuffix());
                    } else {
                        suffix = "";
                    }
                    str = (onlyName : LocaleString).add(suffix);
            }
            e.title(str);
            e.text(this.item.getGameplayDesc(null), null, null);
            e.activate(Lang.t.get("Prendre",null), null, null);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.floatCpt += super.get_tmod();
        if (this.icon != null) {
            var icon2: Icon = this.icon;
            var x: Float = this.spr.x + 1.0;
            var y: Float = this.spr.y - 15.0 + Math.sin(this.__uid + this.floatCpt * 0.1) * 2.0;
            icon2.x = x;
            icon2.y = y;
            var icon3: Icon = this.icon;
            icon3.scaleX = this.spr.scaleX;
            var icon4: Icon = this.icon;
            icon4.scaleY = this.spr.scaleY;
            var icon5: Icon = this.icon;
            var rotation: Float = this.icon.rotation;
            while (rotation < -3.141592653589793) {
                rotation += 6.283185307179586;
            }
            while (rotation > 3.141592653589793) {
                rotation -= 6.283185307179586;
            }
            icon5.rotation = rotation;
        }
        if (this.item != null && !this.cd.hasSetS("fx", 0.06, false) && !this.isSealed) {
            this._level.fx.upgradeShrine((this.cx + this.xr) * 24.0 + 2.0, (this.cy + this.yr) * 24.0 - 26.400000000000002 + 2.0, this.getColor());
        }
        var glowingCells: HSprite = this.glowingCells;
        glowingCells.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + (this.neededRunes > 3 ? 1 : 0);
        glowingCells.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - (this.neededRunes > 3 ? 41 : 43);
        var value: Float = 0.2 * Math.cos(pr.Game.ME.ftime * 0.1);
        this.glowingCells.alpha = 0.8 + value;
    }

    public function breakIt(): Void {
        this._level.lAudio.playEvent(hxd.Res.sfx.inter.pick_scroll_breakglass, null, null, null);
        this.icon.set_visible(false);
        this.glowingCells.set_visible(false);
        if (HUD.ME != null && HUD.ME.minimap != null) {
            HUD.ME.minimap.stopTracking(this);
        }
        super.removeAllLights(false);
        this.item = null;
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.icon != null) {
            var icon: Icon = this.icon;
            if (icon != null && icon.parent != null) {
                icon.parent.removeChild(icon);
            }
        }
        this.icon = null;
        if (this.glowingCells != null) {
            var glowingCells: HSprite = this.glowingCells;
            if (glowingCells != null && glowingCells.parent != null) {
                glowingCells.parent.removeChild(glowingCells);
            }
        }
        this.glowingCells = null;
    }

    public override function canBeActivated(by: en.Hero): Bool {
            var flag: Bool;
        if (super.canBeActivated(by) && this.item != null) {
            if (this._level != null) {
                var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int;
                    cx2 = this.cx;
                    var belowCy: Int;
                    belowCy = this.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = this._level.map;
                            }
                            cx = this.cx;
                            cy = this.cy;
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
            var flag2: Bool;
        if (flag) {
            if (by._level != null) {
                var levelMap4: LevelMap = (by._level == null ? null : by._level.map);
                if (levelMap4 != null) {
                    var levelMap5: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var belowByCy: Int;
                    belowByCy = by.cy + 1;
                    var levelMap6: LevelMap;
                    var cx5: Int;
                    var cy4: Int;
                    if ((levelMap5.hasColl(byCx, belowByCy)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                levelMap6 = null;
                            } else {
                                levelMap6 = by._level.map;
                            }
                            cx5 = by.cx;
                            cy4 = by.cy;
                            flag2 = cx5 >= 0 && cx5 < levelMap6.wid && cy4 >= 0 && cy4 < levelMap6.hei && levelMap6.collisions[cx5 + cy4 * levelMap6.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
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
            var hasColl: Bool;
        if (flag2) {
            var hasColl2: Bool;
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = by;
            if (Std.is(this, en.inter.Door) || Std.is(this, en.active.EtheralDoorSocle)) {
                var levelMap7: LevelMap = (by._level == null ? null : by._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var cy2: Int;
                cy2 = this.cy;
                hasColl2 = levelMap7.hasColl(cx3, cy2);
            } else {
                hasColl2 = false;
            }
            var flag3: Bool;
            if (hasColl2) {
                flag3 = by.sightCheckCase(this.cx - 1, this.cy, (null : Null<Int>)) || by.sightCheckCase(this.cx + 1, this.cy, (null : Null<Int>));
            } else {
                var byCx: Int;
                byCx = Std.int((by.cx + by.xr) * 24.0 / 24.0);
                var byCenterCy: Int;
                byCenterCy = Std.int(((by.cy + by.yr) * 24.0 - by.hei * 0.5) / 24.0);
                var cx: Int;
                cx = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var centerCy: Int;
                centerCy = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n7: Int;
                    n7 = byCx;
                    var n8: Int;
                    n8 = byCenterCy;
                    var n9: Int;
                    n9 = cx;
                    var n10: Int;
                    n10 = centerCy;
                    var levelMap9: LevelMap = (by._level == null ? null : by._level.map);
                    var levelMap10: LevelMap;
                    var flag4: Bool;
                    if (!(byCx >= 0 && byCx < levelMap9.wid && byCenterCy >= 0 && byCenterCy < levelMap9.hei) || levelMap9.hasColl(byCx, byCenterCy) && levelMap9.collisions[byCx + byCenterCy * levelMap9.wid] & 4 == 0) {
                        if (rtFlag) {
                            if (by._level == null) {
                                levelMap10 = null;
                            } else {
                                levelMap10 = by._level.map;
                            }
                            if (byCx >= 0 && byCx < levelMap10.wid && byCenterCy >= 0 && byCenterCy < levelMap10.hei) {
                                if (levelMap10.collisions[byCx + byCenterCy * levelMap10.wid] & 8 != 0) {
                                    if (levelMap10.hasColl(byCx, byCenterCy + 1)) {
                                        var rtIndex = byCenterCy - 1;
                                        flag4 = byCx >= 0 && byCx < levelMap10.wid && rtIndex >= 0 && rtIndex < levelMap10.hei && levelMap10.collisions[byCx + (rtIndex) * levelMap10.wid] & 512 != 0;
                                    } else {
                                        flag4 = true;
                                    }
                                } else {
                                    flag4 = false;
                                }
                            } else {
                                flag4 = false;
                            }
                        } else {
                            flag4 = false;
                        }
                    } else {
                        flag4 = true;
                    }
                    var flag5: Bool;
                    if (!flag4) {
                        var levelMap11: LevelMap = (by._level == null ? null : by._level.map);
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var cellIdx: Int;
                        cellIdx = byCx + byCenterCy * levelMap11.wid;
                        if (cellIdx >= levelMap11.fastSpots.length) {
                            flag5 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap11.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                        }
                    } else {
                        flag5 = true;
                    }
                    var flag6: Bool;
                    if (flag5) {
                        var levelMap12: LevelMap = (by._level == null ? null : by._level.map);
                        var levelMap8: LevelMap;
                        var flag7: Bool;
                        if (!(cx >= 0 && cx < levelMap12.wid && centerCy >= 0 && centerCy < levelMap12.hei) || levelMap12.hasColl(cx, centerCy) && levelMap12.collisions[cx + centerCy * levelMap12.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (by._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = by._level.map;
                                }
                                if (cx >= 0 && cx < levelMap8.wid && centerCy >= 0 && centerCy < levelMap8.hei) {
                                    if (levelMap8.collisions[cx + centerCy * levelMap8.wid] & 8 != 0) {
                                        if (levelMap8.hasColl(cx, centerCy + 1)) {
                                            var rtIndex = centerCy - 1;
                                            flag7 = cx >= 0 && cx < levelMap8.wid && rtIndex >= 0 && rtIndex < levelMap8.hei && levelMap8.collisions[cx + (rtIndex) * levelMap8.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap13: LevelMap = (by._level == null ? null : by._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var cellIdx: Int;
                            cellIdx = cx + centerCy * levelMap13.wid;
                            if (cellIdx >= levelMap13.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap13.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        flag6 = !flag8;
                    } else {
                        flag6 = true;
                    }
                    if (flag6) {
                        flag3 = false;
                    } else {
                        var diff: Int;
                        diff = centerCy - byCenterCy;
                        var diff2: Int;
                        diff2 = cx - byCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag9: Bool;
                        flag9 = absDiff > absDiff2;
                        if (flag9) {
                            n7 = byCenterCy;
                            n8 = byCx;
                            n9 = centerCy;
                            n10 = cx;
                        }
                        if (n9 < n7) {
                            var n17: Int;
                            n17 = n7;
                            n7 = n9;
                            n9 = n17;
                            var n18: Int;
                            n18 = n8;
                            n8 = n10;
                            n10 = n18;
                        }
                        var diff3: Int;
                        diff3 = n9 - n7;
                        var diff4: Int;
                        diff4 = n10 - n8;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n23: Int;
                        n23 = Math.floor(diff3 / 2.0);
                        var n24: Int;
                        n24 = n8;
                        var n25: Int;
                        n25 = (n8 < n10 ? 1 : -1);
                        var flag10: Bool;
                        flag10 = true;
                        if (flag9) {
                            var n26: Int;
                            for (i in n7...(n9 + 1)) {
                                var levelMap14: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap15: LevelMap;
                                var flag11: Bool;
                                if (!(n24 >= 0 && n24 < levelMap14.wid && i >= 0 && i < levelMap14.hei) || (n24 >= 0 && n24 < levelMap14.wid && i >= 0 && i < levelMap14.hei ? levelMap14.collisions[n24 + i * levelMap14.wid] & 1 != 0 : true) && levelMap14.collisions[n24 + i * levelMap14.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap15 = null;
                                        } else {
                                            levelMap15 = rtOwner._level.map;
                                        }
                                        if (n24 >= 0 && n24 < levelMap15.wid && i >= 0 && i < levelMap15.hei) {
                                            if (levelMap15.collisions[n24 + i * levelMap15.wid] & 8 != 0) {
                                                if (levelMap15.hasColl(n24, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag11 = n24 >= 0 && n24 < levelMap15.wid && rtIndex >= 0 && rtIndex < levelMap15.hei && levelMap15.collisions[n24 + (rtIndex) * levelMap15.wid] & 512 != 0;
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
                                    var levelMap16: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var cellIdx: Int;
                                    cellIdx = n24 + i * levelMap16.wid;
                                    if (cellIdx >= levelMap16.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap16.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n23 - absDiff4;
                                n23 = diff;
                                if (diff < 0) {
                                    n24 += n25;
                                    n23 += diff3;
                                }
                            }
                        } else {
                            var n29: Int;
                            for (i2 in n7...(n9 + 1)) {
                                var levelMap17: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                var levelMap18: LevelMap;
                                var flag13: Bool;
                                if (!(i2 >= 0 && i2 < levelMap17.wid && n24 >= 0 && n24 < levelMap17.hei) || (i2 >= 0 && i2 < levelMap17.wid && n24 >= 0 && n24 < levelMap17.hei ? levelMap17.collisions[i2 + n24 * levelMap17.wid] & 1 != 0 : true) && levelMap17.collisions[i2 + n24 * levelMap17.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap18 = null;
                                        } else {
                                            levelMap18 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap18.wid && n24 >= 0 && n24 < levelMap18.hei) {
                                            if (levelMap18.collisions[i2 + n24 * levelMap18.wid] & 8 != 0) {
                                                if (levelMap18.hasColl(i2, n24 + 1)) {
                                                    var rtIndex = n24 - 1;
                                                    flag13 = i2 >= 0 && i2 < levelMap18.wid && rtIndex >= 0 && rtIndex < levelMap18.hei && levelMap18.collisions[i2 + (rtIndex) * levelMap18.wid] & 512 != 0;
                                                } else {
                                                    flag13 = true;
                                                }
                                            } else {
                                                flag13 = false;
                                            }
                                        } else {
                                            flag13 = false;
                                        }
                                    } else {
                                        flag13 = false;
                                    }
                                } else {
                                    flag13 = true;
                                }
                                var flag14: Bool;
                                if (!flag13) {
                                    var levelMap19: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var cellIdx: Int;
                                    cellIdx = i2 + n24 * levelMap19.wid;
                                    if (cellIdx >= levelMap19.fastSpots.length) {
                                        flag14 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap19.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                    }
                                } else {
                                    flag14 = true;
                                }
                                if (!flag14) {
                                    flag10 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n23 - absDiff4;
                                n23 = diff;
                                if (diff < 0) {
                                    n24 += n25;
                                    n23 += diff3;
                                }
                            }
                        }
                        flag3 = flag10;
                    }
                } else {
                    var n32: Int;
                    n32 = byCx;
                    var n33: Int;
                    n33 = byCenterCy;
                    var n34: Int;
                    n34 = cx;
                    var n35: Int;
                    n35 = centerCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? by.isPositionEmptyWithoutOneWay : by.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(byCx, byCenterCy) && isPositionEmptyWithoutOneWay(cx, centerCy))) {
                        flag3 = false;
                    } else {
                        var diff: Int;
                        diff = centerCy - byCenterCy;
                        var diff2: Int;
                        diff2 = cx - byCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag15: Bool;
                        flag15 = absDiff > absDiff2;
                        if (flag15) {
                            n32 = byCenterCy;
                            n33 = byCx;
                            n34 = centerCy;
                            n35 = cx;
                        }
                        if (n34 < n32) {
                            var n40: Int;
                            n40 = n32;
                            n32 = n34;
                            n34 = n40;
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                        }
                        var diff3: Int;
                        diff3 = n34 - n32;
                        var diff4: Int;
                        diff4 = n35 - n33;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n46: Int;
                        n46 = Math.floor(diff3 / 2.0);
                        var n47: Int;
                        n47 = n33;
                        var n48: Int;
                        n48 = (n33 < n35 ? 1 : -1);
                        var flag16: Bool;
                        flag16 = true;
                        if (flag15) {
                            var n49: Int;
                            for (i3 in n32...(n34 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n47, i3)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n46 - absDiff4;
                                n46 = diff;
                                if (diff < 0) {
                                    n47 += n48;
                                    n46 += diff3;
                                }
                            }
                        } else {
                            var n51: Int;
                            for (i4 in n32...(n34 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n47)) {
                                    flag16 = false;
                                    break;
                                }
                                var diff: Int;
                                diff = n46 - absDiff4;
                                n46 = diff;
                                if (diff < 0) {
                                    n47 += n48;
                                    n46 += diff3;
                                }
                            }
                        }
                        flag3 = flag16;
                    }
                }
            }
            if (!flag3) {
                var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                var cx4: Int;
                cx4 = this.cx;
                var cy3: Int;
                cy3 = this.cy;
                hasColl = levelMap20.hasColl(cx4, cy3);
            } else {
                hasColl = true;
            }
        } else {
            hasColl = false;
        }
        if (hasColl) {
            return !this.isSealed;
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var kindId: String;
        var flag: Bool;
        var flag2: Bool;
        var flag3: Bool;
        super.onActivate(by, lp);
        this.icon.set_visible(false);
        kindId = this.item.getKindId();
        var enumParam2: String = "QuarterUp";
        if (kindId == "QuarterUp") {
            if ((by.inventory.countItemKind("QuarterUp") : Int) % 4 == 3) {
                new TierItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            } else {
                new TwitchUpItemFound(by, this, this.item, this.icon.x, this.icon.y, (_arg) -> by.setAffectS(5, 0.3));
            }
        } else {
            enumParam2 = this.item.getKindId();
            var enumParam3: String = "TwitchAnyUp";
            if (enumParam2 != "TwitchAnyUp") {
                flag = this.item.getKindId() == "TwitchBTUp";
            } else {
                flag = true;
            }
            if (!flag) {
                flag2 = this.item.getKindId() == "TwitchBSUp";
            } else {
                flag2 = true;
            }
            if (!flag2) {
                flag3 = this.item.getKindId() == "TwitchTSUp";
            } else {
                flag3 = true;
            }
            if (flag3) {
                new TwitchUpItemFound(by, this, this.item, this.icon.x, this.icon.y, (_arg) -> by.setAffectS(5, 0.3));
            } else {
                new TierItemFound(by, this, this.item, this.icon.x, this.icon.y, null);
            }
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.icon != null) {
            this.icon.set_visible(this.item != null && this.isOnScreen && this.visible);
        }
        if (this.glowingCells != null) {
            this.glowingCells.set_visible(this.item != null && !this.isSealed && this.isOnScreen && this.visible);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RunicShrine.__eclids;
    }
}
