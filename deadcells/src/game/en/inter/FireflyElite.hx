// This file has been completely decompiled.
package en.inter;

import tool.skill.OldSkill;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
class FireflyElite extends en.Interactive {
    public static function getFromOwner(e: Entity): en.inter.FireflyElite {
        if (e.life <= 0 || e.destroyed) {
            return null;
        }
        var var9: Array<en.inter.FireflyElite> = pr.Level.inlineL41(e._level.entitiesByClass, 776);
        for (se in var9) {
            if (se.life > 0 && !se.destroyed && se.parent == e) {
                return se;
            }
        }
        return null;
    }
    public static var __eclids: Array<Int> = [776, 47977, 38538];

    public var color: Int;
    public var tx: Float;
    public var ty: Float;
    public var skillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var parentMob: en.Mob;
    public var shoot: OldSkill;
    public var canShoot: Bool;
    public var shootAng: Float;
    public var shootCount: Int;

    public function new(lvl: pr.Level, x: Int, y: Int, m: en.Mob, inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }) {
        this.shootCount = 0;
        this.shootAng = 0.0;
        this.canShoot = true;
        this.color = 2415519;
        super(lvl, x, y);
        this.skillInf = inf;
        this.parent = m;
        this.xr = 0.5;
        this.hei = 24.0;
        this.radius = this.hei * 0.5;
        this.frict = cast(this.skillInf.props.frict, Float);
        this.onScreenPadding = 200;
        super.disableAllPhysics();
        this.parentMob = m;
        super.set_team(this._level.teamMob);
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        this.isAlwaysUpdated = true;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.FireflyElite);

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
        this.shoot = new OldSkill("shoot", this, null);
        this.shoot.setTimers(this.skillInf.charge, this.skillInf.coolDown, null);
        this.shoot.dynOnChargeStart = function() {
        var var4: Float;
        this.cancelVelocities();
        var parentMobATarget: Entity = this.parentMob.aTarget;
        if (parentMobATarget == null) {
            var4 = 0.0;
        } else {
            var4 = Math.atan2((parentMobATarget.cy + parentMobATarget.yr) * 24.0 - parentMobATarget.hei * 0.5 - this.get_shootY(), (parentMobATarget.cx + parentMobATarget.xr) * 24.0 - this.get_shootX());
        }
        this.shootAng = var4;
        var t: Float = this.skillInf.charge;
        this._level.fx.chargeStarFree(this.get_shootX(), this.get_shootY(), t, 15176728);
        this._level.fx.linePreviewFaded(this.get_shootX(), this.get_shootY(), this.shootAng, (cast 11) * 24.0, t, 15418388, null);
    };
        this.shoot.dynOnExecute = function(_arg: Float) {
        this.shootCount = cast(this.skillInf.props.count, Int);
        this.canShoot = true;
    };
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
        var spr3: HSprite = this.spr;
        var var31: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.posChanged = true;
        spr3.x = var31;
        var spr4: HSprite = this.spr;
        var var43: Float = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 2.0;
        spr4.posChanged = true;
        spr4.y = var43;
        if (!this.cd._hasSetF(1176502272, 0.03 * this.cd.baseFps, false)) {
            var fx2: Fx = this._level.fx;
            var var70: Float;
            if (this.spr != null) {
                var70 = this.spr.x;
            } else {
                var70 = (this.cx + this.xr) * 24.0;
            }
            var var78: Float;
            if (this.spr != null) {
                var78 = this.spr.y;
            } else {
                var78 = (this.cy + this.yr) * 24.0;
            }
            fx2.subTeleporter(var70, var78, this.color);
        }
    }

    public override function fixedUpdate(): Void {
        var var55: Float;
        var var57: Float;
        var var64: Float;
        var var77: Float;
        var shootAng2: Float;
        var parentMobATarget4: Entity;
        var var145: Float;
        var shootAng3: Float;
        var var181: Float;
        var var189: Float;
        var var196: Float;
        var parentMob3: en.Mob;
        var parentMobATarget5: Entity;
        var var209: Int;
        var a: Float;
        var d: Float;
        var parentMobATarget: Entity;
        var parentMobATarget2: Entity;
        var var325: Float;
        var var331: Float;
        var var335: Bool;
        var parentMobATarget6: Entity;
        var var371: Float;
        var var373: Float;
        var var380: Float;
        var var393: Float;
        var var405: Bool;
        super.fixedUpdate();
        this._level.fx.markerFreeDot(this.get_shootX(), this.get_shootY(), 2415519, 0.06);
        var parent2: Entity = this.parent;
        if (parent2.life > 0 && !parent2.destroyed && this.parentMob.aTarget != null) {
            var parentMob2: en.Mob = this.parentMob;
            var parentMobATarget3: Entity = this.parentMob.aTarget;
            if (parentMobATarget3 == null) {
                var55 = 99999.0;
            } else {
                if (parentMobATarget3 == null) {
                    var57 = 99999.0;
                } else {
                    var64 = parentMob2.cx + parentMob2.xr - (parentMobATarget3.cx + parentMobATarget3.xr);
                    var77 = parentMob2.cy + parentMob2.yr - 0.020833333333333332 * parentMob2.hei - (parentMobATarget3.cy + parentMobATarget3.yr - 0.020833333333333332 * parentMobATarget3.hei);
                    var57 = var64 * var64 + var77 * var77;
                }
                var55 = Math.sqrt(var57);
            }
        } else {
            super.destroy();
            return;
        }
        var ownerAtRange: Bool = var55 <= cast(this.skillInf.props.range, Int);
        if (!ownerAtRange) {
            this.shootCount = 0;
        }
        if (this.shootCount > 0 && !this.cd._hasSetF(-2044723200, cast(this.skillInf.props.tick, Float) * this.cd.baseFps, false)) {
            this._level.fx.shootFromAir(this.get_shootX(), this.get_shootY(), 15418388);
            var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this, this.skillInf.power, null);
            var b: en.bu.MagicMissile = new en.bu.MagicMissile(this, atk, this.shootAng, 0.7, 15418388, true);
            b.init();
            b.setDepth(Const.DP_FOREGROUND);
            b.maxDist = (cast 11) * 1.5 * 24.0;
            b.onScreenPadding = 150;
            b.ignoreWalls = true;
            this.shootCount--;
            if (this.parentMob != null && this.parentMob.aTarget != null) {
                shootAng2 = this.shootAng;
                parentMobATarget4 = this.parentMob.aTarget;
                if (parentMobATarget4 == null) {
                    var145 = 0.0;
                } else {
                    var145 = Math.atan2((parentMobATarget4.cy + parentMobATarget4.yr) * 24.0 - parentMobATarget4.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (parentMobATarget4.cx + parentMobATarget4.xr) * 24.0 - (this.cx + this.xr) * 24.0);
                }
                shootAng3 = this.shootAng;
                var181 = var145;
                while (var181 < -3.141592653589793) {
                    var181 += 6.283185307179586;
                }
                while (var181 > 3.141592653589793) {
                    var181 -= 6.283185307179586;
                }
                var189 = shootAng3;
                while (var189 < -3.141592653589793) {
                    var189 += 6.283185307179586;
                }
                while (var189 > 3.141592653589793) {
                    var189 -= 6.283185307179586;
                }
                var196 = var181 - var189;
                while (var196 < -3.141592653589793) {
                    var196 += 6.283185307179586;
                }
                while (var196 > 3.141592653589793) {
                    var196 -= 6.283185307179586;
                }
                this.shootAng = shootAng2 + (var196 < -0.1 ? -0.1 : (var196 > 0.1 ? 0.1 : var196));
            }
        }
        if (this.shootCount <= 0) {
            if (ownerAtRange) {
                parentMob3 = this.parentMob;
                parentMobATarget5 = this.parentMob.aTarget;
                if (parentMobATarget5 == null) {
                    var209 = parentMob3.dir;
                } else {
                    var209 = ((parentMobATarget5.cx + parentMobATarget5.xr) * 24.0 < (parentMob3.cx + parentMob3.xr) * 24.0 ? -1 : 1);
                }
                a = -1.57 - var209 * 0.7;
                d = cast(this.skillInf.props.distance, Float) * 24.0;
                parentMobATarget = this.parentMob.aTarget;
                this.tx = (parentMobATarget.cx + parentMobATarget.xr) * 24.0 + Math.cos(a) * d;
                parentMobATarget2 = this.parentMob.aTarget;
                this.ty = (parentMobATarget2.cy + parentMobATarget2.yr) * 24.0 - parentMobATarget2.hei * 0.5 + Math.sin(a) * d;
            } else {
                this.tx = this.parent.get_headX();
                this.ty = this.parent.get_headY() - 20.0;
            }
        }
        if (this.shootCount <= 0 && !(0.0 < this.shoot.chargeF)) {
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var var271: Float = (this.cx + this.xr) * 24.0;
            var var281: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var271 - tx2) * (var271 - tx2) + (var281 - ty2) * (var281 - ty2)) >= 20.0) {
                a = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                this.dx += Math.cos(a) * cast(this.skillInf.props.speed, Float);
                this.dy += Math.sin(a) * cast(this.skillInf.props.speed, Float);
            } else {
                var325 = this.dx + this.bdx;
                if (!((var325 < 0.0 ? -var325 : var325) >= 0.02)) {
                    var331 = this.dy + this.bdy;
                    var335 = (var331 < 0.0 ? -var331 : var331) >= 0.02;
                } else {
                    var335 = true;
                }
                if (var335) {
                    this.dx *= 0.6;
                    this.dy *= 0.6;
                }
            }
            var tx3: Float = this.tx;
            var ty3: Float = this.ty;
            var var349: Float = (this.cx + this.xr) * 24.0;
            var var359: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            if (Math.sqrt((var349 - tx3) * (var349 - tx3) + (var359 - ty3) * (var359 - ty3)) <= 40.0 && ownerAtRange) {
                parentMobATarget6 = this.parentMob.aTarget;
                if (parentMobATarget6 == null) {
                    var371 = 99999.0;
                } else {
                    if (parentMobATarget6 == null) {
                        var373 = 99999.0;
                    } else {
                        var380 = this.cx + this.xr - (parentMobATarget6.cx + parentMobATarget6.xr);
                        var393 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parentMobATarget6.cy + parentMobATarget6.yr - 0.020833333333333332 * parentMobATarget6.hei);
                        var373 = var380 * var380 + var393 * var393;
                    }
                    var371 = Math.sqrt(var373);
                }
                var405 = var371 <= cast(this.skillInf.props.range, Int) * 1.5;
            } else {
                var405 = false;
            }
            if (var405 && this.shoot.isReady()) {
                this.dx *= 0.6;
                this.dy *= 0.6;
                this.shoot.prepare(null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.FireflyElite.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.FireflyElite.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var color2: Int = this.color;
        if (color2 >= 0 && color2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = color2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), color2);
            @:privateAccess out4.pos += 4;
        }
        var tx2: Float = this.tx;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), tx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, tx2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var ty2: Float = this.ty;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), ty2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, ty2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var v: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; } = this.skillInf;
        if (v == null) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out7.b);
            var pos4: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos4 + 1;
            b4[pos4] = 0;
        } else {
            var fbits: Int = 0;
            if (v.chargeAnim != null) {
                fbits = fbits | 1;
            }
            if (v.chargeAnimSpd != null) {
                fbits = fbits | 2;
            }
            if (v.execAnim != null) {
                fbits = fbits | 4;
            }
            if (v.execAnimSpd != null) {
                fbits = fbits | 8;
            }
            if (v.fxId != null) {
                fbits = fbits | 16;
            }
            if (v.id != null) {
                fbits = fbits | 32;
            }
            if (v.power != null) {
                fbits = fbits | 64;
            }
            if (v.props != null) {
                fbits = fbits | 128;
            }
            if (v.sfxCharge != null) {
                fbits = fbits | 256;
            }
            if (v.sfxHit != null) {
                fbits = fbits | 512;
            }
            if (v.sfxRelease != null) {
                fbits = fbits | 1024;
            }
            var var141: Int = fbits + 1;
            if (fbits + 1 >= 0 && fbits + 1 < 128) {
                var out8: haxe.io.BytesBuffer;
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                var b5: hl.Bytes;
                b5 = (@:privateAccess out8.b);
                var pos5: Int;
                pos5 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos5 + 1;
                b5[pos5] = var141;
            } else {
                var out9: haxe.io.BytesBuffer;
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                var b6: hl.Bytes;
                b6 = (@:privateAccess out9.b);
                var pos6: Int;
                pos6 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos6 + 1;
                b6[pos6] = 128;
                var out10: haxe.io.BytesBuffer;
                out10 = __ctx.out;
                if ((@:privateAccess out10.size) < (@:privateAccess out10.pos) + 4) {
                    (@:privateAccess out10.__expand(0));
                }
                (@:privateAccess out10.b).setI32((@:privateAccess out10.pos), var141);
                @:privateAccess out10.pos += 4;
            }
            var var171: Int = (v.allowInAir ? 1 : 0);
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out11.b);
            var pos7: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos7 + 1;
            b7[pos7] = var171;
            var var181: Int = (v.allowSameSkillNearby ? 1 : 0);
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                (@:privateAccess out12.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out12.b);
            var pos8: Int = (@:privateAccess out12.pos);
            @:privateAccess out12.pos = pos8 + 1;
            b8[pos8] = var181;
            var vBreachResistance: Float = v.breachResistance;
            var out13: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                (@:privateAccess out13.__expand(0));
            }
            if ((@:privateAccess out13.pos) & 3 == 0) {
                (@:privateAccess out13.b).setF32((@:privateAccess out13.pos), vBreachResistance);
            } else {
                var bytesAlignBuffer3: hl.Bytes;
                bytesAlignBuffer3 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer3.setF32(0, vBreachResistance);
                ((@:privateAccess out13.b)).blit((@:privateAccess out13.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out13.pos += 4;
            var vCharge: Float = v.charge;
            var out14: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
                (@:privateAccess out14.__expand(0));
            }
            if ((@:privateAccess out14.pos) & 3 == 0) {
                (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), vCharge);
            } else {
                var bytesAlignBuffer4: hl.Bytes;
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vCharge);
                ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out14.pos += 4;
            if (fbits & 1 != 0) {
                var vChargeAnim: String;
                vChargeAnim = v.chargeAnim;
                if (vChargeAnim == null) {
                    var out15: haxe.io.BytesBuffer;
                    out15 = __ctx.out;
                    if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                        (@:privateAccess out15.__expand(0));
                    }
                    var b9: hl.Bytes;
                    b9 = (@:privateAccess out15.b);
                    var pos9: Int;
                    pos9 = (@:privateAccess out15.pos);
                    @:privateAccess out15.pos = pos9 + 1;
                    b9[pos9] = 0;
                } else {
                    var ofString2: haxe.io.Bytes;
                    ofString2 = haxe.io.Bytes.ofString(vChargeAnim, null);
                    var var259: Int;
                    var259 = ofString2.length + 1;
                    if (var259 >= 0 && var259 < 128) {
                        var out16: haxe.io.BytesBuffer;
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                            (@:privateAccess out16.__expand(0));
                        }
                        var b10: hl.Bytes;
                        b10 = (@:privateAccess out16.b);
                        var pos10: Int;
                        pos10 = (@:privateAccess out16.pos);
                        @:privateAccess out16.pos = pos10 + 1;
                        b10[pos10] = var259;
                    } else {
                        var out17: haxe.io.BytesBuffer;
                        out17 = __ctx.out;
                        if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                            (@:privateAccess out17.__expand(0));
                        }
                        var b11: hl.Bytes;
                        b11 = (@:privateAccess out17.b);
                        var pos11: Int;
                        pos11 = (@:privateAccess out17.pos);
                        @:privateAccess out17.pos = pos11 + 1;
                        b11[pos11] = 128;
                        var out18: haxe.io.BytesBuffer;
                        out18 = __ctx.out;
                        if ((@:privateAccess out18.size) < (@:privateAccess out18.pos) + 4) {
                            (@:privateAccess out18.__expand(0));
                        }
                        (@:privateAccess out18.b).setI32((@:privateAccess out18.pos), var259);
                        @:privateAccess out18.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
                }
            }
            if (fbits & 2 != 0) {
                if (v.chargeAnimSpd == null) {
                    var out19: haxe.io.BytesBuffer;
                    out19 = __ctx.out;
                    if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                        (@:privateAccess out19.__expand(0));
                    }
                    var b12: hl.Bytes;
                    b12 = (@:privateAccess out19.b);
                    var pos12: Int;
                    pos12 = (@:privateAccess out19.pos);
                    @:privateAccess out19.pos = pos12 + 1;
                    b12[pos12] = 0;
                } else {
                    var out20: haxe.io.BytesBuffer;
                    out20 = __ctx.out;
                    if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                        (@:privateAccess out20.__expand(0));
                    }
                    var b13: hl.Bytes;
                    b13 = (@:privateAccess out20.b);
                    var pos13: Int;
                    pos13 = (@:privateAccess out20.pos);
                    @:privateAccess out20.pos = pos13 + 1;
                    b13[pos13] = 1;
                    var vChargeAnimSpd: Float;
                    vChargeAnimSpd = cast(v.chargeAnimSpd, Float);
                    var out21: haxe.io.BytesBuffer;
                    out21 = __ctx.out;
                    if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                        (@:privateAccess out21.__expand(0));
                    }
                    if ((@:privateAccess out21.pos) & 3 == 0) {
                        (@:privateAccess out21.b).setF32((@:privateAccess out21.pos), vChargeAnimSpd);
                    } else {
                        var bytesAlignBuffer5: hl.Bytes;
                        bytesAlignBuffer5 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer5.setF32(0, vChargeAnimSpd);
                        ((@:privateAccess out21.b)).blit((@:privateAccess out21.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out21.pos += 4;
                }
            }
            var vCoolDown: Float = v.coolDown;
            var out22: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out22.size) < (@:privateAccess out22.pos) + 4) {
                (@:privateAccess out22.__expand(0));
            }
            if ((@:privateAccess out22.pos) & 3 == 0) {
                (@:privateAccess out22.b).setF32((@:privateAccess out22.pos), vCoolDown);
            } else {
                var bytesAlignBuffer6: hl.Bytes;
                bytesAlignBuffer6 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer6.setF32(0, vCoolDown);
                ((@:privateAccess out22.b)).blit((@:privateAccess out22.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out22.pos += 4;
            var var372: Int = (v.disableAnnounceFx ? 1 : 0);
            var out23: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out23.pos) == (@:privateAccess out23.size)) {
                (@:privateAccess out23.__expand(0));
            }
            var b14: hl.Bytes = (@:privateAccess out23.b);
            var pos14: Int = (@:privateAccess out23.pos);
            @:privateAccess out23.pos = pos14 + 1;
            b14[pos14] = var372;
            if (fbits & 4 != 0) {
                var vExecAnim: String;
                vExecAnim = v.execAnim;
                if (vExecAnim == null) {
                    var out24: haxe.io.BytesBuffer;
                    out24 = __ctx.out;
                    if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                        (@:privateAccess out24.__expand(0));
                    }
                    var b15: hl.Bytes;
                    b15 = (@:privateAccess out24.b);
                    var pos15: Int;
                    pos15 = (@:privateAccess out24.pos);
                    @:privateAccess out24.pos = pos15 + 1;
                    b15[pos15] = 0;
                } else {
                    var ofString3: haxe.io.Bytes;
                    ofString3 = haxe.io.Bytes.ofString(vExecAnim, null);
                    var var398: Int;
                    var398 = ofString3.length + 1;
                    if (var398 >= 0 && var398 < 128) {
                        var out25: haxe.io.BytesBuffer;
                        out25 = __ctx.out;
                        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                            (@:privateAccess out25.__expand(0));
                        }
                        var b16: hl.Bytes;
                        b16 = (@:privateAccess out25.b);
                        var pos16: Int;
                        pos16 = (@:privateAccess out25.pos);
                        @:privateAccess out25.pos = pos16 + 1;
                        b16[pos16] = var398;
                    } else {
                        var out26: haxe.io.BytesBuffer;
                        out26 = __ctx.out;
                        if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                            (@:privateAccess out26.__expand(0));
                        }
                        var b17: hl.Bytes;
                        b17 = (@:privateAccess out26.b);
                        var pos17: Int;
                        pos17 = (@:privateAccess out26.pos);
                        @:privateAccess out26.pos = pos17 + 1;
                        b17[pos17] = 128;
                        var out27: haxe.io.BytesBuffer;
                        out27 = __ctx.out;
                        if ((@:privateAccess out27.size) < (@:privateAccess out27.pos) + 4) {
                            (@:privateAccess out27.__expand(0));
                        }
                        (@:privateAccess out27.b).setI32((@:privateAccess out27.pos), var398);
                        @:privateAccess out27.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString3.b), 0, ofString3.length));
                }
            }
            if (fbits & 8 != 0) {
                if (v.execAnimSpd == null) {
                    var out28: haxe.io.BytesBuffer;
                    out28 = __ctx.out;
                    if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                        (@:privateAccess out28.__expand(0));
                    }
                    var b18: hl.Bytes;
                    b18 = (@:privateAccess out28.b);
                    var pos18: Int;
                    pos18 = (@:privateAccess out28.pos);
                    @:privateAccess out28.pos = pos18 + 1;
                    b18[pos18] = 0;
                } else {
                    var out29: haxe.io.BytesBuffer;
                    out29 = __ctx.out;
                    if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                        (@:privateAccess out29.__expand(0));
                    }
                    var b19: hl.Bytes;
                    b19 = (@:privateAccess out29.b);
                    var pos19: Int;
                    pos19 = (@:privateAccess out29.pos);
                    @:privateAccess out29.pos = pos19 + 1;
                    b19[pos19] = 1;
                    var vExecAnimSpd: Float;
                    vExecAnimSpd = cast(v.execAnimSpd, Float);
                    var out30: haxe.io.BytesBuffer;
                    out30 = __ctx.out;
                    if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                        (@:privateAccess out30.__expand(0));
                    }
                    if ((@:privateAccess out30.pos) & 3 == 0) {
                        (@:privateAccess out30.b).setF32((@:privateAccess out30.pos), vExecAnimSpd);
                    } else {
                        var bytesAlignBuffer7: hl.Bytes;
                        bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer7.setF32(0, vExecAnimSpd);
                        ((@:privateAccess out30.b)).blit((@:privateAccess out30.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out30.pos += 4;
                }
            }
            if (fbits & 16 != 0) {
                var vFxId: String;
                vFxId = v.fxId;
                if (vFxId == null) {
                    var out31: haxe.io.BytesBuffer;
                    out31 = __ctx.out;
                    if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                        (@:privateAccess out31.__expand(0));
                    }
                    var b20: hl.Bytes;
                    b20 = (@:privateAccess out31.b);
                    var pos20: Int;
                    pos20 = (@:privateAccess out31.pos);
                    @:privateAccess out31.pos = pos20 + 1;
                    b20[pos20] = 0;
                } else {
                    var ofString4: haxe.io.Bytes;
                    ofString4 = haxe.io.Bytes.ofString(vFxId, null);
                    var var500: Int;
                    var500 = ofString4.length + 1;
                    if (var500 >= 0 && var500 < 128) {
                        var out32: haxe.io.BytesBuffer;
                        out32 = __ctx.out;
                        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                            (@:privateAccess out32.__expand(0));
                        }
                        var b21: hl.Bytes;
                        b21 = (@:privateAccess out32.b);
                        var pos21: Int;
                        pos21 = (@:privateAccess out32.pos);
                        @:privateAccess out32.pos = pos21 + 1;
                        b21[pos21] = var500;
                    } else {
                        var out33: haxe.io.BytesBuffer;
                        out33 = __ctx.out;
                        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                            (@:privateAccess out33.__expand(0));
                        }
                        var b22: hl.Bytes;
                        b22 = (@:privateAccess out33.b);
                        var pos22: Int;
                        pos22 = (@:privateAccess out33.pos);
                        @:privateAccess out33.pos = pos22 + 1;
                        b22[pos22] = 128;
                        var out34: haxe.io.BytesBuffer;
                        out34 = __ctx.out;
                        if ((@:privateAccess out34.size) < (@:privateAccess out34.pos) + 4) {
                            (@:privateAccess out34.__expand(0));
                        }
                        (@:privateAccess out34.b).setI32((@:privateAccess out34.pos), var500);
                        @:privateAccess out34.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString4.b), 0, ofString4.length));
                }
            }
            var vHitFrame: Int = v.hitFrame;
            if (vHitFrame >= 0 && vHitFrame < 128) {
                var out35: haxe.io.BytesBuffer;
                out35 = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                var b23: hl.Bytes;
                b23 = (@:privateAccess out35.b);
                var pos23: Int;
                pos23 = (@:privateAccess out35.pos);
                @:privateAccess out35.pos = pos23 + 1;
                b23[pos23] = vHitFrame;
            } else {
                var out36: haxe.io.BytesBuffer;
                out36 = __ctx.out;
                if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                    (@:privateAccess out36.__expand(0));
                }
                var b24: hl.Bytes;
                b24 = (@:privateAccess out36.b);
                var pos24: Int;
                pos24 = (@:privateAccess out36.pos);
                @:privateAccess out36.pos = pos24 + 1;
                b24[pos24] = 128;
                var out37: haxe.io.BytesBuffer;
                out37 = __ctx.out;
                if ((@:privateAccess out37.size) < (@:privateAccess out37.pos) + 4) {
                    (@:privateAccess out37.__expand(0));
                }
                (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), vHitFrame);
                @:privateAccess out37.pos += 4;
            }
            if (fbits & 32 != 0) {
                var vId: String;
                vId = v.id;
                if (vId == null) {
                    var out38: haxe.io.BytesBuffer;
                    out38 = __ctx.out;
                    if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                        (@:privateAccess out38.__expand(0));
                    }
                    var b25: hl.Bytes;
                    b25 = (@:privateAccess out38.b);
                    var pos25: Int;
                    pos25 = (@:privateAccess out38.pos);
                    @:privateAccess out38.pos = pos25 + 1;
                    b25[pos25] = 0;
                } else {
                    var ofString5: haxe.io.Bytes;
                    ofString5 = haxe.io.Bytes.ofString(vId, null);
                    var var583: Int;
                    var583 = ofString5.length + 1;
                    if (var583 >= 0 && var583 < 128) {
                        var out39: haxe.io.BytesBuffer;
                        out39 = __ctx.out;
                        if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                            (@:privateAccess out39.__expand(0));
                        }
                        var b26: hl.Bytes;
                        b26 = (@:privateAccess out39.b);
                        var pos26: Int;
                        pos26 = (@:privateAccess out39.pos);
                        @:privateAccess out39.pos = pos26 + 1;
                        b26[pos26] = var583;
                    } else {
                        var out40: haxe.io.BytesBuffer;
                        out40 = __ctx.out;
                        if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                            (@:privateAccess out40.__expand(0));
                        }
                        var b27: hl.Bytes;
                        b27 = (@:privateAccess out40.b);
                        var pos27: Int;
                        pos27 = (@:privateAccess out40.pos);
                        @:privateAccess out40.pos = pos27 + 1;
                        b27[pos27] = 128;
                        var out41: haxe.io.BytesBuffer;
                        out41 = __ctx.out;
                        if ((@:privateAccess out41.size) < (@:privateAccess out41.pos) + 4) {
                            (@:privateAccess out41.__expand(0));
                        }
                        (@:privateAccess out41.b).setI32((@:privateAccess out41.pos), var583);
                        @:privateAccess out41.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString5.b), 0, ofString5.length));
                }
            }
            var var619: Int = (v.ignoreGlobalCD ? 1 : 0);
            var out42: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out42.pos) == (@:privateAccess out42.size)) {
                (@:privateAccess out42.__expand(0));
            }
            var b28: hl.Bytes = (@:privateAccess out42.b);
            var pos28: Int = (@:privateAccess out42.pos);
            @:privateAccess out42.pos = pos28 + 1;
            b28[pos28] = var619;
            var vLockAiAfter: Float = v.lockAiAfter;
            var out43: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out43.size) < (@:privateAccess out43.pos) + 4) {
                (@:privateAccess out43.__expand(0));
            }
            if ((@:privateAccess out43.pos) & 3 == 0) {
                (@:privateAccess out43.b).setF32((@:privateAccess out43.pos), vLockAiAfter);
            } else {
                var bytesAlignBuffer8: hl.Bytes;
                bytesAlignBuffer8 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer8.setF32(0, vLockAiAfter);
                ((@:privateAccess out43.b)).blit((@:privateAccess out43.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out43.pos += 4;
            var var656: Int = (v.manual ? 1 : 0);
            var out44: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out44.pos) == (@:privateAccess out44.size)) {
                (@:privateAccess out44.__expand(0));
            }
            var b29: hl.Bytes = (@:privateAccess out44.b);
            var pos29: Int = (@:privateAccess out44.pos);
            @:privateAccess out44.pos = pos29 + 1;
            b29[pos29] = var656;
            if (fbits & 64 != 0) {
                __ctx.addDynamic(v.power);
            }
            if (fbits & 128 != 0) {
                var v1: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                v1 = v.props;
                if (v1 == null) {
                    var out45: haxe.io.BytesBuffer;
                    out45 = __ctx.out;
                    if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                        (@:privateAccess out45.__expand(0));
                    }
                    var b30: hl.Bytes;
                    b30 = (@:privateAccess out45.b);
                    var pos30: Int;
                    pos30 = (@:privateAccess out45.pos);
                    @:privateAccess out45.pos = pos30 + 1;
                    b30[pos30] = 0;
                } else {
                    var fbits1: Int;
                    fbits1 = 0;
                    if (v1.ang != null) {
                        fbits1 = fbits1 | 1;
                    }
                    if (v1.bump != null) {
                        fbits1 = fbits1 | 2;
                    }
                    if (v1.canCancelOtherSkills != null) {
                        fbits1 = fbits1 | 4;
                    }
                    if (v1.canTriggerThroughWall != null) {
                        fbits1 = fbits1 | 8;
                    }
                    if (v1.chance != null) {
                        fbits1 = fbits1 | 16;
                    }
                    if (v1.count != null) {
                        fbits1 = fbits1 | 32;
                    }
                    if (v1.delay != null) {
                        fbits1 = fbits1 | 64;
                    }
                    if (v1.distance != null) {
                        fbits1 = fbits1 | 128;
                    }
                    if (v1.dps != null) {
                        fbits1 = fbits1 | 256;
                    }
                    if (v1.duration != null) {
                        fbits1 = fbits1 | 512;
                    }
                    if (v1.duration2 != null) {
                        fbits1 = fbits1 | 1024;
                    }
                    if (v1.effectCD != null) {
                        fbits1 = fbits1 | 2048;
                    }
                    if (v1.frict != null) {
                        fbits1 = fbits1 | 4096;
                    }
                    if (v1.height != null) {
                        fbits1 = fbits1 | 8192;
                    }
                    if (v1.life != null) {
                        fbits1 = fbits1 | 16384;
                    }
                    if (v1.lock != null) {
                        fbits1 = fbits1 | 32768;
                    }
                    if (v1.max != null) {
                        fbits1 = fbits1 | 65536;
                    }
                    if (v1.mob != null) {
                        fbits1 = fbits1 | 131072;
                    }
                    if (v1.move != null) {
                        fbits1 = fbits1 | 262144;
                    }
                    if (v1.power2 != null) {
                        fbits1 = fbits1 | 524288;
                    }
                    if (v1.range != null) {
                        fbits1 = fbits1 | 1048576;
                    }
                    if (v1.speed != null) {
                        fbits1 = fbits1 | 2097152;
                    }
                    if (v1.stayDuration != null) {
                        fbits1 = fbits1 | 4194304;
                    }
                    if (v1.stunTime != null) {
                        fbits1 = fbits1 | 8388608;
                    }
                    if (v1.tick != null) {
                        fbits1 = fbits1 | 16777216;
                    }
                    if (v1.triggerDelay != null) {
                        fbits1 = fbits1 | 33554432;
                    }
                    if (v1.triggerDelay2 != null) {
                        fbits1 = fbits1 | 67108864;
                    }
                    if (v1.triggerDistance != null) {
                        fbits1 = fbits1 | 134217728;
                    }
                    if (v1.width != null) {
                        fbits1 = fbits1 | 268435456;
                    }
                    if (v1.x != null) {
                        fbits1 = fbits1 | 536870912;
                    }
                    if (v1.y != null) {
                        fbits1 = fbits1 | 1073741824;
                    }
                    var var773: Int;
                    var773 = fbits1 + 1;
                    if (fbits1 + 1 >= 0 && fbits1 + 1 < 128) {
                        var out46: haxe.io.BytesBuffer;
                        out46 = __ctx.out;
                        if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                            (@:privateAccess out46.__expand(0));
                        }
                        var b31: hl.Bytes;
                        b31 = (@:privateAccess out46.b);
                        var pos31: Int;
                        pos31 = (@:privateAccess out46.pos);
                        @:privateAccess out46.pos = pos31 + 1;
                        b31[pos31] = var773;
                    } else {
                        var out47: haxe.io.BytesBuffer;
                        out47 = __ctx.out;
                        if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                            (@:privateAccess out47.__expand(0));
                        }
                        var b32: hl.Bytes;
                        b32 = (@:privateAccess out47.b);
                        var pos32: Int;
                        pos32 = (@:privateAccess out47.pos);
                        @:privateAccess out47.pos = pos32 + 1;
                        b32[pos32] = 128;
                        var out48: haxe.io.BytesBuffer;
                        out48 = __ctx.out;
                        if ((@:privateAccess out48.size) < (@:privateAccess out48.pos) + 4) {
                            (@:privateAccess out48.__expand(0));
                        }
                        (@:privateAccess out48.b).setI32((@:privateAccess out48.pos), var773);
                        @:privateAccess out48.pos += 4;
                    }
                    if (fbits1 & 1 != 0) {
                        if (v1.ang == null) {
                            var out49: haxe.io.BytesBuffer;
                            out49 = __ctx.out;
                            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                (@:privateAccess out49.__expand(0));
                            }
                            var b33: hl.Bytes;
                            b33 = (@:privateAccess out49.b);
                            var pos33: Int;
                            pos33 = (@:privateAccess out49.pos);
                            @:privateAccess out49.pos = pos33 + 1;
                            b33[pos33] = 0;
                        } else {
                            var out50: haxe.io.BytesBuffer;
                            out50 = __ctx.out;
                            if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                (@:privateAccess out50.__expand(0));
                            }
                            var b34: hl.Bytes;
                            b34 = (@:privateAccess out50.b);
                            var pos34: Int;
                            pos34 = (@:privateAccess out50.pos);
                            @:privateAccess out50.pos = pos34 + 1;
                            b34[pos34] = 1;
                            var v1Ang: Float;
                            v1Ang = cast(v1.ang, Float);
                            var out51: haxe.io.BytesBuffer;
                            out51 = __ctx.out;
                            if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                                (@:privateAccess out51.__expand(0));
                            }
                            if ((@:privateAccess out51.pos) & 3 == 0) {
                                (@:privateAccess out51.b).setF32((@:privateAccess out51.pos), v1Ang);
                            } else {
                                var bytesAlignBuffer9: hl.Bytes;
                                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer9.setF32(0, v1Ang);
                                ((@:privateAccess out51.b)).blit((@:privateAccess out51.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out51.pos += 4;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        if (v1.bump == null) {
                            var out52: haxe.io.BytesBuffer;
                            out52 = __ctx.out;
                            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                                (@:privateAccess out52.__expand(0));
                            }
                            var b35: hl.Bytes;
                            b35 = (@:privateAccess out52.b);
                            var pos35: Int;
                            pos35 = (@:privateAccess out52.pos);
                            @:privateAccess out52.pos = pos35 + 1;
                            b35[pos35] = 0;
                        } else {
                            var out53: haxe.io.BytesBuffer;
                            out53 = __ctx.out;
                            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                (@:privateAccess out53.__expand(0));
                            }
                            var b36: hl.Bytes;
                            b36 = (@:privateAccess out53.b);
                            var pos36: Int;
                            pos36 = (@:privateAccess out53.pos);
                            @:privateAccess out53.pos = pos36 + 1;
                            b36[pos36] = 1;
                            var v1Bump: Float;
                            v1Bump = cast(v1.bump, Float);
                            var out54: haxe.io.BytesBuffer;
                            out54 = __ctx.out;
                            if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                                (@:privateAccess out54.__expand(0));
                            }
                            if ((@:privateAccess out54.pos) & 3 == 0) {
                                (@:privateAccess out54.b).setF32((@:privateAccess out54.pos), v1Bump);
                            } else {
                                var bytesAlignBuffer10: hl.Bytes;
                                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer10.setF32(0, v1Bump);
                                ((@:privateAccess out54.b)).blit((@:privateAccess out54.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out54.pos += 4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        if (v1.canCancelOtherSkills == null) {
                            var out55: haxe.io.BytesBuffer;
                            out55 = __ctx.out;
                            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                                (@:privateAccess out55.__expand(0));
                            }
                            var b37: hl.Bytes;
                            b37 = (@:privateAccess out55.b);
                            var pos37: Int;
                            pos37 = (@:privateAccess out55.pos);
                            @:privateAccess out55.pos = pos37 + 1;
                            b37[pos37] = 0;
                        } else {
                            var out56: haxe.io.BytesBuffer;
                            out56 = __ctx.out;
                            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                (@:privateAccess out56.__expand(0));
                            }
                            var b38: hl.Bytes;
                            b38 = (@:privateAccess out56.b);
                            var pos38: Int;
                            pos38 = (@:privateAccess out56.pos);
                            @:privateAccess out56.pos = pos38 + 1;
                            b38[pos38] = 1;
                            var var927: Int;
                            var927 = (cast(v1.canCancelOtherSkills, Bool) ? 1 : 0);
                            var out57: haxe.io.BytesBuffer;
                            out57 = __ctx.out;
                            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                (@:privateAccess out57.__expand(0));
                            }
                            var b39: hl.Bytes;
                            b39 = (@:privateAccess out57.b);
                            var pos39: Int;
                            pos39 = (@:privateAccess out57.pos);
                            @:privateAccess out57.pos = pos39 + 1;
                            b39[pos39] = var927;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        if (v1.canTriggerThroughWall == null) {
                            var out58: haxe.io.BytesBuffer;
                            out58 = __ctx.out;
                            if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                                (@:privateAccess out58.__expand(0));
                            }
                            var b40: hl.Bytes;
                            b40 = (@:privateAccess out58.b);
                            var pos40: Int;
                            pos40 = (@:privateAccess out58.pos);
                            @:privateAccess out58.pos = pos40 + 1;
                            b40[pos40] = 0;
                        } else {
                            var out59: haxe.io.BytesBuffer;
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            var b41: hl.Bytes;
                            b41 = (@:privateAccess out59.b);
                            var pos41: Int;
                            pos41 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos41 + 1;
                            b41[pos41] = 1;
                            var var960: Int;
                            var960 = (cast(v1.canTriggerThroughWall, Bool) ? 1 : 0);
                            var out60: haxe.io.BytesBuffer;
                            out60 = __ctx.out;
                            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                (@:privateAccess out60.__expand(0));
                            }
                            var b42: hl.Bytes;
                            b42 = (@:privateAccess out60.b);
                            var pos42: Int;
                            pos42 = (@:privateAccess out60.pos);
                            @:privateAccess out60.pos = pos42 + 1;
                            b42[pos42] = var960;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        if (v1.chance == null) {
                            var out61: haxe.io.BytesBuffer;
                            out61 = __ctx.out;
                            if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                                (@:privateAccess out61.__expand(0));
                            }
                            var b43: hl.Bytes;
                            b43 = (@:privateAccess out61.b);
                            var pos43: Int;
                            pos43 = (@:privateAccess out61.pos);
                            @:privateAccess out61.pos = pos43 + 1;
                            b43[pos43] = 0;
                        } else {
                            var out62: haxe.io.BytesBuffer;
                            out62 = __ctx.out;
                            if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                (@:privateAccess out62.__expand(0));
                            }
                            var b44: hl.Bytes;
                            b44 = (@:privateAccess out62.b);
                            var pos44: Int;
                            pos44 = (@:privateAccess out62.pos);
                            @:privateAccess out62.pos = pos44 + 1;
                            b44[pos44] = 1;
                            var v1Chance: Float;
                            v1Chance = cast(v1.chance, Float);
                            var out63: haxe.io.BytesBuffer;
                            out63 = __ctx.out;
                            if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                                (@:privateAccess out63.__expand(0));
                            }
                            if ((@:privateAccess out63.pos) & 3 == 0) {
                                (@:privateAccess out63.b).setF32((@:privateAccess out63.pos), v1Chance);
                            } else {
                                var bytesAlignBuffer11: hl.Bytes;
                                bytesAlignBuffer11 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer11.setF32(0, v1Chance);
                                ((@:privateAccess out63.b)).blit((@:privateAccess out63.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out63.pos += 4;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        if (v1.count == null) {
                            var out64: haxe.io.BytesBuffer;
                            out64 = __ctx.out;
                            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                (@:privateAccess out64.__expand(0));
                            }
                            var b45: hl.Bytes;
                            b45 = (@:privateAccess out64.b);
                            var pos45: Int;
                            pos45 = (@:privateAccess out64.pos);
                            @:privateAccess out64.pos = pos45 + 1;
                            b45[pos45] = 0;
                        } else {
                            var out65: haxe.io.BytesBuffer;
                            out65 = __ctx.out;
                            if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                (@:privateAccess out65.__expand(0));
                            }
                            var b46: hl.Bytes;
                            b46 = (@:privateAccess out65.b);
                            var pos46: Int;
                            pos46 = (@:privateAccess out65.pos);
                            @:privateAccess out65.pos = pos46 + 1;
                            b46[pos46] = 1;
                            var v1Count: Int;
                            v1Count = cast(v1.count, Int);
                            if (v1Count >= 0 && v1Count < 128) {
                                var out66: haxe.io.BytesBuffer;
                                out66 = __ctx.out;
                                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                                    (@:privateAccess out66.__expand(0));
                                }
                                var b47: hl.Bytes;
                                b47 = (@:privateAccess out66.b);
                                var pos47: Int;
                                pos47 = (@:privateAccess out66.pos);
                                @:privateAccess out66.pos = pos47 + 1;
                                b47[pos47] = v1Count;
                            } else {
                                var out67: haxe.io.BytesBuffer;
                                out67 = __ctx.out;
                                if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                                    (@:privateAccess out67.__expand(0));
                                }
                                var b48: hl.Bytes;
                                b48 = (@:privateAccess out67.b);
                                var pos48: Int;
                                pos48 = (@:privateAccess out67.pos);
                                @:privateAccess out67.pos = pos48 + 1;
                                b48[pos48] = 128;
                                var out68: haxe.io.BytesBuffer;
                                out68 = __ctx.out;
                                if ((@:privateAccess out68.size) < (@:privateAccess out68.pos) + 4) {
                                    (@:privateAccess out68.__expand(0));
                                }
                                (@:privateAccess out68.b).setI32((@:privateAccess out68.pos), v1Count);
                                @:privateAccess out68.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        if (v1.delay == null) {
                            var out69: haxe.io.BytesBuffer;
                            out69 = __ctx.out;
                            if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                                (@:privateAccess out69.__expand(0));
                            }
                            var b49: hl.Bytes;
                            b49 = (@:privateAccess out69.b);
                            var pos49: Int;
                            pos49 = (@:privateAccess out69.pos);
                            @:privateAccess out69.pos = pos49 + 1;
                            b49[pos49] = 0;
                        } else {
                            var out70: haxe.io.BytesBuffer;
                            out70 = __ctx.out;
                            if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                                (@:privateAccess out70.__expand(0));
                            }
                            var b50: hl.Bytes;
                            b50 = (@:privateAccess out70.b);
                            var pos50: Int;
                            pos50 = (@:privateAccess out70.pos);
                            @:privateAccess out70.pos = pos50 + 1;
                            b50[pos50] = 1;
                            var v1Delay: Float;
                            v1Delay = cast(v1.delay, Float);
                            var out71: haxe.io.BytesBuffer;
                            out71 = __ctx.out;
                            if ((@:privateAccess out71.size) < (@:privateAccess out71.pos) + 4) {
                                (@:privateAccess out71.__expand(0));
                            }
                            if ((@:privateAccess out71.pos) & 3 == 0) {
                                (@:privateAccess out71.b).setF32((@:privateAccess out71.pos), v1Delay);
                            } else {
                                var bytesAlignBuffer12: hl.Bytes;
                                bytesAlignBuffer12 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer12.setF32(0, v1Delay);
                                ((@:privateAccess out71.b)).blit((@:privateAccess out71.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out71.pos += 4;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        if (v1.distance == null) {
                            var out72: haxe.io.BytesBuffer;
                            out72 = __ctx.out;
                            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                                (@:privateAccess out72.__expand(0));
                            }
                            var b51: hl.Bytes;
                            b51 = (@:privateAccess out72.b);
                            var pos51: Int;
                            pos51 = (@:privateAccess out72.pos);
                            @:privateAccess out72.pos = pos51 + 1;
                            b51[pos51] = 0;
                        } else {
                            var out73: haxe.io.BytesBuffer;
                            out73 = __ctx.out;
                            if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                                (@:privateAccess out73.__expand(0));
                            }
                            var b52: hl.Bytes;
                            b52 = (@:privateAccess out73.b);
                            var pos52: Int;
                            pos52 = (@:privateAccess out73.pos);
                            @:privateAccess out73.pos = pos52 + 1;
                            b52[pos52] = 1;
                            var v1Distance: Float;
                            v1Distance = cast(v1.distance, Float);
                            var out74: haxe.io.BytesBuffer;
                            out74 = __ctx.out;
                            if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                                (@:privateAccess out74.__expand(0));
                            }
                            if ((@:privateAccess out74.pos) & 3 == 0) {
                                (@:privateAccess out74.b).setF32((@:privateAccess out74.pos), v1Distance);
                            } else {
                                var bytesAlignBuffer13: hl.Bytes;
                                bytesAlignBuffer13 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer13.setF32(0, v1Distance);
                                ((@:privateAccess out74.b)).blit((@:privateAccess out74.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out74.pos += 4;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        if (v1.dps == null) {
                            var out75: haxe.io.BytesBuffer;
                            out75 = __ctx.out;
                            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                                (@:privateAccess out75.__expand(0));
                            }
                            var b53: hl.Bytes;
                            b53 = (@:privateAccess out75.b);
                            var pos53: Int;
                            pos53 = (@:privateAccess out75.pos);
                            @:privateAccess out75.pos = pos53 + 1;
                            b53[pos53] = 0;
                        } else {
                            var out76: haxe.io.BytesBuffer;
                            out76 = __ctx.out;
                            if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                                (@:privateAccess out76.__expand(0));
                            }
                            var b54: hl.Bytes;
                            b54 = (@:privateAccess out76.b);
                            var pos54: Int;
                            pos54 = (@:privateAccess out76.pos);
                            @:privateAccess out76.pos = pos54 + 1;
                            b54[pos54] = 1;
                            var v1Dps: Int;
                            v1Dps = cast(v1.dps, Int);
                            if (v1Dps >= 0 && v1Dps < 128) {
                                var out77: haxe.io.BytesBuffer;
                                out77 = __ctx.out;
                                if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                                    (@:privateAccess out77.__expand(0));
                                }
                                var b55: hl.Bytes;
                                b55 = (@:privateAccess out77.b);
                                var pos55: Int;
                                pos55 = (@:privateAccess out77.pos);
                                @:privateAccess out77.pos = pos55 + 1;
                                b55[pos55] = v1Dps;
                            } else {
                                var out78: haxe.io.BytesBuffer;
                                out78 = __ctx.out;
                                if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                    (@:privateAccess out78.__expand(0));
                                }
                                var b56: hl.Bytes;
                                b56 = (@:privateAccess out78.b);
                                var pos56: Int;
                                pos56 = (@:privateAccess out78.pos);
                                @:privateAccess out78.pos = pos56 + 1;
                                b56[pos56] = 128;
                                var out79: haxe.io.BytesBuffer;
                                out79 = __ctx.out;
                                if ((@:privateAccess out79.size) < (@:privateAccess out79.pos) + 4) {
                                    (@:privateAccess out79.__expand(0));
                                }
                                (@:privateAccess out79.b).setI32((@:privateAccess out79.pos), v1Dps);
                                @:privateAccess out79.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        if (v1.duration == null) {
                            var out80: haxe.io.BytesBuffer;
                            out80 = __ctx.out;
                            if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                                (@:privateAccess out80.__expand(0));
                            }
                            var b57: hl.Bytes;
                            b57 = (@:privateAccess out80.b);
                            var pos57: Int;
                            pos57 = (@:privateAccess out80.pos);
                            @:privateAccess out80.pos = pos57 + 1;
                            b57[pos57] = 0;
                        } else {
                            var out81: haxe.io.BytesBuffer;
                            out81 = __ctx.out;
                            if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                                (@:privateAccess out81.__expand(0));
                            }
                            var b58: hl.Bytes;
                            b58 = (@:privateAccess out81.b);
                            var pos58: Int;
                            pos58 = (@:privateAccess out81.pos);
                            @:privateAccess out81.pos = pos58 + 1;
                            b58[pos58] = 1;
                            var v1Duration: Float;
                            v1Duration = cast(v1.duration, Float);
                            var out82: haxe.io.BytesBuffer;
                            out82 = __ctx.out;
                            if ((@:privateAccess out82.size) < (@:privateAccess out82.pos) + 4) {
                                (@:privateAccess out82.__expand(0));
                            }
                            if ((@:privateAccess out82.pos) & 3 == 0) {
                                (@:privateAccess out82.b).setF32((@:privateAccess out82.pos), v1Duration);
                            } else {
                                var bytesAlignBuffer14: hl.Bytes;
                                bytesAlignBuffer14 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer14.setF32(0, v1Duration);
                                ((@:privateAccess out82.b)).blit((@:privateAccess out82.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out82.pos += 4;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        if (v1.duration2 == null) {
                            var out83: haxe.io.BytesBuffer;
                            out83 = __ctx.out;
                            if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                                (@:privateAccess out83.__expand(0));
                            }
                            var b59: hl.Bytes;
                            b59 = (@:privateAccess out83.b);
                            var pos59: Int;
                            pos59 = (@:privateAccess out83.pos);
                            @:privateAccess out83.pos = pos59 + 1;
                            b59[pos59] = 0;
                        } else {
                            var out84: haxe.io.BytesBuffer;
                            out84 = __ctx.out;
                            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                (@:privateAccess out84.__expand(0));
                            }
                            var b60: hl.Bytes;
                            b60 = (@:privateAccess out84.b);
                            var pos60: Int;
                            pos60 = (@:privateAccess out84.pos);
                            @:privateAccess out84.pos = pos60 + 1;
                            b60[pos60] = 1;
                            var v1Duration2: Float;
                            v1Duration2 = cast(v1.duration2, Float);
                            var out85: haxe.io.BytesBuffer;
                            out85 = __ctx.out;
                            if ((@:privateAccess out85.size) < (@:privateAccess out85.pos) + 4) {
                                (@:privateAccess out85.__expand(0));
                            }
                            if ((@:privateAccess out85.pos) & 3 == 0) {
                                (@:privateAccess out85.b).setF32((@:privateAccess out85.pos), v1Duration2);
                            } else {
                                var bytesAlignBuffer15: hl.Bytes;
                                bytesAlignBuffer15 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer15.setF32(0, v1Duration2);
                                ((@:privateAccess out85.b)).blit((@:privateAccess out85.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out85.pos += 4;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        if (v1.effectCD == null) {
                            var out86: haxe.io.BytesBuffer;
                            out86 = __ctx.out;
                            if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                                (@:privateAccess out86.__expand(0));
                            }
                            var b61: hl.Bytes;
                            b61 = (@:privateAccess out86.b);
                            var pos61: Int;
                            pos61 = (@:privateAccess out86.pos);
                            @:privateAccess out86.pos = pos61 + 1;
                            b61[pos61] = 0;
                        } else {
                            var out87: haxe.io.BytesBuffer;
                            out87 = __ctx.out;
                            if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                                (@:privateAccess out87.__expand(0));
                            }
                            var b62: hl.Bytes;
                            b62 = (@:privateAccess out87.b);
                            var pos62: Int;
                            pos62 = (@:privateAccess out87.pos);
                            @:privateAccess out87.pos = pos62 + 1;
                            b62[pos62] = 1;
                            var v1EffectCD: Float;
                            v1EffectCD = cast(v1.effectCD, Float);
                            var out88: haxe.io.BytesBuffer;
                            out88 = __ctx.out;
                            if ((@:privateAccess out88.size) < (@:privateAccess out88.pos) + 4) {
                                (@:privateAccess out88.__expand(0));
                            }
                            if ((@:privateAccess out88.pos) & 3 == 0) {
                                (@:privateAccess out88.b).setF32((@:privateAccess out88.pos), v1EffectCD);
                            } else {
                                var bytesAlignBuffer16: hl.Bytes;
                                bytesAlignBuffer16 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer16.setF32(0, v1EffectCD);
                                ((@:privateAccess out88.b)).blit((@:privateAccess out88.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out88.pos += 4;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        if (v1.frict == null) {
                            var out89: haxe.io.BytesBuffer;
                            out89 = __ctx.out;
                            if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                                (@:privateAccess out89.__expand(0));
                            }
                            var b63: hl.Bytes;
                            b63 = (@:privateAccess out89.b);
                            var pos63: Int;
                            pos63 = (@:privateAccess out89.pos);
                            @:privateAccess out89.pos = pos63 + 1;
                            b63[pos63] = 0;
                        } else {
                            var out90: haxe.io.BytesBuffer;
                            out90 = __ctx.out;
                            if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                                (@:privateAccess out90.__expand(0));
                            }
                            var b64: hl.Bytes;
                            b64 = (@:privateAccess out90.b);
                            var pos64: Int;
                            pos64 = (@:privateAccess out90.pos);
                            @:privateAccess out90.pos = pos64 + 1;
                            b64[pos64] = 1;
                            var v1Frict: Float;
                            v1Frict = cast(v1.frict, Float);
                            var out91: haxe.io.BytesBuffer;
                            out91 = __ctx.out;
                            if ((@:privateAccess out91.size) < (@:privateAccess out91.pos) + 4) {
                                (@:privateAccess out91.__expand(0));
                            }
                            if ((@:privateAccess out91.pos) & 3 == 0) {
                                (@:privateAccess out91.b).setF32((@:privateAccess out91.pos), v1Frict);
                            } else {
                                var bytesAlignBuffer17: hl.Bytes;
                                bytesAlignBuffer17 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer17.setF32(0, v1Frict);
                                ((@:privateAccess out91.b)).blit((@:privateAccess out91.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out91.pos += 4;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        if (v1.height == null) {
                            var out92: haxe.io.BytesBuffer;
                            out92 = __ctx.out;
                            if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                                (@:privateAccess out92.__expand(0));
                            }
                            var b65: hl.Bytes;
                            b65 = (@:privateAccess out92.b);
                            var pos65: Int;
                            pos65 = (@:privateAccess out92.pos);
                            @:privateAccess out92.pos = pos65 + 1;
                            b65[pos65] = 0;
                        } else {
                            var out93: haxe.io.BytesBuffer;
                            out93 = __ctx.out;
                            if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                                (@:privateAccess out93.__expand(0));
                            }
                            var b66: hl.Bytes;
                            b66 = (@:privateAccess out93.b);
                            var pos66: Int;
                            pos66 = (@:privateAccess out93.pos);
                            @:privateAccess out93.pos = pos66 + 1;
                            b66[pos66] = 1;
                            var v1Height: Float;
                            v1Height = cast(v1.height, Float);
                            var out94: haxe.io.BytesBuffer;
                            out94 = __ctx.out;
                            if ((@:privateAccess out94.size) < (@:privateAccess out94.pos) + 4) {
                                (@:privateAccess out94.__expand(0));
                            }
                            if ((@:privateAccess out94.pos) & 3 == 0) {
                                (@:privateAccess out94.b).setF32((@:privateAccess out94.pos), v1Height);
                            } else {
                                var bytesAlignBuffer18: hl.Bytes;
                                bytesAlignBuffer18 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer18.setF32(0, v1Height);
                                ((@:privateAccess out94.b)).blit((@:privateAccess out94.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out94.pos += 4;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        if (v1.life == null) {
                            var out95: haxe.io.BytesBuffer;
                            out95 = __ctx.out;
                            if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                                (@:privateAccess out95.__expand(0));
                            }
                            var b67: hl.Bytes;
                            b67 = (@:privateAccess out95.b);
                            var pos67: Int;
                            pos67 = (@:privateAccess out95.pos);
                            @:privateAccess out95.pos = pos67 + 1;
                            b67[pos67] = 0;
                        } else {
                            var out96: haxe.io.BytesBuffer;
                            out96 = __ctx.out;
                            if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                (@:privateAccess out96.__expand(0));
                            }
                            var b68: hl.Bytes;
                            b68 = (@:privateAccess out96.b);
                            var pos68: Int;
                            pos68 = (@:privateAccess out96.pos);
                            @:privateAccess out96.pos = pos68 + 1;
                            b68[pos68] = 1;
                            var v1Life: Float;
                            v1Life = cast(v1.life, Float);
                            var out97: haxe.io.BytesBuffer;
                            out97 = __ctx.out;
                            if ((@:privateAccess out97.size) < (@:privateAccess out97.pos) + 4) {
                                (@:privateAccess out97.__expand(0));
                            }
                            if ((@:privateAccess out97.pos) & 3 == 0) {
                                (@:privateAccess out97.b).setF32((@:privateAccess out97.pos), v1Life);
                            } else {
                                var bytesAlignBuffer19: hl.Bytes;
                                bytesAlignBuffer19 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer19.setF32(0, v1Life);
                                ((@:privateAccess out97.b)).blit((@:privateAccess out97.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out97.pos += 4;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        if (v1.lock == null) {
                            var out98: haxe.io.BytesBuffer;
                            out98 = __ctx.out;
                            if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                                (@:privateAccess out98.__expand(0));
                            }
                            var b69: hl.Bytes;
                            b69 = (@:privateAccess out98.b);
                            var pos69: Int;
                            pos69 = (@:privateAccess out98.pos);
                            @:privateAccess out98.pos = pos69 + 1;
                            b69[pos69] = 0;
                        } else {
                            var out99: haxe.io.BytesBuffer;
                            out99 = __ctx.out;
                            if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                (@:privateAccess out99.__expand(0));
                            }
                            var b70: hl.Bytes;
                            b70 = (@:privateAccess out99.b);
                            var pos70: Int;
                            pos70 = (@:privateAccess out99.pos);
                            @:privateAccess out99.pos = pos70 + 1;
                            b70[pos70] = 1;
                            var v1Lock: Float;
                            v1Lock = cast(v1.lock, Float);
                            var out100: haxe.io.BytesBuffer;
                            out100 = __ctx.out;
                            if ((@:privateAccess out100.size) < (@:privateAccess out100.pos) + 4) {
                                (@:privateAccess out100.__expand(0));
                            }
                            if ((@:privateAccess out100.pos) & 3 == 0) {
                                (@:privateAccess out100.b).setF32((@:privateAccess out100.pos), v1Lock);
                            } else {
                                var bytesAlignBuffer20: hl.Bytes;
                                bytesAlignBuffer20 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer20.setF32(0, v1Lock);
                                ((@:privateAccess out100.b)).blit((@:privateAccess out100.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out100.pos += 4;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        if (v1.max == null) {
                            var out101: haxe.io.BytesBuffer;
                            out101 = __ctx.out;
                            if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                (@:privateAccess out101.__expand(0));
                            }
                            var b71: hl.Bytes;
                            b71 = (@:privateAccess out101.b);
                            var pos71: Int;
                            pos71 = (@:privateAccess out101.pos);
                            @:privateAccess out101.pos = pos71 + 1;
                            b71[pos71] = 0;
                        } else {
                            var out102: haxe.io.BytesBuffer;
                            out102 = __ctx.out;
                            if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                                (@:privateAccess out102.__expand(0));
                            }
                            var b72: hl.Bytes;
                            b72 = (@:privateAccess out102.b);
                            var pos72: Int;
                            pos72 = (@:privateAccess out102.pos);
                            @:privateAccess out102.pos = pos72 + 1;
                            b72[pos72] = 1;
                            var v1Max: Int;
                            v1Max = cast(v1.max, Int);
                            if (v1Max >= 0 && v1Max < 128) {
                                var out103: haxe.io.BytesBuffer;
                                out103 = __ctx.out;
                                if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                                    (@:privateAccess out103.__expand(0));
                                }
                                var b73: hl.Bytes;
                                b73 = (@:privateAccess out103.b);
                                var pos73: Int;
                                pos73 = (@:privateAccess out103.pos);
                                @:privateAccess out103.pos = pos73 + 1;
                                b73[pos73] = v1Max;
                            } else {
                                var out104: haxe.io.BytesBuffer;
                                out104 = __ctx.out;
                                if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                                    (@:privateAccess out104.__expand(0));
                                }
                                var b74: hl.Bytes;
                                b74 = (@:privateAccess out104.b);
                                var pos74: Int;
                                pos74 = (@:privateAccess out104.pos);
                                @:privateAccess out104.pos = pos74 + 1;
                                b74[pos74] = 128;
                                var out105: haxe.io.BytesBuffer;
                                out105 = __ctx.out;
                                if ((@:privateAccess out105.size) < (@:privateAccess out105.pos) + 4) {
                                    (@:privateAccess out105.__expand(0));
                                }
                                (@:privateAccess out105.b).setI32((@:privateAccess out105.pos), v1Max);
                                @:privateAccess out105.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        var v1Mob: String;
                        v1Mob = v1.mob;
                        if (v1Mob == null) {
                            var out106: haxe.io.BytesBuffer;
                            out106 = __ctx.out;
                            if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                                (@:privateAccess out106.__expand(0));
                            }
                            var b75: hl.Bytes;
                            b75 = (@:privateAccess out106.b);
                            var pos75: Int;
                            pos75 = (@:privateAccess out106.pos);
                            @:privateAccess out106.pos = pos75 + 1;
                            b75[pos75] = 0;
                        } else {
                            var ofString6: haxe.io.Bytes;
                            ofString6 = haxe.io.Bytes.ofString(v1Mob, null);
                            var var1648: Int;
                            var1648 = ofString6.length + 1;
                            if (var1648 >= 0 && var1648 < 128) {
                                var out107: haxe.io.BytesBuffer;
                                out107 = __ctx.out;
                                if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                                    (@:privateAccess out107.__expand(0));
                                }
                                var b76: hl.Bytes;
                                b76 = (@:privateAccess out107.b);
                                var pos76: Int;
                                pos76 = (@:privateAccess out107.pos);
                                @:privateAccess out107.pos = pos76 + 1;
                                b76[pos76] = var1648;
                            } else {
                                var out108: haxe.io.BytesBuffer;
                                out108 = __ctx.out;
                                if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                    (@:privateAccess out108.__expand(0));
                                }
                                var b77: hl.Bytes;
                                b77 = (@:privateAccess out108.b);
                                var pos77: Int;
                                pos77 = (@:privateAccess out108.pos);
                                @:privateAccess out108.pos = pos77 + 1;
                                b77[pos77] = 128;
                                var out109: haxe.io.BytesBuffer;
                                out109 = __ctx.out;
                                if ((@:privateAccess out109.size) < (@:privateAccess out109.pos) + 4) {
                                    (@:privateAccess out109.__expand(0));
                                }
                                (@:privateAccess out109.b).setI32((@:privateAccess out109.pos), var1648);
                                @:privateAccess out109.pos += 4;
                            }
                            (@:privateAccess __ctx.out.__add((@:privateAccess ofString6.b), 0, ofString6.length));
                        }
                    }
                    if (fbits1 & 262144 != 0) {
                        if (v1.move == null) {
                            var out110: haxe.io.BytesBuffer;
                            out110 = __ctx.out;
                            if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                                (@:privateAccess out110.__expand(0));
                            }
                            var b78: hl.Bytes;
                            b78 = (@:privateAccess out110.b);
                            var pos78: Int;
                            pos78 = (@:privateAccess out110.pos);
                            @:privateAccess out110.pos = pos78 + 1;
                            b78[pos78] = 0;
                        } else {
                            var out111: haxe.io.BytesBuffer;
                            out111 = __ctx.out;
                            if ((@:privateAccess out111.pos) == (@:privateAccess out111.size)) {
                                (@:privateAccess out111.__expand(0));
                            }
                            var b79: hl.Bytes;
                            b79 = (@:privateAccess out111.b);
                            var pos79: Int;
                            pos79 = (@:privateAccess out111.pos);
                            @:privateAccess out111.pos = pos79 + 1;
                            b79[pos79] = 1;
                            var v1Move: Float;
                            v1Move = cast(v1.move, Float);
                            var out112: haxe.io.BytesBuffer;
                            out112 = __ctx.out;
                            if ((@:privateAccess out112.size) < (@:privateAccess out112.pos) + 4) {
                                (@:privateAccess out112.__expand(0));
                            }
                            if ((@:privateAccess out112.pos) & 3 == 0) {
                                (@:privateAccess out112.b).setF32((@:privateAccess out112.pos), v1Move);
                            } else {
                                var bytesAlignBuffer21: hl.Bytes;
                                bytesAlignBuffer21 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer21.setF32(0, v1Move);
                                ((@:privateAccess out112.b)).blit((@:privateAccess out112.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out112.pos += 4;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        __ctx.addDynamic(v1.power2);
                    }
                    if (fbits1 & 1048576 != 0) {
                        if (v1.range == null) {
                            var out113: haxe.io.BytesBuffer;
                            out113 = __ctx.out;
                            if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                (@:privateAccess out113.__expand(0));
                            }
                            var b80: hl.Bytes;
                            b80 = (@:privateAccess out113.b);
                            var pos80: Int;
                            pos80 = (@:privateAccess out113.pos);
                            @:privateAccess out113.pos = pos80 + 1;
                            b80[pos80] = 0;
                        } else {
                            var out114: haxe.io.BytesBuffer;
                            out114 = __ctx.out;
                            if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                                (@:privateAccess out114.__expand(0));
                            }
                            var b81: hl.Bytes;
                            b81 = (@:privateAccess out114.b);
                            var pos81: Int;
                            pos81 = (@:privateAccess out114.pos);
                            @:privateAccess out114.pos = pos81 + 1;
                            b81[pos81] = 1;
                            var v1Range: Int;
                            v1Range = cast(v1.range, Int);
                            if (v1Range >= 0 && v1Range < 128) {
                                var out115: haxe.io.BytesBuffer;
                                out115 = __ctx.out;
                                if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                                    (@:privateAccess out115.__expand(0));
                                }
                                var b82: hl.Bytes;
                                b82 = (@:privateAccess out115.b);
                                var pos82: Int;
                                pos82 = (@:privateAccess out115.pos);
                                @:privateAccess out115.pos = pos82 + 1;
                                b82[pos82] = v1Range;
                            } else {
                                var out116: haxe.io.BytesBuffer;
                                out116 = __ctx.out;
                                if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                                    (@:privateAccess out116.__expand(0));
                                }
                                var b83: hl.Bytes;
                                b83 = (@:privateAccess out116.b);
                                var pos83: Int;
                                pos83 = (@:privateAccess out116.pos);
                                @:privateAccess out116.pos = pos83 + 1;
                                b83[pos83] = 128;
                                var out117: haxe.io.BytesBuffer;
                                out117 = __ctx.out;
                                if ((@:privateAccess out117.size) < (@:privateAccess out117.pos) + 4) {
                                    (@:privateAccess out117.__expand(0));
                                }
                                (@:privateAccess out117.b).setI32((@:privateAccess out117.pos), v1Range);
                                @:privateAccess out117.pos += 4;
                            }
                        }
                    }
                    if (fbits1 & 2097152 != 0) {
                        if (v1.speed == null) {
                            var out118: haxe.io.BytesBuffer;
                            out118 = __ctx.out;
                            if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                                (@:privateAccess out118.__expand(0));
                            }
                            var b84: hl.Bytes;
                            b84 = (@:privateAccess out118.b);
                            var pos84: Int;
                            pos84 = (@:privateAccess out118.pos);
                            @:privateAccess out118.pos = pos84 + 1;
                            b84[pos84] = 0;
                        } else {
                            var out119: haxe.io.BytesBuffer;
                            out119 = __ctx.out;
                            if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                (@:privateAccess out119.__expand(0));
                            }
                            var b85: hl.Bytes;
                            b85 = (@:privateAccess out119.b);
                            var pos85: Int;
                            pos85 = (@:privateAccess out119.pos);
                            @:privateAccess out119.pos = pos85 + 1;
                            b85[pos85] = 1;
                            var v1Speed: Float;
                            v1Speed = cast(v1.speed, Float);
                            var out120: haxe.io.BytesBuffer;
                            out120 = __ctx.out;
                            if ((@:privateAccess out120.size) < (@:privateAccess out120.pos) + 4) {
                                (@:privateAccess out120.__expand(0));
                            }
                            if ((@:privateAccess out120.pos) & 3 == 0) {
                                (@:privateAccess out120.b).setF32((@:privateAccess out120.pos), v1Speed);
                            } else {
                                var bytesAlignBuffer22: hl.Bytes;
                                bytesAlignBuffer22 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer22.setF32(0, v1Speed);
                                ((@:privateAccess out120.b)).blit((@:privateAccess out120.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out120.pos += 4;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        if (v1.stayDuration == null) {
                            var out121: haxe.io.BytesBuffer;
                            out121 = __ctx.out;
                            if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                                (@:privateAccess out121.__expand(0));
                            }
                            var b86: hl.Bytes;
                            b86 = (@:privateAccess out121.b);
                            var pos86: Int;
                            pos86 = (@:privateAccess out121.pos);
                            @:privateAccess out121.pos = pos86 + 1;
                            b86[pos86] = 0;
                        } else {
                            var out122: haxe.io.BytesBuffer;
                            out122 = __ctx.out;
                            if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                                (@:privateAccess out122.__expand(0));
                            }
                            var b87: hl.Bytes;
                            b87 = (@:privateAccess out122.b);
                            var pos87: Int;
                            pos87 = (@:privateAccess out122.pos);
                            @:privateAccess out122.pos = pos87 + 1;
                            b87[pos87] = 1;
                            var v1StayDuration: Float;
                            v1StayDuration = cast(v1.stayDuration, Float);
                            var out123: haxe.io.BytesBuffer;
                            out123 = __ctx.out;
                            if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
                                (@:privateAccess out123.__expand(0));
                            }
                            if ((@:privateAccess out123.pos) & 3 == 0) {
                                (@:privateAccess out123.b).setF32((@:privateAccess out123.pos), v1StayDuration);
                            } else {
                                var bytesAlignBuffer23: hl.Bytes;
                                bytesAlignBuffer23 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer23.setF32(0, v1StayDuration);
                                ((@:privateAccess out123.b)).blit((@:privateAccess out123.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out123.pos += 4;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        if (v1.stunTime == null) {
                            var out124: haxe.io.BytesBuffer;
                            out124 = __ctx.out;
                            if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                                (@:privateAccess out124.__expand(0));
                            }
                            var b88: hl.Bytes;
                            b88 = (@:privateAccess out124.b);
                            var pos88: Int;
                            pos88 = (@:privateAccess out124.pos);
                            @:privateAccess out124.pos = pos88 + 1;
                            b88[pos88] = 0;
                        } else {
                            var out125: haxe.io.BytesBuffer;
                            out125 = __ctx.out;
                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                (@:privateAccess out125.__expand(0));
                            }
                            var b89: hl.Bytes;
                            b89 = (@:privateAccess out125.b);
                            var pos89: Int;
                            pos89 = (@:privateAccess out125.pos);
                            @:privateAccess out125.pos = pos89 + 1;
                            b89[pos89] = 1;
                            var v1StunTime: Float;
                            v1StunTime = cast(v1.stunTime, Float);
                            var out126: haxe.io.BytesBuffer;
                            out126 = __ctx.out;
                            if ((@:privateAccess out126.size) < (@:privateAccess out126.pos) + 4) {
                                (@:privateAccess out126.__expand(0));
                            }
                            if ((@:privateAccess out126.pos) & 3 == 0) {
                                (@:privateAccess out126.b).setF32((@:privateAccess out126.pos), v1StunTime);
                            } else {
                                var bytesAlignBuffer24: hl.Bytes;
                                bytesAlignBuffer24 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer24.setF32(0, v1StunTime);
                                ((@:privateAccess out126.b)).blit((@:privateAccess out126.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out126.pos += 4;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        if (v1.tick == null) {
                            var out127: haxe.io.BytesBuffer;
                            out127 = __ctx.out;
                            if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                                (@:privateAccess out127.__expand(0));
                            }
                            var b90: hl.Bytes;
                            b90 = (@:privateAccess out127.b);
                            var pos90: Int;
                            pos90 = (@:privateAccess out127.pos);
                            @:privateAccess out127.pos = pos90 + 1;
                            b90[pos90] = 0;
                        } else {
                            var out128: haxe.io.BytesBuffer;
                            out128 = __ctx.out;
                            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                (@:privateAccess out128.__expand(0));
                            }
                            var b91: hl.Bytes;
                            b91 = (@:privateAccess out128.b);
                            var pos91: Int;
                            pos91 = (@:privateAccess out128.pos);
                            @:privateAccess out128.pos = pos91 + 1;
                            b91[pos91] = 1;
                            var v1Tick: Float;
                            v1Tick = cast(v1.tick, Float);
                            var out129: haxe.io.BytesBuffer;
                            out129 = __ctx.out;
                            if ((@:privateAccess out129.size) < (@:privateAccess out129.pos) + 4) {
                                (@:privateAccess out129.__expand(0));
                            }
                            if ((@:privateAccess out129.pos) & 3 == 0) {
                                (@:privateAccess out129.b).setF32((@:privateAccess out129.pos), v1Tick);
                            } else {
                                var bytesAlignBuffer25: hl.Bytes;
                                bytesAlignBuffer25 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer25.setF32(0, v1Tick);
                                ((@:privateAccess out129.b)).blit((@:privateAccess out129.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out129.pos += 4;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        if (v1.triggerDelay == null) {
                            var out130: haxe.io.BytesBuffer;
                            out130 = __ctx.out;
                            if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                                (@:privateAccess out130.__expand(0));
                            }
                            var b92: hl.Bytes;
                            b92 = (@:privateAccess out130.b);
                            var pos92: Int;
                            pos92 = (@:privateAccess out130.pos);
                            @:privateAccess out130.pos = pos92 + 1;
                            b92[pos92] = 0;
                        } else {
                            var out131: haxe.io.BytesBuffer;
                            out131 = __ctx.out;
                            if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                                (@:privateAccess out131.__expand(0));
                            }
                            var b93: hl.Bytes;
                            b93 = (@:privateAccess out131.b);
                            var pos93: Int;
                            pos93 = (@:privateAccess out131.pos);
                            @:privateAccess out131.pos = pos93 + 1;
                            b93[pos93] = 1;
                            var v1TriggerDelay: Float;
                            v1TriggerDelay = cast(v1.triggerDelay, Float);
                            var out132: haxe.io.BytesBuffer;
                            out132 = __ctx.out;
                            if ((@:privateAccess out132.size) < (@:privateAccess out132.pos) + 4) {
                                (@:privateAccess out132.__expand(0));
                            }
                            if ((@:privateAccess out132.pos) & 3 == 0) {
                                (@:privateAccess out132.b).setF32((@:privateAccess out132.pos), v1TriggerDelay);
                            } else {
                                var bytesAlignBuffer26: hl.Bytes;
                                bytesAlignBuffer26 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer26.setF32(0, v1TriggerDelay);
                                ((@:privateAccess out132.b)).blit((@:privateAccess out132.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out132.pos += 4;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        if (v1.triggerDelay2 == null) {
                            var out133: haxe.io.BytesBuffer;
                            out133 = __ctx.out;
                            if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                                (@:privateAccess out133.__expand(0));
                            }
                            var b94: hl.Bytes;
                            b94 = (@:privateAccess out133.b);
                            var pos94: Int;
                            pos94 = (@:privateAccess out133.pos);
                            @:privateAccess out133.pos = pos94 + 1;
                            b94[pos94] = 0;
                        } else {
                            var out134: haxe.io.BytesBuffer;
                            out134 = __ctx.out;
                            if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                (@:privateAccess out134.__expand(0));
                            }
                            var b95: hl.Bytes;
                            b95 = (@:privateAccess out134.b);
                            var pos95: Int;
                            pos95 = (@:privateAccess out134.pos);
                            @:privateAccess out134.pos = pos95 + 1;
                            b95[pos95] = 1;
                            var v1TriggerDelay2: Float;
                            v1TriggerDelay2 = cast(v1.triggerDelay2, Float);
                            var out135: haxe.io.BytesBuffer;
                            out135 = __ctx.out;
                            if ((@:privateAccess out135.size) < (@:privateAccess out135.pos) + 4) {
                                (@:privateAccess out135.__expand(0));
                            }
                            if ((@:privateAccess out135.pos) & 3 == 0) {
                                (@:privateAccess out135.b).setF32((@:privateAccess out135.pos), v1TriggerDelay2);
                            } else {
                                var bytesAlignBuffer27: hl.Bytes;
                                bytesAlignBuffer27 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer27.setF32(0, v1TriggerDelay2);
                                ((@:privateAccess out135.b)).blit((@:privateAccess out135.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out135.pos += 4;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        if (v1.triggerDistance == null) {
                            var out136: haxe.io.BytesBuffer;
                            out136 = __ctx.out;
                            if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                                (@:privateAccess out136.__expand(0));
                            }
                            var b96: hl.Bytes;
                            b96 = (@:privateAccess out136.b);
                            var pos96: Int;
                            pos96 = (@:privateAccess out136.pos);
                            @:privateAccess out136.pos = pos96 + 1;
                            b96[pos96] = 0;
                        } else {
                            var out137: haxe.io.BytesBuffer;
                            out137 = __ctx.out;
                            if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                                (@:privateAccess out137.__expand(0));
                            }
                            var b97: hl.Bytes;
                            b97 = (@:privateAccess out137.b);
                            var pos97: Int;
                            pos97 = (@:privateAccess out137.pos);
                            @:privateAccess out137.pos = pos97 + 1;
                            b97[pos97] = 1;
                            var v1TriggerDistance: Float;
                            v1TriggerDistance = cast(v1.triggerDistance, Float);
                            var out138: haxe.io.BytesBuffer;
                            out138 = __ctx.out;
                            if ((@:privateAccess out138.size) < (@:privateAccess out138.pos) + 4) {
                                (@:privateAccess out138.__expand(0));
                            }
                            if ((@:privateAccess out138.pos) & 3 == 0) {
                                (@:privateAccess out138.b).setF32((@:privateAccess out138.pos), v1TriggerDistance);
                            } else {
                                var bytesAlignBuffer28: hl.Bytes;
                                bytesAlignBuffer28 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer28.setF32(0, v1TriggerDistance);
                                ((@:privateAccess out138.b)).blit((@:privateAccess out138.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out138.pos += 4;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        if (v1.width == null) {
                            var out139: haxe.io.BytesBuffer;
                            out139 = __ctx.out;
                            if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                                (@:privateAccess out139.__expand(0));
                            }
                            var b98: hl.Bytes;
                            b98 = (@:privateAccess out139.b);
                            var pos98: Int;
                            pos98 = (@:privateAccess out139.pos);
                            @:privateAccess out139.pos = pos98 + 1;
                            b98[pos98] = 0;
                        } else {
                            var out140: haxe.io.BytesBuffer;
                            out140 = __ctx.out;
                            if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                                (@:privateAccess out140.__expand(0));
                            }
                            var b99: hl.Bytes;
                            b99 = (@:privateAccess out140.b);
                            var pos99: Int;
                            pos99 = (@:privateAccess out140.pos);
                            @:privateAccess out140.pos = pos99 + 1;
                            b99[pos99] = 1;
                            var v1Width: Float;
                            v1Width = cast(v1.width, Float);
                            var out141: haxe.io.BytesBuffer;
                            out141 = __ctx.out;
                            if ((@:privateAccess out141.size) < (@:privateAccess out141.pos) + 4) {
                                (@:privateAccess out141.__expand(0));
                            }
                            if ((@:privateAccess out141.pos) & 3 == 0) {
                                (@:privateAccess out141.b).setF32((@:privateAccess out141.pos), v1Width);
                            } else {
                                var bytesAlignBuffer29: hl.Bytes;
                                bytesAlignBuffer29 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer29.setF32(0, v1Width);
                                ((@:privateAccess out141.b)).blit((@:privateAccess out141.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out141.pos += 4;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        if (v1.x == null) {
                            var out142: haxe.io.BytesBuffer;
                            out142 = __ctx.out;
                            if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                                (@:privateAccess out142.__expand(0));
                            }
                            var b100: hl.Bytes;
                            b100 = (@:privateAccess out142.b);
                            var pos100: Int;
                            pos100 = (@:privateAccess out142.pos);
                            @:privateAccess out142.pos = pos100 + 1;
                            b100[pos100] = 0;
                        } else {
                            var out143: haxe.io.BytesBuffer;
                            out143 = __ctx.out;
                            if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                                (@:privateAccess out143.__expand(0));
                            }
                            var b101: hl.Bytes;
                            b101 = (@:privateAccess out143.b);
                            var pos101: Int;
                            pos101 = (@:privateAccess out143.pos);
                            @:privateAccess out143.pos = pos101 + 1;
                            b101[pos101] = 1;
                            var v1X: Float;
                            v1X = cast(v1.x, Float);
                            var out144: haxe.io.BytesBuffer;
                            out144 = __ctx.out;
                            if ((@:privateAccess out144.size) < (@:privateAccess out144.pos) + 4) {
                                (@:privateAccess out144.__expand(0));
                            }
                            if ((@:privateAccess out144.pos) & 3 == 0) {
                                (@:privateAccess out144.b).setF32((@:privateAccess out144.pos), v1X);
                            } else {
                                var bytesAlignBuffer30: hl.Bytes;
                                bytesAlignBuffer30 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer30.setF32(0, v1X);
                                ((@:privateAccess out144.b)).blit((@:privateAccess out144.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out144.pos += 4;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        if (v1.y == null) {
                            var out145: haxe.io.BytesBuffer;
                            out145 = __ctx.out;
                            if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                                (@:privateAccess out145.__expand(0));
                            }
                            var b102: hl.Bytes;
                            b102 = (@:privateAccess out145.b);
                            var pos102: Int;
                            pos102 = (@:privateAccess out145.pos);
                            @:privateAccess out145.pos = pos102 + 1;
                            b102[pos102] = 0;
                        } else {
                            var out146: haxe.io.BytesBuffer;
                            out146 = __ctx.out;
                            if ((@:privateAccess out146.pos) == (@:privateAccess out146.size)) {
                                (@:privateAccess out146.__expand(0));
                            }
                            var b103: hl.Bytes;
                            b103 = (@:privateAccess out146.b);
                            var pos103: Int;
                            pos103 = (@:privateAccess out146.pos);
                            @:privateAccess out146.pos = pos103 + 1;
                            b103[pos103] = 1;
                            var v1Y: Float;
                            v1Y = cast(v1.y, Float);
                            var out147: haxe.io.BytesBuffer;
                            out147 = __ctx.out;
                            if ((@:privateAccess out147.size) < (@:privateAccess out147.pos) + 4) {
                                (@:privateAccess out147.__expand(0));
                            }
                            if ((@:privateAccess out147.pos) & 3 == 0) {
                                (@:privateAccess out147.b).setF32((@:privateAccess out147.pos), v1Y);
                            } else {
                                var bytesAlignBuffer31: hl.Bytes;
                                bytesAlignBuffer31 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer31.setF32(0, v1Y);
                                ((@:privateAccess out147.b)).blit((@:privateAccess out147.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out147.pos += 4;
                        }
                    }
                }
            }
            var vRadius: Float = v.radius;
            var out148: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out148.size) < (@:privateAccess out148.pos) + 4) {
                (@:privateAccess out148.__expand(0));
            }
            if ((@:privateAccess out148.pos) & 3 == 0) {
                (@:privateAccess out148.b).setF32((@:privateAccess out148.pos), vRadius);
            } else {
                var bytesAlignBuffer32: hl.Bytes;
                bytesAlignBuffer32 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer32.setF32(0, vRadius);
                ((@:privateAccess out148.b)).blit((@:privateAccess out148.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out148.pos += 4;
            if (fbits & 256 != 0) {
                var vSfxCharge: String;
                vSfxCharge = v.sfxCharge;
                if (vSfxCharge == null) {
                    var out149: haxe.io.BytesBuffer;
                    out149 = __ctx.out;
                    if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                        (@:privateAccess out149.__expand(0));
                    }
                    var b104: hl.Bytes;
                    b104 = (@:privateAccess out149.b);
                    var pos104: Int;
                    pos104 = (@:privateAccess out149.pos);
                    @:privateAccess out149.pos = pos104 + 1;
                    b104[pos104] = 0;
                } else {
                    var ofString7: haxe.io.Bytes;
                    ofString7 = haxe.io.Bytes.ofString(vSfxCharge, null);
                    var var2335: Int;
                    var2335 = ofString7.length + 1;
                    if (var2335 >= 0 && var2335 < 128) {
                        var out150: haxe.io.BytesBuffer;
                        out150 = __ctx.out;
                        if ((@:privateAccess out150.pos) == (@:privateAccess out150.size)) {
                            (@:privateAccess out150.__expand(0));
                        }
                        var b105: hl.Bytes;
                        b105 = (@:privateAccess out150.b);
                        var pos105: Int;
                        pos105 = (@:privateAccess out150.pos);
                        @:privateAccess out150.pos = pos105 + 1;
                        b105[pos105] = var2335;
                    } else {
                        var out151: haxe.io.BytesBuffer;
                        out151 = __ctx.out;
                        if ((@:privateAccess out151.pos) == (@:privateAccess out151.size)) {
                            (@:privateAccess out151.__expand(0));
                        }
                        var b106: hl.Bytes;
                        b106 = (@:privateAccess out151.b);
                        var pos106: Int;
                        pos106 = (@:privateAccess out151.pos);
                        @:privateAccess out151.pos = pos106 + 1;
                        b106[pos106] = 128;
                        var out152: haxe.io.BytesBuffer;
                        out152 = __ctx.out;
                        if ((@:privateAccess out152.size) < (@:privateAccess out152.pos) + 4) {
                            (@:privateAccess out152.__expand(0));
                        }
                        (@:privateAccess out152.b).setI32((@:privateAccess out152.pos), var2335);
                        @:privateAccess out152.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString7.b), 0, ofString7.length));
                }
            }
            if (fbits & 512 != 0) {
                var vSfxHit: String;
                vSfxHit = v.sfxHit;
                if (vSfxHit == null) {
                    var out153: haxe.io.BytesBuffer;
                    out153 = __ctx.out;
                    if ((@:privateAccess out153.pos) == (@:privateAccess out153.size)) {
                        (@:privateAccess out153.__expand(0));
                    }
                    var b107: hl.Bytes;
                    b107 = (@:privateAccess out153.b);
                    var pos107: Int;
                    pos107 = (@:privateAccess out153.pos);
                    @:privateAccess out153.pos = pos107 + 1;
                    b107[pos107] = 0;
                } else {
                    var ofString8: haxe.io.Bytes;
                    ofString8 = haxe.io.Bytes.ofString(vSfxHit, null);
                    var var2387: Int;
                    var2387 = ofString8.length + 1;
                    if (var2387 >= 0 && var2387 < 128) {
                        var out154: haxe.io.BytesBuffer;
                        out154 = __ctx.out;
                        if ((@:privateAccess out154.pos) == (@:privateAccess out154.size)) {
                            (@:privateAccess out154.__expand(0));
                        }
                        var b108: hl.Bytes;
                        b108 = (@:privateAccess out154.b);
                        var pos108: Int;
                        pos108 = (@:privateAccess out154.pos);
                        @:privateAccess out154.pos = pos108 + 1;
                        b108[pos108] = var2387;
                    } else {
                        var out155: haxe.io.BytesBuffer;
                        out155 = __ctx.out;
                        if ((@:privateAccess out155.pos) == (@:privateAccess out155.size)) {
                            (@:privateAccess out155.__expand(0));
                        }
                        var b109: hl.Bytes;
                        b109 = (@:privateAccess out155.b);
                        var pos109: Int;
                        pos109 = (@:privateAccess out155.pos);
                        @:privateAccess out155.pos = pos109 + 1;
                        b109[pos109] = 128;
                        var out156: haxe.io.BytesBuffer;
                        out156 = __ctx.out;
                        if ((@:privateAccess out156.size) < (@:privateAccess out156.pos) + 4) {
                            (@:privateAccess out156.__expand(0));
                        }
                        (@:privateAccess out156.b).setI32((@:privateAccess out156.pos), var2387);
                        @:privateAccess out156.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString8.b), 0, ofString8.length));
                }
            }
            if (fbits & 1024 != 0) {
                var vSfxRelease: String;
                vSfxRelease = v.sfxRelease;
                if (vSfxRelease == null) {
                    var out157: haxe.io.BytesBuffer;
                    out157 = __ctx.out;
                    if ((@:privateAccess out157.pos) == (@:privateAccess out157.size)) {
                        (@:privateAccess out157.__expand(0));
                    }
                    var b110: hl.Bytes;
                    b110 = (@:privateAccess out157.b);
                    var pos110: Int;
                    pos110 = (@:privateAccess out157.pos);
                    @:privateAccess out157.pos = pos110 + 1;
                    b110[pos110] = 0;
                } else {
                    var ofString9: haxe.io.Bytes;
                    ofString9 = haxe.io.Bytes.ofString(vSfxRelease, null);
                    var var2439: Int;
                    var2439 = ofString9.length + 1;
                    if (var2439 >= 0 && var2439 < 128) {
                        var out158: haxe.io.BytesBuffer;
                        out158 = __ctx.out;
                        if ((@:privateAccess out158.pos) == (@:privateAccess out158.size)) {
                            (@:privateAccess out158.__expand(0));
                        }
                        var b111: hl.Bytes;
                        b111 = (@:privateAccess out158.b);
                        var pos111: Int;
                        pos111 = (@:privateAccess out158.pos);
                        @:privateAccess out158.pos = pos111 + 1;
                        b111[pos111] = var2439;
                    } else {
                        var out159: haxe.io.BytesBuffer;
                        out159 = __ctx.out;
                        if ((@:privateAccess out159.pos) == (@:privateAccess out159.size)) {
                            (@:privateAccess out159.__expand(0));
                        }
                        var b112: hl.Bytes;
                        b112 = (@:privateAccess out159.b);
                        var pos112: Int;
                        pos112 = (@:privateAccess out159.pos);
                        @:privateAccess out159.pos = pos112 + 1;
                        b112[pos112] = 128;
                        var out160: haxe.io.BytesBuffer;
                        out160 = __ctx.out;
                        if ((@:privateAccess out160.size) < (@:privateAccess out160.pos) + 4) {
                            (@:privateAccess out160.__expand(0));
                        }
                        (@:privateAccess out160.b).setI32((@:privateAccess out160.pos), var2439);
                        @:privateAccess out160.pos += 4;
                    }
                    (@:privateAccess __ctx.out.__add((@:privateAccess ofString9.b), 0, ofString9.length));
                }
            }
        }
        __ctx.addKnownRef(this.parentMob);
        var var2475: Int = (this.canShoot ? 1 : 0);
        var out161: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out161.pos) == (@:privateAccess out161.size)) {
            (@:privateAccess out161.__expand(0));
        }
        var b113: hl.Bytes = (@:privateAccess out161.b);
        var pos113: Int = (@:privateAccess out161.pos);
        @:privateAccess out161.pos = pos113 + 1;
        b113[pos113] = var2475;
        var shootAng2: Float = this.shootAng;
        var out162: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out162.size) < (@:privateAccess out162.pos) + 4) {
            (@:privateAccess out162.__expand(0));
        }
        if ((@:privateAccess out162.pos) & 3 == 0) {
            (@:privateAccess out162.b).setF32((@:privateAccess out162.pos), shootAng2);
        } else {
            var bytesAlignBuffer33: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer33.setF32(0, shootAng2);
            ((@:privateAccess out162.b)).blit((@:privateAccess out162.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out162.pos += 4;
        var shootCount2: Int = this.shootCount;
        if (shootCount2 >= 0 && shootCount2 < 128) {
            var out163: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out163.pos) == (@:privateAccess out163.size)) {
                (@:privateAccess out163.__expand(0));
            }
            var b114: hl.Bytes = (@:privateAccess out163.b);
            var pos114: Int = (@:privateAccess out163.pos);
            @:privateAccess out163.pos = pos114 + 1;
            b114[pos114] = shootCount2;
        } else {
            var out164: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out164.pos) == (@:privateAccess out164.size)) {
                (@:privateAccess out164.__expand(0));
            }
            var b115: hl.Bytes = (@:privateAccess out164.b);
            var pos115: Int = (@:privateAccess out164.pos);
            @:privateAccess out164.pos = pos115 + 1;
            b115[pos115] = 128;
            var out165: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out165.size) < (@:privateAccess out165.pos) + 4) {
                (@:privateAccess out165.__expand(0));
            }
            (@:privateAccess out165.b).setI32((@:privateAccess out165.pos), shootCount2);
            @:privateAccess out165.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("color");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("tx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("ty");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("skillInf");
        var schemaFieldsTypes: Array<hxbit.PropTypeDesc> = cast schema.fieldsTypes;
        var var7: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(22);
        var7[0] = cast { name: "allowInAir", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[1] = cast { name: "allowSameSkillNearby", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[2] = cast { name: "breachResistance", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[3] = cast { name: "charge", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[4] = cast { name: "chargeAnim", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[5] = cast { name: "chargeAnimSpd", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var7[6] = cast { name: "coolDown", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[7] = cast { name: "disableAnnounceFx", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[8] = cast { name: "execAnim", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[9] = cast { name: "execAnimSpd", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var7[10] = cast { name: "fxId", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[11] = cast { name: "hitFrame", opt: false, type: hxbit.PropTypeDesc.PInt };
        var7[12] = cast { name: "id", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[13] = cast { name: "ignoreGlobalCD", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[14] = cast { name: "lockAiAfter", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[15] = cast { name: "manual", opt: false, type: hxbit.PropTypeDesc.PBool };
        var7[16] = cast { name: "power", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        var var118: { var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; } = cast {};
        var118.name = "props";
        var118.opt = false;
        var var11: hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }> = new hl.NativeArray<{ var name: String; var opt: Bool; var type: hxbit.PropTypeDesc; }>(31);
        var11[0] = cast { name: "ang", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[1] = cast { name: "bump", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[2] = cast { name: "canCancelOtherSkills", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var11[3] = cast { name: "canTriggerThroughWall", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PBool : Dynamic)) };
        var11[4] = cast { name: "chance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[5] = cast { name: "count", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[6] = cast { name: "delay", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[7] = cast { name: "distance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[8] = cast { name: "dps", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[9] = cast { name: "duration", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[10] = cast { name: "duration2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[11] = cast { name: "effectCD", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[12] = cast { name: "frict", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[13] = cast { name: "height", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[14] = cast { name: "life", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[15] = cast { name: "lock", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[16] = cast { name: "max", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[17] = cast { name: "mob", opt: false, type: hxbit.PropTypeDesc.PString };
        var11[18] = cast { name: "move", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[19] = cast { name: "power2", opt: false, type: hxbit.PropTypeDesc.PDynamic };
        var11[20] = cast { name: "range", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PInt : Dynamic)) };
        var11[21] = cast { name: "speed", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[22] = cast { name: "stayDuration", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[23] = cast { name: "stunTime", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[24] = cast { name: "tick", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[25] = cast { name: "triggerDelay", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[26] = cast { name: "triggerDelay2", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[27] = cast { name: "triggerDistance", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[28] = cast { name: "width", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[29] = cast { name: "x", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var11[30] = cast { name: "y", opt: false, type: hxbit.PropTypeDesc.PNull((hxbit.PropTypeDesc.PFloat : Dynamic)) };
        var118.type = hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var11));
        var7[17] = var118;
        var7[18] = cast { name: "radius", opt: false, type: hxbit.PropTypeDesc.PFloat };
        var7[19] = cast { name: "sfxCharge", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[20] = cast { name: "sfxHit", opt: false, type: hxbit.PropTypeDesc.PString };
        var7[21] = cast { name: "sfxRelease", opt: false, type: hxbit.PropTypeDesc.PString };
        schemaFieldsTypes.push(hxbit.PropTypeDesc.PObj(cast hl.types.ArrayObj.alloc(var7)));
        schema.fieldsNames.push("parentMob");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Mob"));
        schema.fieldsNames.push("canShoot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("shootAng");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("shootCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.FireflyElite.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 2415519;
        this.canShoot = true;
        this.shootAng = 0.0;
        this.shootCount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var83: Int = __ctx.input.get(__ctx.inPos++);
        if (var83 == 128) {
            var83 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.color = var83;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tx = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ty = float2;
        var var104: Int = __ctx.input.get(__ctx.inPos++);
        if (var104 == 128) {
            var104 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var104;
        var v0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        if (var104 == 0) {
            v0 = null;
        } else {
            fbits--;
            var sfxRelease: String = null;
            var sfxHit: String = null;
            var sfxCharge: String = null;
            var y: Null<Float>;
            var x: Null<Float>;
            var width: Null<Float>;
            var triggerDistance: Null<Float>;
            var triggerDelay2: Null<Float>;
            var triggerDelay: Null<Float>;
            var tick: Null<Float>;
            var stunTime: Null<Float>;
            var stayDuration: Null<Float>;
            var speed: Null<Float>;
            var range: Null<Int>;
            var power2: Dynamic;
            var move: Null<Float>;
            var mob: String;
            var max: Null<Int>;
            var lock: Null<Float>;
            var life: Null<Float>;
            var height: Null<Float>;
            var frict: Null<Float>;
            var effectCD: Null<Float>;
            var duration2: Null<Float>;
            var duration: Null<Float>;
            var dps: Null<Int>;
            var distance: Null<Float>;
            var delay: Null<Float>;
            var count: Null<Int>;
            var chance: Null<Float>;
            var canTriggerThroughWall: Null<Bool>;
            var canCancelOtherSkills: Null<Bool>;
            var bump: Null<Float>;
            var ang: Null<Float>;
            var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = null;
            var power: Dynamic = null;
            var id: String = null;
            var fxId: String = null;
            var execAnimSpd: Null<Float> = null;
            var execAnim: String = null;
            var chargeAnimSpd: Null<Float> = null;
            var chargeAnim: String = null;
            var allowInAir: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var allowSameSkillNearby: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var breachResistance: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var charge: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 1 != 0) {
                var var140: Int;
                var140 = __ctx.input.get(__ctx.inPos++);
                if (var140 == 128) {
                    var140 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var30: String;
                if (var140 == 0) {
                    var30 = null;
                } else {
                    var30 = __ctx.input.getString(__ctx.inPos, var140 - 1, null);
                    __ctx.inPos += var140 - 1;
                }
                chargeAnim = var30;
            }
            if (fbits & 2 != 0) {
                if (__ctx.input.get(__ctx.inPos++) == 0) {
                    chargeAnimSpd = null;
                } else {
                    var float4: Float;
                    float4 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    chargeAnimSpd = float4;
                }
            }
            var coolDown: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var disableAnnounceFx: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            if (fbits & 4 != 0) {
                var var186: Int;
                var186 = __ctx.input.get(__ctx.inPos++);
                if (var186 == 128) {
                    var186 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var196: String;
                if (var186 == 0) {
                    var196 = null;
                } else {
                    var196 = __ctx.input.getString(__ctx.inPos, var186 - 1, null);
                    __ctx.inPos += var186 - 1;
                }
                execAnim = var196;
            }
            if (fbits & 8 != 0) {
                if (__ctx.input.get(__ctx.inPos++) == 0) {
                    execAnimSpd = null;
                } else {
                    var float5: Float;
                    float5 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    execAnimSpd = float5;
                }
            }
            if (fbits & 16 != 0) {
                var var226: Int;
                var226 = __ctx.input.get(__ctx.inPos++);
                if (var226 == 128) {
                    var226 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var236: String;
                if (var226 == 0) {
                    var236 = null;
                } else {
                    var236 = __ctx.input.getString(__ctx.inPos, var226 - 1, null);
                    __ctx.inPos += var226 - 1;
                }
                fxId = var236;
            }
            var hitFrame: Int = __ctx.input.get(__ctx.inPos++);
            if (hitFrame == 128) {
                hitFrame = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 32 != 0) {
                var var261: Int;
                var261 = __ctx.input.get(__ctx.inPos++);
                if (var261 == 128) {
                    var261 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var269: String;
                if (var261 == 0) {
                    var269 = null;
                } else {
                    var269 = __ctx.input.getString(__ctx.inPos, var261 - 1, null);
                    __ctx.inPos += var261 - 1;
                }
                id = var269;
            }
            var ignoreGlobalCD: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            var lockAiAfter: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var manual: Bool = __ctx.input.get(__ctx.inPos++) != 0;
            if (fbits & 64 != 0) {
                power = __ctx.getDynamic();
            }
            if (fbits & 128 != 0) {
                var var303: Int;
                var303 = __ctx.input.get(__ctx.inPos++);
                if (var303 == 128) {
                    var303 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var fbits1: Int;
                fbits1 = var303;
                if (var303 == 0) {
                    props = null;
                } else {
                    fbits1--;
                    y = null;
                    x = null;
                    width = null;
                    triggerDistance = null;
                    triggerDelay2 = null;
                    triggerDelay = null;
                    tick = null;
                    stunTime = null;
                    stayDuration = null;
                    speed = null;
                    range = null;
                    power2 = null;
                    move = null;
                    mob = null;
                    max = null;
                    lock = null;
                    life = null;
                    height = null;
                    frict = null;
                    effectCD = null;
                    duration2 = null;
                    duration = null;
                    dps = null;
                    distance = null;
                    delay = null;
                    count = null;
                    chance = null;
                    canTriggerThroughWall = null;
                    canCancelOtherSkills = null;
                    bump = null;
                    ang = null;
                    if (fbits1 & 1 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            ang = null;
                        } else {
                            var float6: Float;
                            float6 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            ang = float6;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            bump = null;
                        } else {
                            var float7: Float;
                            float7 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            bump = float7;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        var get2: Int;
                        get2 = __ctx.input.get(__ctx.inPos++);
                        if (get2 == 0) {
                            canCancelOtherSkills = null;
                        } else {
                            canCancelOtherSkills = __ctx.input.get(__ctx.inPos++) != 0;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        var get3: Int;
                        get3 = __ctx.input.get(__ctx.inPos++);
                        if (get3 == 0) {
                            canTriggerThroughWall = null;
                        } else {
                            canTriggerThroughWall = __ctx.input.get(__ctx.inPos++) != 0;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            chance = null;
                        } else {
                            var float8: Float;
                            float8 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            chance = float8;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        var get4: Int;
                        get4 = __ctx.input.get(__ctx.inPos++);
                        if (get4 == 0) {
                            count = null;
                        } else {
                            var var408: Int;
                            var408 = __ctx.input.get(__ctx.inPos++);
                            if (var408 == 128) {
                                var408 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            count = var408;
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            delay = null;
                        } else {
                            var float9: Float;
                            float9 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            delay = float9;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            distance = null;
                        } else {
                            var float10: Float;
                            float10 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            distance = float10;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        var get5: Int;
                        get5 = __ctx.input.get(__ctx.inPos++);
                        if (get5 == 0) {
                            dps = null;
                        } else {
                            var var464: Int;
                            var464 = __ctx.input.get(__ctx.inPos++);
                            if (var464 == 128) {
                                var464 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            dps = var464;
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            duration = null;
                        } else {
                            var float11: Float;
                            float11 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration = float11;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            duration2 = null;
                        } else {
                            var float12: Float;
                            float12 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration2 = float12;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            effectCD = null;
                        } else {
                            var float13: Float;
                            float13 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            effectCD = float13;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            frict = null;
                        } else {
                            var float14: Float;
                            float14 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            frict = float14;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            height = null;
                        } else {
                            var float15: Float;
                            float15 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            height = float15;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            life = null;
                        } else {
                            var float16: Float;
                            float16 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            life = float16;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            lock = null;
                        } else {
                            var float17: Float;
                            float17 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            lock = float17;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        var get6: Int;
                        get6 = __ctx.input.get(__ctx.inPos++);
                        if (get6 == 0) {
                            max = null;
                        } else {
                            var var606: Int;
                            var606 = __ctx.input.get(__ctx.inPos++);
                            if (var606 == 128) {
                                var606 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            max = var606;
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        var var622: Int;
                        var622 = __ctx.input.get(__ctx.inPos++);
                        if (var622 == 128) {
                            var622 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        var var32: String;
                        if (var622 == 0) {
                            var32 = null;
                        } else {
                            var32 = __ctx.input.getString(__ctx.inPos, var622 - 1, null);
                            __ctx.inPos += var622 - 1;
                        }
                        mob = var32;
                    }
                    if (fbits1 & 262144 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            move = null;
                        } else {
                            var float18: Float;
                            float18 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            move = float18;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        power2 = __ctx.getDynamic();
                    }
                    if (fbits1 & 1048576 != 0) {
                        var get7: Int;
                        get7 = __ctx.input.get(__ctx.inPos++);
                        if (get7 == 0) {
                            range = null;
                        } else {
                            var var671: Int;
                            var671 = __ctx.input.get(__ctx.inPos++);
                            if (var671 == 128) {
                                var671 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            range = var671;
                        }
                    }
                    if (fbits1 & 2097152 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            speed = null;
                        } else {
                            var float19: Float;
                            float19 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            speed = float19;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            stayDuration = null;
                        } else {
                            var float20: Float;
                            float20 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stayDuration = float20;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            stunTime = null;
                        } else {
                            var float21: Float;
                            float21 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stunTime = float21;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            tick = null;
                        } else {
                            var float22: Float;
                            float22 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            tick = float22;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            triggerDelay = null;
                        } else {
                            var float23: Float;
                            float23 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay = float23;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            triggerDelay2 = null;
                        } else {
                            var float24: Float;
                            float24 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay2 = float24;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            triggerDistance = null;
                        } else {
                            var float25: Float;
                            float25 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDistance = float25;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            width = null;
                        } else {
                            var float26: Float;
                            float26 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            width = float26;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            x = null;
                        } else {
                            var float27: Float;
                            float27 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            x = float27;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        if (__ctx.input.get(__ctx.inPos++) == 0) {
                            y = null;
                        } else {
                            var float28: Float;
                            float28 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            y = float28;
                        }
                    }
                    props = { ang: ang, bump: bump, canCancelOtherSkills: canCancelOtherSkills, canTriggerThroughWall: canTriggerThroughWall, chance: chance, count: count, delay: delay, distance: distance, dps: dps, duration: duration, duration2: duration2, effectCD: effectCD, frict: frict, height: height, life: life, lock: lock, max: max, mob: mob, move: move, power2: power2, range: range, speed: speed, stayDuration: stayDuration, stunTime: stunTime, tick: tick, triggerDelay: triggerDelay, triggerDelay2: triggerDelay2, triggerDistance: triggerDistance, width: width, x: x, y: y };
                }
            }
            var radius: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 256 != 0) {
                var var863: Int;
                var863 = __ctx.input.get(__ctx.inPos++);
                if (var863 == 128) {
                    var863 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var873: String;
                if (var863 == 0) {
                    var873 = null;
                } else {
                    var873 = __ctx.input.getString(__ctx.inPos, var863 - 1, null);
                    __ctx.inPos += var863 - 1;
                }
                sfxCharge = var873;
            }
            if (fbits & 512 != 0) {
                var var887: Int;
                var887 = __ctx.input.get(__ctx.inPos++);
                if (var887 == 128) {
                    var887 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var897: String;
                if (var887 == 0) {
                    var897 = null;
                } else {
                    var897 = __ctx.input.getString(__ctx.inPos, var887 - 1, null);
                    __ctx.inPos += var887 - 1;
                }
                sfxHit = var897;
            }
            if (fbits & 1024 != 0) {
                var var911: Int;
                var911 = __ctx.input.get(__ctx.inPos++);
                if (var911 == 128) {
                    var911 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                var var921: String;
                if (var911 == 0) {
                    var921 = null;
                } else {
                    var921 = __ctx.input.getString(__ctx.inPos, var911 - 1, null);
                    __ctx.inPos += var911 - 1;
                }
                sfxRelease = var921;
            }
            v0 = { allowInAir: allowInAir, allowSameSkillNearby: allowSameSkillNearby, breachResistance: breachResistance, charge: charge, chargeAnim: chargeAnim, chargeAnimSpd: chargeAnimSpd, coolDown: coolDown, disableAnnounceFx: disableAnnounceFx, execAnim: execAnim, execAnimSpd: execAnimSpd, fxId: fxId, hitFrame: hitFrame, id: id, ignoreGlobalCD: ignoreGlobalCD, lockAiAfter: lockAiAfter, manual: manual, power: power, props: props, radius: radius, sfxCharge: sfxCharge, sfxHit: sfxHit, sfxRelease: sfxRelease };
        }
        this.skillInf = v0;
        this.parentMob = (cast __ctx.getRef(en.Mob, en.Mob.__clid) : en.Mob);
        this.canShoot = __ctx.input.get(__ctx.inPos++) != 0;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shootAng = float3;
        var var944: Int = __ctx.input.get(__ctx.inPos++);
        if (var944 == 128) {
            var944 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shootCount = var944;
    }
}
