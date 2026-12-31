// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class Flail extends Entity {
    @:generated public static var __eclids: Array<Int> = [940, 38538];

    @:s public var baseDx: Float = 0.5;
    @:s public var radiusForHero: Int = 5;
    @:s public var owner: en.mob.OrbLauncher;
    @:s public var isLaunched: Bool;
    @:s public var hitPower: Float;
    public var tLight: tool.EntityLight;
    public var glow: HSprite;

    public function new(owner: en.mob.OrbLauncher) {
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
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.fx, "fxGlowWhite", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.glow = hSprite;
        var n: Int = (this._team == this._level.teamHero ? 1145548 : 15481361);
        var value: Null<Float> = 0.1;
        if (value == null) {
            value = 1.0;
        }
        var glowColor: h3d.Vector = this.glow.color;
        var value2: Null<Float> = value;
        if (value == null) {
            value2 = 1.0;
        }
        var n2: Int = Std.int(cast(value2, Float) * 255.0) << 24 | n;
        glowColor.x = (n2 >> 16 & 255) / 255.0;
        glowColor.y = (n2 >> 8 & 255) / 255.0;
        glowColor.z = (n2 & 255) / 255.0;
        glowColor.w = (n2 >>> 24) / 255.0;
        this.glow.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.glow, this.curLayer);
        this.tLight = super.createConfLight((this._team == this._level.teamHero ? "OrbLauncherOrbBlue" : "OrbLauncherOrbOrange"));
    }

    public function launch(): Void {
        this.isLaunched = true;
        var dir: Int = (this.owner.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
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
        var dir: Int = (-this.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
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
                var n: Int;
                n = -1600126976 | (e.__uid & 2097151);
                var value: Float;
                var checkedCd470 = this.cd;
                value = cast(this.owner.getOldSkillInfos("launch").props.tick, Float) * checkedCd470.baseFps;
                var flag: Bool;
                if (cd2.fastCheck.exists(n)) {
                    flag = true;
                } else {
                    cd2._setF(n, value, false);
                    flag = false;
                }
                if (!flag) {
                    var owner3: en.mob.OrbLauncher;
                    owner3 = this.owner;
                    var values: Array<Float>;
                    values = [80.0];
                    var value2: Float;
                    var rangeRng: libs.Rand = null;
                    if (values.length == 1) {
                        if (Cdb.NO_RANDOM) {
                            value2 = values[0];
                        } else {
                            var value3: Float;
                            value3 = values[0];
                            var value4: Float;
                            if (rangeRng == null) {
                                value4 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var seed: Float;
                                seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                rangeRng.seed = seed;
                                value4 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                            }
                            var value5: Float;
                            value5 = value3 * value4;
                            var value6: Float = (Type.typeof(values[0]) == Type.ValueType.TInt ? Std.int((value5 > 0.0 ? value5 + 0.5 : (value5 < 0.0 ? value5 - 0.5 : 0.0))) : value5);
                            value2 = value6;
                        }
                    } else {
                        if (rangeRng == null) {
                            var value7: Float;
                            value7 = values[0];
                            var rangeUpper: Float = values[1];
                            value2 = value7 + Math.random() * (rangeUpper - value7);
                        } else {
                            var value8: Float;
                            value8 = values[0];
                            var seed2: Float;
                            seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                            rangeRng.seed = seed2;
                            value2 = value8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (values[1] - value8);
                        }
                    }
                    var owner2: en.mob.OrbLauncher;
                    owner2 = this.owner;
                    ad = tool.atk.AttackUtils.createFromHero(owner3, value2 / 2.0, Std.int((owner2.brutalityTier + owner2.survivalTier + owner2.tacticTier) / 3.0));
                    ad.carrier = this;
                    tool.atk.AttackUtils.hit(ad, e);
                }
            } else {
                var flag2: Bool;
                if (Std.is(e, en.Hero)) {
                    var value9: Float;
                    if (e == null) {
                        value9 = 99999.0;
                    } else {
                        var value10: Float;
                        value10 = (this.cx + this.xr) * 24.0;
                        var value11: Float;
                        value11 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var value12: Float;
                        value12 = (e.cx + e.xr) * 24.0;
                        var value13: Float;
                        value13 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                        value9 = Math.sqrt((value10 - value12) * (value10 - value12) + (value11 - value13) * (value11 - value13));
                    }
                    flag2 = value9 <= this.radiusForHero + e.radius;
                } else {
                    flag2 = false;
                }
                if (flag2) {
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
                    var flag3: Bool;
                    if (!Std.is(e, en.Hero)) {
                        var cd3: tool.Cooldown;
                        cd3 = this.cd;
                        var n2: Int;
                        n2 = -1600126976 | (e.__uid & 2097151);
                        var value14: Float;
                        var checkedCd5660 = this.cd;
                        value14 = cast(this.owner.getOldSkillInfos("launch").props.tick, Float) * checkedCd5660.baseFps;
                        var flag4: Bool;
                        if (cd3.fastCheck.exists(n2)) {
                            flag4 = true;
                        } else {
                            cd3._setF(n2, value14, false);
                            flag4 = false;
                        }
                        flag3 = !flag4;
                    } else {
                        flag3 = false;
                    }
                    if (flag3) {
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
            var glow: HSprite = this.glow;
            if (glow != null && glow.parent != null) {
                glow.parent.removeChild(glow);
            }
        }
    }

    public override function fixedUpdate(): Void {
        if (this.owner.launchAtk.chargeF > 0.0 && !this.isLaunched) {
            var owner3: en.mob.OrbLauncher = this.owner;
            var owner2: en.mob.OrbLauncher = this.owner;
            super.setPosPixel((owner3.cx + owner3.xr) * 24.0 + this.owner.dir * 24, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + 5.0);
        } else {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var hitWall: Bool = levelMap.hasColl(cx2, cy2);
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
        glow2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        glow2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        if (this.isLaunched && !this.cd._hasSetF(1769996288, 0.1 * (this._team == this._level.teamHero ? 2 : 1) * this.cd.baseFps, false)) {
            var color:Int = (this._team == this._level.teamHero ? 1145548 : 15481361);
            tool.OnionSkin.fromEntity(this, null, color, 0.2, 0.5);
        }
        if (!this.owner.destroyed && !this.isLaunched && this.owner.flail == this) {
            var ownerLaunchAtk: tool.skill.OldMobSkill = this.owner.launchAtk;
            var spr: HSprite = this.spr;
            var scaleX: Float;
            if (ownerLaunchAtk.chargeF <= 0.01) {
                scaleX = 1.0;
            } else {
                var value: Float;
                value = 1.0 - ownerLaunchAtk.chargeF / (ownerLaunchAtk.chargeMaxF * ownerLaunchAtk.chargeMul);
                scaleX = (value < 0.0 ? 0.0 : (value > 1.0 ? 1.0 : value));
            }
            spr.scaleX = scaleX;
            spr.scaleY = scaleX;
        }
        if (this.isLaunched && !this.cd._hasSetF(-1598029824, 0.01 * this.cd.baseFps, false)) {
            var ang: Float = Math.random() * 3.14 * (Std.random(2) * 2 - 1);
            this._level.fx.orbLauncherOrbSpark((this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + Math.cos(ang) * this.radiusForHero, (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + Math.sin(ang) * this.radiusForHero, this.dir, (this._team == this._level.teamHero ? 1145548 : 15481361));
        }
        var glow3: HSprite = this.glow;
        var sprScaleX: Float = this.spr.scaleX;
        glow3.scaleX = sprScaleX;
        glow3.scaleY = sprScaleX;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Flail.__eclids;
    }
}
