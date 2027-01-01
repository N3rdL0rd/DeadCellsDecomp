// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.heaps.slib.AnimManager;
import ui.hud.Skill;

class GoldDigger extends tool.Weapon {
    public var evolved: Bool;

    public function new(o: en.Hero, i: tool.InventItem, _evolved: Bool) {
        this.evolved = false;
        super(o, i);
        this.evolved = _evolved;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.evolved && cast(this.itemInf.props.bonus, Float) < this.owner._level.game.data.money) {
            this.evolved = true;
            this.replaceItem();
            super.setCritFeedback(cast 99999);
        } else {
            if (this.evolved && this.owner._level.game.data.money < cast(this.itemInf.props.bonus, Float)) {
                this.evolved = false;
                this.replaceItem();
                super.stopCritFeedback();
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.playReleaseSfx(null, null, (null : Null<Float>), null);
        if (super.isLastCycle()) {
            this.owner._level.viewport.shakeS(1.5, 2.0, 0.4);
            this.owner._level.viewport.bumpDir(this.owner.dir, 1.5);
        } else {
            this.owner._level.viewport.bumpDir(this.owner.dir, cast 1);
            this.owner._level.viewport.shakeS(0.45, 0.7, 0.3);
        }
        {
            var owner2: en.Hero = this.owner;
            var value: Float = 0.2 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int = (value > 0.0 ? 1 : -1);
                var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
        this.owner.breakBreakableGround(this.owner.cx + this.owner.dir * 3, this.owner.cy);
        if (super.checkGroundHit(3)) {
            switch (super.get_cycle()) {
                case 0:
                    this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_golddigger_hit1, null, null, null);
                case 1:
                    this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_golddigger_hit2, null, null, null);
                case 2:
                    if (this.evolved) {
                        this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_golddigger_hit3_full, null, null, null);
                    } else {
                        this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_golddigger_hit3, null, null, null);
                    }
                default:
                    throw "cycle exceed";
            }
            if (super.isLastCycle()) {
                var owner3: en.Hero = this.owner;
                var owner4: en.Hero = this.owner;
                this.owner._level.fx.radiusExplosion((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24 * 3, (owner4.cy + owner4.yr) * 24.0, 3.5, 12292352, 0.25);
                var owner5: en.Hero = this.owner;
                var item3: tool.InventItem = this.item;
                var offsetCx: Int = (Std.int(cast(this.itemInf.props.range, Float)) : Int) * this.owner.dir;
                var assetsFxTile: tool.FxTileCache = Assets.fxTile;
                new pow.SeismicStomp(owner5, item3, false, true, offsetCx, 16777215, null, assetsFxTile._fxBigGoldenRock[Std.random(assetsFxTile._fxBigGoldenRock.length)], null);
            }
            var owner6: en.Hero = this.owner;
            var owner7: en.Hero = this.owner;
            this.owner._level.fx.groundStones((owner6.cx + owner6.xr) * 24.0 + this.owner.dir * 24 * 3, (owner7.cy + owner7.yr) * 24.0, null, null);
        }
        var item4: tool.InventItem = this.item;
        var inf: Data.Item = item4.getItemData();
        var anyHit: Bool = false;
        var owner8: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner8._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner8._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var moneyRef: Float;
        var value: Float;
        var propsPrct2: Float;
        var value2: Float;
        super.hitFromWeapon(e, _cycle);
        var critMul: Float = 1.0;
        if (this.item.hasAffix("FilthyRich")) {
            var money: Int = this.owner._level.game.data.money;
            var propsCount: Null<Int> = Data.affix.byId.get("FilthyRich").props.count;
            moneyRef = Const.toFloat(propsCount);
            var propsPrct: Null<Float> = Data.affix.byId.get("FilthyRich").props.prct;
            propsPrct2 = Const.toFloat(propsPrct);
            var prctRef: Float = propsPrct2 - 1.0;
            var bonusCritMul: Float = money / moneyRef * prctRef;
            critMul += bonusCritMul;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, this.evolved);
        atk.critMul *= critMul;
        tool.atk.AttackUtils.hit(atk, e);
        e.bump(cast(((super.isLastCycle() ? this.itemInf.props.bump : 0.2) : Null<Float>), Float) * this.owner.dir * e.getDiminishingFactor(52, 2, 10, null), 0.0, null);
        if (atk.inflictedDmg > 0 && Std.is(e, en.Mob) && !(cast e : en.Mob).isTrashMob()) {
            var variance: Float = 1.0 + Math.random() * cast(this.itemInf.props.prct, Float);
            this.dropGold(Std.int(cast(this.itemInf.props.count, Int) * variance), Std.int(cast(this.itemInf.props.size, Float) * variance), e);
        }
    }

    public function drop(amount: Int, from: Entity): Void {
        var fromCenterY: Float = ((from.cy + from.yr) * 24.0 - from.hei * 0.5) / 24.0;
        var droppedGold: en.Loot = en.Loot.create(LootType.MoneyGold(amount), this.owner._level, from.cx, Std.int(fromCenterY));
        droppedGold.dy = -(0.3 + Math.random() * 0.2);
        var value2: Float = -0.15 + Math.random() * 0.55;
        var owner: en.Hero = this.owner;
        droppedGold.dx = value2 * (from == null ? owner.dir : {
            var ownerX = (owner.cx + owner.xr) * 24.0;
            (from.cx + from.xr) * 24.0 < ownerX ? -1 : 1;
        });
    }

    public function dropGold(goldAmount: Int, dropNumber: Int, from: Entity): Void {
        var totalDropped: Int = 0;
        var i: Int = 0;
        var prevDropNumber: Int = dropNumber - 1;
        while (i < prevDropNumber) {
            i++;
            var droppedAmount: Int = Math.floor(goldAmount / dropNumber);
            totalDropped += droppedAmount;
            this.drop(droppedAmount, from);
        }
        if (goldAmount - totalDropped > 0) {
            this.drop(goldAmount - totalDropped, from);
        }
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (this.evolved) {
            var evolvedAnim: String = cinf.props.altAnim;
            if (evolvedAnim != null) {
                var a: AnimManager = this.owner.spr.get_anim().play(evolvedAnim, null, null).stopOnLastFrame();
                var cinfAnimSpd2: Float;
                if (cinf.animSpd != null) {
                    var cinfAnimSpd: Float = cast(cinf.animSpd, Float);
                    cinfAnimSpd2 = (cinfAnimSpd < 0.0 ? -cinfAnimSpd : cinfAnimSpd);
                } else {
                    cinfAnimSpd2 = 1.0;
                }
                var speed: Float = cinfAnimSpd2 * super.get_curSkill().getCastSpeed();
                if (!a.destroyed && a.stack.length > 0) {
                    a.stack[a.stack.length - 1].speed = speed;
                }
                if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                    a.reverse();
                }
            }
        } else {
            super.dynOnAttackAnim(s, cinf);
        }
    }

    public function replaceItem(): Void {
        var newItem: tool.InventItem = this.item.clone(true, this.itemInf.commonProps.itemId.toString());
        this.owner.inventory.replace(this.item, newItem);
        this.item = newItem;
        var item: tool.InventItem = this.item;
        this.itemInf = item.getItemData();
        if (super.get_hudSkill() != null) {
            var hudSkill: Skill = super.get_hudSkill();
            hudSkill.setIcon(Assets.getItem(this.item.getKindId()));
        }
    }

    public override function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Data.Weapon_strikeChain): Void {
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, super.get_curSkill().getCastSpeed(), null, null, null);
        }
    }
}
