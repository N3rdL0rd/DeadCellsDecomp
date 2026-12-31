// This file has been completely decompiled.
package en.gr;

import level.LevelMap;
import tool.Cooldown.Weapon;
import en.Active;

class SideBomb extends en.gr.GrenadeSkill {
    @:generated public static var __eclids: Array<Int> = [2952, 27854, 27931, 38538];

    public var prevDir: Int = 0;

    public function new(h: en.Hero, i: tool.InventItem) {
        super(h, i);
        this.triggerOnTouchOpponent = true;
        this.color = null;
    }

    public override function init(): Void {
        super.init();
        this.explodeSound = hxd.Res.sfx.active.active_grenade_oil;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "sideBomb", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var fx2: Fx = this._level.fx;
        fx2.sparkBomb((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.radius * this.dir, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) - this.hei, 16745984);
        if (this.prevDir != this.dir) {
            this.prevDir = this.dir;
            var cd2: tool.Cooldown = this.cd;
            cd2.setF("tailLock", 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.has("tailLock")) {
            this._level.fx.tailLine(this, 16754919, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.SideBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var kindId: String;
        var e: en.mob.S_HeroWorm;
        var commonPropsAmmo: Null<Int>;
        var item6: tool.InventItem;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var y: Int;
        var dataMob: cdb.Types.IndexId<Dynamic, Dynamic> = Data.mob;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            item3._itemData = dataItem.byId.get(kindId);
        }
        var mInf: Rows.MobRow = dataMob.byId.get(item3._itemData.props.mob);
        this._level.fx.smokeBombShort((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, cast(mInf.flesh1, Int), null, null);
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 13411091, 120.0, cast 2, 0.6, null);
        var existings: Int = 0;
        var e: en.mob.S_HeroWorm = null;
        for (e2 in (cast this._level.entitiesByClass.get(43454) : Array<en.mob.S_HeroWorm>)) {
            e = e2;
            if (e.parent == this.parent && e.sourceItem == this.item && e.life > 0 && !e.destroyed) {
                existings++;
            }
        }
        while (true) {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item5.kind;
                switch (kind3) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item5._itemData = dataItem2.byId.get(kindId);
            }
            commonPropsAmmo = item5._itemData.commonProps.ammo;
            item6 = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item6.kind;
                switch (kind4) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item6._itemData = dataItem3.byId.get(kindId);
            }
            if (cast(commonPropsAmmo, Int) - (cast(item6._itemData.props.count, Int) : Int) >= existings) {
                break;
            }
            for (e in (cast this._level.entitiesByClass.get(43454) : Array<en.mob.S_HeroWorm>)) {
                if (e.parent == this.parent && e.sourceItem == this.item && e.life > 0 && !e.destroyed) {
                    e.depop();
                    existings--;
                    break;
                }
            }
        }
        var cy2: Int = this.cy;
        if (this._level == null) {
            levelMap = null;
        } else {
            levelMap = this._level.map;
        }
        var n: Int = levelMap.getGroundY(this.cx, cy2) - cy2;
        if (n <= 2) {
            if (this._level == null) {
                levelMap2 = null;
            } else {
                levelMap2 = this._level.map;
            }
            y = levelMap2.getGroundY(this.cx, this.cy);
        } else {
            y = this.cy;
        }
        var i: Int = 0;
        var item7: tool.InventItem = this.item;
        if (item7._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item7.kind;
            switch (kind5) {
                case Weapon(id):
                    kindId = id;
                case Active(id):
                    kindId = id;
                case Talisman(id):
                    kindId = id;
                case BagItem(id):
                    kindId = id;
                case __D_Passive:
                    kindId = null;
                case Consumable(id):
                    kindId = id;
                case PreciousLoot(id):
                    kindId = id;
                case Meta(id):
                    kindId = id;
                case Perk(id):
                    kindId = id;
                case Skin(id):
                    kindId = id;
                case Head(id):
                    kindId = id;
                case Aspect(id):
                    kindId = id;
                case BossRushStatueUnlock(id):
                    kindId = id;
            }
            item7._itemData = dataItem4.byId.get(kindId);
        }
        var propsCount: Null<Int> = item7._itemData.props.count;
        while (i < cast(propsCount, Int)) {
            i++;
            var parent: en.Hero = (cast this.parent : en.Hero);
            var item8: tool.InventItem = this.item;
            if (item8._itemData == null) {
                var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind6: tool.InventItemKind = item8.kind;
                switch (kind6) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item8._itemData = dataItem5.byId.get(kindId);
            }
            var value: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
            var itemData: Rows.ItemRow2 = (cast item8._itemData);
            var createSideKick: en.Mob = en.Mob.createSideKick(parent, item8._itemData.props.mob, this.cx, y, Std.int(value));
            e = (cast createSideKick : en.mob.S_HeroWorm);
            e.sourceItem = this.item;
            e.dx = Math.random() * 0.3 * (Std.random(2) * 2 - 1);
            var parentMaxLife: Int = this.parent.maxLife;
            var item9: tool.InventItem = this.item;
            if (item9._itemData == null) {
                var dataItem6: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind7: tool.InventItemKind = item9.kind;
                switch (kind7) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item9._itemData = dataItem6.byId.get(kindId);
            }
            var parentMaxLife2: Float = parentMaxLife;
            var itemData2: Rows.ItemRow2 = (cast item9._itemData);
            var props2: Rows.ItemRowProps = item9._itemData.props;
            var prct: Null<Float> = props2.prct;
            e.initLife(parentMaxLife2 * cast(props2.prct, Float), null);
            e.addAllAffixesFrom(this.item);
            var item10: tool.InventItem = this.item;
            if (item10._itemData == null) {
                var dataItem7: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind8: tool.InventItemKind = item10.kind;
                switch (kind8) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item10._itemData = dataItem7.byId.get(kindId);
            }
            var itemData3: Rows.ItemRow2 = (cast item10._itemData);
            var commonProps: Rows.ItemRowCommonProps = item10._itemData.commonProps;
            var explosionRange: Null<Float> = commonProps.explosionRange;
            e.maxParentDist = cast(commonProps.explosionRange, Float);
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                var dataItem8: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind9: tool.InventItemKind = item4.kind;
                switch (kind9) {
                    case Weapon(id):
                        kindId = id;
                    case Active(id):
                        kindId = id;
                    case Talisman(id):
                        kindId = id;
                    case BagItem(id):
                        kindId = id;
                    case __D_Passive:
                        kindId = null;
                    case Consumable(id):
                        kindId = id;
                    case PreciousLoot(id):
                        kindId = id;
                    case Meta(id):
                        kindId = id;
                    case Perk(id):
                        kindId = id;
                    case Skin(id):
                        kindId = id;
                    case Head(id):
                        kindId = id;
                    case Aspect(id):
                        kindId = id;
                    case BossRushStatueUnlock(id):
                        kindId = id;
                }
                item4._itemData = dataItem8.byId.get(kindId);
            }
            var itemData4: Rows.ItemRow2 = (cast item4._itemData);
            var props3: Rows.ItemRowProps = item4._itemData.props;
            var duration: Null<Float> = props3.duration;
            e.setDurationS(cast(props3.duration, Float) * (0.85 + Math.random() * 0.15000000000000002));
        }
        this._level.lAudio.playEventAt(hxd.Res.sfx.enm.enm_sidekick_worm_pop, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, null, null);
    }
}
