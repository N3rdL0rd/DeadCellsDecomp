// This file has been completely decompiled.
package en.gr;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class EnemyGrenadeWorm extends en.Grenade {
    public static var __eclids: Array<Int> = [26129, 27931, 38538];

    public function new(from: Entity, timerS: Null<Float> = 3.0) {
        super(from, timerS);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
                spr.set(null, "eggGrenade");
    }

    public override function counter(item: tool.InventItem, tier: Int, playSound: Bool = true): Array<Entity> {
        var enumParam: String;
        if (playSound) {
            var audioRecv = this._level.lAudio;
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            audioRecv.playEventOn((cast loader.loadCache("sfx/env/arrow_block.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        }
        var hero: en.Hero = pr.Game.ME.hero;
        var existings: Int = 0;
        var e: en.mob.S_HeroWorm;
        var e: en.mob.S_HeroWorm = null;
        for (e_it in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43454) : Array<en.mob.S_HeroWorm>)) {
            e = e_it;
            if (e.parent == hero && e.cd.fastCheck.exists(-2071986176) && e.life > 0 && !e.destroyed) {
                existings++;
            }
        }
        var itemKind: tool.InventItemKind = item.kind;
        switch (itemKind) {
            case Weapon(enumParam356):
                enumParam = enumParam356;
            case Active(enumParam357):
                enumParam = enumParam357;
            case Talisman(enumParam358):
                enumParam = enumParam358;
            case BagItem(enumParam359):
                enumParam = enumParam359;
            case __D_Passive:
                enumParam = null;
            case Consumable(enumParam360):
                enumParam = enumParam360;
            case PreciousLoot(enumParam361):
                enumParam = enumParam361;
            case Meta(enumParam362):
                enumParam = enumParam362;
            case Perk(enumParam363):
                enumParam = enumParam363;
            case Skin(enumParam364):
                enumParam = enumParam364;
            case Head(enumParam365):
                enumParam = enumParam365;
            case Aspect(enumParam366):
                enumParam = enumParam366;
            case BossRushStatueUnlock(enumParam367):
                enumParam = enumParam367;
        }
        var limit: Int = (enumParam == "ParryShield" ? 6 : 3);
        while (limit - 3 < existings) {
            for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 43454) : Array<en.mob.S_HeroWorm>)) {
                if (e.parent == hero && e.cd.fastCheck.exists(-2071986176) && e.life > 0 && !e.destroyed) {
                    e.depop();
                    existings--;
                    break;
                }
            }
        }
        var mInf: Rows.MobRow = Data.mob.byId.get("S_HeroWorm");
        var created: Array<Entity> = ([] : Array<Entity>);
        e = (cast en.Mob.createSideKick(hero, "S_HeroWorm", this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroWorm);
        var eCd: tool.Cooldown = e.cd;
        eCd._setF(-2071986176, 99999.0 * e.cd.baseFps, false);
        e.xr = this.xr;
        e.yr = this.yr;
        e.initLife(hero.maxLife * 0.3, null);
        e.maxParentDist = 20.0;
        e.setDurationS(30.0 * (0.85 + Math.random() * 0.15000000000000002));
        e.bump(hero.dir * 0.5, 0.0, null);
        this._level.fx.wormGrenadeParry(e);
        this._level.fx.dirtExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        created.push(e);
        e = (cast en.Mob.createSideKick(hero, "S_HeroWorm", this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroWorm);
        var eCd2: tool.Cooldown = e.cd;
        eCd2._setF(-2071986176, 99999.0 * e.cd.baseFps, false);
        e.xr = this.xr;
        e.yr = this.yr;
        e.initLife(hero.maxLife * 0.3, null);
        e.maxParentDist = 20.0;
        e.setDurationS(30.0 * (0.85 + Math.random() * 0.15000000000000002));
        e.bump(hero.dir * 0.5, -0.2, null);
        this._level.fx.wormGrenadeParry(e);
        this._level.fx.dirtExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        created.push(e);
        e = (cast en.Mob.createSideKick(hero, "S_HeroWorm", this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroWorm);
        var eCd3: tool.Cooldown = e.cd;
        eCd3._setF(-2071986176, 99999.0 * e.cd.baseFps, false);
        e.xr = this.xr;
        e.yr = this.yr;
        e.initLife(hero.maxLife * 0.3, null);
        e.maxParentDist = 20.0;
        e.setDurationS(30.0 * (0.85 + Math.random() * 0.15000000000000002));
        e.bump(hero.dir * 0.5, -0.4, null);
        this._level.fx.wormGrenadeParry(e);
        this._level.fx.dirtExplosion((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 24.0, cast(mInf.flesh1, Int), cast(mInf.flesh2, Int));
        created.push(e);
        super.destroy();
        return created;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.EnemyGrenadeWorm.__eclids;
    }
}
