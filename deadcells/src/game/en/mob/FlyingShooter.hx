// This file has been completely decompiled.
package en.mob;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Bresenham;

enum __ClosureCtx_13024 {
    Ctx(arg0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, arg1: en.mob.FlyingShooter);
}

class FlyingShooter extends en.Mob {
    public static var __eclids: Array<Int> = [9822, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.FlyingShooter);

    public var targetPt: tool.FPoint;
    public var speed: Float;
    public var wSpeed: Float;
    public var wang: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "FlyingShooter", dmgTier, lifeTier);
        this.yr = 0.5;
        this.hei = 36.0;
        this.frict = 0.8;
        this.radius = 24.0;
        this.targetPt = new tool.FPoint((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        this.wang = Math.random() * 6.28;
        var var45: Float = 0.9 + Math.random() * 0.20000000000000007;
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var propsSpeed: Float = cast(this._infos.props.speed, Float);
        this.speed = var45 * propsSpeed;
        this.wSpeed = this.speed * (0.2 + Math.random() * 0.14999999999999997);
        super.disableAllPhysics(true);
        super.disableRepellingForS(99999.0, true);
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.FlyingShooter {
        var e: en.mob.FlyingShooter = new en.mob.FlyingShooter(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/eyeFly.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "idle", 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/eyeFly_n.png", hxd.res.Image) : hxd.res.Image)));
        super.setDepth(Const.DP_FOREGROUND);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        atk.addSurroundingCircle(cast 11);
        atk.canUseOn = function(e: Entity): Bool {
        var var38: Float;
        var arg0TargetPt: tool.FPoint = this.targetPt;
        if (this != null) {
            var x2: Float = arg0TargetPt.x;
            var y2: Float = arg0TargetPt.y;
            var var24: Float = (this.cx + this.xr) * 24.0;
            var var32: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var38 = Math.sqrt((var24 - x2) * (var24 - x2) + (var32 - y2) * (var32 - y2));
        } else {
            var x3: Float = arg0TargetPt.x;
            var y3: Float = arg0TargetPt.y;
            var var41: Float = (null : Null<Float>);
            var var43: Float = (null : Null<Float>);
            var38 = Math.sqrt((x3 - var41) * (x3 - var41) + (y3 - var43) * (y3 - var43));
        }
        return var38 / 24.0 <= 4.0 && !((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy));
    };
        atk.dynNeedFacing = () -> false;
        atk.dynOnChargeStart = function() {
        this.dx *= 0.5;
        this.dy *= 0.5;
    };
        atk.dynOnAttackAnim = function(): Void { this.lookAt(this.aTarget); };
        atk.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 16711680); };
        atk.dynOnAnnounce = () -> {};
        atk.dynOnExecute = function(__lam0: Float): Void {
                var aTarget2: Entity = this.aTarget;
                var a: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - this.get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - this.get_shootX()));
                var dist: Int = 15;
                var propsCount: Null<Int> = inf.props.count;
                for (i in 0...propsCount) {
                    var var47: en.mob.FlyingShooter;
                    var47 = this;
                    var var48: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var48 = inf;
                    var power3: Dynamic;
                    power3 = var48.power;
                    var atk: tool.atk.AttackData;
                    atk = tool.atk.AttackUtils.createFromMob(var47, var48.power, null);
                    var var52: Float;
                    var52 = -dist * 0.5;
                    var var55: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var55 = inf;
                    var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    props2 = var55.props;
                    var off: Float;
                    off = var52 + dist * i / ((cast(var55.props.count, Int) : Int) - 1);
                    var var61: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                    var61 = inf;
                    var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                    props3 = var61.props;
                    var var20: Null<Float>;
                    var20 = var61.props.speed;
                    if (var20 == null) {
                        var20 = 1.0;
                    }
                    var b: en.Bullet;
                    b = new en.Bullet(this, atk, a, var20, "smallArrow");
                    b.init();
                    b.offsetOrigin(Math.cos(a + 1.57) * off, Math.sin(a + 1.57) * off);
                    b.maxDist = (cast 11) * 1.5 * 24.0;
                    b.tail = en.BulletTail.Line(16722731, 0.7, null);
                    b.sprScaleX = b.sprScaleY = 0.75;
                    b.onBulletHit = function(__lam0: Entity, e: tool.atk.AttackData) {
                if (e.isSuccess()) {
                    __lam0.setAffectS(90, inf.props.duration, Const.scaleMobValueToTier(inf.props.dps, Std.int(((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0 : Float))), null);
                }
            };
                }
                this._level.fx.shoot(this.get_shootX(), this.get_shootY(), a, 7819992);
        };
    }


    public override function inDetectArea(e: Entity): Bool {
        var var2: Float;
        if (e == null) {
            var2 = 99999.0;
        } else {
            var var12: Float;
            if (e == null) {
                var12 = 99999.0;
            } else {
                var var18: Float;
                var18 = this.cx + this.xr - (e.cx + e.xr);
                var var31: Float;
                var31 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                var12 = var18 * var18 + var31 * var31;
            }
            var2 = Math.sqrt(var12);
        }
        return var2 <= (cast 15);
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        super.onDamage(a);
        if (a.source != null && Std.is(a.source, en.Hero)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(2139095040);
            if (this._infos == null) {
                this._infos = Data.mob.byId.get(this.type);
            }
            super.setAffectS(8, cast(this._infos.props.duration, Float));
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
        var spr3: HSprite = this.spr;
        var var26: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.06) * 7.0;
        spr3.posChanged = true;
        spr3.x = var26;
        var spr4: HSprite = this.spr;
        var var36: Float = spr4.y + Math.cos(pr.Game.ME.ftime * 0.11) * 5.0;
        spr4.posChanged = true;
        spr4.y = var36;
        this._level.fx.tailLine(this, 9256386, 0.5, 1.0, 1.0, cast 0, this.hei * 0.5);
    }

    public override function behaviourAi(): Void {
        var var143: Bool;
        if (!super.isUnconscious() && this.aTarget != null) {
            if (this.cd.fastCheck.exists(2139095040)) {
                var targetPt2: tool.FPoint = this.targetPt;
                var aTarget3: Entity = this.aTarget;
                var var82: Float;
                if (aTarget3 != null) {
                    var x2: Float = targetPt2.x;
                    var y2: Float = targetPt2.y;
                    var var68: Float = (aTarget3.cx + aTarget3.xr) * 24.0;
                    var var76: Float = (aTarget3.cy + aTarget3.yr) * 24.0 - aTarget3.hei * 0.5;
                    var82 = Math.sqrt((var68 - x2) * (var68 - x2) + (var76 - y2) * (var76 - y2));
                } else {
                    var x4: Float = targetPt2.x;
                    var y3: Float = targetPt2.y;
                    var var85: Float = (null : Null<Float>);
                    var var87: Float = (null : Null<Float>);
                    var82 = Math.sqrt((x4 - var85) * (x4 - var85) + (y3 - var87) * (y3 - var87));
                }
                var var22: Bool;
                if (var82 / 24.0 <= 6.0) {
                    var22 = true;
                } else {
                    var targetPt3: tool.FPoint = this.targetPt;
                    var aTarget2: Entity = this.aTarget;
                    var var122: Float;
                    if (aTarget2 != null) {
                        var x5: Float = targetPt3.x;
                        var y4: Float = targetPt3.y;
                        var var105: Float = (aTarget2.cx + aTarget2.xr) * 24.0;
                        var var115: Float = (aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5;
                        var122 = Math.sqrt((var105 - x5) * (var105 - x5) + (var115 - y4) * (var115 - y4));
                    } else {
                        var x6: Float = targetPt3.x;
                        var y5: Float = targetPt3.y;
                        var var126: Float = (null : Null<Float>);
                        var var128: Float = (null : Null<Float>);
                        var122 = Math.sqrt((x6 - var126) * (x6 - var126) + (y5 - var128) * (y5 - var128));
                    }
                    var22 = var122 / 24.0 >= 12.0;
                }
                var143 = var22 && !this.cd.fastCheck.exists(2141192192);
            } else {
                var143 = true;
            }
        } else {
            var143 = false;
        }
        if (var143) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(2139095040, 5.0 * this.cd.baseFps, false);
            var cd3: tool.Cooldown = this.cd;
            var checkedCooldown = this.cd;
            cd3._setF(2141192192, (1.0 + Math.random()) * checkedCooldown.baseFps, false);
            var pts: Array<h2d.col.IPoint> = Bresenham.getDisc(this.aTarget.cx, this.aTarget.cy, 12);
            var dh: tool.DecisionHelper<h2d.col.IPoint> = new tool.DecisionHelper<h2d.col.IPoint>((cast pts : Array<h2d.col.IPoint>));
            dh.keepOnly(function(element1) {
                var var39: LevelMap = (this._level == null ? null : this._level.map);
                var x3: Int = element1.x;
                var var217: Int = element1.y + 1;
                var var250: Bool;
                if (var39.hasColl(x3, var217)) {
                    var var43: LevelMap = (this._level == null ? null : this._level.map);
                    var x7: Int = element1.x;
                    var y6: Int = element1.y;
                    var250 = !(var43.hasColl(x7, y6));
                } else {
                    var250 = false;
                }
                var var49: Bool;
                if (var250) {
                    var aTarget4: Entity = this.aTarget;
                    var var255: Float = aTarget4.cx + aTarget4.xr;
                    var var263: Float = aTarget4.cy + aTarget4.yr - 0.020833333333333332 * aTarget4.hei;
                    var var267: Float = element1.x + 0.5;
                    var var271: Float = element1.y + 0.5;
                    var49 = Math.sqrt((var255 - var267) * (var255 - var267) + (var263 - var271) * (var263 - var271)) > 6.0;
                } else {
                    var49 = false;
                }
                var var50: Bool;
                if (var49) {
                    var aTarget5: Entity = this.aTarget;
                    var var285: Float = aTarget5.cx + aTarget5.xr;
                    var var293: Float = aTarget5.cy + aTarget5.yr - 0.020833333333333332 * aTarget5.hei;
                    var var297: Float = element1.x + 0.5;
                    var var301: Float = element1.y + 0.5;
                    var50 = Math.sqrt((var285 - var297) * (var285 - var297) + (var293 - var301) * (var293 - var301)) < 12.0;
                } else {
                    var50 = false;
                }
                return var50;
            });
            dh.score(function(element2) {
                element2;
                return Math.random() * 3.0;
            });
            dh.score(function(element3) return this.aTarget.sightCheckCase(element3.x, element3.y, (null : Null<Int>)) ? 4.0 : 0.0);
            dh.score(function(element4) {
                var aTarget6: Entity = this.aTarget;
                var var393: Float = aTarget6.cx + aTarget6.xr;
                var var401: Float = aTarget6.cy + aTarget6.yr - 0.020833333333333332 * aTarget6.hei;
                var var405: Float = element4.x + 0.5;
                var var409: Float = element4.y + 0.5;
                return Math.sqrt((var393 - var405) * (var393 - var405) + (var401 - var409) * (var401 - var409)) <= 6.0 ? -10.0 : 0.0;
            });
            dh.score(function(element5) {
                var aTarget7: Entity = this.aTarget;
                var var452: Float = aTarget7.cx + aTarget7.xr;
                var var460: Float = aTarget7.cy + aTarget7.yr - 0.020833333333333332 * aTarget7.hei;
                var var464: Float = element5.x + 0.5;
                var var468: Float = element5.y + 0.5;
                var var479: Float = -Math.sqrt((var452 - var464) * (var452 - var464) + (var460 - var468) * (var460 - var468)) / 10.0;
                var var483: Float = this.cx + this.xr;
                var var490: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
                var var494: Float = element5.x + 0.5;
                var var497: Float = element5.y + 0.5;
                return var479 + Math.sqrt((var483 - var494) * (var483 - var494) + (var490 - var497) * (var490 - var497)) / 15.0;
            });
            var pt: h2d.col.IPoint = dh.getBest();
            if (pt != null) {
                var targetPt4: tool.FPoint = this.targetPt;
                targetPt4.x = (pt.x + 0.5) * 24.0;
                targetPt4.y = (pt.y + 0.5) * 24.0;
                var var524: Int = Std.int(this.targetPt.y / 24.0);
                var var526: LevelMap = (this._level == null ? null : this._level.map);
                var h: Int = var524 - var526.getCeilY(Std.int(this.targetPt.x / 24.0), Std.int(this.targetPt.y / 24.0), null, null) + 1;
                var hm: Int = h - 1;
                var var544: Float = ((hm > 4 ? 4 : hm) : Int);
                var targetPt5: tool.FPoint = this.targetPt;
                targetPt5.y -= (2.0 + Math.random() * (var544 - 2.0)) * 24.0;
            }
        }
        var var589: Bool;
        if (!super.moveBlocked()) {
            var targetPt6: tool.FPoint = this.targetPt;
            var ex: Null<Float> = null;
            var ey: Null<Float> = null;
            var x8: Float = targetPt6.x;
            var y7: Float = targetPt6.y;
            var var567: Float = (this.cx + this.xr) * 24.0;
            var var577: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var589 = Math.sqrt((var567 - x8) * (var567 - x8) + (var577 - y7) * (var577 - y7)) / 24.0 >= 1.5;
        } else {
            var589 = false;
        }
        if (var589) {
            var targetPt7: tool.FPoint = this.targetPt;
            var a: Float = Math.atan2(targetPt7.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), targetPt7.x - (this.cx + this.xr) * 24.0);
            this.dx += Math.cos(a) * this.speed;
            this.dy += Math.sin(a) * this.speed;
            var targetPt8: tool.FPoint = this.targetPt;
            var ex2: Null<Float> = null;
            var ey2: Null<Float> = null;
            var x9: Float = targetPt8.x;
            var y8: Float = targetPt8.y;
            var var631: Float = (this.cx + this.xr) * 24.0;
            var var641: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var631 - x9) * (var631 - x9) + (var641 - y8) * (var641 - y8)) / 24.0 <= 2.0) {
                this.dx *= 0.8;
                this.dy *= 0.8;
            }
        }
        if (!super.moveBlocked()) {
            this.dx += Math.cos(this.wang) * this.wSpeed;
            this.dy += Math.sin(this.wang) * this.wSpeed;
            this.wang += 0.12;
        }
    }


    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.FlyingShooter.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.FlyingShooter.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.targetPt);
        var speed2: Float = this.speed;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), speed2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, speed2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var wSpeed2: Float = this.wSpeed;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), wSpeed2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, wSpeed2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("targetPt");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.FPoint"));
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("wSpeed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.FlyingShooter.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.targetPt = (cast __ctx.getRef(tool.FPoint, tool.FPoint.__clid) : tool.FPoint);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.wSpeed = float2;
    }

    public static function __anon_27946(inf: __ClosureCtx_13024, this_: Float): Void {
        var aTarget2: Entity = (switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }).aTarget;
        var a: Float = (aTarget2 == null ? 0.0 : Math.atan2((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5 - (switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }).get_shootY(), (aTarget2.cx + aTarget2.xr) * 24.0 - (switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }).get_shootX()));
        var dist: Int = 15;
        var propsCount: Null<Int> = (switch (inf) { case __ClosureCtx_13024.Ctx(__param, _): __param; }).props.count;
        for (i in 0...cast(propsCount, Int)) {
            var var47: en.mob.FlyingShooter;
            var47 = (switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; });
            var var48: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var48 = (switch (inf) { case __ClosureCtx_13024.Ctx(__param, _): __param; });
            var power3: Dynamic;
            power3 = var48.power;
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromMob(var47, var48.power, null);
            var var52: Float;
            var52 = -dist * 0.5;
            var var55: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var55 = (switch (inf) { case __ClosureCtx_13024.Ctx(__param, _): __param; });
            var props2: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            props2 = var55.props;
            var off: Float;
            off = var52 + dist * i / ((cast(var55.props.count, Int) : Int) - 1);
            var var61: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
            var61 = (switch (inf) { case __ClosureCtx_13024.Ctx(__param, _): __param; });
            var props3: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
            props3 = var61.props;
            var var20: Null<Float>;
            var20 = var61.props.speed;
            if (var20 == null) {
                var20 = 1.0;
            }
            var b: en.Bullet;
            b = new en.Bullet((switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }), atk, a, var20, "smallArrow");
            b.init();
            b.offsetOrigin(Math.cos(a + 1.57) * off, Math.sin(a + 1.57) * off);
            b.maxDist = (cast 11) * 1.5 * 24.0;
            b.tail = en.BulletTail.Line(16722731, 0.7, null);
            b.sprScaleX = b.sprScaleY = 0.75;
            b.onBulletHit = function(this_: Entity, e: tool.atk.AttackData) {
        if (e.isSuccess()) {
            var var22: Float = ((switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }).brutalityTier + (switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }).survivalTier + (switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }).tacticTier) / 3.0;
            this_.setAffectS(90, cast((switch (inf) { case __ClosureCtx_13024.Ctx(__param, _): __param; }).props.duration, Float), Const.scaleMobValueToTier((switch (inf) { case __ClosureCtx_13024.Ctx(__param, _): __param; }).props.dps, Std.int(var22)), null);
        }
    };
        }
        (switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; })._level.fx.shoot((switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }).get_shootX(), (switch (inf) { case __ClosureCtx_13024.Ctx(_, __param): __param; }).get_shootY(), a, 7819992);
    }
}
