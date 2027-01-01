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
        for (e in this._level.getEntities(en.Mob)) {
            var flag: Bool;
            if (e._targetable && e.isOpponent(this.hero) && e.cy == this.cy) {
                var value: Float = (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0;
                value = value < 0.0 ? -value : value;
                flag = value < 24.0;
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (flag) {
                flag2 = e.isOnGround();
            } else {
                flag2 = false;
            }
            if (flag2) {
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
            var info = Data.item.byId.get("P_Caltrops");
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
