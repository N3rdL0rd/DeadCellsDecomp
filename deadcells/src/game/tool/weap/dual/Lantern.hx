// This file has been completely decompiled.
package tool.weap.dual;

import level.LevelMap;
import level.Platform;
import libs.heaps.slib.AnimManager;
import tool.Weapon;

class LanternMelee extends tool.Weapon {
    public var markedEnemies: Array<Entity>;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.markedEnemies = ([] : Array<Entity>);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        this.owner._level.viewport.shakeS(0.3, 0.7, 0.3);
        {
            var owner2: en.Hero = this.owner;
            var value: Float = 0.1 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int = (value > 0.0 ? 1 : -1);
                var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var absDiff: Float;
                if (owner2.get_pf() == null) {
                    absDiff = 0.0;
                } else {
                    var ownerCellX: Float;
                    ownerCellX = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var diff: Float;
                    diff = ownerCellX - left;
                    absDiff = (diff < 0.0 ? -diff : diff);
                }
                if (value2 < absDiff) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
            }
        }
        if (super.get_cycle() == 2) {
            var owner3: en.Hero = this.owner;
            var flag: Bool;
            if (owner3._level != null) {
                var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                if (levelMap != null) {
                    var levelMap2: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var cx2: Int;
                    cx2 = owner3.cx;
                    var belowOwnerCy: Int;
                    belowOwnerCy = owner3.cy + 1;
                    var levelMap3: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap2.hasColl(cx2, belowOwnerCy)) && owner3.yr >= (owner3._level == null ? null : owner3._level.map).getGroundYr(owner3.cx, owner3.cy, owner3.xr, owner3.yr) && owner3.dy == 0.0) {
                        flag = true;
                    } else {
                        if (!owner3.ignoreSlopes && Math.abs(owner3.dy) < 0.1) {
                            if (owner3._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner3._level.map;
                            }
                            cx = owner3.cx;
                            cy = owner3.cy;
                            flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            if (flag && this.owner.sightCheckCase(this.owner.cx + this.owner.dir * 3, this.owner.cy, (null : Null<Int>))) {
                var owner4: en.Hero;
                owner4 = this.owner;
                var owner5: en.Hero;
                owner5 = this.owner;
                this.owner._level.fx.groundStones((owner4.cx + owner4.xr) * 24.0 + this.owner.dir * 24 * 3, (owner5.cy + owner5.yr) * 24.0, null, 0.7);
            }
        }
        var anyHit: Bool = false;
        var owner6: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner6._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner6._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                anyHit = true;
                this.hitFromWeapon(e2);
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var eCd: tool.Cooldown;
        var mob: en.Mob;
        var flag: Bool;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (Std.is(e, en.Mob)) {
            if (e.life > 0 && !e.destroyed) {
                eCd = e.cd;
                eCd.setF("lanternHitMarked", cast(this.itemInf.props.duration, Float) * e.cd.baseFps, false);
                this.markedEnemies.push(e);
            } else {
                this.markedEnemies.remove(e);
                this.gainSoul(e);
            }
        }
        if (super.isLastCycle()) {
            var f: Float = e.getDiminishingFactor(33, 5, 20, null);
            e.bump(0.2 * this.owner.dir * f, 0.0, null);
            if (Std.is(e, en.Mob)) {
                mob = (cast e : en.Mob);
                if (mob._infos == null) {
                    mob._infos = Data.mob.byId.get(mob.type);
                }
                flag = mob._infos.genTags.has(Data.Mob_genTags.WorldBoss);
            } else {
                flag = false;
            }
            if (flag) {
                this.gainSoul(e);
            }
        }
    }

    public function gainSoul(e: Entity): Void {
        var lanternRanged: tool.Weapon = this.owner.weaponsManager.findInMain(tool.weap.dual.Lantern.LanternRanged);
        if (lanternRanged != null) {
            (cast lanternRanged : tool.weap.dual.Lantern.LanternRanged).gainSoul(e);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var i: Int = 0;
        while (i < this.markedEnemies.length) {
            var e: Entity;
            e = this.markedEnemies[i];
            if (e.life > 0 && !e.destroyed) {
                if (!e.cd.has("lanternHitMarked")) {
                    this.markedEnemies.remove(e);
                } else {
                    i++;
                }
            } else {
                this.gainSoul(e);
                this.markedEnemies.remove(e);
            }
        }
    }
}

class LanternRanged extends tool.weap.BaseBow {
    public var recentPos: tool.FPoint;
    public var souls: Array<en.SmallSoul>;
    public var maxDist: Float;
    public var maxSpeed: Float;
    public var bulletSoul: en.SmallSoul;
    public var ringOffset: Float;
    public var lastNbSoulCast: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.lastNbSoulCast = 0;
        this.ringOffset = 0.0;
        this.souls = ([] : Array<en.SmallSoul>);
        super(o, i);
        this.recentPos = new tool.FPoint((o.cx + o.xr) * 24.0, (o.cy + o.yr) * 24.0 - o.hei * 0.5);
        this.maxDist = cast(this.itemInf.props.distance, Float) * 24.0;
        this.maxSpeed = cast(this.itemInf.props.speed2, Float) * 24.0;
        for (s in this.skills) {
            s.dynOnChargeStart = function() {
        if (!this.disableSounds) {
            this.playChargeSfx(null, null, (null : Null<Float>), null);
        }
        this.bowChargeF = 0.0;
        this.fullChargeAnnounce = 0;
        var loop: libs.heaps.slib.AnimManager = this.owner.spr.get_anim().play(this.getAnimId()).loop(null);
        var animSpeed: Float = cast(this.getAnimSpeed(), Float);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = animSpeed;
        }
        loop.setPlayRatio(this.startAnimRatio);
        this.onBowChargeStart();
    };
            s.dynOnCharging = function(sr: Float) {
        this.onBowCharging(sr);
        var ar: Float = this.owner.spr.get_anim().getPlayRatio();
        if (this.owner.spr.groupName != this.getAnimId()) {
            this.owner.spr.get_anim().play(this.getAnimId()).loop(null);
            this.owner.spr.get_anim().setPlayRatio(ar);
        }
        var animSpeed: Float = cast(this.getAnimSpeed(), Float);
        var nbSoulCast: Int = this.getNbSoulCast();
        var propsPct: Float = cast(this.get_curSkillInf().props.pct, Float);
        var speed: Float = animSpeed * (1.0 + nbSoulCast * propsPct);
        var anim: libs.heaps.slib.AnimManager = this.owner.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = speed;
        }
    };
        }
        var i2: Int = 0;
        var itemAmmo: Int = this.item.ammo;
        while (i2 < itemAmmo) {
            i2++;
            this.createSoulFrom(this.owner);
        }
    }

    public function createSoulFrom(e: Entity): en.SmallSoul {
        var ret: en.SmallSoul = new en.SmallSoul(e._level, e.cx, e.cy, true);
        ret.init();
        ret.sprScaleX = ret.sprScaleY = 0.4;
        this.souls.push(ret);
        return ret;
    }

    public override function dispose(): Void {
        super.dispose();
        for (s in this.souls) {
            s.setActive(false);
            s.destroy();
        }
    }

    public function gainSoul(e: Entity): Void {
        var flag: Bool;
        var hasAmmo: Bool;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        if ((pr.Game.ME == null || pr.Game.ME.data.cgData == null || !pr.Game.ME.data.cgData.unlimitedAmmo) && this.item.ammo >= this.item.getMaxAmmo()) {
            return;
        }
        var item: tool.InventItem = this.item;
        var nextAmmo: Int = item.ammo + 1;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = item.getKindId() != null;
        }
        if (flag) {
            hasAmmo = item.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        if (hasAmmo) {
            var maxAmmo: Int = item.getMaxAmmo();
            if (nextAmmo < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < nextAmmo) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = nextAmmo;
                }
            }
            maxAmmo3 = maxAmmo2;
        } else {
            maxAmmo3 = nextAmmo;
        }
        @:bypassAccessor item.ammo = maxAmmo3;
        super.updateAmmoHud();
        var newSoul: en.SmallSoul = this.createSoulFrom(e);
        var newSoulCd: tool.Cooldown = newSoul.cd;
        newSoulCd.setF("naturalEase", newSoul.cd.baseFps, false);
        newSoul.bumpAwayFrom(this.owner, 3.0, null);
    }

    public function consumeSoul(): en.SmallSoul {
        if (this.item.ammo <= 0) {
            return null;
        }
        var item: tool.InventItem = this.item;
        var prevAmmo: Int = item.ammo - 1;
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = item.getKindId() != null;
        }
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = item.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        var ammo: Int;
        if (hasAmmo) {
            var maxAmmo: Int = item.getMaxAmmo();
            var maxAmmo2: Int;
            if (prevAmmo < 0) {
                maxAmmo2 = 0;
            } else {
                if (maxAmmo < prevAmmo) {
                    maxAmmo2 = maxAmmo;
                } else {
                    maxAmmo2 = prevAmmo;
                }
            }
            ammo = maxAmmo2;
        } else {
            ammo = prevAmmo;
        }
        @:bypassAccessor item.ammo = ammo;
        super.updateAmmoHud();
        return this.souls.shift();
    }

    public override function interrupt(): Void {
        var dynamicCharge: Int = super.get_curSkillInf().dynamicCharge.toInt();
        var flag: Bool;
        if (dynamicCharge == 3) {
            var curSkill: tool.Weapon.WeaponSkill = super.get_curSkill();
            var value: Float;
            if (curSkill.chargeF <= 0.01) {
                value = 1.0;
            } else {
                var value2: Float;
                value2 = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                value = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
            }
            flag = value >= 1.0;
        } else {
            flag = false;
        }
        var flag2: Bool;
        if (flag) {
            var item: tool.InventItem = this.item;
            var flag3: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag3 = false;
            } else {
                flag3 = item.getKindId() != null;
            }
            var hasAmmo: Bool;
            if (flag3) {
                hasAmmo = item.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            flag2 = !hasAmmo || this.item.ammo > 0;
        } else {
            flag2 = false;
        }
        if (flag2) {
            super.dynamicChargeExecute();
        }
        if (!this.destroyed && super.get_curSkill() != null) {
            super.get_curSkill().interrupt();
        }
        this.playShootAnim();
    }

    public override function playShootAnim(): Void {
        var id: String = super.get_curSkillInf().animId;
        var speed: Null<Float> = super.getAnimSpeed();
        var play: AnimManager = this.owner.spr.get_anim().play(id, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(speed, Float);
        }
        play.stopOnLastFrame();
        this.owner.pushScarf(1.5);
    }

    public override function initAnimIds(): Void {
        this.chargeAnims = ["AtkLanternLoadCast", "AtkLanternLoadCast"];
        this.shootAnims = ["AtkLanternCast", "AtkLanternCast"];
    }

    public override function killEntities(): Void {
        if (this.souls == null) {
            return;
        }
        for (s in this.souls) {
            s.destroy();
        }
        this.souls = ([] : Array<en.SmallSoul>);
    }

    public function getNbSoulCast(): Int {
        if (!super.isCharging()) {
            return -1;
        }
        var singleChargeTime: Float = super.get_curSkillInf().charge / super.get_attackSpeed();
        var charge: Float = super.getBowElapsedChargeS() - singleChargeTime;
        if (charge < 0.0) {
            return -1;
        }
        var itemAmmo: Int = this.item.ammo;
        var value: Float = charge / singleChargeTime;
        var value2: Int;
        if (value >= 0.0) {
            value2 = Std.int(value);
        } else {
            var value3: Int = Std.int(value);
            value2 = (value == value3 ? value3 : value3 - 1);
        }
        return (itemAmmo < 1 + value2 ? itemAmmo : 1 + value2);
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
        var n: Int = this.getNbSoulCast();
        var targets: Array<Entity> = ([] : Array<Entity>);
        for (i in 0...n) {
            var b: en.Bullet = this.shootSingleSoul(i, n, targets);
            var curSkillInf = super.get_curSkillInf();
            var props = curSkillInf.props;
            var value: Float = cast(props.tick, Float) * i;
            b.bulletDelayF = (value <= 0.0 ? 0.0 : 60.0 * value);
            if (bulletsOut != null) {
                bulletsOut.push(b);
            }
        }
        this.owner._level.viewport.shakeS(0.4, 0.8, 0.2 + cast(super.get_curSkillInf().props.tick, Float) * n);
        var owner: en.Hero = this.owner;
        var value2: Float = 0.1 * -this.owner.dir * n;
        if (owner.life > 0 && !owner.destroyed) {
            var n2: Int = (value2 > 0.0 ? 1 : -1);
            var value3: Float = 0.5 + (owner.dx + owner.bdx + (value2 < 0.0 ? -value2 : value2)) * 5.0;
            var absDiff: Float;
            if (owner.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float = owner.cx + owner.xr;
                var left: Int;
                if (n2 == -1) {
                    left = owner.get_pf().left;
                } else {
                    var pf = owner.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value3 < absDiff) {
                (cast owner : Entity).bump(value2, 0.0, true);
            }
        }
        super.stopCritFeedback();
    }

    public function shootSingleSoul(index: Int, total: Int, targeted: Array<Entity>): en.Bullet {
        var item3: tool.InventItem = this.item;
        item3.getItemData();
        var ang: Float;
        var inf: Data.Item = item3._itemData;
        var range: Float = (cast Const.value0("ShootRange")) * cast(inf.props.range, Float);
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.8);
        this.bulletSoul = this.consumeSoul();
        var bulletSoulCd: tool.Cooldown = this.bulletSoul.cd;
        bulletSoulCd.setF("lockAppearance", 0.5 * this.bulletSoul.cd.baseFps, false);
        var owner3: en.Hero = this.owner;
        var th: tool.TargetHelper = owner3._team.get_targetHelper().init(owner3);
        th.filterOnlyInFront();
        th.filterUntargetables();
        th.filterByDistance(range + 3.0, null, null);
        th.filterBySight(null, (null : Null<Int>));
        th.removeBreakables();
        th.closestTo(th.owner, range, 1.0);
        th.wounded(cast 1);
        th.weaks(cast 2);
        th.front(cast 3);
        var e: Entity;
        var e: Entity;
        for (e2 in targeted) {
            e = e2;
            th.same(e, cast -2);
        }
        th.is(en.Mob, cast 5);
        e = th.getBest();
        if (e != null) {
            targeted.push(e);
        }
        if (e != null) {
            if (this.bulletSoul == null) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var eCellX: Float;
                eCellX = e.cx + e.xr;
                var value2: Float;
                value2 = e.hei * 0.25;
                ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.random() * value2 * (Std.random(2) * 2 - 1) - ((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5), eCellX * 24.0 - (owner2.cx + owner2.xr) * 24.0);
            } else {
                var bulletSoul2: en.SmallSoul;
                bulletSoul2 = this.bulletSoul;
                var eCellX: Float;
                eCellX = e.cx + e.xr;
                var value4: Float;
                value4 = e.hei * 0.25;
                ang = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 + Math.random() * value4 * (Std.random(2) * 2 - 1) - ((bulletSoul2.cy + bulletSoul2.yr) * 24.0 - bulletSoul2.hei * 0.5), eCellX * 24.0 - (bulletSoul2.cx + bulletSoul2.xr) * 24.0);
            }
        } else {
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
        }
        if (e == null && this.owner.cd.has("magicSalveRecentTarget")) {
            var bulletSoul3: en.SmallSoul = this.bulletSoul;
            ang = Math.atan2(Std.int(this.recentPos.y / 24.0) - (bulletSoul3.cy + bulletSoul3.yr), Std.int(this.recentPos.x / 24.0) - (bulletSoul3.cx + bulletSoul3.xr)) + (0.03 + Math.random() * 0.07) * (Std.random(2) * 2 - 1);
        }
        var ownerAlive: Bool;
        if (e != null) {
            var owner4: en.Hero = this.owner;
            ownerAlive = owner4.life > 0 && !owner4.destroyed;
        } else {
            ownerAlive = false;
        }
        if (ownerAlive) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("magicSalveRecentTarget", 0.5 * this.owner.cd.baseFps, false);
            var recentPos: tool.FPoint = this.recentPos;
            recentPos.x = (e.cx + e.xr) * 24.0;
            recentPos.y = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
        }
        var item4: tool.InventItem = this.item;
        inf = item4.getItemData();
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, total >= cast(this.itemInf.props.count, Int));
        var b: en.bu.LanternSoulBullet = new en.bu.LanternSoulBullet(this.owner, atk, ang, cast(inf.props.speed, Float), cast(super.get_curSkillInf().fxProps.fxInnerColor, Int), cast(super.get_curSkillInf().fxProps.fxOuterColor, Int), this.bulletSoul);
        b.init();
        b.ignoreWalls = true;
        b.shootFromWeapon(this, false);
        b.maxDist = range * 24.0;
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value5: Null<Float> = cast 2;
        if (value5 == null) {
            value5 = 1.0;
        }
        b.removeAllLights(true);
        b.createLight(glowColor, 1.2 * cast(value5, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        var propsScale: Null<Float> = super.get_curSkillInf().props.scale;
        b.sprScaleX = b.sprScaleY = cast(propsScale, Float);
        this.owner._level.fx.sonicShoot(this.get_shootX(), this.get_shootY(), ang, cast(super.get_curSkillInf().fxProps.fxInnerColor, Int));
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), cast(super.get_curSkillInf().glowColor, Int), 48.0, 0.8, null, null);
        return b;
    }

    public override function get_shootX(): Float {
        var flag: Bool;
        if (this.bulletSoul != null) {
            var bulletSoul2: en.SmallSoul = this.bulletSoul;
            flag = bulletSoul2.life > 0 && !bulletSoul2.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var bulletSoul3: en.SmallSoul = this.bulletSoul;
            return (bulletSoul3.cx + bulletSoul3.xr) * 24.0;
        }
        return super.get_shootX();
    }

    public override function get_shootY(): Float {
        var flag: Bool;
        if (this.bulletSoul != null) {
            var bulletSoul2: en.SmallSoul = this.bulletSoul;
            flag = bulletSoul2.life > 0 && !bulletSoul2.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var bulletSoul3: en.SmallSoul = this.bulletSoul;
            return (bulletSoul3.cy + bulletSoul3.yr) * 24.0;
        }
        return super.get_shootY();
    }

    public function getTargetSpot(index: Int): h2d.col.Point {
        var charged: Bool = this.getNbSoulCast() > index;
        if (charged) {
            return this.getChargedTargetSpot(index);
        }
        return this.getNormalTargetSpot(index);
    }

    public function getChargedTargetSpot(index: Int): h2d.col.Point {
        var dist: Int = 48;
        var tick: Float = Math.PI * 2.0 / this.getNbSoulCast();
        var angle: Float = this.ringOffset + tick * index;
        var owner2: en.Hero = this.owner;
        var ownerCellX: Float = owner2.cx + owner2.xr;
        var sinVal: Float = Math.sin(angle);
        sinVal *= dist;
        var owner3: en.Hero = this.owner;
        return new h2d.col.Point(ownerCellX * 24.0 + sinVal, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 + Math.cos(angle) * dist);
    }

    public function getNormalTargetSpot(index: Int): h2d.col.Point {
        var ftime: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
        var nucleusAng: Float = Math.cos(ftime * 0.006 * Math.PI);
        var tick: Float = Math.PI * 2.0 / this.souls.length;
        var currentAng: Float = nucleusAng + tick * index;
        var ftime2: Float = (pr.Game.ME == null ? 0.0 : pr.Game.ME.ftime);
        var bobRatio: Float = Math.sin(ftime2 * 0.006 * Math.PI * 2.0 * 1.5 + Math.PI * (index / this.souls.length));
        var owner2: en.Hero = this.owner;
        var centerX: Float = (owner2.cx + owner2.xr) * 24.0 - this.owner.dir * 24 * 1.5;
        var owner3: en.Hero = this.owner;
        var centerY: Float = (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5 - 18.0;
        var maxDist: Float = 18.0;
        var offsetX: Float = Math.cos(currentAng) * bobRatio * maxDist;
        var offsetY: Float = Math.sin(currentAng) * bobRatio * maxDist;
        return new h2d.col.Point(centerX + offsetX, centerY + offsetY);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var smallSouls: Array<en.SmallSoul> = ([] : Array<en.SmallSoul>);
        for (soul in this.souls) {
            if (soul.life > 0 && !soul.destroyed) {
                smallSouls.push(soul);
            }
        }
        if (smallSouls.length != this.item.ammo) {
            this.killEntities();
            var i: Int = 0;
            var itemAmmo: Int = this.item.ammo;
            while (i < itemAmmo) {
                i++;
                this.createSoulFrom(this.owner);
            }
        }
    }

    public override function postUpdate(): Void {
        var nbSoulCast: Int = this.getNbSoulCast();
        this.ringOffset += this.owner._level.tmod * nbSoulCast * 0.01 * this.owner.dir;
        if (this.ringOffset >= Math.PI * 2.0) {
            this.ringOffset -= Math.PI * 2.0;
        }
        if (this.souls == null) {
            this.souls = ([] : Array<en.SmallSoul>);
        }
        super.postUpdate();
        if (!this.critFeedback && super.isCharging() && nbSoulCast >= cast(this.itemInf.props.count, Int)) {
            super.setCritFeedback(super.get_curSkillInf().props.fullCharge);
            this.owner._level.lAudio.playEventOn(hxd.Res.sfx.weapon.hit_crit, this.owner, 1.0, 1.0, "soulLoad");
        }
        if (super.isCharging() && this.lastNbSoulCast < nbSoulCast) {
            this.owner._level.lAudio.playEventOn(hxd.Res.sfx.weapon.weapon_lantern_soul_charge, this.owner, 1.0, 1.0, "soulLoad");
        }
        var soulsLength: Int = this.souls.length;
        for (i in 0...soulsLength) {
            var charged: Bool;
            charged = i < nbSoulCast;
            var newSpot: h2d.col.Point;
            newSpot = this.getTargetSpot(i);
            var flag: Bool;
            if (this.souls[i] != null) {
                var soul: en.SmallSoul;
                soul = this.souls[i];
                flag = !(soul.life > 0 && !soul.destroyed);
            } else {
                flag = true;
            }
            if (flag) {
                continue;
            }
            if (charged) {
                this.souls[i].charged = true;
                this.souls[i].overrideColor(16739840, null);
                var cd2: tool.Cooldown;
                cd2 = this.souls[i].cd;
                cd2.setF("naturalEase", 99999.0 * this.souls[i].cd.baseFps, false);
                this.souls[i].followFactor = 3.0;
                var soul2: en.SmallSoul;
                soul2 = this.souls[i];
                soul2.sprScaleX = soul2.sprScaleY = 1.0;
                this.souls[i].angTrail = (this.owner.dir == 1 ? 0.0 : 3.14);
            } else {
                if (!this.souls[i].cd.fastCheck.exists(1442840576)) {
                    this.souls[i].charged = false;
                    this.souls[i].overrideColor(5583871, null);
                    var cd3: tool.Cooldown;
                    cd3 = this.souls[i].cd;
                    cd3.unset("naturalEase");
                    this.souls[i].followFactor = 1.0;
                    var soul3: en.SmallSoul;
                    soul3 = this.souls[i];
                    soul3.sprScaleX = soul3.sprScaleY = 0.4;
                    this.souls[i].angTrail = Math.PI * 0.5;
                }
            }
            var soul4: en.SmallSoul;
            soul4 = this.souls[i];
            var newSpotX: Float;
            newSpotX = newSpot.x;
            soul4.targetX = newSpot.x;
            var soul5: en.SmallSoul;
            soul5 = this.souls[i];
            var newSpotY: Float;
            newSpotY = newSpot.y;
            soul5.targetY = newSpot.y;
        }
        this.lastNbSoulCast = nbSoulCast;
    }
}
