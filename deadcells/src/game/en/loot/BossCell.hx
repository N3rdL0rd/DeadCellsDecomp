// This file has been completely decompiled.
package en.loot;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.Cooldown;
import ui.BossCell as Pkg_libs_Cooldown_BossCell;
import libs.Cooldown.CdInst;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class BossCell extends en.Loot {
    public static var __eclids: Array<Int> = [13790, 35645, 38538];

    @:s public var item: tool.InventItem;
    public var c: Pkg_libs_Cooldown_BossCell;

    public function new(lvl: pr.Level, x: Int, y: Int, k: String) {
        super(lvl, x, y);
        this.item = tool.InventItem.fromItem(k, null);
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 0.5;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = true;
        this.tailColor = 16749082;
        this.magnetMaxDurationS = 1.0;
        this.activationPriority = 9.0;
        super.lockFor(0.8 + Math.random() * 0.3999999999999999);
        this.hei = 33.599999999999994;
        this.radius = 13.200000000000001;
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
        this.needSightToMagnet = true;
        var gameHero: en.Hero = this._level.game.hero;
        var dir: Int = (gameHero == null ? this.dir : ((gameHero.cx + gameHero.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.dx = -dir * 0.2;
        this.dy = -0.4;
        super.lockFor(99999.0);
        this.frict = 0.9;
        this.isAlwaysUpdated = true;
    }

    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, k: String): en.loot.BossCell {
        var e: en.loot.BossCell = new en.loot.BossCell(lvl, x, y, k);
        tool.EntityHelper.EntityInit.spawn(e);
    }

    public override function onTouchGround(): Void {
        var dy2: Float = this.dy;
        this.dy = -(dy2 < 0.0 ? -dy2 : dy2) * 0.7;
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("startAutopick", 99999.0 * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        this.c = new Pkg_libs_Cooldown_BossCell(this._level.game);
        this._level.scroller.addChildAt(this.c.root, Const.DP_FOREGROUND);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        if (!this.magneting) {
            var flag: Bool = false;
            var n: Null<Int> = null;
            var by2: Entity = by;
            return by.sightCheck(this, flag);
        }
        return false;
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        this.pickUp(by);
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(Lang.t._("Absorber"), null, null);
    }

    public override function dispose(): Void {
        super.dispose();
        this.c.destroyed = true;
        this.c = null;
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        h.pickItem(this, this.item, (_arg) -> this.destroy());
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cRoot: h2d.Layers = this.c.root;
        cRoot.x = (this.cx + this.xr) * 24.0;
        var cRoot2: h2d.Layers = this.c.root;
        var y: Float = (this.cy + this.yr) * 24.0 - 16.0 + 3.0 * Math.cos(pr.Game.ME.ftime * 0.03);
        cRoot2.y = y;
        this.c.root.set_visible(this.visible);
        var cRoot3: h2d.Layers = this.c.root;
        var scaleX: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        cRoot3.scaleX = scaleX;
        cRoot3.scaleY = scaleX;
        if (this.cd.has("shake")) {
            var cRoot4: h2d.Layers = this.c.root;
            var x: Float = cRoot4.x + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            cRoot4.x = x;
            var cRoot5: h2d.Layers = this.c.root;
            var y2: Float = cRoot5.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            cRoot5.y = y2;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.has("startAutopick") && !pr.Game.ME.hasCinematic() && !this.cd.hasSetS("autopickStarted", 99999.0, false)) {
            var gc: GameCinematic = new GameCinematic();
            var hero: en.Hero = pr.Game.ME.hero;
            var onComplete: Void -> Void = null;
            gc.cd.setS("noFailSafe", 5.0);
            gc.cm.create({
                gc.heroWalkUntilEntity(hero, this, cast 24, 2.0, null);
                end("walk");
                this.pickUp(hero);
            });
        }
        var flag: Bool;
        if (this.dx + this.bdx == 0.0 && this.dy + this.bdy == 0.0 && !this.cd.has("unstuck")) {
            if (!((this.getLevelMap()).hasColl(this.cx, this.cy))) {
                var flag2: Bool;
                if (this._level != null && this.getLevelMap() != null) {
                    flag2 = this.getLevelMap().hasColl(this.cx, this.cy + 1) && this.yr >= this.getLevelMap().getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || (!this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = this.getLevelMap(); var sx: Int = this.cx; var sy: Int = this.cy; sx >= 0 && sx < slopeMap.wid && sy >= 0 && sy < slopeMap.hei && slopeMap.collisions[sx + sy * slopeMap.wid] & 512 != 0; }));
                } else {
                    flag2 = false;
                }
                if (flag2) {
                    var levelMap: LevelMap = this.getLevelMap();
                    var cellIdx: Int = this.cx + this.cy * levelMap.wid;
                    if (cellIdx >= levelMap.fastSpots.length) {
                        flag = false;
                    } else {
                        var fastSpot: SpotFlags = levelMap.fastSpots[cellIdx];
                        var spotK: Int = 25;
                        flag = fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.cd.setS("unstuck", 3.0, false);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast Bresenham.getDisc(this.cx, this.cy, 8) : Array<h2d.col.IPoint>));
            dh.keepOnly(function(element1) {
                var hasColl: Bool;
                hasColl = !((this.getLevelMap()).hasColl(element1.x, element1.y))
                    && (this.getLevelMap()).hasColl(element1.x, (element1.y + 1));
                var result: Bool;
                if (hasColl) {
                    var levelMap2: LevelMap = this.getLevelMap();
                    var cellIdx: Int = element1.x + element1.y * levelMap2.wid;
                    var notResult: Bool;
                    if (cellIdx >= levelMap2.fastSpots.length) {
                        notResult = false;
                    } else {
                        var fastSpot2: SpotFlags = levelMap2.fastSpots[cellIdx];
                        var spotK2: Int = 25;
                        notResult = fastSpot2 != null && (spotK2 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << spotK2 != 0;
                    }
                    result = !notResult;
                } else {
                    result = false;
                }
                return result;
            });
            dh.score(function(element2) {
                var cellX: Float = this.cx + this.xr;
                var centerY: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var value3: Float = element2.x + 0.5;
                var value4: Float = element2.y + 0.5;
                return -Math.sqrt((cellX - value3) * (cellX - value3) + (centerY - value4) * (centerY - value4));
            });
            dh.score(function(element3) return this._level.game.hero != null && this._level.game.hero.sightCheckCase(element3.x, element3.y, (null : Null<Int>)) ? 3.0 : 0.0);
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt != null) {
                super.setPosCase(pt.x, pt.y, null, null);
            } else {
                if (this._level.game.hero != null) {
                    super.setPosCase(this._level.game.hero.cx, this._level.game.hero.cy, null, null);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.BossCell.__eclids;
    }
}
