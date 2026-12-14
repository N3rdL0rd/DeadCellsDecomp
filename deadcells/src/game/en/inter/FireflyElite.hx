// This file has been completely decompiled.
package en.inter;

import tool.skill.OldSkill;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
class FireflyElite extends en.Interactive {
    public static var __eclids: Array<Int> = [776, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.FireflyElite);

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
        var var13: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var70: Float;
        var var78: Float;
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
        var cd2: tool.Cooldown = this.cd;
        var var47: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1176502272)) {
            var13 = true;
        } else {
            var var52: Float = Math.ffloor(var47 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1176502272);
            if (get2 == null || var52 >= get2.frames || !false) {
                if (var52 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var52;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1176502272, var52);
                        cd2.fastCheck.set(1176502272, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var13 = false;
        }
        if (!var13) {
            var fx2: Fx = this._level.fx;
            if (this.spr != null) {
                var70 = this.spr.x;
            } else {
                var70 = (this.cx + this.xr) * 24.0;
            }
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
        var var29: Bool;
        var var99: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var115: Bool;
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
        if (this.shootCount > 0) {
            var cd2: tool.Cooldown = this.cd;
            var var93: Float = cast(this.skillInf.props.tick, Float) * this.cd.baseFps;
            if (cd2.fastCheck.exists(-2044723200)) {
                var29 = true;
            } else {
                var99 = Math.ffloor(var93 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-2044723200);
                if (get2 == null || var99 >= get2.frames || !false) {
                    if (var99 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var99;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-2044723200, var99);
                            cd2.fastCheck.set(-2044723200, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var29 = false;
            }
            var115 = !var29;
        } else {
            var115 = false;
        }
        if (var115) {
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
        var out8: haxe.io.BytesBuffer;
        var b5: hl.Bytes;
        var pos5: Int;
        var out9: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out10: haxe.io.BytesBuffer;
        var bytesAlignBuffer3: hl.Bytes;
        var bytesAlignBuffer4: hl.Bytes;
        var vChargeAnim: String;
        var out15: haxe.io.BytesBuffer;
        var b9: hl.Bytes;
        var pos9: Int;
        var ofString2: haxe.io.Bytes;
        var var259: Int;
        var out16: haxe.io.BytesBuffer;
        var b10: hl.Bytes;
        var pos10: Int;
        var out17: haxe.io.BytesBuffer;
        var b11: hl.Bytes;
        var pos11: Int;
        var out18: haxe.io.BytesBuffer;
        var out19: haxe.io.BytesBuffer;
        var b12: hl.Bytes;
        var pos12: Int;
        var out20: haxe.io.BytesBuffer;
        var b13: hl.Bytes;
        var pos13: Int;
        var vChargeAnimSpd: Float;
        var out21: haxe.io.BytesBuffer;
        var bytesAlignBuffer5: hl.Bytes;
        var bytesAlignBuffer6: hl.Bytes;
        var vExecAnim: String;
        var out24: haxe.io.BytesBuffer;
        var b15: hl.Bytes;
        var pos15: Int;
        var ofString3: haxe.io.Bytes;
        var var398: Int;
        var out25: haxe.io.BytesBuffer;
        var b16: hl.Bytes;
        var pos16: Int;
        var out26: haxe.io.BytesBuffer;
        var b17: hl.Bytes;
        var pos17: Int;
        var out27: haxe.io.BytesBuffer;
        var out28: haxe.io.BytesBuffer;
        var b18: hl.Bytes;
        var pos18: Int;
        var out29: haxe.io.BytesBuffer;
        var b19: hl.Bytes;
        var pos19: Int;
        var vExecAnimSpd: Float;
        var out30: haxe.io.BytesBuffer;
        var bytesAlignBuffer7: hl.Bytes;
        var vFxId: String;
        var out31: haxe.io.BytesBuffer;
        var b20: hl.Bytes;
        var pos20: Int;
        var ofString4: haxe.io.Bytes;
        var var500: Int;
        var out32: haxe.io.BytesBuffer;
        var b21: hl.Bytes;
        var pos21: Int;
        var out33: haxe.io.BytesBuffer;
        var b22: hl.Bytes;
        var pos22: Int;
        var out34: haxe.io.BytesBuffer;
        var out35: haxe.io.BytesBuffer;
        var b23: hl.Bytes;
        var pos23: Int;
        var out36: haxe.io.BytesBuffer;
        var b24: hl.Bytes;
        var pos24: Int;
        var out37: haxe.io.BytesBuffer;
        var vId: String;
        var out38: haxe.io.BytesBuffer;
        var b25: hl.Bytes;
        var pos25: Int;
        var ofString5: haxe.io.Bytes;
        var var583: Int;
        var out39: haxe.io.BytesBuffer;
        var b26: hl.Bytes;
        var pos26: Int;
        var out40: haxe.io.BytesBuffer;
        var b27: hl.Bytes;
        var pos27: Int;
        var out41: haxe.io.BytesBuffer;
        var bytesAlignBuffer8: hl.Bytes;
        var v1: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
        var out45: haxe.io.BytesBuffer;
        var b30: hl.Bytes;
        var pos30: Int;
        var fbits1: Int;
        var var773: Int;
        var out46: haxe.io.BytesBuffer;
        var b31: hl.Bytes;
        var pos31: Int;
        var out47: haxe.io.BytesBuffer;
        var b32: hl.Bytes;
        var pos32: Int;
        var out48: haxe.io.BytesBuffer;
        var out49: haxe.io.BytesBuffer;
        var b33: hl.Bytes;
        var pos33: Int;
        var out50: haxe.io.BytesBuffer;
        var b34: hl.Bytes;
        var pos34: Int;
        var v1Ang: Float;
        var out51: haxe.io.BytesBuffer;
        var bytesAlignBuffer9: hl.Bytes;
        var out52: haxe.io.BytesBuffer;
        var b35: hl.Bytes;
        var pos35: Int;
        var out53: haxe.io.BytesBuffer;
        var b36: hl.Bytes;
        var pos36: Int;
        var v1Bump: Float;
        var out54: haxe.io.BytesBuffer;
        var bytesAlignBuffer10: hl.Bytes;
        var out55: haxe.io.BytesBuffer;
        var b37: hl.Bytes;
        var pos37: Int;
        var out56: haxe.io.BytesBuffer;
        var b38: hl.Bytes;
        var pos38: Int;
        var var927: Int;
        var out57: haxe.io.BytesBuffer;
        var b39: hl.Bytes;
        var pos39: Int;
        var out58: haxe.io.BytesBuffer;
        var b40: hl.Bytes;
        var pos40: Int;
        var out59: haxe.io.BytesBuffer;
        var b41: hl.Bytes;
        var pos41: Int;
        var var960: Int;
        var out60: haxe.io.BytesBuffer;
        var b42: hl.Bytes;
        var pos42: Int;
        var out61: haxe.io.BytesBuffer;
        var b43: hl.Bytes;
        var pos43: Int;
        var out62: haxe.io.BytesBuffer;
        var b44: hl.Bytes;
        var pos44: Int;
        var v1Chance: Float;
        var out63: haxe.io.BytesBuffer;
        var bytesAlignBuffer11: hl.Bytes;
        var out64: haxe.io.BytesBuffer;
        var b45: hl.Bytes;
        var pos45: Int;
        var out65: haxe.io.BytesBuffer;
        var b46: hl.Bytes;
        var pos46: Int;
        var v1Count: Int;
        var out66: haxe.io.BytesBuffer;
        var b47: hl.Bytes;
        var pos47: Int;
        var out67: haxe.io.BytesBuffer;
        var b48: hl.Bytes;
        var pos48: Int;
        var out68: haxe.io.BytesBuffer;
        var out69: haxe.io.BytesBuffer;
        var b49: hl.Bytes;
        var pos49: Int;
        var out70: haxe.io.BytesBuffer;
        var b50: hl.Bytes;
        var pos50: Int;
        var v1Delay: Float;
        var out71: haxe.io.BytesBuffer;
        var bytesAlignBuffer12: hl.Bytes;
        var out72: haxe.io.BytesBuffer;
        var b51: hl.Bytes;
        var pos51: Int;
        var out73: haxe.io.BytesBuffer;
        var b52: hl.Bytes;
        var pos52: Int;
        var v1Distance: Float;
        var out74: haxe.io.BytesBuffer;
        var bytesAlignBuffer13: hl.Bytes;
        var out75: haxe.io.BytesBuffer;
        var b53: hl.Bytes;
        var pos53: Int;
        var out76: haxe.io.BytesBuffer;
        var b54: hl.Bytes;
        var pos54: Int;
        var v1Dps: Int;
        var out77: haxe.io.BytesBuffer;
        var b55: hl.Bytes;
        var pos55: Int;
        var out78: haxe.io.BytesBuffer;
        var b56: hl.Bytes;
        var pos56: Int;
        var out79: haxe.io.BytesBuffer;
        var out80: haxe.io.BytesBuffer;
        var b57: hl.Bytes;
        var pos57: Int;
        var out81: haxe.io.BytesBuffer;
        var b58: hl.Bytes;
        var pos58: Int;
        var v1Duration: Float;
        var out82: haxe.io.BytesBuffer;
        var bytesAlignBuffer14: hl.Bytes;
        var out83: haxe.io.BytesBuffer;
        var b59: hl.Bytes;
        var pos59: Int;
        var out84: haxe.io.BytesBuffer;
        var b60: hl.Bytes;
        var pos60: Int;
        var v1Duration2: Float;
        var out85: haxe.io.BytesBuffer;
        var bytesAlignBuffer15: hl.Bytes;
        var out86: haxe.io.BytesBuffer;
        var b61: hl.Bytes;
        var pos61: Int;
        var out87: haxe.io.BytesBuffer;
        var b62: hl.Bytes;
        var pos62: Int;
        var v1EffectCD: Float;
        var out88: haxe.io.BytesBuffer;
        var bytesAlignBuffer16: hl.Bytes;
        var out89: haxe.io.BytesBuffer;
        var b63: hl.Bytes;
        var pos63: Int;
        var out90: haxe.io.BytesBuffer;
        var b64: hl.Bytes;
        var pos64: Int;
        var v1Frict: Float;
        var out91: haxe.io.BytesBuffer;
        var bytesAlignBuffer17: hl.Bytes;
        var out92: haxe.io.BytesBuffer;
        var b65: hl.Bytes;
        var pos65: Int;
        var out93: haxe.io.BytesBuffer;
        var b66: hl.Bytes;
        var pos66: Int;
        var v1Height: Float;
        var out94: haxe.io.BytesBuffer;
        var bytesAlignBuffer18: hl.Bytes;
        var out95: haxe.io.BytesBuffer;
        var b67: hl.Bytes;
        var pos67: Int;
        var out96: haxe.io.BytesBuffer;
        var b68: hl.Bytes;
        var pos68: Int;
        var v1Life: Float;
        var out97: haxe.io.BytesBuffer;
        var bytesAlignBuffer19: hl.Bytes;
        var out98: haxe.io.BytesBuffer;
        var b69: hl.Bytes;
        var pos69: Int;
        var out99: haxe.io.BytesBuffer;
        var b70: hl.Bytes;
        var pos70: Int;
        var v1Lock: Float;
        var out100: haxe.io.BytesBuffer;
        var bytesAlignBuffer20: hl.Bytes;
        var out101: haxe.io.BytesBuffer;
        var b71: hl.Bytes;
        var pos71: Int;
        var out102: haxe.io.BytesBuffer;
        var b72: hl.Bytes;
        var pos72: Int;
        var v1Max: Int;
        var out103: haxe.io.BytesBuffer;
        var b73: hl.Bytes;
        var pos73: Int;
        var out104: haxe.io.BytesBuffer;
        var b74: hl.Bytes;
        var pos74: Int;
        var out105: haxe.io.BytesBuffer;
        var v1Mob: String;
        var out106: haxe.io.BytesBuffer;
        var b75: hl.Bytes;
        var pos75: Int;
        var ofString6: haxe.io.Bytes;
        var var1648: Int;
        var out107: haxe.io.BytesBuffer;
        var b76: hl.Bytes;
        var pos76: Int;
        var out108: haxe.io.BytesBuffer;
        var b77: hl.Bytes;
        var pos77: Int;
        var out109: haxe.io.BytesBuffer;
        var out110: haxe.io.BytesBuffer;
        var b78: hl.Bytes;
        var pos78: Int;
        var out111: haxe.io.BytesBuffer;
        var b79: hl.Bytes;
        var pos79: Int;
        var v1Move: Float;
        var out112: haxe.io.BytesBuffer;
        var bytesAlignBuffer21: hl.Bytes;
        var out113: haxe.io.BytesBuffer;
        var b80: hl.Bytes;
        var pos80: Int;
        var out114: haxe.io.BytesBuffer;
        var b81: hl.Bytes;
        var pos81: Int;
        var v1Range: Int;
        var out115: haxe.io.BytesBuffer;
        var b82: hl.Bytes;
        var pos82: Int;
        var out116: haxe.io.BytesBuffer;
        var b83: hl.Bytes;
        var pos83: Int;
        var out117: haxe.io.BytesBuffer;
        var out118: haxe.io.BytesBuffer;
        var b84: hl.Bytes;
        var pos84: Int;
        var out119: haxe.io.BytesBuffer;
        var b85: hl.Bytes;
        var pos85: Int;
        var v1Speed: Float;
        var out120: haxe.io.BytesBuffer;
        var bytesAlignBuffer22: hl.Bytes;
        var out121: haxe.io.BytesBuffer;
        var b86: hl.Bytes;
        var pos86: Int;
        var out122: haxe.io.BytesBuffer;
        var b87: hl.Bytes;
        var pos87: Int;
        var v1StayDuration: Float;
        var out123: haxe.io.BytesBuffer;
        var bytesAlignBuffer23: hl.Bytes;
        var out124: haxe.io.BytesBuffer;
        var b88: hl.Bytes;
        var pos88: Int;
        var out125: haxe.io.BytesBuffer;
        var b89: hl.Bytes;
        var pos89: Int;
        var v1StunTime: Float;
        var out126: haxe.io.BytesBuffer;
        var bytesAlignBuffer24: hl.Bytes;
        var out127: haxe.io.BytesBuffer;
        var b90: hl.Bytes;
        var pos90: Int;
        var out128: haxe.io.BytesBuffer;
        var b91: hl.Bytes;
        var pos91: Int;
        var v1Tick: Float;
        var out129: haxe.io.BytesBuffer;
        var bytesAlignBuffer25: hl.Bytes;
        var out130: haxe.io.BytesBuffer;
        var b92: hl.Bytes;
        var pos92: Int;
        var out131: haxe.io.BytesBuffer;
        var b93: hl.Bytes;
        var pos93: Int;
        var v1TriggerDelay: Float;
        var out132: haxe.io.BytesBuffer;
        var bytesAlignBuffer26: hl.Bytes;
        var out133: haxe.io.BytesBuffer;
        var b94: hl.Bytes;
        var pos94: Int;
        var out134: haxe.io.BytesBuffer;
        var b95: hl.Bytes;
        var pos95: Int;
        var v1TriggerDelay2: Float;
        var out135: haxe.io.BytesBuffer;
        var bytesAlignBuffer27: hl.Bytes;
        var out136: haxe.io.BytesBuffer;
        var b96: hl.Bytes;
        var pos96: Int;
        var out137: haxe.io.BytesBuffer;
        var b97: hl.Bytes;
        var pos97: Int;
        var v1TriggerDistance: Float;
        var out138: haxe.io.BytesBuffer;
        var bytesAlignBuffer28: hl.Bytes;
        var out139: haxe.io.BytesBuffer;
        var b98: hl.Bytes;
        var pos98: Int;
        var out140: haxe.io.BytesBuffer;
        var b99: hl.Bytes;
        var pos99: Int;
        var v1Width: Float;
        var out141: haxe.io.BytesBuffer;
        var bytesAlignBuffer29: hl.Bytes;
        var out142: haxe.io.BytesBuffer;
        var b100: hl.Bytes;
        var pos100: Int;
        var out143: haxe.io.BytesBuffer;
        var b101: hl.Bytes;
        var pos101: Int;
        var v1X: Float;
        var out144: haxe.io.BytesBuffer;
        var bytesAlignBuffer30: hl.Bytes;
        var out145: haxe.io.BytesBuffer;
        var b102: hl.Bytes;
        var pos102: Int;
        var out146: haxe.io.BytesBuffer;
        var b103: hl.Bytes;
        var pos103: Int;
        var v1Y: Float;
        var out147: haxe.io.BytesBuffer;
        var bytesAlignBuffer31: hl.Bytes;
        var bytesAlignBuffer32: hl.Bytes;
        var vSfxCharge: String;
        var out149: haxe.io.BytesBuffer;
        var b104: hl.Bytes;
        var pos104: Int;
        var ofString7: haxe.io.Bytes;
        var var2335: Int;
        var out150: haxe.io.BytesBuffer;
        var b105: hl.Bytes;
        var pos105: Int;
        var out151: haxe.io.BytesBuffer;
        var b106: hl.Bytes;
        var pos106: Int;
        var out152: haxe.io.BytesBuffer;
        var vSfxHit: String;
        var out153: haxe.io.BytesBuffer;
        var b107: hl.Bytes;
        var pos107: Int;
        var ofString8: haxe.io.Bytes;
        var var2387: Int;
        var out154: haxe.io.BytesBuffer;
        var b108: hl.Bytes;
        var pos108: Int;
        var out155: haxe.io.BytesBuffer;
        var b109: hl.Bytes;
        var pos109: Int;
        var out156: haxe.io.BytesBuffer;
        var vSfxRelease: String;
        var out157: haxe.io.BytesBuffer;
        var b110: hl.Bytes;
        var pos110: Int;
        var ofString9: haxe.io.Bytes;
        var var2439: Int;
        var out158: haxe.io.BytesBuffer;
        var b111: hl.Bytes;
        var pos111: Int;
        var out159: haxe.io.BytesBuffer;
        var b112: hl.Bytes;
        var pos112: Int;
        var out160: haxe.io.BytesBuffer;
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
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b5 = (@:privateAccess out8.b);
                pos5 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos5 + 1;
                b5[pos5] = var141;
            } else {
                out9 = __ctx.out;
                if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
                    (@:privateAccess out9.__expand(0));
                }
                b6 = (@:privateAccess out9.b);
                pos6 = (@:privateAccess out9.pos);
                @:privateAccess out9.pos = pos6 + 1;
                b6[pos6] = 128;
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
                bytesAlignBuffer4 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer4.setF32(0, vCharge);
                ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out14.pos += 4;
            if (fbits & 1 != 0) {
                vChargeAnim = v.chargeAnim;
                if (vChargeAnim == null) {
                    out15 = __ctx.out;
                    if ((@:privateAccess out15.pos) == (@:privateAccess out15.size)) {
                        (@:privateAccess out15.__expand(0));
                    }
                    b9 = (@:privateAccess out15.b);
                    pos9 = (@:privateAccess out15.pos);
                    @:privateAccess out15.pos = pos9 + 1;
                    b9[pos9] = 0;
                } else {
                    ofString2 = haxe.io.Bytes.ofString(vChargeAnim, null);
                    var259 = ofString2.length + 1;
                    if (var259 >= 0 && var259 < 128) {
                        out16 = __ctx.out;
                        if ((@:privateAccess out16.pos) == (@:privateAccess out16.size)) {
                            (@:privateAccess out16.__expand(0));
                        }
                        b10 = (@:privateAccess out16.b);
                        pos10 = (@:privateAccess out16.pos);
                        @:privateAccess out16.pos = pos10 + 1;
                        b10[pos10] = var259;
                    } else {
                        out17 = __ctx.out;
                        if ((@:privateAccess out17.pos) == (@:privateAccess out17.size)) {
                            (@:privateAccess out17.__expand(0));
                        }
                        b11 = (@:privateAccess out17.b);
                        pos11 = (@:privateAccess out17.pos);
                        @:privateAccess out17.pos = pos11 + 1;
                        b11[pos11] = 128;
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
                    out19 = __ctx.out;
                    if ((@:privateAccess out19.pos) == (@:privateAccess out19.size)) {
                        (@:privateAccess out19.__expand(0));
                    }
                    b12 = (@:privateAccess out19.b);
                    pos12 = (@:privateAccess out19.pos);
                    @:privateAccess out19.pos = pos12 + 1;
                    b12[pos12] = 0;
                } else {
                    out20 = __ctx.out;
                    if ((@:privateAccess out20.pos) == (@:privateAccess out20.size)) {
                        (@:privateAccess out20.__expand(0));
                    }
                    b13 = (@:privateAccess out20.b);
                    pos13 = (@:privateAccess out20.pos);
                    @:privateAccess out20.pos = pos13 + 1;
                    b13[pos13] = 1;
                    vChargeAnimSpd = cast(v.chargeAnimSpd, Float);
                    out21 = __ctx.out;
                    if ((@:privateAccess out21.size) < (@:privateAccess out21.pos) + 4) {
                        (@:privateAccess out21.__expand(0));
                    }
                    if ((@:privateAccess out21.pos) & 3 == 0) {
                        (@:privateAccess out21.b).setF32((@:privateAccess out21.pos), vChargeAnimSpd);
                    } else {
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
                vExecAnim = v.execAnim;
                if (vExecAnim == null) {
                    out24 = __ctx.out;
                    if ((@:privateAccess out24.pos) == (@:privateAccess out24.size)) {
                        (@:privateAccess out24.__expand(0));
                    }
                    b15 = (@:privateAccess out24.b);
                    pos15 = (@:privateAccess out24.pos);
                    @:privateAccess out24.pos = pos15 + 1;
                    b15[pos15] = 0;
                } else {
                    ofString3 = haxe.io.Bytes.ofString(vExecAnim, null);
                    var398 = ofString3.length + 1;
                    if (var398 >= 0 && var398 < 128) {
                        out25 = __ctx.out;
                        if ((@:privateAccess out25.pos) == (@:privateAccess out25.size)) {
                            (@:privateAccess out25.__expand(0));
                        }
                        b16 = (@:privateAccess out25.b);
                        pos16 = (@:privateAccess out25.pos);
                        @:privateAccess out25.pos = pos16 + 1;
                        b16[pos16] = var398;
                    } else {
                        out26 = __ctx.out;
                        if ((@:privateAccess out26.pos) == (@:privateAccess out26.size)) {
                            (@:privateAccess out26.__expand(0));
                        }
                        b17 = (@:privateAccess out26.b);
                        pos17 = (@:privateAccess out26.pos);
                        @:privateAccess out26.pos = pos17 + 1;
                        b17[pos17] = 128;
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
                    out28 = __ctx.out;
                    if ((@:privateAccess out28.pos) == (@:privateAccess out28.size)) {
                        (@:privateAccess out28.__expand(0));
                    }
                    b18 = (@:privateAccess out28.b);
                    pos18 = (@:privateAccess out28.pos);
                    @:privateAccess out28.pos = pos18 + 1;
                    b18[pos18] = 0;
                } else {
                    out29 = __ctx.out;
                    if ((@:privateAccess out29.pos) == (@:privateAccess out29.size)) {
                        (@:privateAccess out29.__expand(0));
                    }
                    b19 = (@:privateAccess out29.b);
                    pos19 = (@:privateAccess out29.pos);
                    @:privateAccess out29.pos = pos19 + 1;
                    b19[pos19] = 1;
                    vExecAnimSpd = cast(v.execAnimSpd, Float);
                    out30 = __ctx.out;
                    if ((@:privateAccess out30.size) < (@:privateAccess out30.pos) + 4) {
                        (@:privateAccess out30.__expand(0));
                    }
                    if ((@:privateAccess out30.pos) & 3 == 0) {
                        (@:privateAccess out30.b).setF32((@:privateAccess out30.pos), vExecAnimSpd);
                    } else {
                        bytesAlignBuffer7 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                        bytesAlignBuffer7.setF32(0, vExecAnimSpd);
                        ((@:privateAccess out30.b)).blit((@:privateAccess out30.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                    }
                    @:privateAccess out30.pos += 4;
                }
            }
            if (fbits & 16 != 0) {
                vFxId = v.fxId;
                if (vFxId == null) {
                    out31 = __ctx.out;
                    if ((@:privateAccess out31.pos) == (@:privateAccess out31.size)) {
                        (@:privateAccess out31.__expand(0));
                    }
                    b20 = (@:privateAccess out31.b);
                    pos20 = (@:privateAccess out31.pos);
                    @:privateAccess out31.pos = pos20 + 1;
                    b20[pos20] = 0;
                } else {
                    ofString4 = haxe.io.Bytes.ofString(vFxId, null);
                    var500 = ofString4.length + 1;
                    if (var500 >= 0 && var500 < 128) {
                        out32 = __ctx.out;
                        if ((@:privateAccess out32.pos) == (@:privateAccess out32.size)) {
                            (@:privateAccess out32.__expand(0));
                        }
                        b21 = (@:privateAccess out32.b);
                        pos21 = (@:privateAccess out32.pos);
                        @:privateAccess out32.pos = pos21 + 1;
                        b21[pos21] = var500;
                    } else {
                        out33 = __ctx.out;
                        if ((@:privateAccess out33.pos) == (@:privateAccess out33.size)) {
                            (@:privateAccess out33.__expand(0));
                        }
                        b22 = (@:privateAccess out33.b);
                        pos22 = (@:privateAccess out33.pos);
                        @:privateAccess out33.pos = pos22 + 1;
                        b22[pos22] = 128;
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
                out35 = __ctx.out;
                if ((@:privateAccess out35.pos) == (@:privateAccess out35.size)) {
                    (@:privateAccess out35.__expand(0));
                }
                b23 = (@:privateAccess out35.b);
                pos23 = (@:privateAccess out35.pos);
                @:privateAccess out35.pos = pos23 + 1;
                b23[pos23] = vHitFrame;
            } else {
                out36 = __ctx.out;
                if ((@:privateAccess out36.pos) == (@:privateAccess out36.size)) {
                    (@:privateAccess out36.__expand(0));
                }
                b24 = (@:privateAccess out36.b);
                pos24 = (@:privateAccess out36.pos);
                @:privateAccess out36.pos = pos24 + 1;
                b24[pos24] = 128;
                out37 = __ctx.out;
                if ((@:privateAccess out37.size) < (@:privateAccess out37.pos) + 4) {
                    (@:privateAccess out37.__expand(0));
                }
                (@:privateAccess out37.b).setI32((@:privateAccess out37.pos), vHitFrame);
                @:privateAccess out37.pos += 4;
            }
            if (fbits & 32 != 0) {
                vId = v.id;
                if (vId == null) {
                    out38 = __ctx.out;
                    if ((@:privateAccess out38.pos) == (@:privateAccess out38.size)) {
                        (@:privateAccess out38.__expand(0));
                    }
                    b25 = (@:privateAccess out38.b);
                    pos25 = (@:privateAccess out38.pos);
                    @:privateAccess out38.pos = pos25 + 1;
                    b25[pos25] = 0;
                } else {
                    ofString5 = haxe.io.Bytes.ofString(vId, null);
                    var583 = ofString5.length + 1;
                    if (var583 >= 0 && var583 < 128) {
                        out39 = __ctx.out;
                        if ((@:privateAccess out39.pos) == (@:privateAccess out39.size)) {
                            (@:privateAccess out39.__expand(0));
                        }
                        b26 = (@:privateAccess out39.b);
                        pos26 = (@:privateAccess out39.pos);
                        @:privateAccess out39.pos = pos26 + 1;
                        b26[pos26] = var583;
                    } else {
                        out40 = __ctx.out;
                        if ((@:privateAccess out40.pos) == (@:privateAccess out40.size)) {
                            (@:privateAccess out40.__expand(0));
                        }
                        b27 = (@:privateAccess out40.b);
                        pos27 = (@:privateAccess out40.pos);
                        @:privateAccess out40.pos = pos27 + 1;
                        b27[pos27] = 128;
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
                v1 = v.props;
                if (v1 == null) {
                    out45 = __ctx.out;
                    if ((@:privateAccess out45.pos) == (@:privateAccess out45.size)) {
                        (@:privateAccess out45.__expand(0));
                    }
                    b30 = (@:privateAccess out45.b);
                    pos30 = (@:privateAccess out45.pos);
                    @:privateAccess out45.pos = pos30 + 1;
                    b30[pos30] = 0;
                } else {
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
                    var773 = fbits1 + 1;
                    if (fbits1 + 1 >= 0 && fbits1 + 1 < 128) {
                        out46 = __ctx.out;
                        if ((@:privateAccess out46.pos) == (@:privateAccess out46.size)) {
                            (@:privateAccess out46.__expand(0));
                        }
                        b31 = (@:privateAccess out46.b);
                        pos31 = (@:privateAccess out46.pos);
                        @:privateAccess out46.pos = pos31 + 1;
                        b31[pos31] = var773;
                    } else {
                        out47 = __ctx.out;
                        if ((@:privateAccess out47.pos) == (@:privateAccess out47.size)) {
                            (@:privateAccess out47.__expand(0));
                        }
                        b32 = (@:privateAccess out47.b);
                        pos32 = (@:privateAccess out47.pos);
                        @:privateAccess out47.pos = pos32 + 1;
                        b32[pos32] = 128;
                        out48 = __ctx.out;
                        if ((@:privateAccess out48.size) < (@:privateAccess out48.pos) + 4) {
                            (@:privateAccess out48.__expand(0));
                        }
                        (@:privateAccess out48.b).setI32((@:privateAccess out48.pos), var773);
                        @:privateAccess out48.pos += 4;
                    }
                    if (fbits1 & 1 != 0) {
                        if (v1.ang == null) {
                            out49 = __ctx.out;
                            if ((@:privateAccess out49.pos) == (@:privateAccess out49.size)) {
                                (@:privateAccess out49.__expand(0));
                            }
                            b33 = (@:privateAccess out49.b);
                            pos33 = (@:privateAccess out49.pos);
                            @:privateAccess out49.pos = pos33 + 1;
                            b33[pos33] = 0;
                        } else {
                            out50 = __ctx.out;
                            if ((@:privateAccess out50.pos) == (@:privateAccess out50.size)) {
                                (@:privateAccess out50.__expand(0));
                            }
                            b34 = (@:privateAccess out50.b);
                            pos34 = (@:privateAccess out50.pos);
                            @:privateAccess out50.pos = pos34 + 1;
                            b34[pos34] = 1;
                            v1Ang = cast(v1.ang, Float);
                            out51 = __ctx.out;
                            if ((@:privateAccess out51.size) < (@:privateAccess out51.pos) + 4) {
                                (@:privateAccess out51.__expand(0));
                            }
                            if ((@:privateAccess out51.pos) & 3 == 0) {
                                (@:privateAccess out51.b).setF32((@:privateAccess out51.pos), v1Ang);
                            } else {
                                bytesAlignBuffer9 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer9.setF32(0, v1Ang);
                                ((@:privateAccess out51.b)).blit((@:privateAccess out51.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out51.pos += 4;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        if (v1.bump == null) {
                            out52 = __ctx.out;
                            if ((@:privateAccess out52.pos) == (@:privateAccess out52.size)) {
                                (@:privateAccess out52.__expand(0));
                            }
                            b35 = (@:privateAccess out52.b);
                            pos35 = (@:privateAccess out52.pos);
                            @:privateAccess out52.pos = pos35 + 1;
                            b35[pos35] = 0;
                        } else {
                            out53 = __ctx.out;
                            if ((@:privateAccess out53.pos) == (@:privateAccess out53.size)) {
                                (@:privateAccess out53.__expand(0));
                            }
                            b36 = (@:privateAccess out53.b);
                            pos36 = (@:privateAccess out53.pos);
                            @:privateAccess out53.pos = pos36 + 1;
                            b36[pos36] = 1;
                            v1Bump = cast(v1.bump, Float);
                            out54 = __ctx.out;
                            if ((@:privateAccess out54.size) < (@:privateAccess out54.pos) + 4) {
                                (@:privateAccess out54.__expand(0));
                            }
                            if ((@:privateAccess out54.pos) & 3 == 0) {
                                (@:privateAccess out54.b).setF32((@:privateAccess out54.pos), v1Bump);
                            } else {
                                bytesAlignBuffer10 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer10.setF32(0, v1Bump);
                                ((@:privateAccess out54.b)).blit((@:privateAccess out54.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out54.pos += 4;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        if (v1.canCancelOtherSkills == null) {
                            out55 = __ctx.out;
                            if ((@:privateAccess out55.pos) == (@:privateAccess out55.size)) {
                                (@:privateAccess out55.__expand(0));
                            }
                            b37 = (@:privateAccess out55.b);
                            pos37 = (@:privateAccess out55.pos);
                            @:privateAccess out55.pos = pos37 + 1;
                            b37[pos37] = 0;
                        } else {
                            out56 = __ctx.out;
                            if ((@:privateAccess out56.pos) == (@:privateAccess out56.size)) {
                                (@:privateAccess out56.__expand(0));
                            }
                            b38 = (@:privateAccess out56.b);
                            pos38 = (@:privateAccess out56.pos);
                            @:privateAccess out56.pos = pos38 + 1;
                            b38[pos38] = 1;
                            var927 = (cast(v1.canCancelOtherSkills, Bool) ? 1 : 0);
                            out57 = __ctx.out;
                            if ((@:privateAccess out57.pos) == (@:privateAccess out57.size)) {
                                (@:privateAccess out57.__expand(0));
                            }
                            b39 = (@:privateAccess out57.b);
                            pos39 = (@:privateAccess out57.pos);
                            @:privateAccess out57.pos = pos39 + 1;
                            b39[pos39] = var927;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        if (v1.canTriggerThroughWall == null) {
                            out58 = __ctx.out;
                            if ((@:privateAccess out58.pos) == (@:privateAccess out58.size)) {
                                (@:privateAccess out58.__expand(0));
                            }
                            b40 = (@:privateAccess out58.b);
                            pos40 = (@:privateAccess out58.pos);
                            @:privateAccess out58.pos = pos40 + 1;
                            b40[pos40] = 0;
                        } else {
                            out59 = __ctx.out;
                            if ((@:privateAccess out59.pos) == (@:privateAccess out59.size)) {
                                (@:privateAccess out59.__expand(0));
                            }
                            b41 = (@:privateAccess out59.b);
                            pos41 = (@:privateAccess out59.pos);
                            @:privateAccess out59.pos = pos41 + 1;
                            b41[pos41] = 1;
                            var960 = (cast(v1.canTriggerThroughWall, Bool) ? 1 : 0);
                            out60 = __ctx.out;
                            if ((@:privateAccess out60.pos) == (@:privateAccess out60.size)) {
                                (@:privateAccess out60.__expand(0));
                            }
                            b42 = (@:privateAccess out60.b);
                            pos42 = (@:privateAccess out60.pos);
                            @:privateAccess out60.pos = pos42 + 1;
                            b42[pos42] = var960;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        if (v1.chance == null) {
                            out61 = __ctx.out;
                            if ((@:privateAccess out61.pos) == (@:privateAccess out61.size)) {
                                (@:privateAccess out61.__expand(0));
                            }
                            b43 = (@:privateAccess out61.b);
                            pos43 = (@:privateAccess out61.pos);
                            @:privateAccess out61.pos = pos43 + 1;
                            b43[pos43] = 0;
                        } else {
                            out62 = __ctx.out;
                            if ((@:privateAccess out62.pos) == (@:privateAccess out62.size)) {
                                (@:privateAccess out62.__expand(0));
                            }
                            b44 = (@:privateAccess out62.b);
                            pos44 = (@:privateAccess out62.pos);
                            @:privateAccess out62.pos = pos44 + 1;
                            b44[pos44] = 1;
                            v1Chance = cast(v1.chance, Float);
                            out63 = __ctx.out;
                            if ((@:privateAccess out63.size) < (@:privateAccess out63.pos) + 4) {
                                (@:privateAccess out63.__expand(0));
                            }
                            if ((@:privateAccess out63.pos) & 3 == 0) {
                                (@:privateAccess out63.b).setF32((@:privateAccess out63.pos), v1Chance);
                            } else {
                                bytesAlignBuffer11 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer11.setF32(0, v1Chance);
                                ((@:privateAccess out63.b)).blit((@:privateAccess out63.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out63.pos += 4;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        if (v1.count == null) {
                            out64 = __ctx.out;
                            if ((@:privateAccess out64.pos) == (@:privateAccess out64.size)) {
                                (@:privateAccess out64.__expand(0));
                            }
                            b45 = (@:privateAccess out64.b);
                            pos45 = (@:privateAccess out64.pos);
                            @:privateAccess out64.pos = pos45 + 1;
                            b45[pos45] = 0;
                        } else {
                            out65 = __ctx.out;
                            if ((@:privateAccess out65.pos) == (@:privateAccess out65.size)) {
                                (@:privateAccess out65.__expand(0));
                            }
                            b46 = (@:privateAccess out65.b);
                            pos46 = (@:privateAccess out65.pos);
                            @:privateAccess out65.pos = pos46 + 1;
                            b46[pos46] = 1;
                            v1Count = cast(v1.count, Int);
                            if (v1Count >= 0 && v1Count < 128) {
                                out66 = __ctx.out;
                                if ((@:privateAccess out66.pos) == (@:privateAccess out66.size)) {
                                    (@:privateAccess out66.__expand(0));
                                }
                                b47 = (@:privateAccess out66.b);
                                pos47 = (@:privateAccess out66.pos);
                                @:privateAccess out66.pos = pos47 + 1;
                                b47[pos47] = v1Count;
                            } else {
                                out67 = __ctx.out;
                                if ((@:privateAccess out67.pos) == (@:privateAccess out67.size)) {
                                    (@:privateAccess out67.__expand(0));
                                }
                                b48 = (@:privateAccess out67.b);
                                pos48 = (@:privateAccess out67.pos);
                                @:privateAccess out67.pos = pos48 + 1;
                                b48[pos48] = 128;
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
                            out69 = __ctx.out;
                            if ((@:privateAccess out69.pos) == (@:privateAccess out69.size)) {
                                (@:privateAccess out69.__expand(0));
                            }
                            b49 = (@:privateAccess out69.b);
                            pos49 = (@:privateAccess out69.pos);
                            @:privateAccess out69.pos = pos49 + 1;
                            b49[pos49] = 0;
                        } else {
                            out70 = __ctx.out;
                            if ((@:privateAccess out70.pos) == (@:privateAccess out70.size)) {
                                (@:privateAccess out70.__expand(0));
                            }
                            b50 = (@:privateAccess out70.b);
                            pos50 = (@:privateAccess out70.pos);
                            @:privateAccess out70.pos = pos50 + 1;
                            b50[pos50] = 1;
                            v1Delay = cast(v1.delay, Float);
                            out71 = __ctx.out;
                            if ((@:privateAccess out71.size) < (@:privateAccess out71.pos) + 4) {
                                (@:privateAccess out71.__expand(0));
                            }
                            if ((@:privateAccess out71.pos) & 3 == 0) {
                                (@:privateAccess out71.b).setF32((@:privateAccess out71.pos), v1Delay);
                            } else {
                                bytesAlignBuffer12 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer12.setF32(0, v1Delay);
                                ((@:privateAccess out71.b)).blit((@:privateAccess out71.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out71.pos += 4;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        if (v1.distance == null) {
                            out72 = __ctx.out;
                            if ((@:privateAccess out72.pos) == (@:privateAccess out72.size)) {
                                (@:privateAccess out72.__expand(0));
                            }
                            b51 = (@:privateAccess out72.b);
                            pos51 = (@:privateAccess out72.pos);
                            @:privateAccess out72.pos = pos51 + 1;
                            b51[pos51] = 0;
                        } else {
                            out73 = __ctx.out;
                            if ((@:privateAccess out73.pos) == (@:privateAccess out73.size)) {
                                (@:privateAccess out73.__expand(0));
                            }
                            b52 = (@:privateAccess out73.b);
                            pos52 = (@:privateAccess out73.pos);
                            @:privateAccess out73.pos = pos52 + 1;
                            b52[pos52] = 1;
                            v1Distance = cast(v1.distance, Float);
                            out74 = __ctx.out;
                            if ((@:privateAccess out74.size) < (@:privateAccess out74.pos) + 4) {
                                (@:privateAccess out74.__expand(0));
                            }
                            if ((@:privateAccess out74.pos) & 3 == 0) {
                                (@:privateAccess out74.b).setF32((@:privateAccess out74.pos), v1Distance);
                            } else {
                                bytesAlignBuffer13 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer13.setF32(0, v1Distance);
                                ((@:privateAccess out74.b)).blit((@:privateAccess out74.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out74.pos += 4;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        if (v1.dps == null) {
                            out75 = __ctx.out;
                            if ((@:privateAccess out75.pos) == (@:privateAccess out75.size)) {
                                (@:privateAccess out75.__expand(0));
                            }
                            b53 = (@:privateAccess out75.b);
                            pos53 = (@:privateAccess out75.pos);
                            @:privateAccess out75.pos = pos53 + 1;
                            b53[pos53] = 0;
                        } else {
                            out76 = __ctx.out;
                            if ((@:privateAccess out76.pos) == (@:privateAccess out76.size)) {
                                (@:privateAccess out76.__expand(0));
                            }
                            b54 = (@:privateAccess out76.b);
                            pos54 = (@:privateAccess out76.pos);
                            @:privateAccess out76.pos = pos54 + 1;
                            b54[pos54] = 1;
                            v1Dps = cast(v1.dps, Int);
                            if (v1Dps >= 0 && v1Dps < 128) {
                                out77 = __ctx.out;
                                if ((@:privateAccess out77.pos) == (@:privateAccess out77.size)) {
                                    (@:privateAccess out77.__expand(0));
                                }
                                b55 = (@:privateAccess out77.b);
                                pos55 = (@:privateAccess out77.pos);
                                @:privateAccess out77.pos = pos55 + 1;
                                b55[pos55] = v1Dps;
                            } else {
                                out78 = __ctx.out;
                                if ((@:privateAccess out78.pos) == (@:privateAccess out78.size)) {
                                    (@:privateAccess out78.__expand(0));
                                }
                                b56 = (@:privateAccess out78.b);
                                pos56 = (@:privateAccess out78.pos);
                                @:privateAccess out78.pos = pos56 + 1;
                                b56[pos56] = 128;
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
                            out80 = __ctx.out;
                            if ((@:privateAccess out80.pos) == (@:privateAccess out80.size)) {
                                (@:privateAccess out80.__expand(0));
                            }
                            b57 = (@:privateAccess out80.b);
                            pos57 = (@:privateAccess out80.pos);
                            @:privateAccess out80.pos = pos57 + 1;
                            b57[pos57] = 0;
                        } else {
                            out81 = __ctx.out;
                            if ((@:privateAccess out81.pos) == (@:privateAccess out81.size)) {
                                (@:privateAccess out81.__expand(0));
                            }
                            b58 = (@:privateAccess out81.b);
                            pos58 = (@:privateAccess out81.pos);
                            @:privateAccess out81.pos = pos58 + 1;
                            b58[pos58] = 1;
                            v1Duration = cast(v1.duration, Float);
                            out82 = __ctx.out;
                            if ((@:privateAccess out82.size) < (@:privateAccess out82.pos) + 4) {
                                (@:privateAccess out82.__expand(0));
                            }
                            if ((@:privateAccess out82.pos) & 3 == 0) {
                                (@:privateAccess out82.b).setF32((@:privateAccess out82.pos), v1Duration);
                            } else {
                                bytesAlignBuffer14 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer14.setF32(0, v1Duration);
                                ((@:privateAccess out82.b)).blit((@:privateAccess out82.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out82.pos += 4;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        if (v1.duration2 == null) {
                            out83 = __ctx.out;
                            if ((@:privateAccess out83.pos) == (@:privateAccess out83.size)) {
                                (@:privateAccess out83.__expand(0));
                            }
                            b59 = (@:privateAccess out83.b);
                            pos59 = (@:privateAccess out83.pos);
                            @:privateAccess out83.pos = pos59 + 1;
                            b59[pos59] = 0;
                        } else {
                            out84 = __ctx.out;
                            if ((@:privateAccess out84.pos) == (@:privateAccess out84.size)) {
                                (@:privateAccess out84.__expand(0));
                            }
                            b60 = (@:privateAccess out84.b);
                            pos60 = (@:privateAccess out84.pos);
                            @:privateAccess out84.pos = pos60 + 1;
                            b60[pos60] = 1;
                            v1Duration2 = cast(v1.duration2, Float);
                            out85 = __ctx.out;
                            if ((@:privateAccess out85.size) < (@:privateAccess out85.pos) + 4) {
                                (@:privateAccess out85.__expand(0));
                            }
                            if ((@:privateAccess out85.pos) & 3 == 0) {
                                (@:privateAccess out85.b).setF32((@:privateAccess out85.pos), v1Duration2);
                            } else {
                                bytesAlignBuffer15 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer15.setF32(0, v1Duration2);
                                ((@:privateAccess out85.b)).blit((@:privateAccess out85.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out85.pos += 4;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        if (v1.effectCD == null) {
                            out86 = __ctx.out;
                            if ((@:privateAccess out86.pos) == (@:privateAccess out86.size)) {
                                (@:privateAccess out86.__expand(0));
                            }
                            b61 = (@:privateAccess out86.b);
                            pos61 = (@:privateAccess out86.pos);
                            @:privateAccess out86.pos = pos61 + 1;
                            b61[pos61] = 0;
                        } else {
                            out87 = __ctx.out;
                            if ((@:privateAccess out87.pos) == (@:privateAccess out87.size)) {
                                (@:privateAccess out87.__expand(0));
                            }
                            b62 = (@:privateAccess out87.b);
                            pos62 = (@:privateAccess out87.pos);
                            @:privateAccess out87.pos = pos62 + 1;
                            b62[pos62] = 1;
                            v1EffectCD = cast(v1.effectCD, Float);
                            out88 = __ctx.out;
                            if ((@:privateAccess out88.size) < (@:privateAccess out88.pos) + 4) {
                                (@:privateAccess out88.__expand(0));
                            }
                            if ((@:privateAccess out88.pos) & 3 == 0) {
                                (@:privateAccess out88.b).setF32((@:privateAccess out88.pos), v1EffectCD);
                            } else {
                                bytesAlignBuffer16 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer16.setF32(0, v1EffectCD);
                                ((@:privateAccess out88.b)).blit((@:privateAccess out88.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out88.pos += 4;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        if (v1.frict == null) {
                            out89 = __ctx.out;
                            if ((@:privateAccess out89.pos) == (@:privateAccess out89.size)) {
                                (@:privateAccess out89.__expand(0));
                            }
                            b63 = (@:privateAccess out89.b);
                            pos63 = (@:privateAccess out89.pos);
                            @:privateAccess out89.pos = pos63 + 1;
                            b63[pos63] = 0;
                        } else {
                            out90 = __ctx.out;
                            if ((@:privateAccess out90.pos) == (@:privateAccess out90.size)) {
                                (@:privateAccess out90.__expand(0));
                            }
                            b64 = (@:privateAccess out90.b);
                            pos64 = (@:privateAccess out90.pos);
                            @:privateAccess out90.pos = pos64 + 1;
                            b64[pos64] = 1;
                            v1Frict = cast(v1.frict, Float);
                            out91 = __ctx.out;
                            if ((@:privateAccess out91.size) < (@:privateAccess out91.pos) + 4) {
                                (@:privateAccess out91.__expand(0));
                            }
                            if ((@:privateAccess out91.pos) & 3 == 0) {
                                (@:privateAccess out91.b).setF32((@:privateAccess out91.pos), v1Frict);
                            } else {
                                bytesAlignBuffer17 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer17.setF32(0, v1Frict);
                                ((@:privateAccess out91.b)).blit((@:privateAccess out91.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out91.pos += 4;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        if (v1.height == null) {
                            out92 = __ctx.out;
                            if ((@:privateAccess out92.pos) == (@:privateAccess out92.size)) {
                                (@:privateAccess out92.__expand(0));
                            }
                            b65 = (@:privateAccess out92.b);
                            pos65 = (@:privateAccess out92.pos);
                            @:privateAccess out92.pos = pos65 + 1;
                            b65[pos65] = 0;
                        } else {
                            out93 = __ctx.out;
                            if ((@:privateAccess out93.pos) == (@:privateAccess out93.size)) {
                                (@:privateAccess out93.__expand(0));
                            }
                            b66 = (@:privateAccess out93.b);
                            pos66 = (@:privateAccess out93.pos);
                            @:privateAccess out93.pos = pos66 + 1;
                            b66[pos66] = 1;
                            v1Height = cast(v1.height, Float);
                            out94 = __ctx.out;
                            if ((@:privateAccess out94.size) < (@:privateAccess out94.pos) + 4) {
                                (@:privateAccess out94.__expand(0));
                            }
                            if ((@:privateAccess out94.pos) & 3 == 0) {
                                (@:privateAccess out94.b).setF32((@:privateAccess out94.pos), v1Height);
                            } else {
                                bytesAlignBuffer18 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer18.setF32(0, v1Height);
                                ((@:privateAccess out94.b)).blit((@:privateAccess out94.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out94.pos += 4;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        if (v1.life == null) {
                            out95 = __ctx.out;
                            if ((@:privateAccess out95.pos) == (@:privateAccess out95.size)) {
                                (@:privateAccess out95.__expand(0));
                            }
                            b67 = (@:privateAccess out95.b);
                            pos67 = (@:privateAccess out95.pos);
                            @:privateAccess out95.pos = pos67 + 1;
                            b67[pos67] = 0;
                        } else {
                            out96 = __ctx.out;
                            if ((@:privateAccess out96.pos) == (@:privateAccess out96.size)) {
                                (@:privateAccess out96.__expand(0));
                            }
                            b68 = (@:privateAccess out96.b);
                            pos68 = (@:privateAccess out96.pos);
                            @:privateAccess out96.pos = pos68 + 1;
                            b68[pos68] = 1;
                            v1Life = cast(v1.life, Float);
                            out97 = __ctx.out;
                            if ((@:privateAccess out97.size) < (@:privateAccess out97.pos) + 4) {
                                (@:privateAccess out97.__expand(0));
                            }
                            if ((@:privateAccess out97.pos) & 3 == 0) {
                                (@:privateAccess out97.b).setF32((@:privateAccess out97.pos), v1Life);
                            } else {
                                bytesAlignBuffer19 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer19.setF32(0, v1Life);
                                ((@:privateAccess out97.b)).blit((@:privateAccess out97.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out97.pos += 4;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        if (v1.lock == null) {
                            out98 = __ctx.out;
                            if ((@:privateAccess out98.pos) == (@:privateAccess out98.size)) {
                                (@:privateAccess out98.__expand(0));
                            }
                            b69 = (@:privateAccess out98.b);
                            pos69 = (@:privateAccess out98.pos);
                            @:privateAccess out98.pos = pos69 + 1;
                            b69[pos69] = 0;
                        } else {
                            out99 = __ctx.out;
                            if ((@:privateAccess out99.pos) == (@:privateAccess out99.size)) {
                                (@:privateAccess out99.__expand(0));
                            }
                            b70 = (@:privateAccess out99.b);
                            pos70 = (@:privateAccess out99.pos);
                            @:privateAccess out99.pos = pos70 + 1;
                            b70[pos70] = 1;
                            v1Lock = cast(v1.lock, Float);
                            out100 = __ctx.out;
                            if ((@:privateAccess out100.size) < (@:privateAccess out100.pos) + 4) {
                                (@:privateAccess out100.__expand(0));
                            }
                            if ((@:privateAccess out100.pos) & 3 == 0) {
                                (@:privateAccess out100.b).setF32((@:privateAccess out100.pos), v1Lock);
                            } else {
                                bytesAlignBuffer20 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer20.setF32(0, v1Lock);
                                ((@:privateAccess out100.b)).blit((@:privateAccess out100.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out100.pos += 4;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        if (v1.max == null) {
                            out101 = __ctx.out;
                            if ((@:privateAccess out101.pos) == (@:privateAccess out101.size)) {
                                (@:privateAccess out101.__expand(0));
                            }
                            b71 = (@:privateAccess out101.b);
                            pos71 = (@:privateAccess out101.pos);
                            @:privateAccess out101.pos = pos71 + 1;
                            b71[pos71] = 0;
                        } else {
                            out102 = __ctx.out;
                            if ((@:privateAccess out102.pos) == (@:privateAccess out102.size)) {
                                (@:privateAccess out102.__expand(0));
                            }
                            b72 = (@:privateAccess out102.b);
                            pos72 = (@:privateAccess out102.pos);
                            @:privateAccess out102.pos = pos72 + 1;
                            b72[pos72] = 1;
                            v1Max = cast(v1.max, Int);
                            if (v1Max >= 0 && v1Max < 128) {
                                out103 = __ctx.out;
                                if ((@:privateAccess out103.pos) == (@:privateAccess out103.size)) {
                                    (@:privateAccess out103.__expand(0));
                                }
                                b73 = (@:privateAccess out103.b);
                                pos73 = (@:privateAccess out103.pos);
                                @:privateAccess out103.pos = pos73 + 1;
                                b73[pos73] = v1Max;
                            } else {
                                out104 = __ctx.out;
                                if ((@:privateAccess out104.pos) == (@:privateAccess out104.size)) {
                                    (@:privateAccess out104.__expand(0));
                                }
                                b74 = (@:privateAccess out104.b);
                                pos74 = (@:privateAccess out104.pos);
                                @:privateAccess out104.pos = pos74 + 1;
                                b74[pos74] = 128;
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
                        v1Mob = v1.mob;
                        if (v1Mob == null) {
                            out106 = __ctx.out;
                            if ((@:privateAccess out106.pos) == (@:privateAccess out106.size)) {
                                (@:privateAccess out106.__expand(0));
                            }
                            b75 = (@:privateAccess out106.b);
                            pos75 = (@:privateAccess out106.pos);
                            @:privateAccess out106.pos = pos75 + 1;
                            b75[pos75] = 0;
                        } else {
                            ofString6 = haxe.io.Bytes.ofString(v1Mob, null);
                            var1648 = ofString6.length + 1;
                            if (var1648 >= 0 && var1648 < 128) {
                                out107 = __ctx.out;
                                if ((@:privateAccess out107.pos) == (@:privateAccess out107.size)) {
                                    (@:privateAccess out107.__expand(0));
                                }
                                b76 = (@:privateAccess out107.b);
                                pos76 = (@:privateAccess out107.pos);
                                @:privateAccess out107.pos = pos76 + 1;
                                b76[pos76] = var1648;
                            } else {
                                out108 = __ctx.out;
                                if ((@:privateAccess out108.pos) == (@:privateAccess out108.size)) {
                                    (@:privateAccess out108.__expand(0));
                                }
                                b77 = (@:privateAccess out108.b);
                                pos77 = (@:privateAccess out108.pos);
                                @:privateAccess out108.pos = pos77 + 1;
                                b77[pos77] = 128;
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
                            out110 = __ctx.out;
                            if ((@:privateAccess out110.pos) == (@:privateAccess out110.size)) {
                                (@:privateAccess out110.__expand(0));
                            }
                            b78 = (@:privateAccess out110.b);
                            pos78 = (@:privateAccess out110.pos);
                            @:privateAccess out110.pos = pos78 + 1;
                            b78[pos78] = 0;
                        } else {
                            out111 = __ctx.out;
                            if ((@:privateAccess out111.pos) == (@:privateAccess out111.size)) {
                                (@:privateAccess out111.__expand(0));
                            }
                            b79 = (@:privateAccess out111.b);
                            pos79 = (@:privateAccess out111.pos);
                            @:privateAccess out111.pos = pos79 + 1;
                            b79[pos79] = 1;
                            v1Move = cast(v1.move, Float);
                            out112 = __ctx.out;
                            if ((@:privateAccess out112.size) < (@:privateAccess out112.pos) + 4) {
                                (@:privateAccess out112.__expand(0));
                            }
                            if ((@:privateAccess out112.pos) & 3 == 0) {
                                (@:privateAccess out112.b).setF32((@:privateAccess out112.pos), v1Move);
                            } else {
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
                            out113 = __ctx.out;
                            if ((@:privateAccess out113.pos) == (@:privateAccess out113.size)) {
                                (@:privateAccess out113.__expand(0));
                            }
                            b80 = (@:privateAccess out113.b);
                            pos80 = (@:privateAccess out113.pos);
                            @:privateAccess out113.pos = pos80 + 1;
                            b80[pos80] = 0;
                        } else {
                            out114 = __ctx.out;
                            if ((@:privateAccess out114.pos) == (@:privateAccess out114.size)) {
                                (@:privateAccess out114.__expand(0));
                            }
                            b81 = (@:privateAccess out114.b);
                            pos81 = (@:privateAccess out114.pos);
                            @:privateAccess out114.pos = pos81 + 1;
                            b81[pos81] = 1;
                            v1Range = cast(v1.range, Int);
                            if (v1Range >= 0 && v1Range < 128) {
                                out115 = __ctx.out;
                                if ((@:privateAccess out115.pos) == (@:privateAccess out115.size)) {
                                    (@:privateAccess out115.__expand(0));
                                }
                                b82 = (@:privateAccess out115.b);
                                pos82 = (@:privateAccess out115.pos);
                                @:privateAccess out115.pos = pos82 + 1;
                                b82[pos82] = v1Range;
                            } else {
                                out116 = __ctx.out;
                                if ((@:privateAccess out116.pos) == (@:privateAccess out116.size)) {
                                    (@:privateAccess out116.__expand(0));
                                }
                                b83 = (@:privateAccess out116.b);
                                pos83 = (@:privateAccess out116.pos);
                                @:privateAccess out116.pos = pos83 + 1;
                                b83[pos83] = 128;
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
                            out118 = __ctx.out;
                            if ((@:privateAccess out118.pos) == (@:privateAccess out118.size)) {
                                (@:privateAccess out118.__expand(0));
                            }
                            b84 = (@:privateAccess out118.b);
                            pos84 = (@:privateAccess out118.pos);
                            @:privateAccess out118.pos = pos84 + 1;
                            b84[pos84] = 0;
                        } else {
                            out119 = __ctx.out;
                            if ((@:privateAccess out119.pos) == (@:privateAccess out119.size)) {
                                (@:privateAccess out119.__expand(0));
                            }
                            b85 = (@:privateAccess out119.b);
                            pos85 = (@:privateAccess out119.pos);
                            @:privateAccess out119.pos = pos85 + 1;
                            b85[pos85] = 1;
                            v1Speed = cast(v1.speed, Float);
                            out120 = __ctx.out;
                            if ((@:privateAccess out120.size) < (@:privateAccess out120.pos) + 4) {
                                (@:privateAccess out120.__expand(0));
                            }
                            if ((@:privateAccess out120.pos) & 3 == 0) {
                                (@:privateAccess out120.b).setF32((@:privateAccess out120.pos), v1Speed);
                            } else {
                                bytesAlignBuffer22 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer22.setF32(0, v1Speed);
                                ((@:privateAccess out120.b)).blit((@:privateAccess out120.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out120.pos += 4;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        if (v1.stayDuration == null) {
                            out121 = __ctx.out;
                            if ((@:privateAccess out121.pos) == (@:privateAccess out121.size)) {
                                (@:privateAccess out121.__expand(0));
                            }
                            b86 = (@:privateAccess out121.b);
                            pos86 = (@:privateAccess out121.pos);
                            @:privateAccess out121.pos = pos86 + 1;
                            b86[pos86] = 0;
                        } else {
                            out122 = __ctx.out;
                            if ((@:privateAccess out122.pos) == (@:privateAccess out122.size)) {
                                (@:privateAccess out122.__expand(0));
                            }
                            b87 = (@:privateAccess out122.b);
                            pos87 = (@:privateAccess out122.pos);
                            @:privateAccess out122.pos = pos87 + 1;
                            b87[pos87] = 1;
                            v1StayDuration = cast(v1.stayDuration, Float);
                            out123 = __ctx.out;
                            if ((@:privateAccess out123.size) < (@:privateAccess out123.pos) + 4) {
                                (@:privateAccess out123.__expand(0));
                            }
                            if ((@:privateAccess out123.pos) & 3 == 0) {
                                (@:privateAccess out123.b).setF32((@:privateAccess out123.pos), v1StayDuration);
                            } else {
                                bytesAlignBuffer23 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer23.setF32(0, v1StayDuration);
                                ((@:privateAccess out123.b)).blit((@:privateAccess out123.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out123.pos += 4;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        if (v1.stunTime == null) {
                            out124 = __ctx.out;
                            if ((@:privateAccess out124.pos) == (@:privateAccess out124.size)) {
                                (@:privateAccess out124.__expand(0));
                            }
                            b88 = (@:privateAccess out124.b);
                            pos88 = (@:privateAccess out124.pos);
                            @:privateAccess out124.pos = pos88 + 1;
                            b88[pos88] = 0;
                        } else {
                            out125 = __ctx.out;
                            if ((@:privateAccess out125.pos) == (@:privateAccess out125.size)) {
                                (@:privateAccess out125.__expand(0));
                            }
                            b89 = (@:privateAccess out125.b);
                            pos89 = (@:privateAccess out125.pos);
                            @:privateAccess out125.pos = pos89 + 1;
                            b89[pos89] = 1;
                            v1StunTime = cast(v1.stunTime, Float);
                            out126 = __ctx.out;
                            if ((@:privateAccess out126.size) < (@:privateAccess out126.pos) + 4) {
                                (@:privateAccess out126.__expand(0));
                            }
                            if ((@:privateAccess out126.pos) & 3 == 0) {
                                (@:privateAccess out126.b).setF32((@:privateAccess out126.pos), v1StunTime);
                            } else {
                                bytesAlignBuffer24 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer24.setF32(0, v1StunTime);
                                ((@:privateAccess out126.b)).blit((@:privateAccess out126.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out126.pos += 4;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        if (v1.tick == null) {
                            out127 = __ctx.out;
                            if ((@:privateAccess out127.pos) == (@:privateAccess out127.size)) {
                                (@:privateAccess out127.__expand(0));
                            }
                            b90 = (@:privateAccess out127.b);
                            pos90 = (@:privateAccess out127.pos);
                            @:privateAccess out127.pos = pos90 + 1;
                            b90[pos90] = 0;
                        } else {
                            out128 = __ctx.out;
                            if ((@:privateAccess out128.pos) == (@:privateAccess out128.size)) {
                                (@:privateAccess out128.__expand(0));
                            }
                            b91 = (@:privateAccess out128.b);
                            pos91 = (@:privateAccess out128.pos);
                            @:privateAccess out128.pos = pos91 + 1;
                            b91[pos91] = 1;
                            v1Tick = cast(v1.tick, Float);
                            out129 = __ctx.out;
                            if ((@:privateAccess out129.size) < (@:privateAccess out129.pos) + 4) {
                                (@:privateAccess out129.__expand(0));
                            }
                            if ((@:privateAccess out129.pos) & 3 == 0) {
                                (@:privateAccess out129.b).setF32((@:privateAccess out129.pos), v1Tick);
                            } else {
                                bytesAlignBuffer25 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer25.setF32(0, v1Tick);
                                ((@:privateAccess out129.b)).blit((@:privateAccess out129.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out129.pos += 4;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        if (v1.triggerDelay == null) {
                            out130 = __ctx.out;
                            if ((@:privateAccess out130.pos) == (@:privateAccess out130.size)) {
                                (@:privateAccess out130.__expand(0));
                            }
                            b92 = (@:privateAccess out130.b);
                            pos92 = (@:privateAccess out130.pos);
                            @:privateAccess out130.pos = pos92 + 1;
                            b92[pos92] = 0;
                        } else {
                            out131 = __ctx.out;
                            if ((@:privateAccess out131.pos) == (@:privateAccess out131.size)) {
                                (@:privateAccess out131.__expand(0));
                            }
                            b93 = (@:privateAccess out131.b);
                            pos93 = (@:privateAccess out131.pos);
                            @:privateAccess out131.pos = pos93 + 1;
                            b93[pos93] = 1;
                            v1TriggerDelay = cast(v1.triggerDelay, Float);
                            out132 = __ctx.out;
                            if ((@:privateAccess out132.size) < (@:privateAccess out132.pos) + 4) {
                                (@:privateAccess out132.__expand(0));
                            }
                            if ((@:privateAccess out132.pos) & 3 == 0) {
                                (@:privateAccess out132.b).setF32((@:privateAccess out132.pos), v1TriggerDelay);
                            } else {
                                bytesAlignBuffer26 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer26.setF32(0, v1TriggerDelay);
                                ((@:privateAccess out132.b)).blit((@:privateAccess out132.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out132.pos += 4;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        if (v1.triggerDelay2 == null) {
                            out133 = __ctx.out;
                            if ((@:privateAccess out133.pos) == (@:privateAccess out133.size)) {
                                (@:privateAccess out133.__expand(0));
                            }
                            b94 = (@:privateAccess out133.b);
                            pos94 = (@:privateAccess out133.pos);
                            @:privateAccess out133.pos = pos94 + 1;
                            b94[pos94] = 0;
                        } else {
                            out134 = __ctx.out;
                            if ((@:privateAccess out134.pos) == (@:privateAccess out134.size)) {
                                (@:privateAccess out134.__expand(0));
                            }
                            b95 = (@:privateAccess out134.b);
                            pos95 = (@:privateAccess out134.pos);
                            @:privateAccess out134.pos = pos95 + 1;
                            b95[pos95] = 1;
                            v1TriggerDelay2 = cast(v1.triggerDelay2, Float);
                            out135 = __ctx.out;
                            if ((@:privateAccess out135.size) < (@:privateAccess out135.pos) + 4) {
                                (@:privateAccess out135.__expand(0));
                            }
                            if ((@:privateAccess out135.pos) & 3 == 0) {
                                (@:privateAccess out135.b).setF32((@:privateAccess out135.pos), v1TriggerDelay2);
                            } else {
                                bytesAlignBuffer27 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer27.setF32(0, v1TriggerDelay2);
                                ((@:privateAccess out135.b)).blit((@:privateAccess out135.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out135.pos += 4;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        if (v1.triggerDistance == null) {
                            out136 = __ctx.out;
                            if ((@:privateAccess out136.pos) == (@:privateAccess out136.size)) {
                                (@:privateAccess out136.__expand(0));
                            }
                            b96 = (@:privateAccess out136.b);
                            pos96 = (@:privateAccess out136.pos);
                            @:privateAccess out136.pos = pos96 + 1;
                            b96[pos96] = 0;
                        } else {
                            out137 = __ctx.out;
                            if ((@:privateAccess out137.pos) == (@:privateAccess out137.size)) {
                                (@:privateAccess out137.__expand(0));
                            }
                            b97 = (@:privateAccess out137.b);
                            pos97 = (@:privateAccess out137.pos);
                            @:privateAccess out137.pos = pos97 + 1;
                            b97[pos97] = 1;
                            v1TriggerDistance = cast(v1.triggerDistance, Float);
                            out138 = __ctx.out;
                            if ((@:privateAccess out138.size) < (@:privateAccess out138.pos) + 4) {
                                (@:privateAccess out138.__expand(0));
                            }
                            if ((@:privateAccess out138.pos) & 3 == 0) {
                                (@:privateAccess out138.b).setF32((@:privateAccess out138.pos), v1TriggerDistance);
                            } else {
                                bytesAlignBuffer28 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer28.setF32(0, v1TriggerDistance);
                                ((@:privateAccess out138.b)).blit((@:privateAccess out138.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out138.pos += 4;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        if (v1.width == null) {
                            out139 = __ctx.out;
                            if ((@:privateAccess out139.pos) == (@:privateAccess out139.size)) {
                                (@:privateAccess out139.__expand(0));
                            }
                            b98 = (@:privateAccess out139.b);
                            pos98 = (@:privateAccess out139.pos);
                            @:privateAccess out139.pos = pos98 + 1;
                            b98[pos98] = 0;
                        } else {
                            out140 = __ctx.out;
                            if ((@:privateAccess out140.pos) == (@:privateAccess out140.size)) {
                                (@:privateAccess out140.__expand(0));
                            }
                            b99 = (@:privateAccess out140.b);
                            pos99 = (@:privateAccess out140.pos);
                            @:privateAccess out140.pos = pos99 + 1;
                            b99[pos99] = 1;
                            v1Width = cast(v1.width, Float);
                            out141 = __ctx.out;
                            if ((@:privateAccess out141.size) < (@:privateAccess out141.pos) + 4) {
                                (@:privateAccess out141.__expand(0));
                            }
                            if ((@:privateAccess out141.pos) & 3 == 0) {
                                (@:privateAccess out141.b).setF32((@:privateAccess out141.pos), v1Width);
                            } else {
                                bytesAlignBuffer29 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer29.setF32(0, v1Width);
                                ((@:privateAccess out141.b)).blit((@:privateAccess out141.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out141.pos += 4;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        if (v1.x == null) {
                            out142 = __ctx.out;
                            if ((@:privateAccess out142.pos) == (@:privateAccess out142.size)) {
                                (@:privateAccess out142.__expand(0));
                            }
                            b100 = (@:privateAccess out142.b);
                            pos100 = (@:privateAccess out142.pos);
                            @:privateAccess out142.pos = pos100 + 1;
                            b100[pos100] = 0;
                        } else {
                            out143 = __ctx.out;
                            if ((@:privateAccess out143.pos) == (@:privateAccess out143.size)) {
                                (@:privateAccess out143.__expand(0));
                            }
                            b101 = (@:privateAccess out143.b);
                            pos101 = (@:privateAccess out143.pos);
                            @:privateAccess out143.pos = pos101 + 1;
                            b101[pos101] = 1;
                            v1X = cast(v1.x, Float);
                            out144 = __ctx.out;
                            if ((@:privateAccess out144.size) < (@:privateAccess out144.pos) + 4) {
                                (@:privateAccess out144.__expand(0));
                            }
                            if ((@:privateAccess out144.pos) & 3 == 0) {
                                (@:privateAccess out144.b).setF32((@:privateAccess out144.pos), v1X);
                            } else {
                                bytesAlignBuffer30 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                                bytesAlignBuffer30.setF32(0, v1X);
                                ((@:privateAccess out144.b)).blit((@:privateAccess out144.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
                            }
                            @:privateAccess out144.pos += 4;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        if (v1.y == null) {
                            out145 = __ctx.out;
                            if ((@:privateAccess out145.pos) == (@:privateAccess out145.size)) {
                                (@:privateAccess out145.__expand(0));
                            }
                            b102 = (@:privateAccess out145.b);
                            pos102 = (@:privateAccess out145.pos);
                            @:privateAccess out145.pos = pos102 + 1;
                            b102[pos102] = 0;
                        } else {
                            out146 = __ctx.out;
                            if ((@:privateAccess out146.pos) == (@:privateAccess out146.size)) {
                                (@:privateAccess out146.__expand(0));
                            }
                            b103 = (@:privateAccess out146.b);
                            pos103 = (@:privateAccess out146.pos);
                            @:privateAccess out146.pos = pos103 + 1;
                            b103[pos103] = 1;
                            v1Y = cast(v1.y, Float);
                            out147 = __ctx.out;
                            if ((@:privateAccess out147.size) < (@:privateAccess out147.pos) + 4) {
                                (@:privateAccess out147.__expand(0));
                            }
                            if ((@:privateAccess out147.pos) & 3 == 0) {
                                (@:privateAccess out147.b).setF32((@:privateAccess out147.pos), v1Y);
                            } else {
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
                bytesAlignBuffer32 = (@:privateAccess haxe.io.Bytes.alignBuffer);
                bytesAlignBuffer32.setF32(0, vRadius);
                ((@:privateAccess out148.b)).blit((@:privateAccess out148.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
            }
            @:privateAccess out148.pos += 4;
            if (fbits & 256 != 0) {
                vSfxCharge = v.sfxCharge;
                if (vSfxCharge == null) {
                    out149 = __ctx.out;
                    if ((@:privateAccess out149.pos) == (@:privateAccess out149.size)) {
                        (@:privateAccess out149.__expand(0));
                    }
                    b104 = (@:privateAccess out149.b);
                    pos104 = (@:privateAccess out149.pos);
                    @:privateAccess out149.pos = pos104 + 1;
                    b104[pos104] = 0;
                } else {
                    ofString7 = haxe.io.Bytes.ofString(vSfxCharge, null);
                    var2335 = ofString7.length + 1;
                    if (var2335 >= 0 && var2335 < 128) {
                        out150 = __ctx.out;
                        if ((@:privateAccess out150.pos) == (@:privateAccess out150.size)) {
                            (@:privateAccess out150.__expand(0));
                        }
                        b105 = (@:privateAccess out150.b);
                        pos105 = (@:privateAccess out150.pos);
                        @:privateAccess out150.pos = pos105 + 1;
                        b105[pos105] = var2335;
                    } else {
                        out151 = __ctx.out;
                        if ((@:privateAccess out151.pos) == (@:privateAccess out151.size)) {
                            (@:privateAccess out151.__expand(0));
                        }
                        b106 = (@:privateAccess out151.b);
                        pos106 = (@:privateAccess out151.pos);
                        @:privateAccess out151.pos = pos106 + 1;
                        b106[pos106] = 128;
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
                vSfxHit = v.sfxHit;
                if (vSfxHit == null) {
                    out153 = __ctx.out;
                    if ((@:privateAccess out153.pos) == (@:privateAccess out153.size)) {
                        (@:privateAccess out153.__expand(0));
                    }
                    b107 = (@:privateAccess out153.b);
                    pos107 = (@:privateAccess out153.pos);
                    @:privateAccess out153.pos = pos107 + 1;
                    b107[pos107] = 0;
                } else {
                    ofString8 = haxe.io.Bytes.ofString(vSfxHit, null);
                    var2387 = ofString8.length + 1;
                    if (var2387 >= 0 && var2387 < 128) {
                        out154 = __ctx.out;
                        if ((@:privateAccess out154.pos) == (@:privateAccess out154.size)) {
                            (@:privateAccess out154.__expand(0));
                        }
                        b108 = (@:privateAccess out154.b);
                        pos108 = (@:privateAccess out154.pos);
                        @:privateAccess out154.pos = pos108 + 1;
                        b108[pos108] = var2387;
                    } else {
                        out155 = __ctx.out;
                        if ((@:privateAccess out155.pos) == (@:privateAccess out155.size)) {
                            (@:privateAccess out155.__expand(0));
                        }
                        b109 = (@:privateAccess out155.b);
                        pos109 = (@:privateAccess out155.pos);
                        @:privateAccess out155.pos = pos109 + 1;
                        b109[pos109] = 128;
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
                vSfxRelease = v.sfxRelease;
                if (vSfxRelease == null) {
                    out157 = __ctx.out;
                    if ((@:privateAccess out157.pos) == (@:privateAccess out157.size)) {
                        (@:privateAccess out157.__expand(0));
                    }
                    b110 = (@:privateAccess out157.b);
                    pos110 = (@:privateAccess out157.pos);
                    @:privateAccess out157.pos = pos110 + 1;
                    b110[pos110] = 0;
                } else {
                    ofString9 = haxe.io.Bytes.ofString(vSfxRelease, null);
                    var2439 = ofString9.length + 1;
                    if (var2439 >= 0 && var2439 < 128) {
                        out158 = __ctx.out;
                        if ((@:privateAccess out158.pos) == (@:privateAccess out158.size)) {
                            (@:privateAccess out158.__expand(0));
                        }
                        b111 = (@:privateAccess out158.b);
                        pos111 = (@:privateAccess out158.pos);
                        @:privateAccess out158.pos = pos111 + 1;
                        b111[pos111] = var2439;
                    } else {
                        out159 = __ctx.out;
                        if ((@:privateAccess out159.pos) == (@:privateAccess out159.size)) {
                            (@:privateAccess out159.__expand(0));
                        }
                        b112 = (@:privateAccess out159.b);
                        pos112 = (@:privateAccess out159.pos);
                        @:privateAccess out159.pos = pos112 + 1;
                        b112[pos112] = 128;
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
        var v0: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
        var input6: haxe.io.Bytes;
        var inPos6: Int;
        var var138: Int;
        var var140: Int;
        var var30: String;
        var input7: haxe.io.Bytes;
        var inPos7: Int;
        var var158: Int;
        var float4: Float;
        var input9: haxe.io.Bytes;
        var inPos9: Int;
        var var184: Int;
        var var186: Int;
        var var196: String;
        var input10: haxe.io.Bytes;
        var inPos10: Int;
        var var208: Int;
        var float5: Float;
        var input11: haxe.io.Bytes;
        var inPos11: Int;
        var var224: Int;
        var var226: Int;
        var var236: String;
        var input13: haxe.io.Bytes;
        var inPos13: Int;
        var var259: Int;
        var var261: Int;
        var var269: String;
        var input16: haxe.io.Bytes;
        var inPos16: Int;
        var var301: Int;
        var var303: Int;
        var fbits1: Int;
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
        var input17: haxe.io.Bytes;
        var inPos17: Int;
        var var317: Int;
        var float6: Float;
        var input18: haxe.io.Bytes;
        var inPos18: Int;
        var var332: Int;
        var float7: Float;
        var input19: haxe.io.Bytes;
        var inPos19: Int;
        var var349: Int;
        var get2: Int;
        var input20: haxe.io.Bytes;
        var inPos20: Int;
        var input21: haxe.io.Bytes;
        var inPos21: Int;
        var var365: Int;
        var get3: Int;
        var input22: haxe.io.Bytes;
        var inPos22: Int;
        var input23: haxe.io.Bytes;
        var inPos23: Int;
        var var383: Int;
        var float8: Float;
        var input24: haxe.io.Bytes;
        var inPos24: Int;
        var var400: Int;
        var get4: Int;
        var input25: haxe.io.Bytes;
        var inPos25: Int;
        var var406: Int;
        var var408: Int;
        var input26: haxe.io.Bytes;
        var inPos26: Int;
        var var421: Int;
        var float9: Float;
        var input27: haxe.io.Bytes;
        var inPos27: Int;
        var var438: Int;
        var float10: Float;
        var input28: haxe.io.Bytes;
        var inPos28: Int;
        var var455: Int;
        var get5: Int;
        var input29: haxe.io.Bytes;
        var inPos29: Int;
        var var462: Int;
        var var464: Int;
        var input30: haxe.io.Bytes;
        var inPos30: Int;
        var var478: Int;
        var float11: Float;
        var input31: haxe.io.Bytes;
        var inPos31: Int;
        var var495: Int;
        var float12: Float;
        var input32: haxe.io.Bytes;
        var inPos32: Int;
        var var512: Int;
        var float13: Float;
        var input33: haxe.io.Bytes;
        var inPos33: Int;
        var var529: Int;
        var float14: Float;
        var input34: haxe.io.Bytes;
        var inPos34: Int;
        var var546: Int;
        var float15: Float;
        var input35: haxe.io.Bytes;
        var inPos35: Int;
        var var563: Int;
        var float16: Float;
        var input36: haxe.io.Bytes;
        var inPos36: Int;
        var var580: Int;
        var float17: Float;
        var input37: haxe.io.Bytes;
        var inPos37: Int;
        var var597: Int;
        var get6: Int;
        var input38: haxe.io.Bytes;
        var inPos38: Int;
        var var604: Int;
        var var606: Int;
        var input39: haxe.io.Bytes;
        var inPos39: Int;
        var var620: Int;
        var var622: Int;
        var var32: String;
        var input40: haxe.io.Bytes;
        var inPos40: Int;
        var var642: Int;
        var float18: Float;
        var input41: haxe.io.Bytes;
        var inPos41: Int;
        var var662: Int;
        var get7: Int;
        var input42: haxe.io.Bytes;
        var inPos42: Int;
        var var669: Int;
        var var671: Int;
        var input43: haxe.io.Bytes;
        var inPos43: Int;
        var var685: Int;
        var float19: Float;
        var input44: haxe.io.Bytes;
        var inPos44: Int;
        var var702: Int;
        var float20: Float;
        var input45: haxe.io.Bytes;
        var inPos45: Int;
        var var719: Int;
        var float21: Float;
        var input46: haxe.io.Bytes;
        var inPos46: Int;
        var var736: Int;
        var float22: Float;
        var input47: haxe.io.Bytes;
        var inPos47: Int;
        var var753: Int;
        var float23: Float;
        var input48: haxe.io.Bytes;
        var inPos48: Int;
        var var770: Int;
        var float24: Float;
        var input49: haxe.io.Bytes;
        var inPos49: Int;
        var var787: Int;
        var float25: Float;
        var input50: haxe.io.Bytes;
        var inPos50: Int;
        var var804: Int;
        var float26: Float;
        var input51: haxe.io.Bytes;
        var inPos51: Int;
        var var821: Int;
        var float27: Float;
        var input52: haxe.io.Bytes;
        var inPos52: Int;
        var var838: Int;
        var float28: Float;
        var input53: haxe.io.Bytes;
        var inPos53: Int;
        var var861: Int;
        var var863: Int;
        var var873: String;
        var input54: haxe.io.Bytes;
        var inPos54: Int;
        var var885: Int;
        var var887: Int;
        var var897: String;
        var input55: haxe.io.Bytes;
        var inPos55: Int;
        var var909: Int;
        var var911: Int;
        var var921: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var83: Int = input2.get(inPos2);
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
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        var var102: Int = inPos3;
        __ctx.inPos = inPos3 + 1;
        var var104: Int = input3.get(inPos3);
        if (var104 == 128) {
            var104 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var fbits: Int = var104;
        if (var104 == 0) {
            v0 = null;
        } else {
            fbits--;
            var sfxRelease: String = null;
            var sfxHit: String = null;
            var sfxCharge: String = null;
            var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; } = null;
            var power: Dynamic = null;
            var id: String = null;
            var fxId: String = null;
            var execAnimSpd: Null<Float> = null;
            var execAnim: String = null;
            var chargeAnimSpd: Null<Float> = null;
            var chargeAnim: String = null;
            var input4: haxe.io.Bytes = __ctx.input;
            var inPos4: Int = __ctx.inPos;
            __ctx.inPos = inPos4 + 1;
            var allowInAir: Bool = input4.get(inPos4) != 0;
            var input5: haxe.io.Bytes = __ctx.input;
            var inPos5: Int = __ctx.inPos;
            __ctx.inPos = inPos5 + 1;
            var allowSameSkillNearby: Bool = input5.get(inPos5) != 0;
            var breachResistance: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var charge: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            if (fbits & 1 != 0) {
                input6 = __ctx.input;
                inPos6 = __ctx.inPos;
                var138 = inPos6;
                __ctx.inPos = inPos6 + 1;
                var140 = input6.get(inPos6);
                if (var140 == 128) {
                    var140 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var140 == 0) {
                    var30 = null;
                } else {
                    var30 = __ctx.input.getString(__ctx.inPos, var140 - 1, null);
                    __ctx.inPos += var140 - 1;
                }
                chargeAnim = var30;
            }
            if (fbits & 2 != 0) {
                input7 = __ctx.input;
                inPos7 = __ctx.inPos;
                var158 = inPos7;
                __ctx.inPos = inPos7 + 1;
                if (input7.get(inPos7) == 0) {
                    chargeAnimSpd = null;
                } else {
                    float4 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    chargeAnimSpd = float4;
                }
            }
            var coolDown: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input8: haxe.io.Bytes = __ctx.input;
            var inPos8: Int = __ctx.inPos;
            __ctx.inPos = inPos8 + 1;
            var disableAnnounceFx: Bool = input8.get(inPos8) != 0;
            if (fbits & 4 != 0) {
                input9 = __ctx.input;
                inPos9 = __ctx.inPos;
                var184 = inPos9;
                __ctx.inPos = inPos9 + 1;
                var186 = input9.get(inPos9);
                if (var186 == 128) {
                    var186 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var186 == 0) {
                    var196 = null;
                } else {
                    var196 = __ctx.input.getString(__ctx.inPos, var186 - 1, null);
                    __ctx.inPos += var186 - 1;
                }
                execAnim = var196;
            }
            if (fbits & 8 != 0) {
                input10 = __ctx.input;
                inPos10 = __ctx.inPos;
                var208 = inPos10;
                __ctx.inPos = inPos10 + 1;
                if (input10.get(inPos10) == 0) {
                    execAnimSpd = null;
                } else {
                    float5 = __ctx.input.getFloat(__ctx.inPos);
                    __ctx.inPos += 4;
                    execAnimSpd = float5;
                }
            }
            if (fbits & 16 != 0) {
                input11 = __ctx.input;
                inPos11 = __ctx.inPos;
                var224 = inPos11;
                __ctx.inPos = inPos11 + 1;
                var226 = input11.get(inPos11);
                if (var226 == 128) {
                    var226 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var226 == 0) {
                    var236 = null;
                } else {
                    var236 = __ctx.input.getString(__ctx.inPos, var226 - 1, null);
                    __ctx.inPos += var226 - 1;
                }
                fxId = var236;
            }
            var input12: haxe.io.Bytes = __ctx.input;
            var inPos12: Int = __ctx.inPos;
            var var245: Int = inPos12;
            __ctx.inPos = inPos12 + 1;
            var hitFrame: Int = input12.get(inPos12);
            if (hitFrame == 128) {
                hitFrame = __ctx.input.getInt32(__ctx.inPos);
                __ctx.inPos += 4;
            }
            if (fbits & 32 != 0) {
                input13 = __ctx.input;
                inPos13 = __ctx.inPos;
                var259 = inPos13;
                __ctx.inPos = inPos13 + 1;
                var261 = input13.get(inPos13);
                if (var261 == 128) {
                    var261 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var261 == 0) {
                    var269 = null;
                } else {
                    var269 = __ctx.input.getString(__ctx.inPos, var261 - 1, null);
                    __ctx.inPos += var261 - 1;
                }
                id = var269;
            }
            var input14: haxe.io.Bytes = __ctx.input;
            var inPos14: Int = __ctx.inPos;
            __ctx.inPos = inPos14 + 1;
            var ignoreGlobalCD: Bool = input14.get(inPos14) != 0;
            var lockAiAfter: Float = __ctx.input.getFloat(__ctx.inPos);
            __ctx.inPos += 4;
            var input15: haxe.io.Bytes = __ctx.input;
            var inPos15: Int = __ctx.inPos;
            __ctx.inPos = inPos15 + 1;
            var manual: Bool = input15.get(inPos15) != 0;
            if (fbits & 64 != 0) {
                power = __ctx.getDynamic();
            }
            if (fbits & 128 != 0) {
                input16 = __ctx.input;
                inPos16 = __ctx.inPos;
                var301 = inPos16;
                __ctx.inPos = inPos16 + 1;
                var303 = input16.get(inPos16);
                if (var303 == 128) {
                    var303 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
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
                        input17 = __ctx.input;
                        inPos17 = __ctx.inPos;
                        var317 = inPos17;
                        __ctx.inPos = inPos17 + 1;
                        if (input17.get(inPos17) == 0) {
                            ang = null;
                        } else {
                            float6 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            ang = float6;
                        }
                    }
                    if (fbits1 & 2 != 0) {
                        input18 = __ctx.input;
                        inPos18 = __ctx.inPos;
                        var332 = inPos18;
                        __ctx.inPos = inPos18 + 1;
                        if (input18.get(inPos18) == 0) {
                            bump = null;
                        } else {
                            float7 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            bump = float7;
                        }
                    }
                    if (fbits1 & 4 != 0) {
                        input19 = __ctx.input;
                        inPos19 = __ctx.inPos;
                        var349 = inPos19;
                        __ctx.inPos = inPos19 + 1;
                        get2 = input19.get(inPos19);
                        if (get2 == 0) {
                            canCancelOtherSkills = null;
                        } else {
                            input20 = __ctx.input;
                            inPos20 = __ctx.inPos;
                            __ctx.inPos = inPos20 + 1;
                            canCancelOtherSkills = input20.get(inPos20) != 0;
                        }
                    }
                    if (fbits1 & 8 != 0) {
                        input21 = __ctx.input;
                        inPos21 = __ctx.inPos;
                        var365 = inPos21;
                        __ctx.inPos = inPos21 + 1;
                        get3 = input21.get(inPos21);
                        if (get3 == 0) {
                            canTriggerThroughWall = null;
                        } else {
                            input22 = __ctx.input;
                            inPos22 = __ctx.inPos;
                            __ctx.inPos = inPos22 + 1;
                            canTriggerThroughWall = input22.get(inPos22) != 0;
                        }
                    }
                    if (fbits1 & 16 != 0) {
                        input23 = __ctx.input;
                        inPos23 = __ctx.inPos;
                        var383 = inPos23;
                        __ctx.inPos = inPos23 + 1;
                        if (input23.get(inPos23) == 0) {
                            chance = null;
                        } else {
                            float8 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            chance = float8;
                        }
                    }
                    if (fbits1 & 32 != 0) {
                        input24 = __ctx.input;
                        inPos24 = __ctx.inPos;
                        var400 = inPos24;
                        __ctx.inPos = inPos24 + 1;
                        get4 = input24.get(inPos24);
                        if (get4 == 0) {
                            count = null;
                        } else {
                            input25 = __ctx.input;
                            inPos25 = __ctx.inPos;
                            var406 = inPos25;
                            __ctx.inPos = inPos25 + 1;
                            var408 = input25.get(inPos25);
                            if (var408 == 128) {
                                var408 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            count = var408;
                        }
                    }
                    if (fbits1 & 64 != 0) {
                        input26 = __ctx.input;
                        inPos26 = __ctx.inPos;
                        var421 = inPos26;
                        __ctx.inPos = inPos26 + 1;
                        if (input26.get(inPos26) == 0) {
                            delay = null;
                        } else {
                            float9 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            delay = float9;
                        }
                    }
                    if (fbits1 & 128 != 0) {
                        input27 = __ctx.input;
                        inPos27 = __ctx.inPos;
                        var438 = inPos27;
                        __ctx.inPos = inPos27 + 1;
                        if (input27.get(inPos27) == 0) {
                            distance = null;
                        } else {
                            float10 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            distance = float10;
                        }
                    }
                    if (fbits1 & 256 != 0) {
                        input28 = __ctx.input;
                        inPos28 = __ctx.inPos;
                        var455 = inPos28;
                        __ctx.inPos = inPos28 + 1;
                        get5 = input28.get(inPos28);
                        if (get5 == 0) {
                            dps = null;
                        } else {
                            input29 = __ctx.input;
                            inPos29 = __ctx.inPos;
                            var462 = inPos29;
                            __ctx.inPos = inPos29 + 1;
                            var464 = input29.get(inPos29);
                            if (var464 == 128) {
                                var464 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            dps = var464;
                        }
                    }
                    if (fbits1 & 512 != 0) {
                        input30 = __ctx.input;
                        inPos30 = __ctx.inPos;
                        var478 = inPos30;
                        __ctx.inPos = inPos30 + 1;
                        if (input30.get(inPos30) == 0) {
                            duration = null;
                        } else {
                            float11 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration = float11;
                        }
                    }
                    if (fbits1 & 1024 != 0) {
                        input31 = __ctx.input;
                        inPos31 = __ctx.inPos;
                        var495 = inPos31;
                        __ctx.inPos = inPos31 + 1;
                        if (input31.get(inPos31) == 0) {
                            duration2 = null;
                        } else {
                            float12 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            duration2 = float12;
                        }
                    }
                    if (fbits1 & 2048 != 0) {
                        input32 = __ctx.input;
                        inPos32 = __ctx.inPos;
                        var512 = inPos32;
                        __ctx.inPos = inPos32 + 1;
                        if (input32.get(inPos32) == 0) {
                            effectCD = null;
                        } else {
                            float13 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            effectCD = float13;
                        }
                    }
                    if (fbits1 & 4096 != 0) {
                        input33 = __ctx.input;
                        inPos33 = __ctx.inPos;
                        var529 = inPos33;
                        __ctx.inPos = inPos33 + 1;
                        if (input33.get(inPos33) == 0) {
                            frict = null;
                        } else {
                            float14 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            frict = float14;
                        }
                    }
                    if (fbits1 & 8192 != 0) {
                        input34 = __ctx.input;
                        inPos34 = __ctx.inPos;
                        var546 = inPos34;
                        __ctx.inPos = inPos34 + 1;
                        if (input34.get(inPos34) == 0) {
                            height = null;
                        } else {
                            float15 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            height = float15;
                        }
                    }
                    if (fbits1 & 16384 != 0) {
                        input35 = __ctx.input;
                        inPos35 = __ctx.inPos;
                        var563 = inPos35;
                        __ctx.inPos = inPos35 + 1;
                        if (input35.get(inPos35) == 0) {
                            life = null;
                        } else {
                            float16 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            life = float16;
                        }
                    }
                    if (fbits1 & 32768 != 0) {
                        input36 = __ctx.input;
                        inPos36 = __ctx.inPos;
                        var580 = inPos36;
                        __ctx.inPos = inPos36 + 1;
                        if (input36.get(inPos36) == 0) {
                            lock = null;
                        } else {
                            float17 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            lock = float17;
                        }
                    }
                    if (fbits1 & 65536 != 0) {
                        input37 = __ctx.input;
                        inPos37 = __ctx.inPos;
                        var597 = inPos37;
                        __ctx.inPos = inPos37 + 1;
                        get6 = input37.get(inPos37);
                        if (get6 == 0) {
                            max = null;
                        } else {
                            input38 = __ctx.input;
                            inPos38 = __ctx.inPos;
                            var604 = inPos38;
                            __ctx.inPos = inPos38 + 1;
                            var606 = input38.get(inPos38);
                            if (var606 == 128) {
                                var606 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            max = var606;
                        }
                    }
                    if (fbits1 & 131072 != 0) {
                        input39 = __ctx.input;
                        inPos39 = __ctx.inPos;
                        var620 = inPos39;
                        __ctx.inPos = inPos39 + 1;
                        var622 = input39.get(inPos39);
                        if (var622 == 128) {
                            var622 = __ctx.input.getInt32(__ctx.inPos);
                            __ctx.inPos += 4;
                        }
                        if (var622 == 0) {
                            var32 = null;
                        } else {
                            var32 = __ctx.input.getString(__ctx.inPos, var622 - 1, null);
                            __ctx.inPos += var622 - 1;
                        }
                        mob = var32;
                    }
                    if (fbits1 & 262144 != 0) {
                        input40 = __ctx.input;
                        inPos40 = __ctx.inPos;
                        var642 = inPos40;
                        __ctx.inPos = inPos40 + 1;
                        if (input40.get(inPos40) == 0) {
                            move = null;
                        } else {
                            float18 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            move = float18;
                        }
                    }
                    if (fbits1 & 524288 != 0) {
                        power2 = __ctx.getDynamic();
                    }
                    if (fbits1 & 1048576 != 0) {
                        input41 = __ctx.input;
                        inPos41 = __ctx.inPos;
                        var662 = inPos41;
                        __ctx.inPos = inPos41 + 1;
                        get7 = input41.get(inPos41);
                        if (get7 == 0) {
                            range = null;
                        } else {
                            input42 = __ctx.input;
                            inPos42 = __ctx.inPos;
                            var669 = inPos42;
                            __ctx.inPos = inPos42 + 1;
                            var671 = input42.get(inPos42);
                            if (var671 == 128) {
                                var671 = __ctx.input.getInt32(__ctx.inPos);
                                __ctx.inPos += 4;
                            }
                            range = var671;
                        }
                    }
                    if (fbits1 & 2097152 != 0) {
                        input43 = __ctx.input;
                        inPos43 = __ctx.inPos;
                        var685 = inPos43;
                        __ctx.inPos = inPos43 + 1;
                        if (input43.get(inPos43) == 0) {
                            speed = null;
                        } else {
                            float19 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            speed = float19;
                        }
                    }
                    if (fbits1 & 4194304 != 0) {
                        input44 = __ctx.input;
                        inPos44 = __ctx.inPos;
                        var702 = inPos44;
                        __ctx.inPos = inPos44 + 1;
                        if (input44.get(inPos44) == 0) {
                            stayDuration = null;
                        } else {
                            float20 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stayDuration = float20;
                        }
                    }
                    if (fbits1 & 8388608 != 0) {
                        input45 = __ctx.input;
                        inPos45 = __ctx.inPos;
                        var719 = inPos45;
                        __ctx.inPos = inPos45 + 1;
                        if (input45.get(inPos45) == 0) {
                            stunTime = null;
                        } else {
                            float21 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            stunTime = float21;
                        }
                    }
                    if (fbits1 & 16777216 != 0) {
                        input46 = __ctx.input;
                        inPos46 = __ctx.inPos;
                        var736 = inPos46;
                        __ctx.inPos = inPos46 + 1;
                        if (input46.get(inPos46) == 0) {
                            tick = null;
                        } else {
                            float22 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            tick = float22;
                        }
                    }
                    if (fbits1 & 33554432 != 0) {
                        input47 = __ctx.input;
                        inPos47 = __ctx.inPos;
                        var753 = inPos47;
                        __ctx.inPos = inPos47 + 1;
                        if (input47.get(inPos47) == 0) {
                            triggerDelay = null;
                        } else {
                            float23 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay = float23;
                        }
                    }
                    if (fbits1 & 67108864 != 0) {
                        input48 = __ctx.input;
                        inPos48 = __ctx.inPos;
                        var770 = inPos48;
                        __ctx.inPos = inPos48 + 1;
                        if (input48.get(inPos48) == 0) {
                            triggerDelay2 = null;
                        } else {
                            float24 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDelay2 = float24;
                        }
                    }
                    if (fbits1 & 134217728 != 0) {
                        input49 = __ctx.input;
                        inPos49 = __ctx.inPos;
                        var787 = inPos49;
                        __ctx.inPos = inPos49 + 1;
                        if (input49.get(inPos49) == 0) {
                            triggerDistance = null;
                        } else {
                            float25 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            triggerDistance = float25;
                        }
                    }
                    if (fbits1 & 268435456 != 0) {
                        input50 = __ctx.input;
                        inPos50 = __ctx.inPos;
                        var804 = inPos50;
                        __ctx.inPos = inPos50 + 1;
                        if (input50.get(inPos50) == 0) {
                            width = null;
                        } else {
                            float26 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            width = float26;
                        }
                    }
                    if (fbits1 & 536870912 != 0) {
                        input51 = __ctx.input;
                        inPos51 = __ctx.inPos;
                        var821 = inPos51;
                        __ctx.inPos = inPos51 + 1;
                        if (input51.get(inPos51) == 0) {
                            x = null;
                        } else {
                            float27 = __ctx.input.getFloat(__ctx.inPos);
                            __ctx.inPos += 4;
                            x = float27;
                        }
                    }
                    if (fbits1 & 1073741824 != 0) {
                        input52 = __ctx.input;
                        inPos52 = __ctx.inPos;
                        var838 = inPos52;
                        __ctx.inPos = inPos52 + 1;
                        if (input52.get(inPos52) == 0) {
                            y = null;
                        } else {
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
                input53 = __ctx.input;
                inPos53 = __ctx.inPos;
                var861 = inPos53;
                __ctx.inPos = inPos53 + 1;
                var863 = input53.get(inPos53);
                if (var863 == 128) {
                    var863 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var863 == 0) {
                    var873 = null;
                } else {
                    var873 = __ctx.input.getString(__ctx.inPos, var863 - 1, null);
                    __ctx.inPos += var863 - 1;
                }
                sfxCharge = var873;
            }
            if (fbits & 512 != 0) {
                input54 = __ctx.input;
                inPos54 = __ctx.inPos;
                var885 = inPos54;
                __ctx.inPos = inPos54 + 1;
                var887 = input54.get(inPos54);
                if (var887 == 128) {
                    var887 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
                if (var887 == 0) {
                    var897 = null;
                } else {
                    var897 = __ctx.input.getString(__ctx.inPos, var887 - 1, null);
                    __ctx.inPos += var887 - 1;
                }
                sfxHit = var897;
            }
            if (fbits & 1024 != 0) {
                input55 = __ctx.input;
                inPos55 = __ctx.inPos;
                var909 = inPos55;
                __ctx.inPos = inPos55 + 1;
                var911 = input55.get(inPos55);
                if (var911 == 128) {
                    var911 = __ctx.input.getInt32(__ctx.inPos);
                    __ctx.inPos += 4;
                }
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
        var input56: haxe.io.Bytes = __ctx.input;
        var inPos56: Int = __ctx.inPos;
        __ctx.inPos = inPos56 + 1;
        this.canShoot = input56.get(inPos56) != 0;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.shootAng = float3;
        var input57: haxe.io.Bytes = __ctx.input;
        var inPos57: Int = __ctx.inPos;
        var var942: Int = inPos57;
        __ctx.inPos = inPos57 + 1;
        var var944: Int = input57.get(inPos57);
        if (var944 == 128) {
            var944 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.shootCount = var944;
    }
}
