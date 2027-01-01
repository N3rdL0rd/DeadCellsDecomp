// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import ui.HUD;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import ui.icon.Icon;

class Blueprint extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, k: String): en.loot.Blueprint {
        var e: en.loot.Blueprint = new en.loot.Blueprint(lvl, x, y, k);
        tool.EntityHelper.EntityInit.spawn(e);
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
        var levelMap14: LevelMap;
        var flag: Bool;
        if (!this.magneting) {
            flag = by.sightCheck(this);
        } else {
            flag = false;
        }
        var noColl: Bool;
        if (flag) {
            levelMap14 = this.getLevelMap();
            var byCx: Int = by.cx;
            var byCy: Int = by.cy;
            noColl = !(levelMap14.hasColl(byCx, byCy));
        } else {
            noColl = false;
        }
        if (noColl) {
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
        e.addActivate(Lang.t._("Ramasser"), null, null);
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
        this._level.fx.blueprintPop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.rarity != null && Data.blueprintDrop.byId.get(this.rarity).chance <= Data.blueprintDrop.byId.get("Rare").chance ? 15967534 : 2462669);
        Audio.ME.playUIEvent(this.rarity != null && Data.blueprintDrop.byId.get(this.rarity).chance <= Data.blueprintDrop.byId.get("Rare").chance ? hxd.Res.sfx.inter.drop_blueprint_rare : hxd.Res.sfx.inter.drop_blueprint, null);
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
            var chance2: Float = Data.blueprintDrop.byId.get(this.rarity).chance;
            if (Data.blueprintDrop.byId.get("Rare").chance >= chance2) {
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
            Audio.ME.playUIEvent(hxd.Res.sfx.inter.pick_blueprint, null);
            var ii: tool.InventItem = tool.InventItem.fromItem(this.itemId, null);
            this._level.game.log.blueprint(this.itemId, this.rarity, ii.hasTag("InstantBlueprint"), this._level.game.isScoring() && this.getRoom().rType == "Boss");
        } else {
            h.popError(Lang.t._("Schéma déjà obtenu (::name::)",{ name: Lang.t.get(Data.item.byId.get(this.itemId).name, null) }), null);
        }
        if (this._level.game.isScoring() && this.getRoom().rType == "Boss") {
            this._level.game.cd.setS("showEndScoreMode", 3.0, true, null);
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
            flag = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        } else {
            flag = false;
        }
        if (flag && !this.cd.hasSetS("shine", 0.06, false)) {
            this._level.fx.blueprintShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (this.rarity != null && Data.blueprintDrop.byId.get(this.rarity).chance <= Data.blueprintDrop.byId.get("Rare").chance) ? 15967534 : 2462669);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var pt: h2d.col.IPoint;
        if ((this.getLevelMap()).hasColl(this.cx, this.cy) && !this.cd.has("unstuck")) {
            this.cd.setF("unstuck", this.cd.baseFps, false);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, 15) : Array<h2d.col.IPoint>));
            dh.remove(function(element1) return !!((this.getLevelMap()).hasColl(element1.x, element1.y)));
            dh.score(function(element2) return (this.getLevelMap()).hasColl(element2.x, (element2.y + 1)) ? 5.0 : 0.0);
            dh.score(function(element3) {
                var cellX: Float = this.cx + this.xr;
                var y1: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value4: Float = element3.x + 0.5;
                var y2: Float = element3.y + 0.5;
                return -Math.sqrt((cellX - value4) * (cellX - value4) + (y1 - y2) * (y1 - y2));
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
        var flag: Bool = this._level != null && this.getLevelMap() != null && (this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
        if (flag && !this.cd.hasSetS("deinterlace", 0.35, false)) {
            for (e in this._level.getEntities(en.Interactive)) {
                var flag2: Bool;
                if (this.cx == e.cx && this.cy == e.cy) {
                    var flag3: Bool = e._level != null && e.getLevelMap() != null && (e.getLevelMap().hasColl(e.cx, e.cy + 1) && e.yr >= e.getLevelMap().getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = e.getLevelMap(); var sx: Int = e.cx; var sy: Int = e.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
                    flag2 = !flag3;
                } else {
                    flag2 = true;
                }
                if (!flag2) {
                    if (e.affects[31].length <= 0) {
                        continue;
                    }
                    super.bump(this.dir * 0.25 * (0.9 + Math.random() * 0.20000000000000007), -0.15, null);
                    e.cd.setS("deinterlace", 0.4, false);
                    this.cd.setS("deinterlace", 0.1, false);
                }
            }
        }
        var levelMap: LevelMap = this.getLevelMap();
        var spotK: Int = 12;
        var cellIdx: Int = this.cx + (this.cy - 8) * levelMap.wid;
        var flag4: Bool;
        if (cellIdx >= levelMap.fastSpots.length) {
            flag4 = false;
        } else {
            var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
            flag4 = fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0;
        }
        if (flag4) {
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.lastStablePt.cx, this.lastStablePt.cy, 8) : Array<h2d.col.IPoint>));
            dh.remove(function(element1) return !!((this.getLevelMap()).hasColl(element1.x, element1.y)));
            dh.score(function(element2) {
                var cellX: Float = this.cx + this.xr;
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value7: Float = element2.x + 0.5;
                var value8: Float = element2.y + 0.5;
                return -Math.sqrt((cellX - value7) * (cellX - value7) + (centerY - value8) * (centerY - value8));
            });
            dh.score(function(element3) return (this.getLevelMap()).hasColl(element3.x, (element3.y + 1)) ? 10.0 : 0.0);
            dh.score(function(element4) {
                element4;
                return Math.random() * 2.0;
            });
            pt = dh.getBest();
            if (pt != null) {
                var rtMotionSelf = this;
                rtMotionSelf.dir = rtMotionSelf.dir * -1;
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
