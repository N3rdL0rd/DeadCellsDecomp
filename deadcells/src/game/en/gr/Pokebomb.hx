// This file has been completely decompiled.
package en.gr;

import libs.data.GetText;
import tool.Cooldown.Weapon;
import en.Active;
class Pokebomb extends en.gr.GrenadeSkill {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.gr.Pokebomb);
    public static var __eclids: Array<Int> = [37682, 27854, 27931, 38538];

    public var prevDir: Int;

    public function new(h: en.Hero, i: tool.InventItem) {
        var cdInst: tool.Cooldown.CdInst;
        this.prevDir = 0;
        super(h, i);
        this.triggerOnTouchOpponent = true;
        var cd2: tool.Cooldown = this.cd;
        var var25: Float = Math.ffloor(1.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(369098752);
        if (get2 == null || !(var25 < get2.frames) || !false) {
            if (var25 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var25;
                } else {
                    cdInst = new tool.Cooldown.CdInst(369098752, var25);
                    cd2.fastCheck.set(369098752, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = (cast hxd.Res.get_loader().loadCache("sfx/active/active_grenade_explo.wav", hxd.res.Sound) : hxd.res.Sound);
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
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            var var20: Float = Math.ffloor(0.05 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(364904448);
            if (get2 == null || !(var20 < get2.frames) || !false) {
                if (var20 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var20;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(364904448, var20);
                        cd2.fastCheck.set(364904448, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.gr.Pokebomb.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.prevDir = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.Pokebomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var var12: String = "";
        var var28: Bool;
        var var33: User;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam131):
                    var12 = enumParam131;
                case Active(enumParam132):
                    var12 = enumParam132;
                case Talisman(enumParam133):
                    var12 = enumParam133;
                case BagItem(enumParam134):
                    var12 = enumParam134;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam135):
                    var12 = enumParam135;
                case PreciousLoot(enumParam136):
                    var12 = enumParam136;
                case Meta(enumParam137):
                    var12 = enumParam137;
                case Perk(enumParam138):
                    var12 = enumParam138;
                case Skin(enumParam139):
                    var12 = enumParam139;
                case Head(enumParam140):
                    var12 = enumParam140;
                case Aspect(enumParam141):
                    var12 = enumParam141;
                case BossRushStatueUnlock(enumParam142):
                    var12 = enumParam142;
            }
            item2._itemData = dataItem.byId.get(var12);
        }
        var range: Null<Float> = item2._itemData.commonProps.explosionRange;
        th.filterUntargetables();
        th.filterByClass(en.Mob);
        th.filterBySight(null, false, null);
        th.filterByGrenadeDistance(cast(range, Float), null);
        th.canBeElite(cast 10000);
        var t1: Entity = th.getBest();
        if (t1 == null) {
            this.dropItem(this.item);
        } else {
            var t: en.Mob = (cast t1 : en.Mob);
            if (!t.elite) {
                if (t._infos == null) {
                    t._infos = Data.mob.byId.get(t.type);
                }
                var28 = t._infos.genTags & 1 << 2 != 0;
            } else {
                var28 = true;
            }
            if (var28) {
                super.popError(GetText.inlineL113(Lang.t, "Cette créature ne peut être transformée !", null), null);
                this.dropItem(this.item);
            } else {
                if (this._level == null) {
                    var33 = null;
                } else {
                    var33 = this._level.game.user;
                }
                if (t._infos == null) {
                    t._infos = Data.mob.byId.get(t.type);
                }
                if (var33.getPokebombBlueprintFor(t._infos.id, cast this._level.game.hero.blueprints) == null) {
                    super.popError(GetText.inlineL113(Lang.t, "Aucun nouveau schéma à tirer de cette créature.", null), null);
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

    public override dynamic function canTouch(e: Entity): Bool {
        return Std.is(e, en.Mob);
    }
}
