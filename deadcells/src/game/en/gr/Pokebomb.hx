// This file has been completely decompiled.
package en.gr;

import libs.data.GetText;
import tool.Cooldown.Weapon;
import en.Active;

class Pokebomb extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [37682, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(369098752, 1.5 * this.cd.baseFps, false);
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound); }) : hxd.res.Sound);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "completionBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        var ownerHero: en.Hero = (cast this.parent : en.Hero);
        super.setPosCase(ownerHero.lastStablePt.cx, ownerHero.lastStablePt.cy, null, null);
        var drop: en.inter.ItemDrop = this.dropItem(this.item);
        drop.dx = 0.0;
        super.destroy();
    }

    public function dropItem(i: tool.InventItem): en.inter.ItemDrop {
        var e: en.inter.ItemDrop = new en.inter.ItemDrop(this._level, this.cx, this.cy, i, false, false);
        e.init();
        super.setPosPixel((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        e.dx = this.dir * 0.3;
        e.dy = -0.4;
        return e;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Pokebomb.__eclids;
    }

    public override dynamic function canTouch(e: Entity): Bool {
        return Std.is(e, en.Mob);
    }

    public override dynamic function onTrigger(): Void {
        var flag: Bool;
        var user: User;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        var item: tool.InventItem = this.item;
        var range: Null<Float> = item.getItemData().commonProps.explosionRange;
        th.filterUntargetables();
        th.filterByClass(en.Mob);
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(cast(range, Float), null);
        th.canBeElite(cast 10000);
        var t: Entity = th.getBest();
        if (t == null) {
            this.dropItem(this.item);
        } else {
            var t: en.Mob = (cast t : en.Mob);
            if (!t.elite) {
                if (t._infos == null) {
                    t._infos = Data.mob.byId.get(t.type);
                }
                flag = t._infos.genTags & 1 << 2 != 0;
            } else {
                flag = true;
            }
            if (flag) {
                super.popError(Lang.t.get("Cette créature ne peut être transformée !",null), null);
                this.dropItem(this.item);
            } else {
                if (this._level == null) {
                    user = null;
                } else {
                    user = this._level.game.user;
                }
                if (t._infos == null) {
                    t._infos = Data.mob.byId.get(t.type);
                }
                if (user.getPokebombBlueprintFor(t._infos.id, cast this._level.game.hero.blueprints) == null) {
                    super.popError(Lang.t.get("Aucun nouveau schéma à tirer de cette créature.",null), null);
                    this.dropItem(this.item);
                } else {
                    t.turnIntoPokebombElite();
                    this.dropItem(tool.InventItem.fromItem("Pokecharge", null));
                }
            }
        }
        this._level.fx.smokeBomb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(range, Float) * 24.0, 300543, null, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
    }
}
