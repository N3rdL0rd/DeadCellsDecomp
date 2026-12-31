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
        this.explodeSound = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_oil.wav", hxd.res.Sound); }) : hxd.res.Sound);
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
            cd2._setF(364904448, 0.05 * this.cd.baseFps, false);
        }
        if (!this.cd.fastCheck.exists(364904448)) {
            this._level.fx.tailLine(this, 16754919, 0.75, 2.0, 0.75, this.radius * this.dir, -this.radius);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.SideBomb.__eclids;
    }

    public override dynamic function onTrigger(): Void {
        var enumParam: String;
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
                case Weapon(enumParam407):
                    enumParam = enumParam407;
                case Active(enumParam408):
                    enumParam = enumParam408;
                case Talisman(enumParam409):
                    enumParam = enumParam409;
                case BagItem(enumParam410):
                    enumParam = enumParam410;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam411):
                    enumParam = enumParam411;
                case PreciousLoot(enumParam412):
                    enumParam = enumParam412;
                case Meta(enumParam413):
                    enumParam = enumParam413;
                case Perk(enumParam414):
                    enumParam = enumParam414;
                case Skin(enumParam415):
                    enumParam = enumParam415;
                case Head(enumParam416):
                    enumParam = enumParam416;
                case Aspect(enumParam417):
                    enumParam = enumParam417;
                case BossRushStatueUnlock(enumParam418):
                    enumParam = enumParam418;
            }
            item3._itemData = dataItem.byId.get(enumParam);
        }
        var mInf: Rows.MobRow = dataMob.byId.get(item3._itemData.props.mob);
        this._level.fx.smokeBombShort((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, cast(mInf.flesh1, Int), null, null);
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 48.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 13411091, 120.0, cast 2, 0.6, null);
        var existings: Int = 0;
        var e: en.mob.S_HeroWorm = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43454) : Array<en.mob.S_HeroWorm>)) {
            e = e_it;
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
                    case Weapon(enumParam419):
                        enumParam = enumParam419;
                    case Active(enumParam420):
                        enumParam = enumParam420;
                    case Talisman(enumParam421):
                        enumParam = enumParam421;
                    case BagItem(enumParam422):
                        enumParam = enumParam422;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam423):
                        enumParam = enumParam423;
                    case PreciousLoot(enumParam424):
                        enumParam = enumParam424;
                    case Meta(enumParam425):
                        enumParam = enumParam425;
                    case Perk(enumParam426):
                        enumParam = enumParam426;
                    case Skin(enumParam427):
                        enumParam = enumParam427;
                    case Head(enumParam428):
                        enumParam = enumParam428;
                    case Aspect(enumParam429):
                        enumParam = enumParam429;
                    case BossRushStatueUnlock(enumParam430):
                        enumParam = enumParam430;
                }
                item5._itemData = dataItem2.byId.get(enumParam);
            }
            commonPropsAmmo = item5._itemData.commonProps.ammo;
            item6 = this.item;
            if (item6._itemData == null) {
                var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind4: tool.InventItemKind = item6.kind;
                switch (kind4) {
                    case Weapon(enumParam431):
                        enumParam = enumParam431;
                    case Active(enumParam432):
                        enumParam = enumParam432;
                    case Talisman(enumParam433):
                        enumParam = enumParam433;
                    case BagItem(enumParam434):
                        enumParam = enumParam434;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam435):
                        enumParam = enumParam435;
                    case PreciousLoot(enumParam436):
                        enumParam = enumParam436;
                    case Meta(enumParam437):
                        enumParam = enumParam437;
                    case Perk(enumParam438):
                        enumParam = enumParam438;
                    case Skin(enumParam439):
                        enumParam = enumParam439;
                    case Head(enumParam440):
                        enumParam = enumParam440;
                    case Aspect(enumParam441):
                        enumParam = enumParam441;
                    case BossRushStatueUnlock(enumParam442):
                        enumParam = enumParam442;
                }
                item6._itemData = dataItem3.byId.get(enumParam);
            }
            if (cast(commonPropsAmmo, Int) - (cast(item6._itemData.props.count, Int) : Int) >= existings) {
                break;
            }
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43454) : Array<en.mob.S_HeroWorm>)) {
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
                case Weapon(enumParam443):
                    enumParam = enumParam443;
                case Active(enumParam444):
                    enumParam = enumParam444;
                case Talisman(enumParam445):
                    enumParam = enumParam445;
                case BagItem(enumParam446):
                    enumParam = enumParam446;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam447):
                    enumParam = enumParam447;
                case PreciousLoot(enumParam448):
                    enumParam = enumParam448;
                case Meta(enumParam449):
                    enumParam = enumParam449;
                case Perk(enumParam450):
                    enumParam = enumParam450;
                case Skin(enumParam451):
                    enumParam = enumParam451;
                case Head(enumParam452):
                    enumParam = enumParam452;
                case Aspect(enumParam453):
                    enumParam = enumParam453;
                case BossRushStatueUnlock(enumParam454):
                    enumParam = enumParam454;
            }
            item7._itemData = dataItem4.byId.get(enumParam);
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
                    case Weapon(enumParam455):
                        enumParam = enumParam455;
                    case Active(enumParam456):
                        enumParam = enumParam456;
                    case Talisman(enumParam457):
                        enumParam = enumParam457;
                    case BagItem(enumParam458):
                        enumParam = enumParam458;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam459):
                        enumParam = enumParam459;
                    case PreciousLoot(enumParam460):
                        enumParam = enumParam460;
                    case Meta(enumParam461):
                        enumParam = enumParam461;
                    case Perk(enumParam462):
                        enumParam = enumParam462;
                    case Skin(enumParam463):
                        enumParam = enumParam463;
                    case Head(enumParam464):
                        enumParam = enumParam464;
                    case Aspect(enumParam465):
                        enumParam = enumParam465;
                    case BossRushStatueUnlock(enumParam466):
                        enumParam = enumParam466;
                }
                item8._itemData = dataItem5.byId.get(enumParam);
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
                    case Weapon(enumParam467):
                        enumParam = enumParam467;
                    case Active(enumParam468):
                        enumParam = enumParam468;
                    case Talisman(enumParam469):
                        enumParam = enumParam469;
                    case BagItem(enumParam470):
                        enumParam = enumParam470;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam471):
                        enumParam = enumParam471;
                    case PreciousLoot(enumParam472):
                        enumParam = enumParam472;
                    case Meta(enumParam473):
                        enumParam = enumParam473;
                    case Perk(enumParam474):
                        enumParam = enumParam474;
                    case Skin(enumParam475):
                        enumParam = enumParam475;
                    case Head(enumParam476):
                        enumParam = enumParam476;
                    case Aspect(enumParam477):
                        enumParam = enumParam477;
                    case BossRushStatueUnlock(enumParam478):
                        enumParam = enumParam478;
                }
                item9._itemData = dataItem6.byId.get(enumParam);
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
                    case Weapon(enumParam479):
                        enumParam = enumParam479;
                    case Active(enumParam480):
                        enumParam = enumParam480;
                    case Talisman(enumParam481):
                        enumParam = enumParam481;
                    case BagItem(enumParam482):
                        enumParam = enumParam482;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam483):
                        enumParam = enumParam483;
                    case PreciousLoot(enumParam484):
                        enumParam = enumParam484;
                    case Meta(enumParam485):
                        enumParam = enumParam485;
                    case Perk(enumParam486):
                        enumParam = enumParam486;
                    case Skin(enumParam487):
                        enumParam = enumParam487;
                    case Head(enumParam488):
                        enumParam = enumParam488;
                    case Aspect(enumParam489):
                        enumParam = enumParam489;
                    case BossRushStatueUnlock(enumParam490):
                        enumParam = enumParam490;
                }
                item10._itemData = dataItem7.byId.get(enumParam);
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
                    case Weapon(enumParam491):
                        enumParam = enumParam491;
                    case Active(enumParam492):
                        enumParam = enumParam492;
                    case Talisman(enumParam493):
                        enumParam = enumParam493;
                    case BagItem(enumParam494):
                        enumParam = enumParam494;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam495):
                        enumParam = enumParam495;
                    case PreciousLoot(enumParam496):
                        enumParam = enumParam496;
                    case Meta(enumParam497):
                        enumParam = enumParam497;
                    case Perk(enumParam498):
                        enumParam = enumParam498;
                    case Skin(enumParam499):
                        enumParam = enumParam499;
                    case Head(enumParam500):
                        enumParam = enumParam500;
                    case Aspect(enumParam501):
                        enumParam = enumParam501;
                    case BossRushStatueUnlock(enumParam502):
                        enumParam = enumParam502;
                }
                item4._itemData = dataItem8.byId.get(enumParam);
            }
            var itemData4: Rows.ItemRow2 = (cast item4._itemData);
            var props3: Rows.ItemRowProps = item4._itemData.props;
            var duration: Null<Float> = props3.duration;
            e.setDurationS(cast(props3.duration, Float) * (0.85 + Math.random() * 0.15000000000000002));
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_sidekick_worm_pop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.5, null, null);
    }
}
