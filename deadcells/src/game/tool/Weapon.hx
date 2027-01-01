// This file has been completely decompiled.
package tool;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import ui.Pointer;
import libs.heaps.slib.AnimManager;
import tool.weap.QuickFists;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.hud.Skill;

class WeaponSkill extends OldSkill {
    public var weapon: tool.Weapon;

    public function new(weapon: tool.Weapon, id: String, ownerHero: en.Hero, cb: ((Float) -> Void)) {
        super(id, ownerHero, cb);
        this.weapon = weapon;
    }

    public override function getCastSpeed(): Float {
        return super.getCastSpeed() * cast(this.weapon.get_attackSpeed(), Float);
    }
}

class Weapon {
    public static var WEAPON_GLOW_KEY: Int = 255;

    public var owner: en.Hero;
    public var item: tool.InventItem;
    public var itemInf: Rows.ItemRow2;
    public var wInfos: { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<Rows.StrikeRow>; };
    public var lastFx: HSprite;
    public var cd: tool.Cooldown;
    public var skills: Array<tool.Weapon.WeaponSkill>;
    public var affixesDone: Bool;
    public var _cycle: Int;
    public var anticipateNext: Bool;
    public var areas: Array<tool.Area>;
    public var _attackSpeed: Float;
    public var destroyed: Bool;
    public var disableSounds: Bool;
    public var customSoundManagement: Bool;
    public var needButtonRelease: Bool;
    public var requireRelease: Bool;
    public var critFeedback: Bool;

    public function new(owner: en.Hero, i: tool.InventItem) {
        this.critFeedback = false;
        this.owner = owner;
        this.cd = new tool.Cooldown(60.0, this.onCooldownEnd);
        this.item = i;
        var kindId: String;
        this.itemInf = i.getItemData();
        this.customSoundManagement = false;
        this.wInfos = (cast i.getWeaponData());
        this.anticipateNext = false;
        this.needButtonRelease = false;
        this.affixesDone = false;
        this.requireRelease = false;
        this.skills = ([] : Array<tool.Weapon.WeaponSkill>);
        var idx: Int = 0;
        var strikeChain = this.wInfos.strikeChain;
        var cinfIdx: Int = 0;
        while (strikeChain.length > cinfIdx) {
            var cinf = strikeChain[cinfIdx++];
            kindId = i.getKindId();
            var num: Int = idx;
            var s: tool.Weapon.WeaponSkill;
            s = new tool.Weapon.WeaponSkill(this, ("w_" + kindId + "_" + num), owner, this._executeImpl);
            s.useWeaponSkillInfos(cinf);
            s.dynOnAttackAnim = this.dynOnAttackAnim.bind(s, cinf);
            s.dynOnFxFrame = this.dynOnFxFrame.bind(s, cinf);
            s.dynOnInterrupt = this.dynOnInterrupt.bind(s, _);
            this.skills.push(s);
            this.initSkill(idx, cinf, s);
            idx++;
        }
        this.set_cycle(0);
        this.areas = ([] : Array<tool.Area>);
        var a: tool.Area;
        for (i in 0...this.skills.length) {
            var wInfosStrikeChain = this.wInfos.strikeChain;
            var cInfos: Rows.StrikeRow = wInfosStrikeChain[i];
            if (cInfos.area.width <= 0.0) {
                continue;
            }
            switch ((cInfos.area.shape : SwitchCases.ScarfBlendModeCase)) {
                case Case0:
                    a = new tool.Area(0.5 * cInfos.area.width * 24.0, null);
                case Case1:
                    a = new tool.Area(cInfos.area.width * 24.0, cInfos.area.height * 24.0);
            }
            a.setRelativePos(owner, a.widPx * 0.5 + cInfos.area.offsetCaseX * 24.0, cInfos.area.offsetCaseY * 24.0);
            this.areas[i] = a;
        }
        this.destroyed = false;
    }

    public static function create(o: en.Hero, i: tool.InventItem): tool.Weapon {
        var kindId: String;
        var itemData: Rows.ItemRow2 = i.getItemData();
        if (itemData.group != 4 && itemData.group != 5 && itemData.group != 6) {
            throw Std.string(i) + " is not a weapon";
        }
        kindId = i.getKindId();
        if (kindId == null) {
            throw "No constructor for weapon " + Std.string(i);
        }
        switch (kindId) {
            case "AdeleScythe":
                return new tool.weap.AdeleScythe(o, i);
            case "AdminWeapon":
                return new tool.weap.AdminWeapon(o, i);
            case "AlchemicGun":
                return new tool.weap.bow.AlchemicGun(o, i);
            case "AlucardShield":
                return new tool.weap.AlucardShield(o, i);
            case "Anathema":
                return new tool.weap.Anathema(o, i);
            case "AreaShield":
                return new tool.weap.sh.AreaShield(o, i);
            case "BackStabber":
                return new tool.weap.BackStabber(o, i);
            case "BarrelLauncher":
                return new tool.weap.BarrelLauncher(o, i);
            case "BaseballBat":
                return new tool.weap.BaseballBat(o, i);
            case "BehemothHammer":
                return new tool.weap.BehemothHammer(o, i);
            case "Bible":
                return new tool.weap.Bible(o, i);
            case "BleedAxe":
                return new tool.weap.BleedAxeWeapon(o, i);
            case "BleedCrit":
                return new tool.weap.BleedCrit(o, i);
            case "Bleeder":
                return new tool.weap.Bleeder(o, i);
            case "BloodShield":
                return new tool.weap.sh.BloodShield(o, i);
            case "Blowgun":
                return new tool.weap.bow.Blowgun(o, i);
            case "Boomerang":
                return new tool.weap.Boomerang(o, i);
            case "BroadSword":
                return new tool.weap.BroadSword(o, i);
            case "BulletBlade":
                return new tool.weap.BulletBlade(o, i);
            case "BumpBoots":
                return new tool.weap.BumpBoots(o, i);
            case "BumpShield":
                return new tool.weap.sh.BumpShield(o, i);
            case "Burner":
                return new tool.weap.Burner(o, i);
            case "CloseCombatBow":
                return new tool.weap.bow.CloseCombatBow(o, i);
            case "Club":
                return new tool.weap.Club(o, i);
            case "ClubBroken":
                return new tool.weap.Club.ClubBroken(o, i);
            case "Comb":
                return new tool.weap.Comb(o, i);
            case "CombinedTickScythe":
                return new tool.weap.dual.TickScythe.CombinedTickScythe(o, i);
            case "Cross":
                return new tool.weap.Cross(o, i);
            case "CrossBow":
                return new tool.weap.bow.CrossBow(o, i);
            case "CrossBowOffHand":
                return new tool.weap.bow.CrossBow.CrossBowOffHand(o, i);
            case "Crowbar":
                return new tool.weap.Crowbar(o, i);
            case "CupidityDagger":
                return new tool.weap.CupidityDagger(o, i);
            case "DashShield":
                return new tool.weap.sh.DashShield(o, i);
            case "DashSword":
                return new tool.weap.DashSword(o, i);
            case "DualBow":
                return new tool.weap.bow.DualBow(o, i);
            case "DualDaggers":
                return new tool.weap.DualDaggers(o, i);
            case "ElbowBlades":
                return new tool.weap.ElbowBlades(o, i);
            case "EvilSword":
                return new tool.weap.EvilSword(o, i);
            case "ExplosiveCrossBow":
                return new tool.weap.bow.ExplosiveCrossBow(o, i);
            case "ExplosiveCrossBowOffHand":
                return new tool.weap.bow.ExplosiveCrossBow.ExplosiveCrossBowOffHand(o, i);
            case "FastBow":
                return new tool.weap.bow.FastBow(o, i);
            case "FireBall":
                return new tool.weap.FireBall(o, i);
            case "FlameThrower":
                return new tool.weap.FlameThrower(o, i);
            case "Freeze":
                return new tool.weap.Freeze(o, i);
            case "FrostBow":
                return new tool.weap.bow.FrostBow(o, i);
            case "FrostCrossBow":
                return new tool.weap.bow.FrostCrossBow(o, i);
            case "FrostCrossBowOffHand":
                return new tool.weap.bow.FrostCrossBow.FrostCrossBowOffHand(o, i);
            case "GiantKiller":
                return new tool.weap.GiantKiller(o, i);
            case "GiantStaff":
                return new tool.weap.GiantStaff(o, i);
            case "GodAxe":
                return new tool.weap.GodAxeWeapon(o, i);
            case "GoldDigger":
                return new tool.weap.GoldDigger(o, i, false);
            case "GoldDiggerEvolved":
                return new tool.weap.GoldDigger(o, i, true);
            case "GreedShield":
                return new tool.weap.sh.GreedShield(o, i);
            case "HandHook":
                return new tool.weap.HandHook(o, i);
            case "HardLightGun":
                return new tool.weap.dual.HardLight.HardLightGun(o, i);
            case "HardLightSword":
                return new tool.weap.dual.HardLight.HardLightSword(o, i);
            case "HeavyAxe":
                return new tool.weap.HeavyAxe(o, i);
            case "HeavyBow":
                return new tool.weap.bow.HeavyBow(o, i);
            case "HoldShield":
                return new tool.weap.sh.HoldShield(o, i);
            case "HookWhip":
                return new tool.weap.HookWhip(o, i);
            case "HydraSpell":
                return new tool.weap.HydraSpell(o, i);
            case "IceShield":
                return new tool.weap.sh.IceShield(o, i);
            case "ImpaleSpear":
                return new tool.weap.ImpaleSpear(o, i);
            case "InfiniteBow":
                return new tool.weap.bow.InfiniteBow(o, i);
            case "Katana":
                return new tool.weap.Katana(o, i);
            case "KingScepter":
                return new tool.weap.KingScepter(o, i);
            case "KingsSpear":
                return new tool.weap.KingsSpear(o, i);
            case "Lantern":
                return new tool.weap.dual.Lantern.LanternMelee(o, i);
            case "LanternOffHand":
                return new tool.weap.dual.Lantern.LanternRanged(o, i);
            case "LaserGlaive":
                return new tool.weap.LaserGlaive(o, i);
            case "Lightning":
                return new tool.weap.Lightning(o, i);
            case "LightningWhip":
                return new tool.weap.LightningWhip(o, i);
            case "LongBow":
                return new tool.weap.bow.LongBow(o, i);
            case "LowHealth":
                return new tool.weap.LowHealth(o, i);
            case "MachetePistol":
                return new tool.weap.MachetePistol(o, i);
            case "MagicBow":
                return new tool.weap.bow.MagicBow(o, i);
            case "MagicSalve":
                return new tool.weap.MagicSalve(o, i);
            case "MarkBow":
                return new tool.weap.bow.MarkBow(o, i);
            case "MedusaHead":
                return new tool.weap.MedusaHead(o, i);
            case "Misericord":
                return new tool.weap.Misericord(o, i);
            case "MoneyShooter":
                return new tool.weap.MoneyShooter(o, i);
            case "MultiCrossBow":
                return new tool.weap.bow.MultiCrossBow(o, i);
            case "MultiCrossBowOffHand":
                return new tool.weap.bow.MultiCrossBow.MultiCrossBowOffHand(o, i);
            case "MultiKickBoots":
                return new tool.weap.MultiKickBoots(o, i);
            case "NotFlyingSword":
                return new tool.weap.NotFlyingSword(o, i);
            case "NunchuckPan":
                return new tool.weap.NunchuckPan(o, i);
            case "OilSword":
                return new tool.weap.OilSword(o, i);
            case "Pan":
                return new tool.weap.Pan(o, i);
            case "ParryBlade":
                return new tool.weap.ParryBlade(o, i);
            case "ParryShield":
                return new tool.weap.sh.ParryShield(o, i);
            case "PerfectHalberd":
                return new tool.weap.PerfectHalberd(o, i);
            case "Pistol":
                return new tool.weap.MachetePistol.Pistol(o, i);
            case "PreciseBow":
                return new tool.weap.bow.PreciseBow(o, i);
            case "PureNail":
                return new tool.weap.PureNail(o, i);
            case "QueenRapier":
                return new tool.weap.QueenRapier(o, i);
            case "QuickFists":
                return new QuickFists(o, i);
            case "QuickSword":
                return new tool.weap.QuickSword(o, i);
            case "Rampart":
                return new tool.weap.sh.Rampart(o, i);
            case "Rapier":
                return new tool.weap.Rapier(o, i);
            case "RevengeSword":
                return new tool.weap.RevengeSword(o, i);
            case "RhythmicBlade":
                return new tool.weap.RhythmicBlade(o, i);
            case "RichterVampireKiller":
                return new tool.weap.RichterVampireKiller(o, i);
            case "Scissor":
                return new tool.weap.Scissor(o, i);
            case "Shark":
                return new tool.weap.Shark(o, i);
            case "Shield":
                return new tool.weap.sh.StunShield(o, i);
            case "Shovel":
                return new tool.weap.Shovel(o, i);
            case "SismicBlade":
                return new tool.weap.SismicBlade(o, i);
            case "SkulBone":
                return new tool.weap.SkulBone(o, i);
            case "SnakeFang":
                return new tool.weap.SnakeFang(o, i);
            case "SnakeSwordSwap":
                return new tool.weap.dual.SnakeSword.SnakeSwordSwap(o, i);
            case "SnakeSwordWeapon":
                return new tool.weap.dual.SnakeSword.SnakeSwordWeapon(o, i);
            case "SnakeSwordWeaponAlt":
                return new tool.weap.dual.SnakeSword.SnakeSwordWeaponAlt(o, i);
            case "SonicCrossbow":
                return new tool.weap.bow.SonicCrossbow(o, i);
            case "Spear":
                return new tool.weap.Spear(o, i);
            case "SpeedBlade":
                return new tool.weap.SpeedBlade(o, i);
            case "SpikeShield":
                return new tool.weap.sh.SpikeShield(o, i);
            case "SpikedBoots":
                return new tool.weap.SpikedBoots(o, i);
            case "Starfury":
                return new tool.weap.Starfury(o, i);
            case "StartBow":
                return new tool.weap.bow.StartBow(o, i);
            case "StartShield":
                return new tool.weap.sh.StartShield(o, i);
            case "StartSword":
                return new tool.weap.StartSword(o, i);
            case "StunMace":
                return new tool.weap.StunMace(o, i);
            case "TPSword":
                return new tool.weap.TPSword(o, i);
            case "TentacleWhip":
                return new tool.weap.TentacleWhip(o, i);
            case "ThrowableStuff":
                return new tool.weap.ThrowableStuff(o, i);
            case "ThrowingAxe":
                return new tool.weap.ThrowingAxeWeapon(o, i);
            case "ThrowingCards":
                return new tool.weap.ThrowingCards(o, i);
            case "ThrowingIce":
                return new tool.weap.IceShards(o, i);
            case "ThrowingKnife":
                return new tool.weap.ThrowingKnife(o, i);
            case "ThrowingSpear":
                return new tool.weap.ThrowingSpearWeapon(o, i);
            case "ThrowingTorch":
                return new tool.weap.ThrowingTorch(o, i);
            case "ThunderShield":
                return new tool.weap.sh.ThunderShield(o, i);
            case "TickScytheLeft":
                return new tool.weap.dual.TickScythe.TickScytheLeft(o, i);
            case "TickScytheRight":
                return new tool.weap.dual.TickScythe.TickScytheRight(o, i);
            case "Tombstone":
                return new tool.weap.Tombstone(o, i);
            case "Trident":
                return new tool.weap.Trident(o, i);
            case "VampireKiller":
                return new tool.weap.VampireKiller(o, i);
            case "WarriorShield":
                return new tool.weap.sh.WarriorShield(o, i);
            case "Whip":
                return new tool.weap.Whip(o, i);
            case "WiggleWhip":
                return new tool.weap.WiggleWhip(o, i);
            case "WreckingBall":
                return new tool.weap.WreckingBall(o, i);
        }
        throw "No constructor for weapon " + Std.string(i);
    }

    public function get_curSkill(): tool.Weapon.WeaponSkill {
        var skill: tool.Weapon.WeaponSkill;
        if (this.skills != null) {
            skill = this.skills[this.get_cycle()];
        } else {
            return null;
        }
        return skill;
    }

    public function get_curSkillInf(): Rows.StrikeRow {
        return this.wInfos.strikeChain[this.get_cycle()];
    }

    public function get_cycle(): Int {
        return this._cycle;
    }

    public function set_cycle(v: Int): Int {
        if (this.item.hasAffix("LastCycleSpam") && this.skills != null) {
            var cycle: Int = this.skills.length - 1;
            this._cycle = cycle;
            return cycle;
        }
        this._cycle = v;
        return v;
    }

    public function get_attackSpeed(): Float {
        return this._attackSpeed;
    }

    public function set_attackSpeed(v: Float): Float {
        this._attackSpeed = v;
        return v;
    }

    public function get_hudSkill(): Skill {
        var inventoryNbWeapons: Int = this.owner.inventory.nbWeapons;
        for (i in 0...inventoryNbWeapons) {
            if (this.owner.inventory.getEquippedWeaponOn(i) == this.item) {
                return HUD.ME.skillWeapons[i];
            }
        }
        return null;
    }

    public function killEntities(): Void {
    }

    public function onLevelChanged(lvl: pr.Level): Void {
    }

    public function isBow(): Bool {
        return Std.is(this, tool.weap.BaseBow);
    }

    public function asBow(): tool.weap.BaseBow {
        return Std.downcast(this, tool.weap.BaseBow);
    }

    public function isShield(): Bool {
        return Std.is(this, tool.weap.BaseShield);
    }

    public function asShield(): tool.weap.BaseShield {
        return Std.downcast(this, tool.weap.BaseShield);
    }

    public function initSkill(idx: Int, chainInf: Rows.StrikeRow, s: tool.Weapon.WeaponSkill): Void {
    }

    public function get_shootX(): Float {
        return this.owner.get_shootX();
    }

    public function get_shootY(): Float {
        return this.owner.get_shootY();
    }

    public function onOwnerTurned(): Void {
    }

