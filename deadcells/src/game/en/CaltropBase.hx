// This file has been completely decompiled.
package en;

import level.LevelMap;

class CaltropBase extends Entity {
    @:generated public static var __eclids: Array<Int> = [34166, 38538];

    @:s public var hero: en.Hero;
    @:s public var dmg: Dynamic;
    @:s public var thawDur: Float;
    @:s public var thawVal: Int;

    public function new(hero: en.Hero, cx: Int, cy: Int, dmg: Dynamic, thawDur: Float, thawVal: Int) {
        super(hero._level, cx, cy);
        this.yr = 0.0;
        this.radius = 9.600000000000001;
        this.hei = 14.399999999999999;
        this.baseWeight = 0.0;
        this.hero = hero;
        this.dmg = dmg;
        this.thawDur = thawDur;
        this.thawVal = thawVal;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 32068) : Array<en.Mob>)) {
            var var16: Bool;
            if (e._targetable && e.isOpponent(this.hero) && e.cy == this.cy) {
                var var14: Float = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                var14 = var14 < 0.0 ? -var14 : var14;
                var16 = var14 < 24.0;
            } else {
                var16 = false;
            }
            var var27: Bool;
            if (var16) {
                if (e._level != null) {
                    var var17: LevelMap = (e._level == null ? null : e._level.map);
                    if (var17 != null) {
                        if ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1)) {
                            if (e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0) {
                                var27 = true;
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    var var77: LevelMap = (e._level == null ? null : e._level.map);
                                    var var79: Int = e.cx;
                                    var var80: Int = e.cy;
                                    var27 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                                } else {
                                    var27 = false;
                                }
                            }
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                var var77: LevelMap = (e._level == null ? null : e._level.map);
                                var var79: Int = e.cx;
                                var var80: Int = e.cy;
                                var27 = var79 >= 0 && var79 < var77.wid && var80 >= 0 && var80 < var77.hei && var77.collisions[var79 + var80 * var77.wid] & 512 != 0;
                            } else {
                                var27 = false;
                            }
                        }
                    } else {
                        var27 = false;
                    }
                } else {
                    var27 = false;
                }
            } else {
                var27 = false;
            }
            if (var27) {
                this.onTouch(e);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "caltrop", 0.5, cast 1, Const.DP_ROOM_FRONT_HERO, null, null, null);
    }

    public override function onTouch(e: Entity): Void {
        if (e.isOpponent(this.hero) && Std.is(e, en.Mob)) {
            var info: Rows.ItemRow2 = Data.item.byId.get("P_Caltrops");
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHero(this, this.dmg, this.hero.tacticTier);
            atk.breachBonus = -1.0;
            atk.addTag(7);
            tool.atk.AttackUtils.hit(atk, e);
            if (atk.isSuccess()) {
                e.setAffectS(133, this.thawDur, this.thawVal, null);
                super.destroy();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.CaltropBase.__eclids;
    }
}
