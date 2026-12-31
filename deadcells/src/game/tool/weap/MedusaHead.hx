// This file has been completely decompiled.
package tool.weap;

import en.bu.MedusaHeadBullet;
import level.LevelMap;
import libs.heaps.slib.AnimManager;
import tool.Cooldown.Weapon;
import en.Active;

class MedusaHead extends tool.Cooldown.Weapon {
    public var spawnedBullet: MedusaHeadBullet;

    public function new(owner: en.Hero, i: tool.InventItem) {
        super(owner, i);
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam29):
                    enumParam = enumParam29;
                case Active(enumParam30):
                    enumParam = enumParam30;
                case Talisman(enumParam31):
                    enumParam = enumParam31;
                case BagItem(enumParam32):
                    enumParam = enumParam32;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam33):
                    enumParam = enumParam33;
                case PreciousLoot(enumParam34):
                    enumParam = enumParam34;
                case Meta(enumParam35):
                    enumParam = enumParam35;
                case Perk(enumParam36):
                    enumParam = enumParam36;
                case Skin(enumParam37):
                    enumParam = enumParam37;
                case Head(enumParam38):
                    enumParam = enumParam38;
                case Aspect(enumParam39):
                    enumParam = enumParam39;
                case BossRushStatueUnlock(enumParam40):
                    enumParam = enumParam40;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        this.itemInf = item._itemData;
    }

    public override function get_cycle(): Int {
        return 0;
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        var curX: Float = (owner2.cx + owner2.xr) * 24.0 + cast(this.itemInf.props.offsetX, Float) * this.owner.dir;
        var owner4: en.Hero = this.owner;
        var levelMap: LevelMap = (owner4._level == null ? null : owner4._level.map);
        var n: Int = Std.int(curX * 0.041666666666666664);
        var n2: Int = Std.int(this.get_shootY() * 0.041666666666666664);
        if (levelMap.hasColl(n, n2)) {
            var owner3: en.Hero = this.owner;
            curX = (owner3.cx + owner3.xr) * 24.0;
        }
        return curX;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 + cast(this.itemInf.props.offsetY, Float);
    }

    public override function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        super.dynOnAttackAnim(s, cinf);
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.45);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var atkRoll: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atkRoll.onHit = (this_, b) -> {
        if (!atkRoll.isSuccess()) {
            return;
        }
        b.bump(this_.dir * cast(this.get_curSkillInf().props.bump, Float), 0.0, null);
        b.setAffectS(46, cast(this.get_curSkillInf().props.duration, Float));
        this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/purpleDLC_MedusaHead_Petrification.wav", hxd.res.Sound); }) : hxd.res.Sound), (b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, null, null, null);
        return;
    };
        var aoeSkillInf: Rows.StrikeRow = this.wInfos.strikeChain[1];
        var atkAoe: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, aoeSkillInf);
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.65);
        this.owner.tryToPlayAtkSound();
        super.consumeAmmo();
        var medusaHeadBullet: MedusaHeadBullet = new MedusaHeadBullet(this, atkRoll, atkAoe);
        medusaHeadBullet.init();
        this.spawnedBullet = medusaHeadBullet;
        this.spawnedBullet.initOrigin(this.get_shootX(), this.get_shootY());
        var setFrame: AnimManager = this.owner.spr.get_anim().play("AtkBowlingEnd", null, null).setFrame(super.get_curSkillInf().hitFrame);
        var animSpd: Float = cast(super.get_curSkillInf().animSpd, Float);
        if (!setFrame.destroyed && setFrame.stack.length > 0) {
            setFrame.stack[setFrame.stack.length - 1].speed = animSpd;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1340080128, cast(aoeSkillInf.props.duration, Float) * this.cd.baseFps, false);
        return false;
    }

    public override function onOutOfAmmoTry(): Void {
        if (this.spawnedBullet == null) {
            this.reset();
            super.prepare(this.owner.weaponsManager.getWeaponAttackSpeed(this));
            return;
        }
        if (!this.cd.fastCheck.exists(1340080128)) {
            this.spawnedBullet.forceTrigger();
        }
    }

    public function reset(): Void {
        this.item.refillAmmo();
        this.spawnedBullet = null;
    }
}
