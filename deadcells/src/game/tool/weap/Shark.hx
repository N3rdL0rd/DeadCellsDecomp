// This file has been completely decompiled.
package tool.weap;

class Shark extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        Assets.lib.get("atlas/Shark_Weapon_Thrown.atlas");
        Assets.lib.get("atlas/Shark_Weapon_Gnaw.atlas");
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 10;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.get_cycle() == 1) {
            this.owner._level.viewport.shakeS(0.5, 0.8, 0.4);
            this.owner.breakBreakableGround(this.owner.cx + Std.int(this.owner.dir * 3), this.owner.cy);
            if (super.checkGroundHit(3)) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var owner3: en.Hero;
                owner3 = this.owner;
                this.owner._level.fx.groundStones((owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 24 * 3, (owner3.cy + owner3.yr) * 24.0, null, null);
            }
        } else {
            if (super.get_cycle() >= 2) {
                this.owner.spr.get_anim().playCustomSequence("AtkSharkC_NOSHARK", 16, 32, null);
                this.throwShark();
                return true;
            }
        }
        var anyHit: Bool = false;
        var owner4: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner4._team == null) {
            e = null;
        } else {
            var var78: tool.Team = owner4._team;
            e = var78.opponentsIterator.reset(var78);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1, this._cycle);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.setTag(2, e.affects[15].length > 0);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            var ownerDir: Int = this.owner.dir;
            var propsBump: Float = cast(super.get_curSkillInf().props.bump, Float);
            e.bump(ownerDir * propsBump, -0.2, null);
        }
    }

    public function getTargetAng(rcase: Float, maxAngDist: Null<Float> = 0.3, prioritizeFlyings: Null<Bool> = true): Float {
        var owner2: en.Hero = this.owner;
        var th: tool.TargetHelper = owner2._team.get_targetHelper().init(owner2);
        th.filterOnlyInFront();
        th.removeIf(__anon_36255);
        th.filterAng((this.owner.dir == 1 ? 0.0 : 3.14), cast(maxAngDist, Float), cast(maxAngDist, Float) * 1.5, null);
        th.filterByDistance(rcase * 2.0, cast 0, null);
        th.scoreDistance(rcase, cast 1);
        th.filterUntargetables();
        th.removeBreakables();
        th.filterBySight(null, false, null);
        if (cast(prioritizeFlyings, Bool)) {
            th.flyingMob(1.4);
        }
        th.is(en.Mob, cast 10);
        var var52: Null<Float> = cast 2;
        if (var52 == null) {
            var52 = 1.0;
        }
        th.closestTo(th.owner, rcase, var52);
        th.importantMob(2.0);
        var e: Entity = th.getBest();
        if (e == null) {
            return (this.owner.dir == 1 ? 0.0 : -3.14) - 0.4 * this.owner.dir;
        }
        var owner4: en.Hero = this.owner;
        var var67: Int;
        if (e == null) {
            var67 = owner4.dir;
        } else {
            var67 = ((e.cx + e.xr) * 24.0 < (owner4.cx + owner4.xr) * 24.0 ? -1 : 1);
        }
        var base: Float = (var67 == 1 ? 0.0 : 3.14);
        var owner3: en.Hero = this.owner;
        var var81: Float;
        if (e == null) {
            var81 = 0.0;
        } else {
            var81 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5), (e.cx + e.xr) * 24.0 - (owner3.cx + owner3.xr) * 24.0);
        }
        var var115: Float = var81;
        while (var115 < -3.141592653589793) {
            var115 += 6.283185307179586;
        }
        while (var115 > 3.141592653589793) {
            var115 -= 6.283185307179586;
        }
        var var122: Float = base;
        while (var122 < -3.141592653589793) {
            var122 += 6.283185307179586;
        }
        while (var122 > 3.141592653589793) {
            var122 -= 6.283185307179586;
        }
        var d: Float = var115 - var122;
        while (d < -3.141592653589793) {
            d += 6.283185307179586;
        }
        while (d > 3.141592653589793) {
            d -= 6.283185307179586;
        }
        var var134: Float = -cast(maxAngDist, Float);
        var var31: Float = cast(maxAngDist, Float);
        var var33: Float;
        if (d < var134) {
            var33 = var134;
        } else {
            if (var31 < d) {
                var33 = var31;
            } else {
                var33 = d;
            }
        }
        return base + var33 - this.owner.dir * 0.2;
    }

    public function throwShark(): Void {
        var ang: Float = this.getTargetAng((cast 11) * 0.4, 0.2, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var14: String;
            switch (kind2) {
                case Weapon(enumParam81):
                    var14 = enumParam81;
                case Active(enumParam82):
                    var14 = enumParam82;
                case Talisman(enumParam83):
                    var14 = enumParam83;
                case BagItem(enumParam84):
                    var14 = enumParam84;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam85):
                    var14 = enumParam85;
                case PreciousLoot(enumParam86):
                    var14 = enumParam86;
                case Meta(enumParam87):
                    var14 = enumParam87;
                case Perk(enumParam88):
                    var14 = enumParam88;
                case Skin(enumParam89):
                    var14 = enumParam89;
                case Head(enumParam90):
                    var14 = enumParam90;
                case Aspect(enumParam91):
                    var14 = enumParam91;
                case BossRushStatueUnlock(enumParam92):
                    var14 = enumParam92;
            }
            item3._itemData = dataItem.byId.get(var14);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var n: Int = 1;
        if (this.item.hasAffix("TripleBullets")) {
            n += 2;
        }
        var i: Int = 0;
        var offset: Float = (this.owner.dir == 1 ? -0.15 : 0.15);
        while (i < n) {
            if (!super.consumeAmmo()) {
                break;
            }
            var owner2: en.Hero = this.owner;
            var var25: Float = ang + i * offset;
            var b: en.bu.Shark = new en.bu.Shark(owner2, atk, var25, 1.1 + Math.random() * 0.09999999999999987);
            b.init();
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor2: Null<Int> = curSkillInf.glowColor;
            var glowColor3: Int = cast(curSkillInf.glowColor, Int);
            var var29: en.BulletTail = en.BulletTail.Line(glowColor3, 0.7, null);
            b.tail = var29;
            b.shootFromWeapon(this);
            var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
            var glowColor4: Null<Int> = curSkillInf2.glowColor;
            var glowColor5: Int = cast(curSkillInf2.glowColor, Int);
            var var69: en.BulletTail = en.BulletTail.Line(glowColor5, 0.7, null);
            b.tail = var69;
            var c: Int = super.get_cycle();
            this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, 15297046);
            i++;
        }
    }

    public static function __anon_36255(e: Entity): Bool {
        if (!Std.is(e, en.inter.Door)) {
            return Std.is(e, en.inter.HiddenBlock);
        }
        return true;
    }
}
