// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import libs.Cooldown as Pkg_libs_Cooldown;
import libs.Cooldown.CdInst;

class ThrowingSpearWeapon extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        var item: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = item.getKindId() != null;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = item.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo3: Int;
        if (flag2) {
            var maxAmmo2: Int = item.getMaxAmmo();
            var maxAmmo4: Int;
            if (maxAmmo < 0) {
                maxAmmo4 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    maxAmmo4 = maxAmmo2;
                } else {
                    maxAmmo4 = maxAmmo;
                }
            }
            maxAmmo3 = maxAmmo4;
        } else {
            maxAmmo3 = maxAmmo;
        }
        @:bypassAccessor item.ammo = maxAmmo3;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onOutOfAmmoTry(): Void {
        var targetAmmo: en.loot.Ammo = null;
        for (a in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619) : Array<en.loot.Ammo>)) {
            if (a.item == this.item && a._team == pr.Game.ME.hero._team) {
                targetAmmo = a;
            }
        }
        if (targetAmmo == null) {
            for (b in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428) : Array<en.Bullet>)) {
                if (b.itemAmmoRef == this.item && b._team == pr.Game.ME.hero._team) {
                    targetAmmo = b.createAmmoDrop();
                    b.destroy();
                }
            }
        }
        if (targetAmmo == null || targetAmmo.magneting) {
            super.onOutOfAmmoTry();
            return;
        }
        var tcx = targetAmmo.cx;
        var txr = targetAmmo.xr;
        var tcy = targetAmmo.cy;
        var owner3: en.Hero = this.owner;
        var dirToAmmo = (targetAmmo == null ? owner3.dir : ((owner3.cx + owner3.xr) * 24.0 > (targetAmmo.cx + targetAmmo.xr) * 24.0 ? -1 : 1));
        var map2: LevelMap = this.owner._level.map;
        if ((map2.hasColl(tcx, tcy))) {
            var map3: LevelMap = this.owner._level.map;
            if (!(map3.hasColl(tcx, tcy - 1))) {
                tcy--;
            } else {
                var map4: LevelMap;
                map4 = this.owner._level.map;
                var rtProbeX = tcx - dirToAmmo;
                if (!((rtProbeX >= 0 && rtProbeX < map4.wid && tcy >= 0 && tcy < map4.hei ? map4.collisions[rtProbeX + tcy * map4.wid] & 1 != 0 : true))) {
                    tcx -= dirToAmmo;
                    txr = 0.5 + 0.4 * dirToAmmo;
                } else {
                    super.onOutOfAmmoTry();
                    return;
                }
            }
        }
        var map5: LevelMap = this.owner._level.map;
        if (!(map5.hasColl(tcx, tcy + 1))) {
            tcy++;
        }
        this.owner.cancelVelocities();
        {
            var owner4: en.Hero = this.owner;
            var owner2: en.Hero = this.owner;
            var dir: Int = ((targetAmmo == null ? owner2.dir : ((owner2.cx + owner2.xr) * 24.0 > (targetAmmo.cx + targetAmmo.xr) * 24.0 ? -1 : 1)) >= 0 ? 1 : -1);
            if (owner4.onDirChange != null && owner4.dir != dir) {
                owner4.onDirChange(dir);
            }
            @:bypassAccessor owner4.dir = dir;
        }
        var owner5: en.Hero = this.owner;
        var owner6: en.Hero = this.owner;
        this.owner._level.fx.entityTeleport((owner5.cx + owner5.xr) * 24.0, (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5, (tcx + txr) * 24.0, (tcy + 1) * 24 - this.owner.hei * 0.5, cast(this.itemInf.props.color, Int), false, true, true);
        this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/weapon/weapon_throwingspear_tp.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
        var viewport: Viewport = this.owner._level.viewport;
        var cd2: Pkg_libs_Cooldown = viewport.cd;
        cd2._setF(226492416, 0.5 * viewport.cd.baseFps, true, null);
        if (!this.owner.safeTpTo(tcx, tcy, txr, 1.0, true)) {
            return;
        }
        var map6: LevelMap = this.owner._level.map;
        if (!(map6.hasColl(tcx, tcy + 1))) {
            this.owner.bump(this.owner.dir * 0.1, -0.2, null);
        }
        Boot.ME.slowMo(0.3, 0.5, null, null);
        targetAmmo.cancelVelocities();
        targetAmmo.startMagnet(this.owner);
        targetAmmo.unlock();
        var ownerCd: tool.Cooldown = this.owner.cd;
        ownerCd._setF(1449132032, 0.2 * this.owner.cd.baseFps, false);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        var range: Float = (cast 11) * 0.66;
        var item: tool.InventItem = this.item;
        var inf = item.getItemData();
        var ang: Float = (this.owner.dir == 1 ? 0.0 : 3.14);
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        var b: en.bu.ThrowingSpearBullet = new en.bu.ThrowingSpearBullet(this.owner, tool.atk.AttackUtils.createFromHeroWeapon(this, null), ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int));
        b.init();
        b.enableHeroFalling(0.35);
        var propsCount: Int = cast(super.get_curSkillInf().props.count, Int);
        b.pierceCount += propsCount;
        b.shootFromWeapon(this);
        b.maxDist = range * 24.0;
        b.tail = en.BulletTail.LineDots(cast(c, Int));
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        b.removeAllLights(true);
        var value2: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(cast(c, Int), 1.2 * cast(value, Float), 5.0 * value2, 0.35);
        b.onBulletHit = function(e: Entity, a: tool.atk.AttackData): Void {
            if (a.isSuccess() && Std.is(e, en.Mob)) {
                b.touchedEnnemy = true;
                e.bump(b.dir * cast(this.get_curSkillInf().props.bump, Float), 0.0, null);
                e.setAffectS(17, 3.0);
                var propsDuration: Float = cast(inf.props.duration2, Float);
                var scaleHeroValueToTier: Float = Const.scaleHeroValueToTier(inf.props.power2, this.owner.getRelevantTierFor(this.item));
                scaleHeroValueToTier *= 1.0 + this.item.getDamageBonus();
                e.setAffectS(104, propsDuration, scaleHeroValueToTier, null);
                e.setAffectS(8, cast(this.get_curSkillInf().props.duration, Float) * e.getDiminishingFactor(53, 1, 3, null));
            }
        };
        if (this.cd.fastCheck.exists(1522532352)) {
            var bCd: tool.Cooldown = b.cd;
            bCd._setF(1512046592, 99999.0 * b.cd.baseFps, false);
        }
        this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }

    public function resetAmmo(): Void {
        var targetAmmo: en.loot.Ammo = null;
        if (this.owner == null || this.owner._level == null) {
            return;
        }
        var ammoEntities: Array<en.loot.Ammo> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 60619);
        if (ammoEntities != null) {
            for (a in ammoEntities) {
                if (a.item == this.item) {
                    targetAmmo = a;
                }
            }
        }
        if (targetAmmo == null) {
            var bulletEntities: Array<en.Bullet> = pr.Level.inlineL41(this.owner._level.entitiesByClass, 1428);
            if (bulletEntities != null) {
                for (b in bulletEntities) {
                    if (b.itemAmmoRef == this.item) {
                        b.destroy();
                    }
                }
            }
        } else {
            targetAmmo.destroy();
        }
        var item: tool.InventItem = this.item;
        var maxAmmo: Int = this.item.getMaxAmmo();
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = item.getKindId() != null;
        }
        var flag2: Bool;
        if (flag) {
            flag2 = item.getItemData().commonProps.ammo != null;
        } else {
            flag2 = false;
        }
        var maxAmmo3: Int;
        if (flag2) {
            var maxAmmo2: Int = item.getMaxAmmo();
            var maxAmmo4: Int;
            if (maxAmmo < 0) {
                maxAmmo4 = 0;
            } else {
                if (maxAmmo2 < maxAmmo) {
                    maxAmmo4 = maxAmmo2;
                } else {
                    maxAmmo4 = maxAmmo;
                }
            }
            maxAmmo3 = maxAmmo4;
        } else {
            maxAmmo3 = maxAmmo;
        }
        @:bypassAccessor item.ammo = maxAmmo3;
    }
}