    public function getBowTargetAng(rcase: Float, maxAngDist: Null<Float> = 0.3, prioritizeFlyings: Null<Bool> = true): Float {
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.filterOnlyInFront();
        th.removeIf(function(e: Entity): Bool {
            if (!Std.is(e, en.inter.Door)) {
                return Std.is(e, en.inter.HiddenBlock);
            }
            return true;
        });
        th.filterAng((this.owner.dir == 1 ? 0.0 : 3.14), cast(maxAngDist, Float), cast(maxAngDist, Float) * 1.5, null);
        th.filterByDistance(rcase * 2.0, cast 0, null);
        th.scoreDistance(rcase, cast 1);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, (null : Null<Int>));
        if (cast(prioritizeFlyings, Bool)) {
            th.flyingMob(1.4);
        }
        th.is(en.Mob, cast 10);
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        th.closestTo(th.owner, rcase, value);
        th.importantMob(2.0);
        var e: Entity = th.getBest();
        if (e == null) {
            return (this.owner.dir == 1 ? 0.0 : 3.14);
        }
        var owner4: en.Hero = this.owner;
        var dir: Int = (e == null ? owner4.dir : ((e.cx + e.xr) * 24.0 < (owner4.cx + owner4.xr) * 24.0 ? -1 : 1));
        var base: Float = (dir == 1 ? 0.0 : 3.14);
        var owner3: en.Hero = this.owner;
        var ang: Float = (e == null ? 0.0 : Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner3.cx + owner3.xr) * 24.0));
        var ang2: Float = ang;
        while (ang2 < -3.141592653589793) {
            ang2 += 6.283185307179586;
        }
        while (ang2 > 3.141592653589793) {
            ang2 -= 6.283185307179586;
        }
        var base2: Float = base;
        while (base2 < -3.141592653589793) {
            base2 += 6.283185307179586;
        }
        while (base2 > 3.141592653589793) {
            base2 -= 6.283185307179586;
        }
        var d: Float = ang2 - base2;
        while (d < -3.141592653589793) {
            d += 6.283185307179586;
        }
        while (d > 3.141592653589793) {
            d -= 6.283185307179586;
        }
        var negMaxAngDist: Float = -cast(maxAngDist, Float);
        var maxAngDist2: Float = cast(maxAngDist, Float);
        var value5: Float;
        if (d < negMaxAngDist) {
            value5 = negMaxAngDist;
        } else {
            if (maxAngDist2 < d) {
                value5 = maxAngDist2;
            } else {
                value5 = d;
            }
        }
        return base + value5;
    }

    public function consumeAmmo(): Bool {
        var item2: tool.InventItem = this.item;
        var flag: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag = false;
        } else {
            flag = item2.getKindId() != null;
        }
        var hasAmmo: Bool;
        if (flag) {
            hasAmmo = item2.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo = false;
        }
        if (!hasAmmo) {
            return true;
        }
        if (this.item.ammo <= 0) {
            return false;
        }
        var item3: tool.InventItem = this.item;
        var prevAmmo: Int = item3.ammo - 1;
        var flag3: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag3 = false;
        } else {
            flag3 = item3.getKindId() != null;
        }
        var hasAmmo2: Bool;
        if (flag3) {
            hasAmmo2 = item3.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo2 = false;
        }
        var ammo: Int;
        if (hasAmmo2) {
            var maxAmmo: Int = item3.getMaxAmmo();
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
        @:bypassAccessor item3.ammo = ammo;
        var item4: tool.InventItem = this.item;
        var flag5: Bool;
        if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
            flag5 = false;
        } else {
            flag5 = item4.getKindId() != null;
        }
        var hasAmmo3: Bool;
        if (flag5) {
            hasAmmo3 = item4.getItemData().commonProps.ammo != null;
        } else {
            hasAmmo3 = false;
        }
        var flag7: Bool;
        if (hasAmmo3) {
            flag7 = cast(item4.getItemData().commonProps.ammoRecoveryStart, Float) > 0.0;
        } else {
            flag7 = false;
        }
        if (flag7) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n2: Int = 1109393408 | (this.item.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var item5: tool.InventItem = this.item;
            var flag8: Bool;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag8 = false;
            } else {
                flag8 = item5.getKindId() != null;
            }
            var hasAmmo: Bool;
            if (flag8) {
                hasAmmo = item5.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            var flag10: Bool;
            if (hasAmmo) {
                flag10 = cast(item5.getItemData().commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag10 = false;
            }
            var ammoRecoveryStart: Float;
            if (flag10) {
                ammoRecoveryStart = cast(item5.getItemData().commonProps.ammoRecoveryStart, Float);
            } else {
                ammoRecoveryStart = 0.0;
            }
            ownerCd._setF(n2, ammoRecoveryStart * ownerCd2.baseFps, false);
        }
        this.updateAmmoHud();
        return true;
    }

    public function updateAmmoHud(): Void {
        var item: tool.InventItem = this.item;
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
        if (!hasAmmo) {
            return;
        }
        HUD.ME.updateAmmo(this.item);
    }

    public function setCritFeedback(t: Null<Float>): Void {
        if (!Main.ME.options.critFeedback) {
            return;
        }
        this.owner.setHeadMode(tool.HeadMode.Fire(8785673, 8785673), 99999.0, this.item.permanentId);
        var cd2: tool.Cooldown = this.cd;
        var value: Float = (t == null ? 99999.0 : cast(t, Float));
        cd2.setF("critFeedback", value * this.cd.baseFps, false);
        if (!this.critFeedback && this.get_hudSkill() != null) {
            this.get_hudSkill().setPoweredFeedback();
            this.owner._level.fx.eyeSpark(this.owner, this.owner.get_headX(), this.owner.get_headY());
            this.owner._level.fx.chargeStarFree(this.owner.get_headX(), this.owner.get_headY(), 0.25, 16751872);
        }
        this.critFeedback = true;
    }

    public function stopCritFeedback(): Void {
        this.critFeedback = false;
        if (this.cd != null && this.cd.has("critFeedback")) {
            var cd2: tool.Cooldown = this.cd;
            cd2.unset("critFeedback");
        }
        var stopHeadMode: Bool = true;
        for (weapon in this.owner.weaponsManager.mainWeapons) {
            if (weapon != null && weapon.critFeedback == true) {
                stopHeadMode = false;
            }
        }
        if (stopHeadMode) {
            this.owner.heroHead.stopHeadMode(this.item.permanentId);
        }
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().stopPoweredFeedback();
        }
    }

    public function checkGroundHit(dx: Int): Bool {
        var ignoreOneWay: Null<Bool> = null;
        var hasColl: Bool;
        if (this.owner.sightCheckCase(this.owner.cx + this.owner.dir * dx, this.owner.cy, ignoreOneWay, null)) {
            var levelMap: LevelMap = this.owner._level.map;
            var cx: Int = this.owner.cx + this.owner.dir * dx;
            var belowOwnerCy: Int = this.owner.cy + 1;
            hasColl = levelMap.hasColl(cx, belowOwnerCy);
        } else {
            hasColl = false;
        }
        var hasColl2: Bool;
        if (hasColl) {
            var levelMap: LevelMap = this.owner._level.map;
            var cx: Int = this.owner.cx + this.owner.dir * dx;
            var ownerCy: Int = this.owner.cy;
            hasColl2 = levelMap.hasColl(cx, ownerCy);
        } else {
            return false;
        }
        return !hasColl2;
    }

    public function _executeImpl(ratio: Float): Void {
        if (this.destroyed || this.owner.destroyed) {
            return;
        }
        var area: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
        this.doAreaEffect(area);
        var anyHit: Bool = this.onExecute();
        if (this.destroyed || this.owner.destroyed) {
            return;
        }
        this.owner.onInvisibilityBreakingAction();
        if (anyHit && !this.disableSounds && !this.customSoundManagement) {
            this.playHitSfx(null, null);
        }
        if (this.canComboNextSkillEarly()) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var n: Int = 387973120 | (this.item.permanentId & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd._setF(n, cast(this.get_curSkillInf().earlyCombo, Float) * ownerCd2.baseFps, false);
            var ownerCd3: tool.Cooldown = this.owner.cd;
            ownerCd3._setF((390070272 | (this.item.permanentId & 2097151)), this.owner.cd.baseFps, false);
        }
        this.setCycleLossCD();
        this.incrementCycle();
    }

    public function incrementCycle(): Void {
        if (this.isLastCycle()) {
            this.set_cycle(0);
        } else {
            var weapon = this;
            weapon.set_cycle(weapon.get_cycle() + 1);
        }
    }

    public function isLastCycle(): Bool {
        return this.skills != null && this.get_cycle() >= this.skills.length - 1;
    }

    public function isCharging(): Bool {
        return this.get_curSkill().chargeF > 0.0;
    }

    public function isReady(): Bool {
        return this.get_curSkill().isReady();
    }

    public function allowTurnDuringCharge(): Bool {
        return true;
    }

    public function canComboNextSkillEarly(): Bool {
        return this.get_curSkillInf() != null && this.get_curSkillInf().earlyCombo != null && cast(this.get_curSkillInf().earlyCombo, Float) < this.get_curSkillInf().lockCtrlAfter;
    }

    public function canStartChargeEarly(): Bool {
        if (this.owner.cd.has("earlyComboWeapon" + this.item.permanentId)) {
            return !this.owner.cd.has("earlyComboWeaponLock" + this.item.permanentId);
        }
        return false;
    }

    public function interrupt(): Void {
        if (!this.destroyed && this.get_curSkill() != null) {
            this.get_curSkill().interrupt();
        }
    }

    public function dynOnInterrupt(s: tool.Weapon.WeaponSkill, r: Float): Void {
        if (r < 1.0 && this.lastFx != null && this.lastFx.parent != null) {
            var lastFx: HSprite = this.lastFx;
            if (lastFx != null && lastFx.parent != null) {
                lastFx.parent.removeChild(lastFx);
            }
            this.lastFx = null;
        }
    }

    public function autoAim(): Bool {
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        var e2: Entity;
        while (e.hasNext()) {
            e2 = e.next();
            var flag: Bool;
            if (!this.canHit(e2, null)) {
                var owner3: en.Hero = this.owner;
                var dir: Int = owner3.dir;
                var dir3: Int = (e2 == null ? owner3.dir : ((e2.cx + e2.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1));
                if (dir == dir3) {
                    var owner4: en.Hero;
                    owner4 = this.owner;
                    var dist: Float;
                    if (e2 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (e2 == null) {
                            distSq = 99999.0;
                        } else {
                            var dx: Float;
                            dx = owner4.cx + owner4.xr - (e2.cx + e2.xr);
                            var ownerCenterY: Float;
                            ownerCenterY = owner4.cy + owner4.yr - 0.020833333333333332 * owner4.hei - (e2.cy + e2.yr - 0.020833333333333332 * e2.hei);
                            distSq = dx * dx + ownerCenterY * ownerCenterY;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    flag = dist <= 5.0;
                } else {
                    flag = false;
                }
            } else {
                flag = true;
            }
            if (flag) {
                if (e2.affects[25].length <= 0) {
                    return true;
                }
            }
        }
        var owner5: en.Hero = this.owner;
        var dir4: Int = (owner5.dir * -1 >= 0 ? 1 : -1);
        if (owner5.onDirChange != null && owner5.dir != dir4) {
            owner5.onDirChange(dir4);
        }
        @:bypassAccessor owner5.dir = dir4;
        var owner6: en.Hero = this.owner;
        if (owner6._team == null) {
            e = null;
        } else {
            var team2: tool.Team = owner6._team;
            e = team2.opponentsIterator.reset(team2);
        }
        while (e.hasNext()) {
            e2 = e.next();
            if (this.canHit(e2, null)) {
                if (e2.affects[25].length <= 0) {
                    return true;
                }
            }
        }
        var owner7: en.Hero = this.owner;
        var dir5: Int = (owner7.dir * -1 >= 0 ? 1 : -1);
        if (owner7.onDirChange != null && owner7.dir != dir5) {
            owner7.onDirChange(dir5);
        }
        @:bypassAccessor owner7.dir = dir5;
        return false;
    }

    public function autoAimSpecialModeAuto(doorsOnly: Null<Bool> = false): Int {
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e = e.next();
            if (cast(doorsOnly, Bool)) {
                var isBreakableDoor: Bool = Std.is(e, en.inter.Door) && (cast e : en.inter.Door)._breakable;
                var isExcludedDoor: Bool = Std.is(e, en.inter.door.MoneyDoor) || Std.is(e, en.inter.door.BankMoneyCheckDoor);
                var canHitDoor: Bool;
                if (!this.canHit(e, null)) {
                    var owner3: en.Hero = this.owner;
                    var dir2: Int = owner3.dir;
                    var dir = (e == null ? owner3.dir : ((e.cx + e.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1));
                    if (dir2 == dir) {
                        var owner4: en.Hero = this.owner;
                        var dist: Float;
                        if (e == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (e == null) {
                                distSq = 99999.0;
                            } else {
                                var rpMid = 0.020833333333333332;
                                var rpDX = owner4.cx + owner4.xr - (e.cx + e.xr);
                                var rpDY = owner4.cy + owner4.yr - rpMid * owner4.hei - (e.cy + e.yr - rpMid * e.hei);
                                distSq = rpDX * rpDX + rpDY * rpDY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        var dataTruelle: cdb.Types.IndexId<Dynamic, Dynamic> = Data.truelle;
                        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                        get2 = dataTruelle.byId.get("AutoDestructionDoorRange");
                        var value02: Dynamic = get2.value0;
                        canHitDoor = dist <= cast(value02, Float);
                    } else {
                        canHitDoor = false;
                    }
                } else {
                    canHitDoor = true;
                }
                if (isBreakableDoor && !isExcludedDoor && canHitDoor) {
                    this.hitFromWeapon(e, 0);
                    return -1;
                }
            } else {
                var flag: Bool;
                if (!this.canHit(e, null)) {
                    var owner5: en.Hero = this.owner;
                    var dir3: Int = owner5.dir;
                    var dir5 = (e == null ? owner5.dir : ((e.cx + e.xr) * 24.0 < (owner5.cx + owner5.xr) * 24.0 ? -1 : 1));
                    if (dir3 == dir5) {
                        var area: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
                        if (area != null) {
                            var area2: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
                            if (e.life <= 0 || e.destroyed) {
                                flag = false;
                            } else {
                                if (e.useRectHitbox) {
                                    if (area2.isCircle) {
                                        var rpHit0Var17: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var17 = area2.x;
                                        } else {
                                            var rpHit0Relativeto2: Entity;
                                            rpHit0Relativeto2 = area2.relativeTo;
                                            rpHit0Var17 = (rpHit0Relativeto2.cx + rpHit0Relativeto2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                        }
                                        var rpHit0Var22: Bool;
                                        if (rpHit0Var17 >= (e.cx + e.xr) * 24.0 - e.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                            var rpHit0Var64: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var64 = area2.x;
                                            } else {
                                                var rpHit0Relativeto3: Entity;
                                                rpHit0Relativeto3 = area2.relativeTo;
                                                rpHit0Var64 = (rpHit0Relativeto3.cx + rpHit0Relativeto3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                            }
                                            rpHit0Var22 = rpHit0Var64 < (e.cx + e.xr) * 24.0 + e.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            rpHit0Var22 = false;
                                        }
                                        var rpHit0Var26: Bool;
                                        if (rpHit0Var22) {
                                            var rpHit0Var95: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var95 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto4: Entity;
                                                    rpHit0Relativeto4 = area2.relativeTo;
                                                    rpHit0Var95 = (rpHit0Relativeto4.cy + rpHit0Relativeto4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto5: Entity;
                                                    rpHit0Relativeto5 = area2.relativeTo;
                                                    rpHit0Var95 = (rpHit0Relativeto5.cy + rpHit0Relativeto5.yr) * 24.0 - rpHit0Relativeto5.hei * 0.5 + area2.y;
                                                }
                                            }
                                            rpHit0Var26 = rpHit0Var95 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            rpHit0Var26 = false;
                                        }
                                        if (rpHit0Var26) {
                                            var rpHit0Var153: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var153 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto6: Entity;
                                                    rpHit0Relativeto6 = area2.relativeTo;
                                                    rpHit0Var153 = (rpHit0Relativeto6.cy + rpHit0Relativeto6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto7: Entity;
                                                    rpHit0Relativeto7 = area2.relativeTo;
                                                    rpHit0Var153 = (rpHit0Relativeto7.cy + rpHit0Relativeto7.yr) * 24.0 - rpHit0Relativeto7.hei * 0.5 + area2.y;
                                                }
                                            }
                                            flag = rpHit0Var153 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                        } else {
                                            flag = false;
                                        }
                                    } else {
                                        var rpHit0Var215: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var215 = area2.x;
                                        } else {
                                            var rpHit0Relativeto8: Entity;
                                            rpHit0Relativeto8 = area2.relativeTo;
                                            rpHit0Var215 = (rpHit0Relativeto8.cx + rpHit0Relativeto8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                        }
                                        var rpHit0Var266: Bool;
                                        if (rpHit0Var215 >= (e.cx + e.xr) * 24.0 - e.radius - area2.widPx * 0.5) {
                                            var rpHit0Var241: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var241 = area2.x;
                                            } else {
                                                var rpHit0Relativeto9: Entity;
                                                rpHit0Relativeto9 = area2.relativeTo;
                                                rpHit0Var241 = (rpHit0Relativeto9.cx + rpHit0Relativeto9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                            }
                                            rpHit0Var266 = rpHit0Var241 < (e.cx + e.xr) * 24.0 + e.radius + area2.widPx * 0.5;
                                        } else {
                                            rpHit0Var266 = false;
                                        }
                                        var rpHit0Var321: Bool;
                                        if (rpHit0Var266) {
                                            var rpHit0Var268: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var268 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto10: Entity;
                                                    rpHit0Relativeto10 = area2.relativeTo;
                                                    rpHit0Var268 = (rpHit0Relativeto10.cy + rpHit0Relativeto10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto11: Entity;
                                                    rpHit0Relativeto11 = area2.relativeTo;
                                                    rpHit0Var268 = (rpHit0Relativeto11.cy + rpHit0Relativeto11.yr) * 24.0 - rpHit0Relativeto11.hei * 0.5 + area2.y;
                                                }
                                            }
                                            rpHit0Var321 = rpHit0Var268 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area2.heiPx * 0.5;
                                        } else {
                                            rpHit0Var321 = false;
                                        }
                                        if (rpHit0Var321) {
                                            var rpHit0Var323: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var323 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto12: Entity;
                                                    rpHit0Relativeto12 = area2.relativeTo;
                                                    rpHit0Var323 = (rpHit0Relativeto12.cy + rpHit0Relativeto12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto13: Entity;
                                                    rpHit0Relativeto13 = area2.relativeTo;
                                                    rpHit0Var323 = (rpHit0Relativeto13.cy + rpHit0Relativeto13.yr) * 24.0 - rpHit0Relativeto13.hei * 0.5 + area2.y;
                                                }
                                            }
                                            flag = rpHit0Var323 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area2.heiPx * 0.5;
                                        } else {
                                            flag = false;
                                        }
                                    }
                                } else {
                                    if (area2.isCircle) {
                                        var rpHit0Var16: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var16 = area2.x;
                                        } else {
                                            var rpHit0Relativeto14: Entity;
                                            rpHit0Relativeto14 = area2.relativeTo;
                                            rpHit0Var16 = (rpHit0Relativeto14.cx + rpHit0Relativeto14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                        }
                                        var rpHit0Var396: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var396 = area2.y;
                                        } else {
                                            if (area2.relativeTo.affects[0].length > 0) {
                                                var rpHit0Relativeto15: Entity;
                                                rpHit0Relativeto15 = area2.relativeTo;
                                                rpHit0Var396 = (rpHit0Relativeto15.cy + rpHit0Relativeto15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                            } else {
                                                var rpHit0Relativeto16: Entity;
                                                rpHit0Relativeto16 = area2.relativeTo;
                                                rpHit0Var396 = (rpHit0Relativeto16.cy + rpHit0Relativeto16.yr) * 24.0 - rpHit0Relativeto16.hei * 0.5 + area2.y;
                                            }
                                        }
                                        var rpHit0Var438: Float;
                                        rpHit0Var438 = (e.cx + e.xr) * 24.0;
                                        var rpHit0Var448: Float;
                                        rpHit0Var448 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                                        flag = (rpHit0Var16 - rpHit0Var438) * (rpHit0Var16 - rpHit0Var438) + (rpHit0Var396 - rpHit0Var448) * (rpHit0Var396 - rpHit0Var448) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                                    } else {
                                        var rpHit0Var476: Float;
                                        if (area2.relativeTo == null) {
                                            rpHit0Var476 = area2.x;
                                        } else {
                                            var rpHit0Relativeto17: Entity;
                                            rpHit0Relativeto17 = area2.relativeTo;
                                            rpHit0Var476 = (rpHit0Relativeto17.cx + rpHit0Relativeto17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                        }
                                        var rpHit0Var534: Bool;
                                        if ((e.cx + e.xr) * 24.0 >= rpHit0Var476 - area2.widPx * 0.5 - e.radius * 0.75) {
                                            var rpHit0Var506: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var506 = area2.x;
                                            } else {
                                                var rpHit0Relativeto18: Entity;
                                                rpHit0Relativeto18 = area2.relativeTo;
                                                rpHit0Var506 = (rpHit0Relativeto18.cx + rpHit0Relativeto18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                            }
                                            rpHit0Var534 = (e.cx + e.xr) * 24.0 < rpHit0Var506 + area2.widPx * 0.5 + e.radius * 0.75;
                                        } else {
                                            rpHit0Var534 = false;
                                        }
                                        var rpHit0Var592: Bool;
                                        if (rpHit0Var534) {
                                            var rpHit0Var537: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var537 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto19: Entity;
                                                    rpHit0Relativeto19 = area2.relativeTo;
                                                    rpHit0Var537 = (rpHit0Relativeto19.cy + rpHit0Relativeto19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto20: Entity;
                                                    rpHit0Relativeto20 = area2.relativeTo;
                                                    rpHit0Var537 = (rpHit0Relativeto20.cy + rpHit0Relativeto20.yr) * 24.0 - rpHit0Relativeto20.hei * 0.5 + area2.y;
                                                }
                                            }
                                            rpHit0Var592 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= rpHit0Var537 - area2.heiPx * 0.5 - e.radius * 0.75;
                                        } else {
                                            rpHit0Var592 = false;
                                        }
                                        if (rpHit0Var592) {
                                            var rpHit0Var595: Float;
                                            if (area2.relativeTo == null) {
                                                rpHit0Var595 = area2.y;
                                            } else {
                                                if (area2.relativeTo.affects[0].length > 0) {
                                                    var rpHit0Relativeto21: Entity;
                                                    rpHit0Relativeto21 = area2.relativeTo;
                                                    rpHit0Var595 = (rpHit0Relativeto21.cy + rpHit0Relativeto21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                                } else {
                                                    var rpHit0Relativeto22: Entity;
                                                    rpHit0Relativeto22 = area2.relativeTo;
                                                    rpHit0Var595 = (rpHit0Relativeto22.cy + rpHit0Relativeto22.yr) * 24.0 - rpHit0Relativeto22.hei * 0.5 + area2.y;
                                                }
                                            }
                                            flag = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < rpHit0Var595 + area2.heiPx * 0.5 + e.radius * 0.75;
                                        } else {
                                            flag = false;
                                        }
                                    }
                                }
                            }
                        } else {
                            var owner6: en.Hero = this.owner;
                            var dist: Float;
                            if (e == null) {
                                dist = 99999.0;
                            } else {
                                var distSq: Float;
                                if (e == null) {
                                    distSq = 99999.0;
                                } else {
                                    var rpMid = 0.020833333333333332;
                                    var rpDX = owner6.cx + owner6.xr - (e.cx + e.xr);
                                    var rpDY = owner6.cy + owner6.yr - rpMid * owner6.hei - (e.cy + e.yr - rpMid * e.hei);
                                    distSq = rpDX * rpDX + rpDY * rpDY;
                                }
                                dist = Math.sqrt(distSq);
                            }
                            flag = dist <= 5.0;
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
                var flag2: Bool;
                if (flag) {
                    if (e.affects[28].length <= 0) {
                        var owner7: en.Hero = this.owner;
                        var e1Dir: Int = e.dir;
                        var dir6 = (owner7 == null ? e.dir : ((owner7.cx + owner7.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1));
                        flag2 = (e1Dir == dir6 ? e.affects[96].length > 0 || e.affects[100].length > 0 : false);
                        flag2 = !flag2;
                    } else {
                        flag2 = false;
                    }
                } else {
                    flag2 = false;
                }
                var canHitTarget: Bool;
                if (flag2) {
                    var owner8: en.Hero = this.owner;
                    var e1Dir2: Int = e.dir;
                    var dir7 = (owner8 == null ? e.dir : ((owner8.cx + owner8.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1));
                    canHitTarget = !(e1Dir2 != dir7 && e.affects[97].length > 0);
                } else {
                    canHitTarget = false;
                }
                if ((Std.is(e, en.Mob) || Std.is(e, en.inter.GoldNugget) || Std.is(e, en.inter.ShieldPylon) || Std.is(e, en.inter.KingsHandBomb)) && canHitTarget) {
                return 1;
                }
            }
        }
        if (!cast(doorsOnly, Bool)) {
            var owner9: en.Hero = this.owner;
            var dir8: Int = (owner9.dir * -1 >= 0 ? 1 : -1);
            if (owner9.onDirChange != null && owner9.dir != dir8) {
                owner9.onDirChange(dir8);
            }
            @:bypassAccessor owner9.dir = dir8;
            var owner10: en.Hero = this.owner;
            if (owner10._team == null) {
                e = null;
            } else {
                var team2: tool.Team = owner10._team;
                e = team2.opponentsIterator.reset(team2);
            }
            while (e.hasNext()) {
                var e = e.next();
                if ((Std.is(e, en.Mob) || Std.is(e, en.inter.GoldNugget) || Std.is(e, en.inter.ShieldPylon) || Std.is(e, en.inter.KingsHandBomb)) && this.canHit(e, null)) {
                return 2;
                }
            }
            var owner11: en.Hero = this.owner;
            var dir9: Int = (owner11.dir * -1 >= 0 ? 1 : -1);
            if (owner11.onDirChange != null && owner11.dir != dir9) {
                owner11.onDirChange(dir9);
            }
            @:bypassAccessor owner11.dir = dir9;
        }
        var rpGen: Null<Int> = null;
        var rpLoot: Null<Int> = null;
        var n: Null<Int> = 5;
        var rpMeta: Null<Int> = null;
        var rpVisual: Null<Int> = null;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var flag3: Bool;
        if (rpGen != null) {
            flag3 = infosFlagsProps.genFlags & 1 << cast(rpGen, Int) != 0;
        } else {
            if (rpLoot != null) {
                flag3 = infosFlagsProps.lootFlags & 1 << cast(rpLoot, Int) != 0;
            } else {
                if (n != null) {
                    flag3 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (rpMeta != null) {
                        flag3 = infosFlagsProps.metaFlags & 1 << cast(rpMeta, Int) != 0;
                    } else {
                        if (rpVisual != null) {
                            flag3 = infosFlagsProps.visualFlags & 1 << cast(rpVisual, Int) != 0;
                        } else {
                            flag3 = true;
                        }
                    }
                }
            }
        }
        if (flag3) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (!entity.isBreakableByHero() && this.owner._team == this.owner._level.teamHero) {
                    continue;
                }
                var flag4: Bool;
                if (!this.canHit(entity, null)) {
                    var owner12: en.Hero = this.owner;
                    var dir4: Int = owner12.dir;
                    var dir10 = (entity == null ? owner12.dir : ((entity.cx + entity.xr) * 24.0 < (owner12.cx + owner12.xr) * 24.0 ? -1 : 1));
                    if (dir4 == dir10) {
                        var owner13: en.Hero = this.owner;
                        var dist: Float;
                        if (entity == null) {
                            dist = 99999.0;
                        } else {
                            var distSq: Float;
                            if (entity == null) {
                                distSq = 99999.0;
                            } else {
                                var rpMid = 0.020833333333333332;
                                var rpDX = owner13.cx + owner13.xr - (entity.cx + entity.xr);
                                var rpDY = owner13.cy + owner13.yr - rpMid * owner13.hei - (entity.cy + entity.yr - rpMid * entity.hei);
                                distSq = rpDX * rpDX + rpDY * rpDY;
                            }
                            dist = Math.sqrt(distSq);
                        }
                        var dataTruelle2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.truelle;
                        var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                        get3 = dataTruelle2.byId.get("AutoDestructionDoorRange");
                        var value03: Dynamic = get3.value0;
                        flag4 = dist <= cast(value03, Float);
                    } else {
                        flag4 = false;
                    }
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    entity.kill();
                    return -1;
                }
            }
        }
        return -1;
    }

    public function canHit(e: Entity, area: tool.Area): Bool {
        if (area == null) {
            var area2: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
            area = area2;
        }
            var flag: Bool;
        if (!this.destroyed && e.life > 0 && !e.destroyed && e.canBeHit()) {
            var owner2: en.Hero = this.owner;
            flag = owner2.life > 0 && !owner2.destroyed;
        } else {
            flag = false;
        }
            var flag2: Bool;
        if (flag && area != null) {
            if (e.life <= 0 || e.destroyed) {
                flag2 = false;
            } else {
                if (e.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var areaRelativeTo: Entity;
                            areaRelativeTo = area.relativeTo;
                            value = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag3: Bool;
                        if (value >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var areaRelativeTo2: Entity;
                                areaRelativeTo2 = area.relativeTo;
                                value2 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag3 = value2 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        var flag4: Bool;
                        if (flag3) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo3: Entity;
                                    areaRelativeTo3 = area.relativeTo;
                                    value3 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo4: Entity;
                                    areaRelativeTo4 = area.relativeTo;
                                    value3 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                }
                            }
                            flag4 = value3 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag4 = false;
                        }
                        if (flag4) {
                            var value5: Float;
                            if (area.relativeTo == null) {
                                value5 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo5: Entity;
                                    areaRelativeTo5 = area.relativeTo;
                                    value5 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo6: Entity;
                                    areaRelativeTo6 = area.relativeTo;
                                    value5 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = value5 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                    } else {
                        var value6: Float;
                        if (area.relativeTo == null) {
                            value6 = area.x;
                        } else {
                            var areaRelativeTo7: Entity;
                            areaRelativeTo7 = area.relativeTo;
                            value6 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag5: Bool;
                        if (value6 >= (e.cx + e.xr) * 24.0 - e.radius - area.widPx * 0.5) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.x;
                            } else {
                                var areaRelativeTo8: Entity;
                                areaRelativeTo8 = area.relativeTo;
                                value7 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag5 = value7 < (e.cx + e.xr) * 24.0 + e.radius + area.widPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo9: Entity;
                                    areaRelativeTo9 = area.relativeTo;
                                    value8 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo10: Entity;
                                    areaRelativeTo10 = area.relativeTo;
                                    value8 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                }
                            }
                            flag6 = value8 >= (e.cy + e.yr) * 24.0 - e.hei * 0.5 - e.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag6 = false;
                        }
                        if (flag6) {
                            var value9: Float;
                            if (area.relativeTo == null) {
                                value9 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo11: Entity;
                                    areaRelativeTo11 = area.relativeTo;
                                    value9 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo12: Entity;
                                    areaRelativeTo12 = area.relativeTo;
                                    value9 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = value9 < (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value4: Float;
                        if (area.relativeTo == null) {
                            value4 = area.x;
                        } else {
                            var areaRelativeTo13: Entity;
                            areaRelativeTo13 = area.relativeTo;
                            value4 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var areaRelativeTo14: Entity;
                                areaRelativeTo14 = area.relativeTo;
                                value10 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var areaRelativeTo15: Entity;
                                areaRelativeTo15 = area.relativeTo;
                                value10 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                            }
                        }
                        var eX: Float;
                        eX = (e.cx + e.xr) * 24.0;
                        var eCenterY: Float;
                        eCenterY = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        flag2 = (value4 - eX) * (value4 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + e.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + e.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var areaRelativeTo16: Entity;
                            areaRelativeTo16 = area.relativeTo;
                            value13 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag9: Bool;
                        if ((e.cx + e.xr) * 24.0 >= value13 - area.widPx * 0.5 - e.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var areaRelativeTo17: Entity;
                                areaRelativeTo17 = area.relativeTo;
                                value14 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag9 = (e.cx + e.xr) * 24.0 < value14 + area.widPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag9 = false;
                        }
                        var flag11: Bool;
                        if (flag9) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo18: Entity;
                                    areaRelativeTo18 = area.relativeTo;
                                    value15 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo19: Entity;
                                    areaRelativeTo19 = area.relativeTo;
                                    value15 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                }
                            }
                            flag11 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 >= value15 - area.heiPx * 0.5 - e.radius * 0.75;
                        } else {
                            flag11 = false;
                        }
                        if (flag11) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo20: Entity;
                                    areaRelativeTo20 = area.relativeTo;
                                    value16 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo21: Entity;
                                    areaRelativeTo21 = area.relativeTo;
                                    value16 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                }
                            }
                            flag2 = (e.cy + e.yr) * 24.0 - e.hei * 0.5 < value16 + area.heiPx * 0.5 + e.radius * 0.75;
                        } else {
                            flag2 = false;
                        }
                    }
                }
            }
        } else {
            flag2 = false;
        }
            var hasColl: Bool;
        if (flag2) {
            var levelMap: LevelMap = this.owner._level.map;
            var eCx: Int = e.cx;
            var eCy: Int = e.cy;
            hasColl = levelMap.hasColl(eCx, eCy);
            var flag12: Bool;
            if (!hasColl) {
                var owner3: en.Hero = this.owner;
                var hasColl2: Bool;
                var rtFlag:Bool = false;
                var rtLimit:Null<Int> = null;
                var rtOwner:Entity = owner3;
                if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                    var levelMap: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var eCx2: Int;
                    eCx2 = e.cx;
                    var eCy2: Int;
                    eCy2 = e.cy;
                    hasColl2 = levelMap.hasColl(eCx2, eCy2);
                } else {
                    hasColl2 = false;
                }
                if (hasColl2) {
                    flag12 = (cast owner3 : Entity).sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || (cast owner3 : Entity).sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                } else {
                    var ownerCx: Int;
                    ownerCx = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                    var ownerCenterCy: Int;
                    ownerCenterCy = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                    var eCx: Int;
                    eCx = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                    var eCenterCy: Int;
                    eCenterCy = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                    if (rtLimit != null) {
                        var n6: Int;
                        n6 = ownerCx;
                        var n7: Int;
                        n7 = ownerCenterCy;
                        var n8: Int;
                        n8 = eCx;
                        var n: Int;
                        n = eCenterCy;
                        var levelMap3: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var levelMap2: LevelMap;
                        var flag7: Bool;
                        if (!(ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) || levelMap3.hasColl(ownerCx, ownerCenterCy) && levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 4 == 0) {
                            if (rtFlag) {
                                if (owner3._level == null) {
                                    levelMap2 = null;
                                } else {
                                    levelMap2 = owner3._level.map;
                                }
                                if (ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) {
                                    if (levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 8 != 0) {
                                        if (levelMap2.hasColl(ownerCx, ownerCenterCy + 1)) {
                                            var rtIndex = ownerCenterCy - 1;
                                            flag7 = ownerCx >= 0 && ownerCx < levelMap2.wid && rtIndex >= 0 && rtIndex < levelMap2.hei && levelMap2.collisions[ownerCx + (rtIndex) * levelMap2.wid] & 512 != 0;
                                        } else {
                                            flag7 = true;
                                        }
                                    } else {
                                        flag7 = false;
                                    }
                                } else {
                                    flag7 = false;
                                }
                            } else {
                                flag7 = false;
                            }
                        } else {
                            flag7 = true;
                        }
                        var flag8: Bool;
                        if (!flag7) {
                            var levelMap4: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var rtLimit2: Int;
                            rtLimit2 = cast(rtLimit, Int);
                            var cellIdx: Int;
                            cellIdx = ownerCx + ownerCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                flag8 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag8 = true; } else { flag8 = false; }
                            }
                        } else {
                            flag8 = true;
                        }
                        var flag13: Bool;
                        if (flag8) {
                            var levelMap5: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var levelMap6: LevelMap;
                            var flag14: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (rtFlag) {
                                    if (owner3._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = owner3._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var rtIndex = eCenterCy - 1;
                                                flag14 = eCx >= 0 && eCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                flag14 = true;
                                            }
                                        } else {
                                            flag14 = false;
                                        }
                                    } else {
                                        flag14 = false;
                                    }
                                } else {
                                    flag14 = false;
                                }
                            } else {
                                flag14 = true;
                            }
                            var flag10: Bool;
                            if (!flag14) {
                                var levelMap7: LevelMap = (owner3._level == null ? null : owner3._level.map);
                                var rtLimit3: Int;
                                rtLimit3 = cast(rtLimit, Int);
                                var cellIdx: Int;
                                cellIdx = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    flag10 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag10 = true; } else { flag10 = false; }
                                }
                            } else {
                                flag10 = true;
                            }
                            flag13 = !flag10;
                        } else {
                            flag13 = true;
                        }
                        if (flag13) {
                            flag12 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - ownerCenterCy;
                            var diff2: Int;
                            diff2 = eCx - ownerCx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag15: Bool;
                            flag15 = absDiff > absDiff2;
                            if (flag15) {
                                n6 = ownerCenterCy;
                                n7 = ownerCx;
                                n8 = eCenterCy;
                                n = eCx;
                            }
                            if (n8 < n6) {
                                var n15: Int;
                                n15 = n6;
                                n6 = n8;
                                n8 = n15;
                                var n16: Int;
                                n16 = n7;
                                n7 = n;
                                n = n16;
                            }
                            var diff3: Int;
                            diff3 = n8 - n6;
                            var diff4: Int;
                            diff4 = n - n7;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n21: Int;
                            n21 = Math.floor(diff3 / 2.0);
                            var n22: Int;
                            n22 = n7;
                            var n23: Int;
                            n23 = (n7 < n ? 1 : -1);
                            var flag16: Bool;
                            flag16 = true;
                            if (flag15) {
                                var n24: Int;
                                for (i in n6...(n8 + 1)) {
                                    var levelMap8: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap9: LevelMap;
                                    var list: Array<Int>;
                                    var n25: Int;
                                    var n26: Int;
                                    var collision: Int;
                                    var flag17: Bool;
                                    if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = rtOwner._level.map;
                                            }
                                            if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                collision = levelMap9.collisions[n22 + i * levelMap9.wid];
                                                if (collision & 8 != 0) {
                                                    if (levelMap9.hasColl(n22, i + 1)) {
                                                        var rtIndex = i - 1;
                                                        flag17 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        flag17 = true;
                                                    }
                                                } else {
                                                    flag17 = false;
                                                }
                                            } else {
                                                flag17 = false;
                                            }
                                        } else {
                                            flag17 = false;
                                        }
                                    } else {
                                        flag17 = true;
                                    }
                                    var flag18: Bool;
                                    if (!flag17) {
                                        var levelMap10: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit4: Int;
                                        rtLimit4 = cast(rtLimit, Int);
                                        var wid4: Int;
                                        var cellIdx: Int;
                                        cellIdx = n22 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            flag18 = false;
                                        } else {
                                            var fastSpots2: Array<SpotFlags>;
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag18 = true; } else { flag18 = false; }
                                        }
                                    } else {
                                        flag18 = true;
                                    }
                                    if (!flag18) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n21 - absDiff4;
                                    n21 = diff;
                                    if (diff < 0) {
                                        n22 += n23;
                                        n21 += diff3;
                                    }
                                }
                            } else {
                                var n29: Int;
                                for (i2 in n6...(n8 + 1)) {
                                    var levelMap11: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                    var levelMap12: LevelMap;
                                    var list2: Array<Int>;
                                    var n30: Int;
                                    var n31: Int;
                                    var collision2: Int;
                                    var flag19: Bool;
                                    if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                        if (rtFlag) {
                                            if (rtOwner._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = rtOwner._level.map;
                                            }
                                            if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                                collision2 = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                                if (collision2 & 8 != 0) {
                                                    if (levelMap12.hasColl(i2, n22 + 1)) {
                                                        var rtIndex = n22 - 1;
                                                        flag19 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        flag19 = true;
                                                    }
                                                } else {
                                                    flag19 = false;
                                                }
                                            } else {
                                                flag19 = false;
                                            }
                                        } else {
                                            flag19 = false;
                                        }
                                    } else {
                                        flag19 = true;
                                    }
                                    var flag20: Bool;
                                    if (!flag19) {
                                        var levelMap13: LevelMap = (rtOwner._level == null ? null : rtOwner._level.map);
                                        var rtLimit5: Int;
                                        rtLimit5 = cast(rtLimit, Int);
                                        var wid7: Int;
                                        var cellIdx: Int;
                                        cellIdx = i2 + n22 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            flag20 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag20 = true; } else { flag20 = false; }
                                        }
                                    } else {
                                        flag20 = true;
                                    }
                                    if (!flag20) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n21 - absDiff4;
                                    n21 = diff;
                                    if (diff < 0) {
                                        n22 += n23;
                                        n21 += diff3;
                                    }
                                }
                            }
                            flag12 = flag16;
                        }
                    } else {
                        var n34: Int;
                        n34 = ownerCx;
                        var n35: Int;
                        n35 = ownerCenterCy;
                        var n36: Int;
                        n36 = eCx;
                        var n37: Int;
                        n37 = eCenterCy;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(eCx, eCenterCy))) {
                            flag12 = false;
                        } else {
                            var diff: Int;
                            diff = eCenterCy - ownerCenterCy;
                            var diff2: Int;
                            diff2 = eCx - ownerCx;
                            var absDiff: Int;
                            absDiff = (diff < 0 ? -diff : diff);
                            var absDiff2: Int;
                            absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                            var flag21: Bool;
                            flag21 = absDiff > absDiff2;
                            if (flag21) {
                                n34 = ownerCenterCy;
                                n35 = ownerCx;
                                n36 = eCenterCy;
                                n37 = eCx;
                            }
                            if (n36 < n34) {
                                var n42: Int;
                                n42 = n34;
                                n34 = n36;
                                n36 = n42;
                                var n43: Int;
                                n43 = n35;
                                n35 = n37;
                                n37 = n43;
                            }
                            var diff3: Int;
                            diff3 = n36 - n34;
                            var diff4: Int;
                            diff4 = n37 - n35;
                            var absDiff4: Int;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            absDiff4 = Math.floor(absDiff3);
                            var n48: Int;
                            n48 = Math.floor(diff3 / 2.0);
                            var n49: Int;
                            n49 = n35;
                            var n50: Int;
                            n50 = (n35 < n37 ? 1 : -1);
                            var flag22: Bool;
                            flag22 = true;
                            if (flag21) {
                                var n51: Int;
                                for (i3 in n34...(n36 + 1)) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n49, i3);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag22 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n48 - absDiff4;
                                    n48 = diff;
                                    if (diff < 0) {
                                        n49 += n50;
                                        n48 += diff3;
                                    }
                                }
                            } else {
                                var n53: Int;
                                for (i4 in n34...(n36 + 1)) {
                                    var isPositionEmptyWithoutOneWay2: Bool;
                                    isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n49);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag22 = false;
                                        break;
                                    }
                                    var diff: Int;
                                    diff = n48 - absDiff4;
                                    n48 = diff;
                                    if (diff < 0) {
                                        n49 += n50;
                                        n48 += diff3;
                                    }
                                }
                            }
                            flag12 = flag22;
                        }
                    }
                }
            } else {
                flag12 = true;
            }
            if (!flag12 && !Std.is(e, en.inter.BreakableTile)) {
                return e.affects[47].length > 0;
            }
            return true;
        }
        return false;
    }

    public function onOutOfAmmoTry(): Void {
        this.owner.popError(Lang.t.get("Plus de munitions",null), null);
        if (!this.owner.cd.has("ammoTip")) {
            for (e in (cast this.owner._level.entitiesByClass.get(60619) : Array<en.loot.Ammo>)) {
                var flag: Bool;
                if (e.item == this.item) {
                    var target: Entity = null;
                    var flag2: Bool;
                    if (e.snappedEnt != null) {
                        var eSnappedEnt: Entity;
                        eSnappedEnt = e.snappedEnt;
                        flag2 = eSnappedEnt.life > 0 && !eSnappedEnt.destroyed;
                    } else {
                        flag2 = false;
                    }
                    flag = flag2 && (target == null || e.snappedEnt == target);
                } else {
                    flag = false;
                }
                var p: Pointer;
                if (flag) {
                    p = new Pointer(e.snappedEnt, Lang.t.get("Munitions accrochées sur cet ennemi",null), 3.8, 10214874);
                    var ownerCd: tool.Cooldown;
                    ownerCd = this.owner.cd;
                    ownerCd.setF("ammoTip", 4.0 * this.owner.cd.baseFps, false);
                    break;
                }
                var flag3: Bool;
                if (e.item == this.item) {
                    var flag4: Bool;
                    if (e.allowManualRecovery) {
                        var target: Entity = null;
                        var flag5: Bool;
                        if (e.snappedEnt != null) {
                            var eSnappedEnt2: Entity;
                            eSnappedEnt2 = e.snappedEnt;
                            flag5 = eSnappedEnt2.life > 0 && !eSnappedEnt2.destroyed;
                        } else {
                            flag5 = false;
                        }
                        flag4 = !(flag5 && (target == null || e.snappedEnt == target));
                    } else {
                        flag4 = false;
                    }
                    flag3 = flag4 && !e.magneting;
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    p = new Pointer(e, Lang.t.get("Ramassez l'objet ici",null), 3.8, 10214874);
                    var ownerCd2: tool.Cooldown;
                    ownerCd2 = this.owner.cd;
                    ownerCd2.setF("ammoTip", 4.0 * this.owner.cd.baseFps, false);
                    break;
                }
            }
        }
    }

    public function airControlOwner(): Void {
        var ok: Bool = this.wInfos.airControlAlways;
        if (!ok) {
            var owner2: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner2._team == null) {
                e = null;
            } else {
                var team: tool.Team;
                team = owner2._team;
                e = team.opponentsIterator.reset(team);
            }
            while (e.hasNext()) {
                var e2: Entity;
                e2 = e.next();
                var area: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
                var flag: Bool;
                if (area != null) {
                    var area2: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
                    if (e2.life > 0 && !e2.destroyed) {
                        if (e2.useRectHitbox) {
                            if (area2.isCircle) {
                                var value: Float;
                                if (area2.relativeTo == null) {
                                    value = area2.x;
                                } else {
                                    var relativeTo2: Entity;
                                    relativeTo2 = area2.relativeTo;
                                    value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var flag2: Bool;
                                if (value >= (e2.cx + e2.xr) * 24.0 - e2.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var value2: Float;
                                    if (area2.relativeTo == null) {
                                        value2 = area2.x;
                                    } else {
                                        var relativeTo3: Entity;
                                        relativeTo3 = area2.relativeTo;
                                        value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                    }
                                    flag2 = value2 < (e2.cx + e2.xr) * 24.0 + e2.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag2 = false;
                                }
                                var flag3: Bool;
                                if (flag2) {
                                    var value3: Float;
                                    if (area2.relativeTo == null) {
                                        value3 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo4: Entity;
                                            relativeTo4 = area2.relativeTo;
                                            value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo5: Entity;
                                            relativeTo5 = area2.relativeTo;
                                            value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag3 = value3 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag3 = false;
                                }
                                if (flag3) {
                                    var value4: Float;
                                    if (area2.relativeTo == null) {
                                        value4 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo6: Entity;
                                            relativeTo6 = area2.relativeTo;
                                            value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo7: Entity;
                                            relativeTo7 = area2.relativeTo;
                                            value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag = value4 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    flag = false;
                                }
                            } else {
                                var value5: Float;
                                if (area2.relativeTo == null) {
                                    value5 = area2.x;
                                } else {
                                    var relativeTo8: Entity;
                                    relativeTo8 = area2.relativeTo;
                                    value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var flag4: Bool;
                                if (value5 >= (e2.cx + e2.xr) * 24.0 - e2.radius - area2.widPx * 0.5) {
                                    var value6: Float;
                                    if (area2.relativeTo == null) {
                                        value6 = area2.x;
                                    } else {
                                        var relativeTo9: Entity;
                                        relativeTo9 = area2.relativeTo;
                                        value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                    }
                                    flag4 = value6 < (e2.cx + e2.xr) * 24.0 + e2.radius + area2.widPx * 0.5;
                                } else {
                                    flag4 = false;
                                }
                                var flag5: Bool;
                                if (flag4) {
                                    var value7: Float;
                                    if (area2.relativeTo == null) {
                                        value7 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo10: Entity;
                                            relativeTo10 = area2.relativeTo;
                                            value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo11: Entity;
                                            relativeTo11 = area2.relativeTo;
                                            value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag5 = value7 >= (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 - e2.hei * 0.5 - area2.heiPx * 0.5;
                                } else {
                                    flag5 = false;
                                }
                                if (flag5) {
                                    var value8: Float;
                                    if (area2.relativeTo == null) {
                                        value8 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo12: Entity;
                                            relativeTo12 = area2.relativeTo;
                                            value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = area2.relativeTo;
                                            value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag = value8 < (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 + e2.hei * 0.5 + area2.heiPx * 0.5;
                                } else {
                                    flag = false;
                                }
                            }
                        } else {
                            if (area2.isCircle) {
                                var value9: Float;
                                if (area2.relativeTo == null) {
                                    value9 = area2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = area2.relativeTo;
                                    value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var value10: Float;
                                if (area2.relativeTo == null) {
                                    value10 = area2.y;
                                } else {
                                    if (area2.relativeTo.affects[0].length > 0) {
                                        var relativeTo15: Entity;
                                        relativeTo15 = area2.relativeTo;
                                        value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = area2.relativeTo;
                                        value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                                    }
                                }
                                var eX: Float;
                                eX = (e2.cx + e2.xr) * 24.0;
                                var eCenterY: Float;
                                eCenterY = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5;
                                flag = (value9 - eX) * (value9 - eX) + (value10 - eCenterY) * (value10 - eCenterY) <= (area2.widPx / 24.0 * 24.0 * 0.5 + e2.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + e2.radius);
                            } else {
                                var value13: Float;
                                if (area2.relativeTo == null) {
                                    value13 = area2.x;
                                } else {
                                    var relativeTo17: Entity;
                                    relativeTo17 = area2.relativeTo;
                                    value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                }
                                var flag6: Bool;
                                if ((e2.cx + e2.xr) * 24.0 >= value13 - area2.widPx * 0.5 - e2.radius * 0.75) {
                                    var value14: Float;
                                    if (area2.relativeTo == null) {
                                        value14 = area2.x;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = area2.relativeTo;
                                        value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                                    }
                                    flag6 = (e2.cx + e2.xr) * 24.0 < value14 + area2.widPx * 0.5 + e2.radius * 0.75;
                                } else {
                                    flag6 = false;
                                }
                                var flag7: Bool;
                                if (flag6) {
                                    var value15: Float;
                                    if (area2.relativeTo == null) {
                                        value15 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = area2.relativeTo;
                                            value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo20: Entity;
                                            relativeTo20 = area2.relativeTo;
                                            value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag7 = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 >= value15 - area2.heiPx * 0.5 - e2.radius * 0.75;
                                } else {
                                    flag7 = false;
                                }
                                if (flag7) {
                                    var value16: Float;
                                    if (area2.relativeTo == null) {
                                        value16 = area2.y;
                                    } else {
                                        if (area2.relativeTo.affects[0].length > 0) {
                                            var relativeTo21: Entity;
                                            relativeTo21 = area2.relativeTo;
                                            value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                        } else {
                                            var relativeTo22: Entity;
                                            relativeTo22 = area2.relativeTo;
                                            value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                        }
                                    }
                                    flag = (e2.cy + e2.yr) * 24.0 - e2.hei * 0.5 < value16 + area2.heiPx * 0.5 + e2.radius * 0.75;
                                } else {
                                    flag = false;
                                }
                            }
                        }
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
                var inRange2: Bool;
                if (!flag) {
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var dir: Int = (e2 == null ? owner3.dir : ((e2.cx + e2.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1));
                    var inRange: Bool;
                    if (dir == this.owner.dir) {
                        var owner4: en.Hero;
                        owner4 = this.owner;
                        var ownerCenterY: Float;
                        ownerCenterY = (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 - ((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5);
                        inRange = (ownerCenterY < 0.0 ? -ownerCenterY : ownerCenterY) <= 36.0;
                    } else {
                        inRange = false;
                    }
                    if (inRange) {
                        var owner5: en.Hero;
                        owner5 = this.owner;
                        var dx: Float;
                        dx = (owner5.cx + owner5.xr) * 24.0 - (e2.cx + e2.xr) * 24.0;
                        inRange2 = (dx < 0.0 ? -dx : dx) <= 84.0;
                    } else {
                        inRange2 = false;
                    }
                } else {
                    inRange2 = true;
                }
                if (inRange2) {
                    ok = true;
                    break;
                }
            }
        }
        if (ok) {
            this.owner.airControl();
        }
    }

    public function onAnticipate(): Void {
    }

    public function onBeforeCurSkillPrepare(): Void {
    }

    public function prepare(attackSpeed: Float): Void {
        var item: tool.InventItem = this.item;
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
        if (hasAmmo && this.item.ammo <= 0 && !this.item.hasTag("CanPrepareWithoutAmmo")) {
            this.onOutOfAmmoTry();
            return;
        }
        this.set_attackSpeed(attackSpeed);
        var area: tool.Area = (this.areas != null ? this.areas[this.get_cycle()] : null);
        if (area != null && !this.owner.cd.has("suspendAutoAim")) {
            this.autoAim();
        }
        this.onBeforeCurSkillPrepare();
        this.affixesDone = false;
        this.get_curSkill().prepare(null);
        this.airControlOwner();
        this.setWeaponGlow();
        if (!this.disableSounds && !this.customSoundManagement) {
            this.playChargeSfx(null, null);
        }
        if (this.item.hasTag("Shield")) {
            this.owner.onInvisibilityBreakingAction();
        }
        if (this.item.hasAffix("Grenade")) {
            this.owner.createGrenadeFromAffix(this.item);
        }
    }

    public function setWeaponGlow(): Void {
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = this.owner.getGlowColorsData();
        colorsData.push({ key: tool.Weapon.WEAPON_GLOW_KEY, inner: this.get_curSkillInf().glowColor == null ? 16777215 : cast(this.get_curSkillInf().glowColor, Int) });
        this.owner.setGlowDatas(colorsData, null);
    }

    public function isPlayingAttackAnim(): Bool {
        var strikes = this.wInfos.strikeChain;
        var i = 0;
        while (i < strikes.length) {
            var e = strikes[i++];
            if (this.owner.spr.groupName == e.animId) {
                return true;
            }
        }
        return false;
    }

    public function tryToUse(): Bool {
        return true;
    }

    public function tryToCancel(byWeapon: Bool): Bool {
        if (byWeapon && this.wInfos.cannotBeCanceledByWeapon) {
            return false;
        }
        var flag: Bool;
        if (this.isShield()) {
            var curSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
            var value: Float;
            if (curSkill.chargeF <= 0.01) {
                value = 1.0;
            } else {
                var value2: Float;
                value2 = 1.0 - curSkill.chargeF / (curSkill.chargeMaxF * curSkill.chargeMul);
                value = (value2 < 0.0 ? 0.0 : (value2 > 1.0 ? 1.0 : value2));
            }
            flag = value < 1.0;
        } else {
            flag = false;
        }
        if (flag && this.wInfos.item != "DashShield") {
            return false;
        }
        for (s in this.skills) {
            if (s.chargeF > 0.0) {
                this.owner.spr.get_anim().stopWithStateAnims();
                s.interrupt();
                return true;
            }
        }
        return false;
    }

    public function dynOnAttackAnim(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (cinf.animId != null) {
            var a: AnimManager = this.owner.spr.get_anim().play(cinf.animId, null, null).stopOnLastFrame();
            var animSpd: Float;
            if (cinf.animSpd != null) {
                var v: Float = cast(cinf.animSpd, Float);
                animSpd = v < 0.0 ? -v : v;
            } else {
                animSpd = 1.0;
            }
            var speed: Float = animSpd * this.get_curSkill().getCastSpeed();
            if (!a.destroyed && a.stack.length > 0) {
                a.stack[a.stack.length - 1].speed = speed;
            }
            if (cinf.animSpd != null && cast(cinf.animSpd, Float) < 0.0) {
                a.reverse();
            }
        }
    }

    public function customPlaySfx(sfxType: String, sound: hxd.res.Sound, volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float>, pitch: Null<Float>): Void {
        if (this.skills == null || this.get_curSkill() == null) {
            return;
        }
        var sfxFunction: ((Null<Float>, (Void -> Bool), ?Bool, ?Float, Null<Float>) -> Void);
        switch (sfxType) {
            case "Charge":
                sfxFunction = this.get_curSkill().playChargeSfx;
            case "Custom":
                if (sound != null) {
                    this.get_curSkill().sfxCustom = sound;
                    sfxFunction = this.get_curSkill().playCustomSfx;
                } else {
                    throw "Illegal SFX type (should be 'Charge', 'Release', 'Hit' or 'Custom' with a sfx precised).";
                }
            case "Hit":
                sfxFunction = this.get_curSkill().playHitSfx;
            case "Release":
                sfxFunction = this.get_curSkill().playReleaseSfx;
            default:
                throw "Illegal SFX type (should be 'Charge', 'Release', 'Hit' or 'Custom' with a sfx precised).";
        }
        var volumePropsName: String = "sfx" + sfxType + "Volume";
        var pitchPropsName: String = "sfx" + sfxType + "Pitch";
        var fadeOutPropsName: String = "sfx" + sfxType + "FadeOutTime";
        if (volume == null) {
            volume = Reflect.field(this.get_curSkillInf().sfxProps, volumePropsName);
        }
        if (fadeOutTime == null) {
            fadeOutTime = Reflect.field(this.get_curSkillInf().sfxProps, fadeOutPropsName);
        }
        var pitchData: Dynamic = Reflect.field(this.get_curSkillInf().sfxProps, pitchPropsName);
        if (pitch == null && pitchData != null) {
            var typeof: Type.ValueType = Type.typeof(pitchData);
            switch (typeof) {
                case TClass(Array) if (cast((pitchData : Dynamic).length, Float) > 1.0):
                            var arrayPitch: Array<Dynamic>;
                            arrayPitch = pitchData;
                            var arrayPitch2 = cast(arrayPitch[0], Float);
                            var high = cast(arrayPitch[1], Float);
                            pitch = arrayPitch2 + Math.random() * (high - arrayPitch2);
                default:
                    var rand: libs.Rand = null;
                    var flag: Bool = false;
                    if (pitchData == null) {
                        pitch = (0:Int);
                    } else {
                        var typeof: Type.ValueType = Type.typeof(pitchData);
                        switch (typeof) {
                            case TInt, TFloat:
                                pitch = cast(pitchData, Float);
                            case TBool:
                                pitch = ((cast(pitchData, Bool) == true ? 1.0 : 0.0) : Float);
                            case TClass(Array):
                                var pitchData2: Array<Float>;
                                pitchData2 = pitchData;
                                if (pitchData2.length == 1) {
                                    if (flag || Cdb.NO_RANDOM) {
                                        pitch = pitchData2[0];
                                    } else {
                                        var pitchData3: Float = pitchData2[0];
                                        var value: Float;
                                        if (rand == null) {
                                            value = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value2: Float = pitchData3 * value;
                                        pitch = ((Type.typeof(pitchData2[0]) == Type.ValueType.TInt ? Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) : value2) : Float);
                                    }
                                } else {
                                    if (flag) {
                                        pitch = (pitchData2[0] + pitchData2[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            var pitchData4: Float = pitchData2[0];
                                            var pitchData5: Float = pitchData2[1];
                                            pitch = pitchData4 + Math.random() * (pitchData5 - pitchData4);
                                        } else {
                                            var pitchData6: Float = pitchData2[0];
                                            var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            pitch = pitchData6 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (pitchData2[1] - pitchData6);
                                        }
                                    }
                                }
                            case TClass(String):
                                pitch = Std.parseInt("0x" + (pitchData == null ? null : Std.string(pitchData)).substr(1, 999));
                            default:
                                pitch = (0:Int);
                        }
                    }
            }
        }
        sfxFunction(volume, holdCond, loop, fadeOutTime, pitch);
    }

    public function playHitSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        this.customPlaySfx("Hit", null, volume, holdCond, loop, fadeOutTime, pitch);
    }

    public function playChargeSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        var chargeSkill: tool.Weapon.WeaponSkill = this.get_curSkill();
        if (holdCond == null && this.owner != null && chargeSkill != null) {
            holdCond = () -> {
        var flag: Bool;
        if (!this.destroyed && this.owner != null) {
            var owner: en.Hero = this.owner;
            flag = owner.life > 0 && !owner.destroyed;
        } else {
            flag = false;
        }
        if (flag && this.get_curSkill() == chargeSkill) {
            return this.get_curSkill().chargeF > 0.0;
        }
        return false;
    };
        }
        this.customPlaySfx("Charge", null, volume, holdCond, loop, fadeOutTime, pitch);
    }

    public function playReleaseSfx(volume: Null<Float>, holdCond: (Void -> Bool), loop: Bool = false, fadeOutTime: Null<Float> = null, pitch: Null<Float> = null): Void {
        if (this.owner.inventory.getBackpackWeapon() != this.item) {
            this.customPlaySfx("Release", null, volume, holdCond, loop, fadeOutTime, pitch);
        }
    }

    public function dynOnFxFrame(s: tool.Weapon.WeaponSkill, cinf: Rows.StrikeRow): Void {
        if (!this.disableSounds && !this.customSoundManagement) {
            this.playReleaseSfx(null, null);
        }
        if (cinf.fxId != null) {
            this.lastFx = this.owner._level.fx.playWeaponAnim(this.owner, cinf, this.get_curSkill().getCastSpeed(), null, null, null);
        }
    }

    public function areaCounterBullet(cBullet: en.Bullet, speedMul: Float = 1.0): Void {
        cBullet.onCountered();
        var sourceAtk: tool.atk.AttackData = cBullet.atk;
        var b: en.Bullet = tool.weap.BaseShield.createCounterBullet(this.owner, this.item, sourceAtk, cBullet);
        b.atk.addTag(17);
        b.dx *= speedMul;
        b.dy *= speedMul;
        if (!Std.is(cBullet, en.bu.Anchor)) {
            cBullet.destroy();
        }
    }

    public function executeAffixes(): Void {
        if (this.affixesDone) {
            return;
        }
        this.affixesDone = true;
        var inf: Rows.AffixRow;
        var a: tool.atk.AttackData;
        var ang: Float;
        var b: en.Bullet;
        if (this.item.hasAffix("UpArrow") && !this.owner.cd.has("upArrowAffix")) {
            inf = Data.affix.byId.get("UpArrow");
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd.setF("upArrowAffix", cast(inf.props.coolDown, Float) * this.owner.cd.baseFps, false);
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? -0.5183627878423159 : -2.623229865747477);
            var bullet: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet.init();
            b = bullet;
            b.maxDist = (cast 11) * 1.5 * 24.0;
            bullet.shootFromWeapon(this, false);
            var offsetX: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY: Float = this.owner.get_shootY();
            var value2: Float = Math.sin(ang) * 15.0;
            bullet.initOrigin(offsetX, shootY + value2);
            var bSpr: HSprite = b.spr;
            var rtVisualLibrary27:SpriteLib = null;
            var rtVisualFrame27:Int = 0;
            if (rtVisualLibrary27 != null) {
                if (rtVisualLibrary27.pages == null || rtVisualLibrary27.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr.allocated && bSpr.lib != null) {
                    bSpr.lib.removeChild(bSpr);
                }
                bSpr.lib = rtVisualLibrary27;
                if (bSpr.allocated) {
                    bSpr.lib.addChild(bSpr);
                }
                var pivotIsUndefined: Bool;
                pivotIsUndefined = bSpr.pivot.isUndefined;
                if (pivotIsUndefined) {
                    var pivot2: SpritePivot;
                    pivot2 = bSpr.pivot;
                    pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                    pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                    pivot2.usingFactor = true;
                    pivot2.isUndefined = false;
                }
            }
            if ("magicArrow" != bSpr.groupName) {
                bSpr.groupName = "magicArrow";
            }
            if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
                var lib3: SpriteLib;
                lib3 = bSpr.lib;
                var groupName2: String;
                groupName2 = bSpr.groupName;
                var currentGroup: LibGroup = (groupName2 == null ? lib3.currentGroup : lib3.groups.get(groupName2));
                bSpr.group = currentGroup;
                var lib2: SpriteLib;
                lib2 = bSpr.lib;
                var groupName3: String;
                groupName3 = bSpr.groupName;
                var currentGroup2: LibGroup = (groupName3 == null ? lib2.currentGroup : lib2.groups.get(groupName3));
                var frame: FrameData = (currentGroup2 == null ? null : currentGroup2.frames[rtVisualFrame27]);
                bSpr.frameData = frame;
                if (bSpr.frameData == null) {
                    throw 'Unknown frame: ${bSpr.groupName}(${rtVisualFrame27})';
                }
                if (bSpr.rawTile == null) {
                    bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
                } else {
                    bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
                }
                if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                    bSpr.onPageChange();
                }
                bSpr.lastPage = bSpr.frameData.page;
                bSpr.setFrame(rtVisualFrame27);
            } else {
                bSpr.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            var owner2: en.Hero = this.owner;
            var hasColl: Bool;
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = owner2;
            if (Std.is(b, en.inter.Door) || Std.is(b, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap = (owner2._level == null ? null : owner2._level.map);
                var cx2: Int;
                cx2 = bullet.cx;
                var cy2: Int;
                cy2 = bullet.cy;
                hasColl = levelMap.hasColl(cx2, cy2);
            } else {
                hasColl = false;
            }
            var flag: Bool;
            if (hasColl) {
                flag = (cast owner2 : Entity).sightCheckCase(bullet.cx - 1, bullet.cy, (null : Null<Int>)) || (cast owner2 : Entity).sightCheckCase(bullet.cx + 1, bullet.cy, (null : Null<Int>));
            } else {
                var ownerCx: Int;
                ownerCx = Std.int((owner2.cx + owner2.xr) * 24.0 / 24.0);
                var ownerCenterCy: Int;
                ownerCenterCy = Std.int(((owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5) / 24.0);
                var bulletCx: Int;
                bulletCx = Std.int((bullet.cx + bullet.xr) * 24.0 / 24.0);
                var bulletCenterCy: Int;
                bulletCenterCy = Std.int(((bullet.cy + bullet.yr) * 24.0 - bullet.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var n5: Int;
                    n5 = ownerCx;
                    var n6: Int;
                    n6 = ownerCenterCy;
                    var n7: Int;
                    n7 = bulletCx;
                    var n8: Int;
                    n8 = bulletCenterCy;
                    var levelMap2: LevelMap = (owner2._level == null ? null : owner2._level.map);
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if (owner2._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = owner2._level.map;
                            }
                            if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                                if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                        var rtIndex = ownerCenterCy - 1;
                                        flag2 = ownerCx >= 0 && ownerCx < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (!flag2) {
                        var levelMap4: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var rtLimit: Int;
                        rtLimit = cast(rtLimit0, Int);
                        var cellIdx: Int;
                        cellIdx = ownerCx + ownerCenterCy * levelMap4.wid;
                        if (cellIdx >= levelMap4.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[cellIdx];
                            if (fastSpot != null && (rtLimit > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var levelMap5: LevelMap = (owner2._level == null ? null : owner2._level.map);
                        var levelMap6: LevelMap;
                        var flag5: Bool;
                        if (!(bulletCx >= 0 && bulletCx < levelMap5.wid && bulletCenterCy >= 0 && bulletCenterCy < levelMap5.hei) || levelMap5.hasColl(bulletCx, bulletCenterCy) && levelMap5.collisions[bulletCx + bulletCenterCy * levelMap5.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if (owner2._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = owner2._level.map;
                                }
                                if (bulletCx >= 0 && bulletCx < levelMap6.wid && bulletCenterCy >= 0 && bulletCenterCy < levelMap6.hei) {
                                    if (levelMap6.collisions[bulletCx + bulletCenterCy * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(bulletCx, bulletCenterCy + 1)) {
                                            var rtIndex = bulletCenterCy - 1;
                                            flag5 = bulletCx >= 0 && bulletCx < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[bulletCx + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag5 = true;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap7: LevelMap = (owner2._level == null ? null : owner2._level.map);
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit0, Int);
                            var cellIdx: Int;
                            cellIdx = bulletCx + bulletCenterCy * levelMap7.wid;
                            if (cellIdx >= levelMap7.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[cellIdx];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        flag4 = !flag6;
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        flag = false;
                    } else {
                        var diff: Int;
                        diff = bulletCenterCy - ownerCenterCy;
                        var diff2: Int;
                        diff2 = bulletCx - ownerCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag7: Bool;
                        flag7 = absDiff > absDiff2;
                        if (flag7) {
                            n5 = ownerCenterCy;
                            n6 = ownerCx;
                            n7 = bulletCenterCy;
                            n8 = bulletCx;
                        }
                        if (n7 < n5) {
                            var n15: Int;
                            n15 = n5;
                            n5 = n7;
                            n7 = n15;
                            var n16: Int;
                            n16 = n6;
                            n6 = n8;
                            n8 = n16;
                        }
                        var diff3: Int;
                        diff3 = n7 - n5;
                        var diff4: Int;
                        diff4 = n8 - n6;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n21: Int;
                        n21 = Math.floor(diff3 / 2.0);
                        var n22: Int;
                        n22 = n6;
                        var n23: Int;
                        n23 = (n6 < n8 ? 1 : -1);
                        var flag8: Bool;
                        flag8 = true;
                        if (flag7) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var levelMap9: LevelMap;
                                var list: Array<Int>;
                                var n25: Int;
                                var n26: Int;
                                var collision: Int;
                                var flag9: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner0._level.map;
                                        }
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            collision = levelMap9.collisions[n22 + i * levelMap9.wid];
                                            if (collision & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag9 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag9 = true;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = true;
                                }
                                var flag10: Bool;
                                if (!flag9) {
                                    var levelMap10: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit0, Int);
                                    var wid4: Int;
                                    var cellIdx: Int;
                                    cellIdx = n22 + i * levelMap10.wid;
                                    if (cellIdx >= levelMap10.fastSpots.length) {
                                        flag10 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[cellIdx];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                    }
                                } else {
                                    flag10 = true;
                                }
                                if (!flag10) {
                                    flag8 = false;
                                    break;
                                }
                                n21 -= absDiff4;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        } else {
                            var n28: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                var levelMap12: LevelMap;
                                var list2: Array<Int>;
                                var n29: Int;
                                var n30: Int;
                                var collision2: Int;
                                var flag11: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner0._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            collision2 = levelMap12.collisions[i2 + n22 * levelMap12.wid];
                                            if (collision2 & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    var rtIndex = n22 - 1;
                                                    flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap13: LevelMap = (rtOwner0._level == null ? null : rtOwner0._level.map);
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit0, Int);
                                    var wid7: Int;
                                    var cellIdx: Int;
                                    cellIdx = i2 + n22 * levelMap13.wid;
                                    if (cellIdx >= levelMap13.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[cellIdx];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag8 = false;
                                    break;
                                }
                                n21 -= absDiff4;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += diff3;
                                }
                            }
                        }
                        flag = flag8;
                    }
                } else {
                    var n32: Int;
                    n32 = ownerCx;
                    var n33: Int;
                    n33 = ownerCenterCy;
                    var n34: Int;
                    n34 = bulletCx;
                    var n35: Int;
                    n35 = bulletCenterCy;
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (rtFlag0 ? owner2.isPositionEmptyWithoutOneWay : owner2.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay(bulletCx, bulletCenterCy))) {
                        flag = false;
                    } else {
                        var diff: Int;
                        diff = bulletCenterCy - ownerCenterCy;
                        var diff2: Int;
                        diff2 = bulletCx - ownerCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag13: Bool;
                        flag13 = absDiff > absDiff2;
                        if (flag13) {
                            n32 = ownerCenterCy;
                            n33 = ownerCx;
                            n34 = bulletCenterCy;
                            n35 = bulletCx;
                        }
                        if (n34 < n32) {
                            var n40: Int;
                            n40 = n32;
                            n32 = n34;
                            n34 = n40;
                            var n41: Int;
                            n41 = n33;
                            n33 = n35;
                            n35 = n41;
                        }
                        var diff3: Int;
                        diff3 = n34 - n32;
                        var diff4: Int;
                        diff4 = n35 - n33;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n46: Int;
                        n46 = Math.floor(diff3 / 2.0);
                        var n47: Int;
                        n47 = n33;
                        var n48: Int;
                        n48 = (n33 < n35 ? 1 : -1);
                        var flag14: Bool;
                        flag14 = true;
                        if (flag13) {
                            var n49: Int;
                            for (i3 in n32...(n34 + 1)) {
                                var isPositionEmptyWithoutOneWay2: Bool;
                                isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(n47, i3);
                                if (!isPositionEmptyWithoutOneWay2) {
                                    flag14 = false;
                                    break;
                                }
                                n46 -= absDiff4;
                                if (n46 < 0) {
                                    n47 += n48;
                                    n46 += diff3;
                                }
                            }
                        } else {
                            var n50: Int;
                            for (i4 in n32...(n34 + 1)) {
                                var isPositionEmptyWithoutOneWay2: Bool;
                                isPositionEmptyWithoutOneWay2 = isPositionEmptyWithoutOneWay(i4, n47);
                                if (!isPositionEmptyWithoutOneWay2) {
                                    flag14 = false;
                                    break;
                                }
                                n46 -= absDiff4;
                                if (n46 < 0) {
                                    n47 += n48;
                                    n46 += diff3;
                                }
                            }
                        }
                        flag = flag14;
                    }
                }
            }
            if (!flag) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("BackArrow") && !this.owner.cd.has("backArrowAffix")) {
            inf = Data.affix.byId.get("BackArrow");
            var ownerCd2: tool.Cooldown = this.owner.cd;
            ownerCd2.setF("backArrowAffix", cast(inf.props.coolDown, Float) * this.owner.cd.baseFps, false);
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? 0.0 : 3.14) + Math.PI;
            var bullet2: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet2.init();
            b = bullet2;
            bullet2.shootFromWeapon(this, false);
            var offsetX: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY2: Float = this.owner.get_shootY();
            var value4: Float = Math.sin(ang) * 15.0;
            bullet2.initOrigin(offsetX, shootY2 + value4);
            b.maxDist = (cast 11) * 1.5 * 24.0;
            var bSpr2: HSprite = b.spr;
            var rtVisualLibrary662:SpriteLib = null;
            var rtVisualFrame662:Int = 0;
            if (rtVisualLibrary662 != null) {
                if (rtVisualLibrary662.pages == null || rtVisualLibrary662.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr2.allocated && bSpr2.lib != null) {
                    bSpr2.lib.removeChild(bSpr2);
                }
                bSpr2.lib = rtVisualLibrary662;
                if (bSpr2.allocated) {
                    bSpr2.lib.addChild(bSpr2);
                }
                var pivotIsUndefined2: Bool;
                pivotIsUndefined2 = bSpr2.pivot.isUndefined;
                if (pivotIsUndefined2) {
                    var pivot3: SpritePivot;
                    pivot3 = bSpr2.pivot;
                    pivot3.centerFactorX = bSpr2.lib.defaultCenterX;
                    pivot3.centerFactorY = bSpr2.lib.defaultCenterY;
                    pivot3.usingFactor = true;
                    pivot3.isUndefined = false;
                }
            }
            if ("magicArrow" != bSpr2.groupName) {
                bSpr2.groupName = "magicArrow";
            }
            if (!bSpr2.destroyed && bSpr2.lib != null && bSpr2.groupName != null) {
                var lib4: SpriteLib;
                lib4 = bSpr2.lib;
                var groupName4: String;
                groupName4 = bSpr2.groupName;
                var currentGroup3: LibGroup = (groupName4 == null ? lib4.currentGroup : lib4.groups.get(groupName4));
                bSpr2.group = currentGroup3;
                var lib5: SpriteLib;
                lib5 = bSpr2.lib;
                var groupName5: String;
                groupName5 = bSpr2.groupName;
                var currentGroup4: LibGroup = (groupName5 == null ? lib5.currentGroup : lib5.groups.get(groupName5));
                var frame2: FrameData = (currentGroup4 == null ? null : currentGroup4.frames[rtVisualFrame662]);
                bSpr2.frameData = frame2;
                if (bSpr2.frameData == null) {
                    throw 'Unknown frame: ${bSpr2.groupName}(${rtVisualFrame662})';
                }
                if (bSpr2.rawTile == null) {
                    bSpr2.rawTile = bSpr2.lib.pages[bSpr2.frameData.page].clone();
                } else {
                    bSpr2.rawTile.setTexture(bSpr2.lib.pages[bSpr2.frameData.page].innerTex);
                }
                if (bSpr2.lastPage != bSpr2.frameData.page && bSpr2.onPageChange != null) {
                    bSpr2.onPageChange();
                }
                bSpr2.lastPage = bSpr2.frameData.page;
                bSpr2.setFrame(rtVisualFrame662);
            } else {
                bSpr2.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            b.onBlock = function(byEnt: Bool): Void {
            };
            var owner3: en.Hero = this.owner;
            var hasColl2: Bool;
            var rtFlag1:Bool = false;
            var rtLimit1:Null<Int> = null;
            var rtOwner1:Entity = owner3;
            if (Std.is(b, en.inter.Door) || Std.is(b, en.active.EtheralDoorSocle)) {
                var levelMap14: LevelMap = (owner3._level == null ? null : owner3._level.map);
                var cx3: Int;
                cx3 = bullet2.cx;
                var cy3: Int;
                cy3 = bullet2.cy;
                hasColl2 = levelMap14.hasColl(cx3, cy3);
            } else {
                hasColl2 = false;
            }
            var flag17: Bool;
            if (hasColl2) {
                flag17 = (cast owner3 : Entity).sightCheckCase(bullet2.cx - 1, bullet2.cy, (null : Null<Int>)) || (cast owner3 : Entity).sightCheckCase(bullet2.cx + 1, bullet2.cy, (null : Null<Int>));
            } else {
                var ownerCx: Int;
                ownerCx = Std.int((owner3.cx + owner3.xr) * 24.0 / 24.0);
                var ownerCenterCy: Int;
                ownerCenterCy = Std.int(((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5) / 24.0);
                var bulletCx: Int;
                bulletCx = Std.int((bullet2.cx + bullet2.xr) * 24.0 / 24.0);
                var bulletCenterCy: Int;
                bulletCenterCy = Std.int(((bullet2.cy + bullet2.yr) * 24.0 - bullet2.hei * 0.5) / 24.0);
                if (rtLimit1 != null) {
                    var n55: Int;
                    n55 = ownerCx;
                    var n56: Int;
                    n56 = ownerCenterCy;
                    var n57: Int;
                    n57 = bulletCx;
                    var n58: Int;
                    n58 = bulletCenterCy;
                    var levelMap15: LevelMap = (owner3._level == null ? null : owner3._level.map);
                    var levelMap16: LevelMap;
                    var flag19: Bool;
                    if (!(ownerCx >= 0 && ownerCx < levelMap15.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap15.hei) || levelMap15.hasColl(ownerCx, ownerCenterCy) && levelMap15.collisions[ownerCx + ownerCenterCy * levelMap15.wid] & 4 == 0) {
                        if (rtFlag1) {
                            if (owner3._level == null) {
                                levelMap16 = null;
                            } else {
                                levelMap16 = owner3._level.map;
                            }
                            if (ownerCx >= 0 && ownerCx < levelMap16.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap16.hei) {
                                if (levelMap16.collisions[ownerCx + ownerCenterCy * levelMap16.wid] & 8 != 0) {
                                    if (levelMap16.hasColl(ownerCx, ownerCenterCy + 1)) {
                                        var rtIndex = ownerCenterCy - 1;
                                        flag19 = ownerCx >= 0 && ownerCx < levelMap16.wid && rtIndex >= 0 && rtIndex < levelMap16.hei && levelMap16.collisions[ownerCx + (rtIndex) * levelMap16.wid] & 512 != 0;
                                    } else {
                                        flag19 = true;
                                    }
                                } else {
                                    flag19 = false;
                                }
                            } else {
                                flag19 = false;
                            }
                        } else {
                            flag19 = false;
                        }
                    } else {
                        flag19 = true;
                    }
                    var flag20: Bool;
                    if (!flag19) {
                        var levelMap17: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var rtLimit6: Int;
                        rtLimit6 = cast(rtLimit1, Int);
                        var cellIdx: Int;
                        cellIdx = ownerCx + ownerCenterCy * levelMap17.wid;
                        if (cellIdx >= levelMap17.fastSpots.length) {
                            flag20 = false;
                        } else {
                            var fastSpot5: SpotFlags;
                            fastSpot5 = levelMap17.fastSpots[cellIdx];
                            if (fastSpot5 != null && (rtLimit6 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << rtLimit6 != 0) { flag20 = true; } else { flag20 = false; }
                        }
                    } else {
                        flag20 = true;
                    }
                    var flag21: Bool;
                    if (flag20) {
                        var levelMap18: LevelMap = (owner3._level == null ? null : owner3._level.map);
                        var levelMap19: LevelMap;
                        var flag22: Bool;
                        if (!(bulletCx >= 0 && bulletCx < levelMap18.wid && bulletCenterCy >= 0 && bulletCenterCy < levelMap18.hei) || levelMap18.hasColl(bulletCx, bulletCenterCy) && levelMap18.collisions[bulletCx + bulletCenterCy * levelMap18.wid] & 4 == 0) {
                            if (rtFlag1) {
                                if (owner3._level == null) {
                                    levelMap19 = null;
                                } else {
                                    levelMap19 = owner3._level.map;
                                }
                                if (bulletCx >= 0 && bulletCx < levelMap19.wid && bulletCenterCy >= 0 && bulletCenterCy < levelMap19.hei) {
                                    if (levelMap19.collisions[bulletCx + bulletCenterCy * levelMap19.wid] & 8 != 0) {
                                        if (levelMap19.hasColl(bulletCx, bulletCenterCy + 1)) {
                                            var rtIndex = bulletCenterCy - 1;
                                            flag22 = bulletCx >= 0 && bulletCx < levelMap19.wid && rtIndex >= 0 && rtIndex < levelMap19.hei && levelMap19.collisions[bulletCx + (rtIndex) * levelMap19.wid] & 512 != 0;
                                        } else {
                                            flag22 = true;
                                        }
                                    } else {
                                        flag22 = false;
                                    }
                                } else {
                                    flag22 = false;
                                }
                            } else {
                                flag22 = false;
                            }
                        } else {
                            flag22 = true;
                        }
                        var flag23: Bool;
                        if (!flag22) {
                            var levelMap20: LevelMap = (owner3._level == null ? null : owner3._level.map);
                            var rtLimit7: Int;
                            rtLimit7 = cast(rtLimit1, Int);
                            var cellIdx: Int;
                            cellIdx = bulletCx + bulletCenterCy * levelMap20.wid;
                            if (cellIdx >= levelMap20.fastSpots.length) {
                                flag23 = false;
                            } else {
                                var fastSpot6: SpotFlags;
                                fastSpot6 = levelMap20.fastSpots[cellIdx];
                                if (fastSpot6 != null && (rtLimit7 > 31 ? fastSpot6.high : fastSpot6.low) & 1 << rtLimit7 != 0) { flag23 = true; } else { flag23 = false; }
                            }
                        } else {
                            flag23 = true;
                        }
                        flag21 = !flag23;
                    } else {
                        flag21 = true;
                    }
                    if (flag21) {
                        flag17 = false;
                    } else {
                        var diff: Int;
                        diff = bulletCenterCy - ownerCenterCy;
                        var diff2: Int;
                        diff2 = bulletCx - ownerCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag24: Bool;
                        flag24 = absDiff > absDiff2;
                        if (flag24) {
                            n55 = ownerCenterCy;
                            n56 = ownerCx;
                            n57 = bulletCenterCy;
                            n58 = bulletCx;
                        }
                        if (n57 < n55) {
                            var n65: Int;
                            n65 = n55;
                            n55 = n57;
                            n57 = n65;
                            var n66: Int;
                            n66 = n56;
                            n56 = n58;
                            n58 = n66;
                        }
                        var diff3: Int;
                        diff3 = n57 - n55;
                        var diff4: Int;
                        diff4 = n58 - n56;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n71: Int;
                        n71 = Math.floor(diff3 / 2.0);
                        var n72: Int;
                        n72 = n56;
                        var n73: Int;
                        n73 = (n56 < n58 ? 1 : -1);
                        var flag25: Bool;
                        flag25 = true;
                        if (flag24) {
                            var n74: Int;
                            for (i5 in n55...(n57 + 1)) {
                                var levelMap21: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var levelMap22: LevelMap;
                                var list3: Array<Int>;
                                var n75: Int;
                                var n76: Int;
                                var collision3: Int;
                                var flag26: Bool;
                                if (!(n72 >= 0 && n72 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei) || (n72 >= 0 && n72 < levelMap21.wid && i5 >= 0 && i5 < levelMap21.hei ? levelMap21.collisions[n72 + i5 * levelMap21.wid] & 1 != 0 : true) && levelMap21.collisions[n72 + i5 * levelMap21.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            levelMap22 = null;
                                        } else {
                                            levelMap22 = rtOwner1._level.map;
                                        }
                                        if (n72 >= 0 && n72 < levelMap22.wid && i5 >= 0 && i5 < levelMap22.hei) {
                                            collision3 = levelMap22.collisions[n72 + i5 * levelMap22.wid];
                                            if (collision3 & 8 != 0) {
                                                if (levelMap22.hasColl(n72, i5 + 1)) {
                                                    var rtIndex = i5 - 1;
                                                    flag26 = n72 >= 0 && n72 < levelMap22.wid && rtIndex >= 0 && rtIndex < levelMap22.hei && levelMap22.collisions[n72 + (rtIndex) * levelMap22.wid] & 512 != 0;
                                                } else {
                                                    flag26 = true;
                                                }
                                            } else {
                                                flag26 = false;
                                            }
                                        } else {
                                            flag26 = false;
                                        }
                                    } else {
                                        flag26 = false;
                                    }
                                } else {
                                    flag26 = true;
                                }
                                var flag18: Bool;
                                if (!flag26) {
                                    var levelMap23: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit8: Int;
                                    rtLimit8 = cast(rtLimit1, Int);
                                    var wid10: Int;
                                    var cellIdx: Int;
                                    cellIdx = n72 + i5 * levelMap23.wid;
                                    if (cellIdx >= levelMap23.fastSpots.length) {
                                        flag18 = false;
                                    } else {
                                        var fastSpots4: Array<SpotFlags>;
                                        var fastSpot7: SpotFlags;
                                        fastSpot7 = levelMap23.fastSpots[cellIdx];
                                        if (fastSpot7 != null && (rtLimit8 > 31 ? fastSpot7.high : fastSpot7.low) & 1 << rtLimit8 != 0) { flag18 = true; } else { flag18 = false; }
                                    }
                                } else {
                                    flag18 = true;
                                }
                                if (!flag18) {
                                    flag25 = false;
                                    break;
                                }
                                n71 -= absDiff4;
                                if (n71 < 0) {
                                    n72 += n73;
                                    n71 += diff3;
                                }
                            }
                        } else {
                            var n78: Int;
                            for (i6 in n55...(n57 + 1)) {
                                var levelMap24: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                var levelMap25: LevelMap;
                                var list4: Array<Int>;
                                var n79: Int;
                                var n80: Int;
                                var collision4: Int;
                                var flag27: Bool;
                                if (!(i6 >= 0 && i6 < levelMap24.wid && n72 >= 0 && n72 < levelMap24.hei) || (i6 >= 0 && i6 < levelMap24.wid && n72 >= 0 && n72 < levelMap24.hei ? levelMap24.collisions[i6 + n72 * levelMap24.wid] & 1 != 0 : true) && levelMap24.collisions[i6 + n72 * levelMap24.wid] & 4 == 0) {
                                    if (rtFlag1) {
                                        if (rtOwner1._level == null) {
                                            levelMap25 = null;
                                        } else {
                                            levelMap25 = rtOwner1._level.map;
                                        }
                                        if (i6 >= 0 && i6 < levelMap25.wid && n72 >= 0 && n72 < levelMap25.hei) {
                                            collision4 = levelMap25.collisions[i6 + n72 * levelMap25.wid];
                                            if (collision4 & 8 != 0) {
                                                if (levelMap25.hasColl(i6, n72 + 1)) {
                                                    var rtIndex = n72 - 1;
                                                    flag27 = i6 >= 0 && i6 < levelMap25.wid && rtIndex >= 0 && rtIndex < levelMap25.hei && levelMap25.collisions[i6 + (rtIndex) * levelMap25.wid] & 512 != 0;
                                                } else {
                                                    flag27 = true;
                                                }
                                            } else {
                                                flag27 = false;
                                            }
                                        } else {
                                            flag27 = false;
                                        }
                                    } else {
                                        flag27 = false;
                                    }
                                } else {
                                    flag27 = true;
                                }
                                var flag28: Bool;
                                if (!flag27) {
                                    var levelMap26: LevelMap = (rtOwner1._level == null ? null : rtOwner1._level.map);
                                    var rtLimit9: Int;
                                    rtLimit9 = cast(rtLimit1, Int);
                                    var wid13: Int;
                                    var cellIdx: Int;
                                    cellIdx = i6 + n72 * levelMap26.wid;
                                    if (cellIdx >= levelMap26.fastSpots.length) {
                                        flag28 = false;
                                    } else {
                                        var fastSpots5: Array<SpotFlags>;
                                        var fastSpot8: SpotFlags;
                                        fastSpot8 = levelMap26.fastSpots[cellIdx];
                                        if (fastSpot8 != null && (rtLimit9 > 31 ? fastSpot8.high : fastSpot8.low) & 1 << rtLimit9 != 0) { flag28 = true; } else { flag28 = false; }
                                    }
                                } else {
                                    flag28 = true;
                                }
                                if (!flag28) {
                                    flag25 = false;
                                    break;
                                }
                                n71 -= absDiff4;
                                if (n71 < 0) {
                                    n72 += n73;
                                    n71 += diff3;
                                }
                            }
                        }
                        flag17 = flag25;
                    }
                } else {
                    var n82: Int;
                    n82 = ownerCx;
                    var n83: Int;
                    n83 = ownerCenterCy;
                    var n84: Int;
                    n84 = bulletCx;
                    var n85: Int;
                    n85 = bulletCenterCy;
                    var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool) = (rtFlag1 ? owner3.isPositionEmptyWithoutOneWay : owner3.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay2(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay2(bulletCx, bulletCenterCy))) {
                        flag17 = false;
                    } else {
                        var diff: Int;
                        diff = bulletCenterCy - ownerCenterCy;
                        var diff2: Int;
                        diff2 = bulletCx - ownerCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag29: Bool;
                        flag29 = absDiff > absDiff2;
                        if (flag29) {
                            n82 = ownerCenterCy;
                            n83 = ownerCx;
                            n84 = bulletCenterCy;
                            n85 = bulletCx;
                        }
                        if (n84 < n82) {
                            var n90: Int;
                            n90 = n82;
                            n82 = n84;
                            n84 = n90;
                            var n91: Int;
                            n91 = n83;
                            n83 = n85;
                            n85 = n91;
                        }
                        var diff3: Int;
                        diff3 = n84 - n82;
                        var diff4: Int;
                        diff4 = n85 - n83;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n96: Int;
                        n96 = Math.floor(diff3 / 2.0);
                        var n97: Int;
                        n97 = n83;
                        var n98: Int;
                        n98 = (n83 < n85 ? 1 : -1);
                        var flag30: Bool;
                        flag30 = true;
                        if (flag29) {
                            var n99: Int;
                            for (i7 in n82...(n84 + 1)) {
                                var flag31: Bool;
                                flag31 = isPositionEmptyWithoutOneWay2(n97, i7);
                                if (!flag31) {
                                    flag30 = false;
                                    break;
                                }
                                n96 -= absDiff4;
                                if (n96 < 0) {
                                    n97 += n98;
                                    n96 += diff3;
                                }
                            }
                        } else {
                            var n100: Int;
                            for (i8 in n82...(n84 + 1)) {
                                var flag32: Bool;
                                flag32 = isPositionEmptyWithoutOneWay2(i8, n97);
                                if (!flag32) {
                                    flag30 = false;
                                    break;
                                }
                                n96 -= absDiff4;
                                if (n96 < 0) {
                                    n97 += n98;
                                    n96 += diff3;
                                }
                            }
                        }
                        flag17 = flag30;
                    }
                }
            }
            if (!flag17) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("FrontArrow") && !this.owner.cd.has("frontArrowAffix")) {
            inf = Data.affix.byId.get("FrontArrow");
            var ownerCd3: tool.Cooldown = this.owner.cd;
            ownerCd3.setF("frontArrowAffix", cast(inf.props.coolDown, Float) * this.owner.cd.baseFps, false);
            a = tool.atk.AttackUtils.createFromHeroItem(this.owner, this.item, inf.props.power);
            a.breachBonus = -1.0;
            a.addTag(12);
            ang = (this.owner.dir == 1 ? 0.0 : 3.14);
            var bullet3: en.Bullet = new en.Bullet(this.owner, a, ang, 1.0, "smallArrow");
            bullet3.init();
            b = bullet3;
            bullet3.shootFromWeapon(this, false);
            var offsetX: Float = this.owner.get_shootX() + Math.cos(ang) * 15.0;
            var shootY3: Float = this.owner.get_shootY();
            var value6: Float = Math.sin(ang) * 15.0;
            bullet3.initOrigin(offsetX, shootY3 + value6);
            var bSpr3: HSprite = b.spr;
            var rtVisualLibrary1297:SpriteLib = null;
            var rtVisualFrame1297:Int = 0;
            if (rtVisualLibrary1297 != null) {
                if (rtVisualLibrary1297.pages == null || rtVisualLibrary1297.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (bSpr3.allocated && bSpr3.lib != null) {
                    bSpr3.lib.removeChild(bSpr3);
                }
                bSpr3.lib = rtVisualLibrary1297;
                if (bSpr3.allocated) {
                    bSpr3.lib.addChild(bSpr3);
                }
                if (bSpr3.pivot.isUndefined) {
                    var pivot4: SpritePivot;
                    pivot4 = bSpr3.pivot;
                    pivot4.centerFactorX = bSpr3.lib.defaultCenterX;
                    pivot4.centerFactorY = bSpr3.lib.defaultCenterY;
                    pivot4.usingFactor = true;
                    pivot4.isUndefined = false;
                }
            }
            if ("magicArrow" != bSpr3.groupName) {
                bSpr3.groupName = "magicArrow";
            }
            if (!bSpr3.destroyed && bSpr3.lib != null && bSpr3.groupName != null) {
                var lib6: SpriteLib;
                lib6 = bSpr3.lib;
                var groupName6: String;
                groupName6 = bSpr3.groupName;
                var currentGroup5: LibGroup = (groupName6 == null ? lib6.currentGroup : lib6.groups.get(groupName6));
                bSpr3.group = currentGroup5;
                var lib7: SpriteLib;
                lib7 = bSpr3.lib;
                var groupName7: String;
                groupName7 = bSpr3.groupName;
                var currentGroup6: LibGroup = (groupName7 == null ? lib7.currentGroup : lib7.groups.get(groupName7));
                var frame3: FrameData = (currentGroup6 == null ? null : currentGroup6.frames[rtVisualFrame1297]);
                bSpr3.frameData = frame3;
                if (bSpr3.frameData == null) {
                    throw 'Unknown frame: ${bSpr3.groupName}(${rtVisualFrame1297})';
                }
                if (bSpr3.rawTile == null) {
                    bSpr3.rawTile = bSpr3.lib.pages[bSpr3.frameData.page].clone();
                } else {
                    bSpr3.rawTile.setTexture(bSpr3.lib.pages[bSpr3.frameData.page].innerTex);
                }
                if (bSpr3.lastPage != bSpr3.frameData.page && bSpr3.onPageChange != null) {
                    bSpr3.onPageChange();
                }
                bSpr3.lastPage = bSpr3.frameData.page;
                bSpr3.setFrame(rtVisualFrame1297);
            } else {
                bSpr3.setEmptyTexture();
            }
            b.tail = en.BulletTail.Line(33023, 0.7, null);
            var owner4: en.Hero = this.owner;
            var hasColl3: Bool;
            var rtFlag2:Bool = false;
            var rtLimit2:Null<Int> = null;
            var rtOwner2:Entity = owner4;
            if (Std.is(b, en.inter.Door) || Std.is(b, en.active.EtheralDoorSocle)) {
                var levelMap27: LevelMap = (owner4._level == null ? null : owner4._level.map);
                var cx4: Int;
                cx4 = bullet3.cx;
                var cy4: Int;
                cy4 = bullet3.cy;
                hasColl3 = levelMap27.hasColl(cx4, cy4);
            } else {
                hasColl3 = false;
            }
            var flag33: Bool;
            if (hasColl3) {
                flag33 = (cast owner4 : Entity).sightCheckCase(bullet3.cx - 1, bullet3.cy, (null : Null<Int>)) || (cast owner4 : Entity).sightCheckCase(bullet3.cx + 1, bullet3.cy, (null : Null<Int>));
            } else {
                var ownerCx: Int;
                ownerCx = Std.int((owner4.cx + owner4.xr) * 24.0 / 24.0);
                var ownerCenterCy: Int;
                ownerCenterCy = Std.int(((owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                var bulletCx: Int;
                bulletCx = Std.int((bullet3.cx + bullet3.xr) * 24.0 / 24.0);
                var bulletCenterCy: Int;
                bulletCenterCy = Std.int(((bullet3.cy + bullet3.yr) * 24.0 - bullet3.hei * 0.5) / 24.0);
                if (rtLimit2 != null) {
                    var n105: Int;
                    n105 = ownerCx;
                    var n106: Int;
                    n106 = ownerCenterCy;
                    var n107: Int;
                    n107 = bulletCx;
                    var n108: Int;
                    n108 = bulletCenterCy;
                    var levelMap28: LevelMap = (owner4._level == null ? null : owner4._level.map);
                    var levelMap29: LevelMap;
                    var flag34: Bool;
                    if (!(ownerCx >= 0 && ownerCx < levelMap28.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap28.hei) || levelMap28.hasColl(ownerCx, ownerCenterCy) && levelMap28.collisions[ownerCx + ownerCenterCy * levelMap28.wid] & 4 == 0) {
                        if (rtFlag2) {
                            if (owner4._level == null) {
                                levelMap29 = null;
                            } else {
                                levelMap29 = owner4._level.map;
                            }
                            if (ownerCx >= 0 && ownerCx < levelMap29.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap29.hei) {
                                if (levelMap29.collisions[ownerCx + ownerCenterCy * levelMap29.wid] & 8 != 0) {
                                    if (levelMap29.hasColl(ownerCx, ownerCenterCy + 1)) {
                                        var rtIndex = ownerCenterCy - 1;
                                        flag34 = ownerCx >= 0 && ownerCx < levelMap29.wid && rtIndex >= 0 && rtIndex < levelMap29.hei && levelMap29.collisions[ownerCx + (rtIndex) * levelMap29.wid] & 512 != 0;
                                    } else {
                                        flag34 = true;
                                    }
                                } else {
                                    flag34 = false;
                                }
                            } else {
                                flag34 = false;
                            }
                        } else {
                            flag34 = false;
                        }
                    } else {
                        flag34 = true;
                    }
                    var flag35: Bool;
                    if (!flag34) {
                        var levelMap30: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var rtLimit10: Int;
                        rtLimit10 = cast(rtLimit2, Int);
                        var cellIdx: Int;
                        cellIdx = ownerCx + ownerCenterCy * levelMap30.wid;
                        if (cellIdx >= levelMap30.fastSpots.length) {
                            flag35 = false;
                        } else {
                            var fastSpot9: SpotFlags;
                            fastSpot9 = levelMap30.fastSpots[cellIdx];
                            if (fastSpot9 != null && (rtLimit10 > 31 ? fastSpot9.high : fastSpot9.low) & 1 << rtLimit10 != 0) { flag35 = true; } else { flag35 = false; }
                        }
                    } else {
                        flag35 = true;
                    }
                    var flag36: Bool;
                    if (flag35) {
                        var levelMap31: LevelMap = (owner4._level == null ? null : owner4._level.map);
                        var levelMap32: LevelMap;
                        var flag37: Bool;
                        if (!(bulletCx >= 0 && bulletCx < levelMap31.wid && bulletCenterCy >= 0 && bulletCenterCy < levelMap31.hei) || levelMap31.hasColl(bulletCx, bulletCenterCy) && levelMap31.collisions[bulletCx + bulletCenterCy * levelMap31.wid] & 4 == 0) {
                            if (rtFlag2) {
                                if (owner4._level == null) {
                                    levelMap32 = null;
                                } else {
                                    levelMap32 = owner4._level.map;
                                }
                                if (bulletCx >= 0 && bulletCx < levelMap32.wid && bulletCenterCy >= 0 && bulletCenterCy < levelMap32.hei) {
                                    if (levelMap32.collisions[bulletCx + bulletCenterCy * levelMap32.wid] & 8 != 0) {
                                        if (levelMap32.hasColl(bulletCx, bulletCenterCy + 1)) {
                                            var rtIndex = bulletCenterCy - 1;
                                            flag37 = bulletCx >= 0 && bulletCx < levelMap32.wid && rtIndex >= 0 && rtIndex < levelMap32.hei && levelMap32.collisions[bulletCx + (rtIndex) * levelMap32.wid] & 512 != 0;
                                        } else {
                                            flag37 = true;
                                        }
                                    } else {
                                        flag37 = false;
                                    }
                                } else {
                                    flag37 = false;
                                }
                            } else {
                                flag37 = false;
                            }
                        } else {
                            flag37 = true;
                        }
                        var flag38: Bool;
                        if (!flag37) {
                            var levelMap33: LevelMap = (owner4._level == null ? null : owner4._level.map);
                            var rtLimit11: Int;
                            rtLimit11 = cast(rtLimit2, Int);
                            var cellIdx: Int;
                            cellIdx = bulletCx + bulletCenterCy * levelMap33.wid;
                            if (cellIdx >= levelMap33.fastSpots.length) {
                                flag38 = false;
                            } else {
                                var fastSpot10: SpotFlags;
                                fastSpot10 = levelMap33.fastSpots[cellIdx];
                                if (fastSpot10 != null && (rtLimit11 > 31 ? fastSpot10.high : fastSpot10.low) & 1 << rtLimit11 != 0) { flag38 = true; } else { flag38 = false; }
                            }
                        } else {
                            flag38 = true;
                        }
                        flag36 = !flag38;
                    } else {
                        flag36 = true;
                    }
                    if (flag36) {
                        flag33 = false;
                    } else {
                        var diff: Int;
                        diff = bulletCenterCy - ownerCenterCy;
                        var diff2: Int;
                        diff2 = bulletCx - ownerCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag39: Bool;
                        flag39 = absDiff > absDiff2;
                        if (flag39) {
                            n105 = ownerCenterCy;
                            n106 = ownerCx;
                            n107 = bulletCenterCy;
                            n108 = bulletCx;
                        }
                        if (n107 < n105) {
                            var n115: Int;
                            n115 = n105;
                            n105 = n107;
                            n107 = n115;
                            var n116: Int;
                            n116 = n106;
                            n106 = n108;
                            n108 = n116;
                        }
                        var diff3: Int;
                        diff3 = n107 - n105;
                        var diff4: Int;
                        diff4 = n108 - n106;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n121: Int;
                        n121 = Math.floor(diff3 / 2.0);
                        var n122: Int;
                        n122 = n106;
                        var n123: Int;
                        n123 = (n106 < n108 ? 1 : -1);
                        var flag40: Bool;
                        flag40 = true;
                        if (flag39) {
                            var n124: Int;
                            for (i9 in n105...(n107 + 1)) {
                                var levelMap34: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                var levelMap35: LevelMap;
                                var list5: Array<Int>;
                                var n125: Int;
                                var n126: Int;
                                var collision5: Int;
                                var flag41: Bool;
                                if (!(n122 >= 0 && n122 < levelMap34.wid && i9 >= 0 && i9 < levelMap34.hei) || (n122 >= 0 && n122 < levelMap34.wid && i9 >= 0 && i9 < levelMap34.hei ? levelMap34.collisions[n122 + i9 * levelMap34.wid] & 1 != 0 : true) && levelMap34.collisions[n122 + i9 * levelMap34.wid] & 4 == 0) {
                                    if (rtFlag2) {
                                        if (rtOwner2._level == null) {
                                            levelMap35 = null;
                                        } else {
                                            levelMap35 = rtOwner2._level.map;
                                        }
                                        if (n122 >= 0 && n122 < levelMap35.wid && i9 >= 0 && i9 < levelMap35.hei) {
                                            collision5 = levelMap35.collisions[n122 + i9 * levelMap35.wid];
                                            if (collision5 & 8 != 0) {
                                                if (levelMap35.hasColl(n122, i9 + 1)) {
                                                    var rtIndex = i9 - 1;
                                                    flag41 = n122 >= 0 && n122 < levelMap35.wid && rtIndex >= 0 && rtIndex < levelMap35.hei && levelMap35.collisions[n122 + (rtIndex) * levelMap35.wid] & 512 != 0;
                                                } else {
                                                    flag41 = true;
                                                }
                                            } else {
                                                flag41 = false;
                                            }
                                        } else {
                                            flag41 = false;
                                        }
                                    } else {
                                        flag41 = false;
                                    }
                                } else {
                                    flag41 = true;
                                }
                                var flag42: Bool;
                                if (!flag41) {
                                    var levelMap36: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var rtLimit12: Int;
                                    rtLimit12 = cast(rtLimit2, Int);
                                    var wid16: Int;
                                    var cellIdx: Int;
                                    cellIdx = n122 + i9 * levelMap36.wid;
                                    if (cellIdx >= levelMap36.fastSpots.length) {
                                        flag42 = false;
                                    } else {
                                        var fastSpots6: Array<SpotFlags>;
                                        var fastSpot11: SpotFlags;
                                        fastSpot11 = levelMap36.fastSpots[cellIdx];
                                        if (fastSpot11 != null && (rtLimit12 > 31 ? fastSpot11.high : fastSpot11.low) & 1 << rtLimit12 != 0) { flag42 = true; } else { flag42 = false; }
                                    }
                                } else {
                                    flag42 = true;
                                }
                                if (!flag42) {
                                    flag40 = false;
                                    break;
                                }
                                n121 -= absDiff4;
                                if (n121 < 0) {
                                    n122 += n123;
                                    n121 += diff3;
                                }
                            }
                        } else {
                            var n128: Int;
                            for (i10 in n105...(n107 + 1)) {
                                var levelMap37: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                var levelMap38: LevelMap;
                                var list6: Array<Int>;
                                var n129: Int;
                                var n130: Int;
                                var collision6: Int;
                                var flag43: Bool;
                                if (!(i10 >= 0 && i10 < levelMap37.wid && n122 >= 0 && n122 < levelMap37.hei) || (i10 >= 0 && i10 < levelMap37.wid && n122 >= 0 && n122 < levelMap37.hei ? levelMap37.collisions[i10 + n122 * levelMap37.wid] & 1 != 0 : true) && levelMap37.collisions[i10 + n122 * levelMap37.wid] & 4 == 0) {
                                    if (rtFlag2) {
                                        if (rtOwner2._level == null) {
                                            levelMap38 = null;
                                        } else {
                                            levelMap38 = rtOwner2._level.map;
                                        }
                                        if (i10 >= 0 && i10 < levelMap38.wid && n122 >= 0 && n122 < levelMap38.hei) {
                                            collision6 = levelMap38.collisions[i10 + n122 * levelMap38.wid];
                                            if (collision6 & 8 != 0) {
                                                if (levelMap38.hasColl(i10, n122 + 1)) {
                                                    var rtIndex = n122 - 1;
                                                    flag43 = i10 >= 0 && i10 < levelMap38.wid && rtIndex >= 0 && rtIndex < levelMap38.hei && levelMap38.collisions[i10 + (rtIndex) * levelMap38.wid] & 512 != 0;
                                                } else {
                                                    flag43 = true;
                                                }
                                            } else {
                                                flag43 = false;
                                            }
                                        } else {
                                            flag43 = false;
                                        }
                                    } else {
                                        flag43 = false;
                                    }
                                } else {
                                    flag43 = true;
                                }
                                var flag44: Bool;
                                if (!flag43) {
                                    var levelMap39: LevelMap = (rtOwner2._level == null ? null : rtOwner2._level.map);
                                    var rtLimit13: Int;
                                    rtLimit13 = cast(rtLimit2, Int);
                                    var wid19: Int;
                                    var cellIdx: Int;
                                    cellIdx = i10 + n122 * levelMap39.wid;
                                    if (cellIdx >= levelMap39.fastSpots.length) {
                                        flag44 = false;
                                    } else {
                                        var fastSpots7: Array<SpotFlags>;
                                        var fastSpot12: SpotFlags;
                                        fastSpot12 = levelMap39.fastSpots[cellIdx];
                                        if (fastSpot12 != null && (rtLimit13 > 31 ? fastSpot12.high : fastSpot12.low) & 1 << rtLimit13 != 0) { flag44 = true; } else { flag44 = false; }
                                    }
                                } else {
                                    flag44 = true;
                                }
                                if (!flag44) {
                                    flag40 = false;
                                    break;
                                }
                                n121 -= absDiff4;
                                if (n121 < 0) {
                                    n122 += n123;
                                    n121 += diff3;
                                }
                            }
                        }
                        flag33 = flag40;
                    }
                } else {
                    var n132: Int;
                    n132 = ownerCx;
                    var n133: Int;
                    n133 = ownerCenterCy;
                    var n134: Int;
                    n134 = bulletCx;
                    var n135: Int;
                    n135 = bulletCenterCy;
                    var isPositionEmptyWithoutOneWay3: ((Int, Int) -> Bool) = (rtFlag2 ? owner4.isPositionEmptyWithoutOneWay : owner4.isPositionEmpty);
                    if (!(isPositionEmptyWithoutOneWay3(ownerCx, ownerCenterCy) && isPositionEmptyWithoutOneWay3(bulletCx, bulletCenterCy))) {
                        flag33 = false;
                    } else {
                        var diff: Int;
                        diff = bulletCenterCy - ownerCenterCy;
                        var diff2: Int;
                        diff2 = bulletCx - ownerCx;
                        var absDiff: Int;
                        absDiff = (diff < 0 ? -diff : diff);
                        var absDiff2: Int;
                        absDiff2 = (diff2 < 0 ? -diff2 : diff2);
                        var flag45: Bool;
                        flag45 = absDiff > absDiff2;
                        if (flag45) {
                            n132 = ownerCenterCy;
                            n133 = ownerCx;
                            n134 = bulletCenterCy;
                            n135 = bulletCx;
                        }
                        if (n134 < n132) {
                            var n140: Int;
                            n140 = n132;
                            n132 = n134;
                            n134 = n140;
                            var n141: Int;
                            n141 = n133;
                            n133 = n135;
                            n135 = n141;
                        }
                        var diff3: Int;
                        diff3 = n134 - n132;
                        var diff4: Int;
                        diff4 = n135 - n133;
                        var absDiff4: Int;
                        var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                        absDiff4 = Math.floor(absDiff3);
                        var n146: Int;
                        n146 = Math.floor(diff3 / 2.0);
                        var n147: Int;
                        n147 = n133;
                        var n148: Int;
                        n148 = (n133 < n135 ? 1 : -1);
                        var flag46: Bool;
                        flag46 = true;
                        if (flag45) {
                            var n149: Int;
                            for (i11 in n132...(n134 + 1)) {
                                var flag47: Bool;
                                flag47 = isPositionEmptyWithoutOneWay3(n147, i11);
                                if (!flag47) {
                                    flag46 = false;
                                    break;
                                }
                                n146 -= absDiff4;
                                if (n146 < 0) {
                                    n147 += n148;
                                    n146 += diff3;
                                }
                            }
                        } else {
                            var n150: Int;
                            for (i12 in n132...(n134 + 1)) {
                                var flag48: Bool;
                                flag48 = isPositionEmptyWithoutOneWay3(i12, n147);
                                if (!flag48) {
                                    flag46 = false;
                                    break;
                                }
                                n146 -= absDiff4;
                                if (n146 < 0) {
                                    n147 += n148;
                                    n146 += diff3;
                                }
                            }
                        }
                        flag33 = flag46;
                    }
                }
            }
            if (!flag33) {
                b.block(true);
            }
        }
        if (this.item.hasAffix("GlobalShieldOnUse") && !this.owner.cd.has("GlobalShieldOnUse") && !this.owner.cd.hasSetF("shieldOnUseCooldown", 0.7 * this.owner.cd.baseFps, false)) {
            this.owner.setAffectS(28, cast((cast Data.affix.byId.get("GlobalShieldOnUse") : Rows.AffixRow).props.duration, Float));
        }
    }

    public function onExecute(): Bool {
        this.executeAffixes();
        if (this.get_curSkillInf().onionSkinFrame != null) {
            var t: h2d.Tile = this.owner.spr.lib.getTile(this.get_curSkillInf().animId, this.get_curSkillInf().onionSkinFrame, (null : libs.heaps.slib.TileFlipMode)).clone();
            t.dx = -Std.int(0.5 * t.width);
            t.dy = -Std.int(t.height);
            var s: tool.OnionSkin = tool.OnionSkin.fromEntity(this.owner, t, this.get_curSkillInf().glowColor, 0.6, 0.5, false);
            s.offset(this.owner.dir * cast(((this.get_curSkillInf().onionSkinOffX == null ? cast 15 : this.get_curSkillInf().onionSkinOffX)), Float), 0.0);
            s.dx = this.owner.dir * 1.2;
            s.ds = -0.002;
            s.frict = 0.87;
        }
        if (((this.areas != null ? this.areas[this.get_cycle()] : null)) != null && ui.Console.ME.flags.exists("area")) {
            this.owner._level.fx.debugArea(((this.areas != null ? this.areas[this.get_cycle()] : null)), null);
        }
        this.owner.weaponsManager.onWeaponExecute(this);
        var n: Null<Int> = 5;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
        var hasFlag: Bool;
        if (null != null) {
            hasFlag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                hasFlag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (n != null) {
                    hasFlag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                } else {
                    if (null != null) {
                        hasFlag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        hasFlag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (hasFlag) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (!entity.isBreakableByHero() && this.owner._team == this.owner._level.teamHero || !this.canHit(entity, null)) {
                    continue;
                }
                this.hitFromWeapon(entity);
            }
        }
        return false;
    }

    public function executeFromBackpack(): Bool {
        var item: tool.InventItem = this.item;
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
        if (hasAmmo && this.item.ammo <= 0 && !this.item.hasTag("CanPrepareWithoutAmmo")) {
            this.onOutOfAmmoTry();
            return false;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2.setF("executeFromBackpack", 1.0, false);
        return this.onExecute();
    }

    public function doAreaEffect(area: tool.Area): Void {
        if (this.itemInf.commonProps.grenadeKickPow != null) {
            this.owner.tryToKickGrenades(area, this.item, (0.85 + Math.random() * 0.29999999999999993) * cast(this.itemInf.commonProps.grenadeKickPow, Float), this.owner.getRelevantTierFor(this.item), null, null);
        }
        if (this.item.hasAffix("CounterBullet")) {
            for (b in (cast this.owner._level.entitiesByClass.get(1428) : Array<en.Bullet>)) {
                var flag: Bool;
                if (b.life <= 0 || b.destroyed) {
                    flag = false;
                } else {
                    if (b.useRectHitbox) {
                        if (area.isCircle) {
                            var value: Float;
                            if (area.relativeTo == null) {
                                value = area.x;
                            } else {
                                var areaRelativeTo: Entity;
                                areaRelativeTo = area.relativeTo;
                                value = (areaRelativeTo.cx + areaRelativeTo.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (b.cx + b.xr) * 24.0 - b.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (area.relativeTo == null) {
                                    value2 = area.x;
                                } else {
                                    var areaRelativeTo2: Entity;
                                    areaRelativeTo2 = area.relativeTo;
                                    value2 = (areaRelativeTo2.cx + areaRelativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag2 = value2 < (b.cx + b.xr) * 24.0 + b.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value4: Float;
                                if (area.relativeTo == null) {
                                    value4 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo3: Entity;
                                        areaRelativeTo3 = area.relativeTo;
                                        value4 = (areaRelativeTo3.cy + areaRelativeTo3.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo4: Entity;
                                        areaRelativeTo4 = area.relativeTo;
                                        value4 = (areaRelativeTo4.cy + areaRelativeTo4.yr) * 24.0 - areaRelativeTo4.hei * 0.5 + area.y;
                                    }
                                }
                                flag3 = value4 >= (b.cy + b.yr) * 24.0 - b.hei * 0.5 - b.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value5: Float;
                                if (area.relativeTo == null) {
                                    value5 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo5: Entity;
                                        areaRelativeTo5 = area.relativeTo;
                                        value5 = (areaRelativeTo5.cy + areaRelativeTo5.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo6: Entity;
                                        areaRelativeTo6 = area.relativeTo;
                                        value5 = (areaRelativeTo6.cy + areaRelativeTo6.yr) * 24.0 - areaRelativeTo6.hei * 0.5 + area.y;
                                    }
                                }
                                flag = value5 < (b.cy + b.yr) * 24.0 - b.hei * 0.5 + b.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var areaRelativeTo7: Entity;
                                areaRelativeTo7 = area.relativeTo;
                                value6 = (areaRelativeTo7.cx + areaRelativeTo7.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value6 >= (b.cx + b.xr) * 24.0 - b.radius - area.widPx * 0.5) {
                                var value7: Float;
                                if (area.relativeTo == null) {
                                    value7 = area.x;
                                } else {
                                    var areaRelativeTo8: Entity;
                                    areaRelativeTo8 = area.relativeTo;
                                    value7 = (areaRelativeTo8.cx + areaRelativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag4 = value7 < (b.cx + b.xr) * 24.0 + b.radius + area.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value8: Float;
                                if (area.relativeTo == null) {
                                    value8 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo9: Entity;
                                        areaRelativeTo9 = area.relativeTo;
                                        value8 = (areaRelativeTo9.cy + areaRelativeTo9.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo10: Entity;
                                        areaRelativeTo10 = area.relativeTo;
                                        value8 = (areaRelativeTo10.cy + areaRelativeTo10.yr) * 24.0 - areaRelativeTo10.hei * 0.5 + area.y;
                                    }
                                }
                                flag5 = value8 >= (b.cy + b.yr) * 24.0 - b.hei * 0.5 - b.hei * 0.5 - area.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value9: Float;
                                if (area.relativeTo == null) {
                                    value9 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo11: Entity;
                                        areaRelativeTo11 = area.relativeTo;
                                        value9 = (areaRelativeTo11.cy + areaRelativeTo11.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo12: Entity;
                                        areaRelativeTo12 = area.relativeTo;
                                        value9 = (areaRelativeTo12.cy + areaRelativeTo12.yr) * 24.0 - areaRelativeTo12.hei * 0.5 + area.y;
                                    }
                                }
                                flag = value9 < (b.cy + b.yr) * 24.0 - b.hei * 0.5 + b.hei * 0.5 + area.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        var value3: Float;
                        if (area.isCircle) {
                            if (area.relativeTo == null) {
                                value3 = area.x;
                            } else {
                                var areaRelativeTo13: Entity;
                                areaRelativeTo13 = area.relativeTo;
                                value3 = (areaRelativeTo13.cx + areaRelativeTo13.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var value10: Float;
                            if (area.relativeTo == null) {
                                value10 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var areaRelativeTo14: Entity;
                                    areaRelativeTo14 = area.relativeTo;
                                    value10 = (areaRelativeTo14.cy + areaRelativeTo14.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var areaRelativeTo15: Entity;
                                    areaRelativeTo15 = area.relativeTo;
                                    value10 = (areaRelativeTo15.cy + areaRelativeTo15.yr) * 24.0 - areaRelativeTo15.hei * 0.5 + area.y;
                                }
                            }
                            var bX: Float;
                            bX = (b.cx + b.xr) * 24.0;
                            var bCenterY: Float;
                            bCenterY = (b.cy + b.yr) * 24.0 - b.hei * 0.5;
                            flag = (value3 - bX) * (value3 - bX) + (value10 - bCenterY) * (value10 - bCenterY) <= (area.widPx / 24.0 * 24.0 * 0.5 + b.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + b.radius);
                        } else {
                            if (area.relativeTo == null) {
                                value3 = area.x;
                            } else {
                                var areaRelativeTo16: Entity;
                                areaRelativeTo16 = area.relativeTo;
                                value3 = (areaRelativeTo16.cx + areaRelativeTo16.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((b.cx + b.xr) * 24.0 >= value3 - area.widPx * 0.5 - b.radius * 0.75) {
                                var value13: Float;
                                if (area.relativeTo == null) {
                                    value13 = area.x;
                                } else {
                                    var areaRelativeTo17: Entity;
                                    areaRelativeTo17 = area.relativeTo;
                                    value13 = (areaRelativeTo17.cx + areaRelativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                                }
                                flag6 = (b.cx + b.xr) * 24.0 < value13 + area.widPx * 0.5 + b.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value14: Float;
                                if (area.relativeTo == null) {
                                    value14 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo18: Entity;
                                        areaRelativeTo18 = area.relativeTo;
                                        value14 = (areaRelativeTo18.cy + areaRelativeTo18.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo19: Entity;
                                        areaRelativeTo19 = area.relativeTo;
                                        value14 = (areaRelativeTo19.cy + areaRelativeTo19.yr) * 24.0 - areaRelativeTo19.hei * 0.5 + area.y;
                                    }
                                }
                                flag7 = (b.cy + b.yr) * 24.0 - b.hei * 0.5 >= value14 - area.heiPx * 0.5 - b.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value15: Float;
                                if (area.relativeTo == null) {
                                    value15 = area.y;
                                } else {
                                    if (area.relativeTo.affects[0].length > 0) {
                                        var areaRelativeTo20: Entity;
                                        areaRelativeTo20 = area.relativeTo;
                                        value15 = (areaRelativeTo20.cy + areaRelativeTo20.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                    } else {
                                        var areaRelativeTo21: Entity;
                                        areaRelativeTo21 = area.relativeTo;
                                        value15 = (areaRelativeTo21.cy + areaRelativeTo21.yr) * 24.0 - areaRelativeTo21.hei * 0.5 + area.y;
                                    }
                                }
                                flag = (b.cy + b.yr) * 24.0 - b.hei * 0.5 < value15 + area.heiPx * 0.5 + b.radius * 0.75;
                            } else {
                                flag = false;
                            }
                        }
                    }
                }
                if (flag && this.owner.isOpponent(b) && !b.noCounterBullet && !b.noParry) {
                    this.areaCounterBullet(b, cast 2);
                }
            }
        }
    }

    public function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        if (_cycle != -1) {
            this.set_cycle(_cycle);
        }
    }

    public function dispose(): Void {
        if (this.skills != null) {
            for (s in this.skills) {
                s.destroyed = true;
            }
        }
        this.skills = null;
        this.areas = null;
        this.destroyed = true;
    }

    public function canCancel(): Bool {
        return this.wInfos.isACancel;
    }

    public function cancelChain(): Void {
        if (this.get_curSkill() != null && this.isCharging()) {
            this.interrupt();
        }
        this.set_cycle(0);
    }

    public function postUpdate(): Void {
    }

    public function fixedUpdate(): Void {
        var flag: Bool;
        var hasAmmo: Bool;
        var flag3: Bool;
        var flag4: Bool;
        var flag5: Bool;
        var hasAmmo2: Bool;
        var flag7: Bool;
        var ammoRecoveryTick: Float;
        var flag8: Bool;
        var hasAmmo3: Bool;
        var maxAmmo2: Int;
        var maxAmmo3: Int;
        var chargeF2: Float = this.get_curSkill().chargeF;
        if (!(0.0 < chargeF2) && this.get_cycle() > 0 && !this.hasCycleLossCD()) {
            this.cancelChain();
        }
        if (!(!this.isCharging())) {
            flag3 = false;
        } else {
            var item2: tool.InventItem = this.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag = false;
            } else {
                flag = item2.getKindId() != null;
            }
            if (flag) {
                hasAmmo = item2.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo = false;
            }
            if (hasAmmo) {
                flag3 = cast(item2.getItemData().commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag3 = false;
            }
        }
        if (flag3) {
            var item3: tool.InventItem = this.item;
            flag4 = item3.ammo < item3.getMaxAmmo();
        } else {
            flag4 = false;
        }
        if (flag4 && !this.owner.cd.has("autoAmmoRefillLock" + this.item.permanentId) && !this.owner.cd.has("autoAmmoRefillTick" + this.item.permanentId)) {
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var n: Int = 1111490560 | (this.item.permanentId & 2097151);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var item4: tool.InventItem = this.item;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag5 = false;
            } else {
                flag5 = item4.getKindId() != null;
            }
            if (flag5) {
                hasAmmo2 = item4.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo2 = false;
            }
            if (hasAmmo2) {
                flag7 = cast(item4.getItemData().commonProps.ammoRecoveryStart, Float) > 0.0;
            } else {
                flag7 = false;
            }
            if (flag7) {
                ammoRecoveryTick = cast(item4.getItemData().commonProps.ammoRecoveryTick, Float);
            } else {
                ammoRecoveryTick = 0.0;
            }
            ownerCd2._setF(n, ammoRecoveryTick * ownerCd.baseFps, false);
            var item5: tool.InventItem = this.item;
            var nextAmmo: Int = item5.ammo + 1;
            if (pr.Game.ME != null && pr.Game.ME.data.cgData != null && pr.Game.ME.data.cgData.unlimitedAmmo) {
                flag8 = false;
            } else {
                flag8 = item5.getKindId() != null;
            }
            if (flag8) {
                hasAmmo3 = item5.getItemData().commonProps.ammo != null;
            } else {
                hasAmmo3 = false;
            }
            if (hasAmmo3) {
                var maxAmmo: Int = item5.getMaxAmmo();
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
            @:bypassAccessor item5.ammo = maxAmmo3;
            this.updateAmmoHud();
        }
    }

    public function setCycleLossCD(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        var n: Int = 392167424 | (this.item.permanentId & 2097151);
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var value: Float = (this.item.hasTag("LongerComboWindow") ? 1.5 : cast 1);
        ownerCd._setF(n, value * ownerCd2.baseFps, false);
    }

    public function hasCycleLossCD(): Bool {
        return this.owner.cd.has("atkCycleLoss" + this.item.permanentId);
    }

    public function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "critFeedback") {
            this.stopCritFeedback();
        }
    }

    public function onOwnerCooldownEnd(k: String, idx: Int): Void {
    }
}
