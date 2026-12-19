// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
class Flail extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Flail);
    public static var __eclids: Array<Int> = [940, 38538];

    public var baseDx: Float;
    public var radiusForHero: Int;
    public var owner: en.mob.OrbLauncher;
    public var isLaunched: Bool;
    public var hitPower: Float;
    public var tLight: tool.EntityLight;
    public var glow: HSprite;

    public function new(owner: en.mob.OrbLauncher) {
        this.radiusForHero = 5;
        this.baseDx = 0.5;
        super(owner._level, owner.cx, owner.cy);
        this.owner = owner;
        super.set_team(owner._team);
        super.disableAllPhysics(true);
        this.frict = 1.0;
        this.hei = 0.0;
        this.radius = 20.0;
        this.dx = 0.0;
        this.onScreenPadding = 300;
        this.isLaunched = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.fxEnemy, "orbLauncherFx", 0.5, 0.5, null, null, null, null);
        this.spr.get_anim().play("orbLauncherFx", null, null).loop(null);
        if (this._team == this._level.teamHero) {
            this.spr.get_anim().play("orbLauncherBlueFx", null, null).loop(null);
        }
        super.set_easeSpritePos(true);
        var var52: Null<Float> = 0.5;
        var var54: Null<Float> = 0.5;
        if (var54 == null) {
            var54 = 0.0;
        }
        if (var52 == null) {
            var52 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxGlowWhite", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var52, Float);
        pivot2.centerFactorY = cast(var54, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        var var24: Int = (this._team == this._level.teamHero ? 1145548 : 15481361);
        var var72: Null<Float> = 0.1;
        if (var72 == null) {
            var72 = 1.0;
        }
        var glowColor: h3d.Vector = this.glow.color;
        var var74: Null<Float> = var72;
        if (var72 == null) {
            var74 = 1.0;
        }
        var var79: Int = Std.int(cast(var74, Float) * 255.0) << 24 | var24;
        glowColor.x = (var79 >> 16 & 255) / 255.0;
        glowColor.y = (var79 >> 8 & 255) / 255.0;
        glowColor.z = (var79 & 255) / 255.0;
        glowColor.w = (var79 >>> 24) / 255.0;
        this.glow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.glow, this.curLayer);
        this.tLight = super.createConfLight((this._team == this._level.teamHero ? "OrbLauncherOrbBlue" : "OrbLauncherOrbOrange"));
    }

    public function launch(): Void {
        this.isLaunched = true;
        var var13: Int = (this.owner.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var13) {
            this.onDirChange(var13);
        }
        this.dir = var13;
        this.hitPower = 1.25;
        this.dx = this.baseDx * this.dir * this.hitPower;
        var owner3: en.mob.OrbLauncher = this.owner;
        var owner2: en.mob.OrbLauncher = this.owner;
        super.setPosPixel((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + 5.0);
    }

    public override function shouldSave(): Bool {
        return this.isLaunched;
    }

    public function hitByHero(from: Entity): Void {
        var var21: Int = (-this.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var21) {
            this.onDirChange(var21);
        }
        this.dir = var21;
        this.hitPower = 1.25;
        this.dx = this.baseDx * this.hitPower * this.dir;
        super.set_team(this._level.teamHero);
        Boot.ME.slowMo(0.2, 0.1, true, null);
        this.tLight.setConf("OrbLauncherOrbBlue");
        this.spr.get_anim().play("orbLauncherBlueFx", null, null).loop(null);
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        if (!this.isLaunched) {
            return;
        }
        if (e._targetable && super.isOpponent(e)) {
            var ad: tool.atk.AttackData;
            if (Std.is(e, en.Mob)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                var var47: Int;
                var47 = -1600126976 | (e.__uid & 2097151);
                var var48: Float;
                var48 = cast(this.owner.getOldSkillInfos("launch").props.tick, Float) * this.cd.baseFps;
                var var19: Bool;
                if (cd2.fastCheck.exists(var47)) {
                    var19 = true;
                } else {
                    cd2._setF(var47, var48, false);
                    var19 = false;
                }
                if (!var19) {
                    var owner3: en.mob.OrbLauncher;
                    owner3 = this.owner;
                    var var25: Array<Float>;
                    var25 = [80.0];
                    var var82: Float;
                    if (var25.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            var82 = var25[0];
                        } else {
                            var var85: Float;
                            var85 = var25[0];
                            var var91: Float;
                            if (null == null) {
                                var91 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var var96: Float;
                                var96 = (null.seed * 16807.0) % 2147483647.0;
                                null.seed = var96;
                                var91 = 0.9 + ((Std.int(var96) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var var108: Float;
                            var108 = var85 * var91;
                            var var122: Float;
                            if (Type.typeof(var25[0]) == Type.ValueType.TInt) {
                                var122 = Std.int((var108 > 0.0 ? var108 + 0.5 : (var108 < 0.0 ? var108 - 0.5 : 0.0)));
                            } else {
                                var122 = var108;
                            }
                            var82 = var122;
                        }
                    } else {
                        if (null == null) {
                            var var125: Float;
                            var125 = var25[0];
                            var82 = var125 + Math.random() * (var25[1] - var125);
                        } else {
                            var var141: Float;
                            var141 = var25[0];
                            var var149: Float;
                            var149 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var149;
                            var82 = var141 + ((Std.int(var149) & 1073741823) : Int) % 10007 / 10007.0 * (var25[1] - var141);
                        }
                    }
                    var owner2: en.mob.OrbLauncher;
                    owner2 = this.owner;
                    ad = tool.atk.AttackUtils.createFromHero(owner3, var82 / 2.0, Std.int((owner2.brutalityTier + owner2.survivalTier + owner2.tacticTier) / 3.0));
                    ad.carrier = this;
                    tool.atk.AttackUtils.hit(ad, e);
                }
            } else {
                var var226: Bool;
                if (Std.is(e, en.Hero)) {
                    var var181: Float;
                    if (e == null) {
                        var181 = 99999.0;
                    } else {
                        var var187: Float;
                        var187 = (this.cx + this.xr) * 24.0;
                        var var197: Float;
                        var197 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var var203: Float;
                        var203 = (e.cx + e.xr) * 24.0;
                        var var213: Float;
                        var213 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        var181 = Math.sqrt((var187 - var203) * (var187 - var203) + (var197 - var213) * (var197 - var213));
                    }
                    var226 = var181 <= this.radiusForHero + e.radius;
                } else {
                    var226 = false;
                }
                if (var226) {
                    var owner4: en.mob.OrbLauncher;
                    owner4 = this.owner;
                    var power2: Dynamic;
                    power2 = this.owner.getOldSkillInfos("launch").power;
                    var owner5: en.mob.OrbLauncher;
                    owner5 = this.owner;
                    ad = tool.atk.AttackUtils.createFromMob(owner4, power2, Std.int((owner5.brutalityTier + owner5.survivalTier + owner5.tacticTier) / 3.0));
                    ad.carrier = this;
                    tool.atk.AttackUtils.hit(ad, e);
                    if (ad.hitResult != HitResult.Block && ad.hitResult != HitResult.Partial) {
                        if (ad.isSuccess()) {
                            super.kill();
                        }
                    } else {
                        this.hitByHero(e);
                    }
                } else {
                    var var286: Bool;
                    if (!Std.is(e, en.Hero)) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var var253: Int;
                        var253 = -1600126976 | (e.__uid & 2097151);
                        var var262: Float;
                        var262 = cast(this.owner.getOldSkillInfos("launch").props.tick, Float) * this.cd.baseFps;
                        var var41: Bool;
                        if (cd3.fastCheck.exists(var253)) {
                            var41 = true;
                        } else {
                            cd3._setF(var253, var262, false);
                            var41 = false;
                        }
                        var286 = !var41;
                    } else {
                        var286 = false;
                    }
                    if (var286) {
                        var owner6: en.mob.OrbLauncher;
                        owner6 = this.owner;
                        var power3: Dynamic;
                        power3 = this.owner.getOldSkillInfos("launch").power;
                        var owner7: en.mob.OrbLauncher;
                        owner7 = this.owner;
                        ad = tool.atk.AttackUtils.createFromMob(owner6, power3, Std.int((owner7.brutalityTier + owner7.survivalTier + owner7.tacticTier) / 3.0));
                        ad.carrier = this;
                        tool.atk.AttackUtils.hit(ad, e);
                    }
                }
            }
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.fx.radiusExplosion((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), 72.0, (this._team == this._level.teamHero ? 1145548 : 15481361));
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.tLight != null) {
            this.tLight.dispose();
        }
        if (this.glow != null) {
            var glow2: HSprite = this.glow;
            if (glow2 != null && glow2.parent != null) {
                glow2.parent.removeChild(glow2);
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (this.owner.launchAtk.chargeF > 0.0 && !this.isLaunched) {
            var owner3: en.mob.OrbLauncher = this.owner;
            var owner2: en.mob.OrbLauncher = this.owner;
            super.setPosPixel((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + 5.0);
        } else {
            var var13: LevelMap;
            if (this._level == null) {
                var13 = null;
            } else {
                var13 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var hitWall: Bool = cx2 < 0 || cx2 >= var13.wid || cy2 < 0 || cy2 >= var13.hei || var13.collisions[cx2 + cy2 * var13.wid] & 1 != 0;
            if (hitWall) {
                super.kill();
            }
        }
        if ((this.owner.destroyed || this.owner.life <= 0) && !this.isLaunched) {
            super.kill();
        }
        super.fixedUpdate();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var glow2: HSprite = this.glow;
        glow2.posChanged = true;
        var var5: Float;
        if (this.spr != null) {
            var5 = this.spr.x;
        } else {
            var5 = (this.cx + this.xr) * 24.0;
        }
        glow2.x = var5;
        glow2.posChanged = true;
        if (this.spr != null) {
            var5 = this.spr.y;
        } else {
            var5 = (this.cy + this.yr) * 24.0;
        }
        glow2.y = var5;
        if (this.isLaunched && !this.cd._hasSetF(1769996288, 0.1 * (this._team == this._level.teamHero ? 2 : 1) * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, (this._team == this._level.teamHero ? 1145548 : 15481361), 0.2, 0.5);
        }
        if (!this.owner.destroyed && !this.isLaunched && this.owner.flail == this) {
            var spr2: HSprite = this.spr;
            var ownerLaunchAtk: tool.skill.OldMobSkill = this.owner.launchAtk;
            var var81: Float;
            if (ownerLaunchAtk.chargeF <= 0.01) {
                var81 = 1.0;
            } else {
                var var85: Float;
                var85 = 1.0 - ownerLaunchAtk.chargeF / (ownerLaunchAtk.chargeMaxF * ownerLaunchAtk.chargeMul);
                var81 = (var85 < 0.0 ? 0.0 : (var85 > 1.0 ? 1.0 : var85));
            }
            spr2.posChanged = true;
            spr2.scaleX = var81;
            spr2.posChanged = true;
            spr2.scaleY = var81;
        }
        if (this.isLaunched && !this.cd._hasSetF(-1598029824, 0.01 * this.cd.baseFps, false)) {
            var ang: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
            var fx2: Fx = this._level.fx;
            var var139: Float;
            if (this.spr != null) {
                var139 = this.spr.x;
            } else {
                var139 = (this.cx + this.xr) * 24.0;
            }
            var var149: Float = var139 + Math.cos(ang) * this.radiusForHero;
            var var152: Float;
            if (this.spr != null) {
                var152 = this.spr.y;
            } else {
                var152 = (this.cy + this.yr) * 24.0;
            }
            fx2.orbLauncherOrbSpark(var149, var152 + Math.sin(ang) * this.radiusForHero, this.dir, (this._team == this._level.teamHero ? 1145548 : 15481361));
        }
        var glow3: HSprite = this.glow;
        var sprScaleX: Float = this.spr.scaleX;
        glow3.posChanged = true;
        glow3.scaleX = sprScaleX;
        glow3.posChanged = true;
        glow3.scaleY = sprScaleX;
    }

    public override function getCLID(): Int {
        return en.bu.Flail.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var baseDx2: Float = this.baseDx;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), baseDx2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, baseDx2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var radiusForHero2: Int = this.radiusForHero;
        if (radiusForHero2 >= 0 && radiusForHero2 < 128) {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out3.b);
            var pos2: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos2 + 1;
            b2[pos2] = radiusForHero2;
        } else {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out4.b);
            var pos3: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos3 + 1;
            b3[pos3] = 128;
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                (@:privateAccess out5.__expand(0));
            }
            (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), radiusForHero2);
            @:privateAccess out5.pos += 4;
        }
        __ctx.addKnownRef(this.owner);
        var var64: Int = (this.isLaunched ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out6.b);
        var pos4: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos4 + 1;
        b4[pos4] = var64;
        var hitPower2: Float = this.hitPower;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), hitPower2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, hitPower2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("baseDx");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("radiusForHero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("owner");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.OrbLauncher"));
        schema.fieldsNames.push("isLaunched");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hitPower");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.Flail.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.baseDx = 0.5;
        this.radiusForHero = 5;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.baseDx = float;
        var var20: Int = __ctx.input.get(__ctx.inPos++);
        if (var20 == 128) {
            var20 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.radiusForHero = var20;
        this.owner = (cast __ctx.getRef(en.mob.OrbLauncher, en.mob.OrbLauncher.__clid) : en.mob.OrbLauncher);
        this.isLaunched = __ctx.input.get(__ctx.inPos++) != 0;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.hitPower = float2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Flail.__eclids;
    }
}
