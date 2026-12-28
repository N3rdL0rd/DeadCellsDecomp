// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;

class OrbLauncher extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.OrbLauncher {
        var e: en.mob.OrbLauncher = new en.mob.OrbLauncher(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [7250, 32068, 38538];
    public var flail: en.bu.Flail;
    public var launchAtk: tool.skill.OldMobSkill;
    public var color: Int;
    public var smokeBombAttk: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.color = 16777215;
        super(lvl, x, y, "OrbLauncher", dmgTier, lifeTier);
        this.hei = 72.0;
        this.onScreenPadding = 0;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.OrbLauncher);

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/rockLauncher.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/rockLauncher_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var var71: Bool;
        var grounded: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        grounded = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var51: LevelMap;
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var var53: Int = this.cx;
                        var var54: Int = this.cy;
                        grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        grounded = false;
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var51: LevelMap;
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var var53: Int = this.cx;
                        var var54: Int = this.cy;
                        grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        grounded = false;
                    }
                }
            } else {
                grounded = false;
            }
        } else {
            grounded = false;
        }
        if (!grounded) {
            var71 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !var71;
    });
        this.spr.get_anim().registerStateAnim("stun", 10, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var grounded: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        grounded = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var51: LevelMap;
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var var53: Int = this.cx;
                        var var54: Int = this.cy;
                        grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        grounded = false;
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var var51: LevelMap;
                        if (this._level == null) {
                            var51 = null;
                        } else {
                            var51 = this._level.map;
                        }
                        var var53: Int = this.cx;
                        var var54: Int = this.cy;
                        grounded = var53 >= 0 && var53 < var51.wid && var54 >= 0 && var54 < var51.hei && var51.collisions[var53 + var54 * var51.wid] & 512 != 0;
                    } else {
                        grounded = false;
                    }
                }
            } else {
                grounded = false;
            }
        } else {
            grounded = false;
        }
        if (grounded) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, this.isWalking);
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("land", "idle", "rise", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
    }

    public override function getMoveSpeedMul(): Float {
        return super.getMoveSpeedMul() * (this.cd.fastCheck.exists(-1637875712) ? 3 : 1);
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf = super.getOldSkillInfos("launch");
        this.launchAtk = super.createOldMobSkill(inf);
        this.launchAtk.addFrontRect(cast(super.getOldSkillInfos("launch").props.range, Int), 3.0, cast 5, null, null);
        this.launchAtk.dynOnChargeStart = function() {
        this.spr.get_anim().play("atkLoad", null, null).loop(null);
        var flail2: en.bu.Flail = new en.bu.Flail(this);
        flail2.init();
        this.flail = flail2;
        this.launchAtk.playChargeSfx(null, null);
    };
        this.launchAtk.dynOnAttackAnim = function(): Void { this.spr.get_anim().play("atk", null, null); };
        this.launchAtk.dynOnExecute = function(r: Float) {
        this.launchAtk.playReleaseSfx(null, null);
        this.flail.launch();
    };
        this.launchAtk.dynOnInterrupt = function(r): Void { this.flail.destroy(); };
        this.launchAtk.canUse = () -> this.isOnScreen;
        inf = super.getOldSkillInfos("smokeBomb");
        this.smokeBombAttk = super.createOldSkill("smokeBomb", null);
        this.smokeBombAttk.setTimers(inf.charge, inf.coolDown, null);
        this.smokeBombAttk.useSoundsFromMob(inf);
        this.smokeBombAttk.dynOnChargeStart = function() {
        this.move.stop();
        this.smokeBombAttk.playChargeSfx(null, null);
    };
        this.smokeBombAttk.dynOnCharging = function(r): Void { this._level.fx.chargeCircle((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 72.0, r, 1370595); };
        this.smokeBombAttk.dynOnAttackAnim = () -> {};
        this.smokeBombAttk.dynOnExecute = function(r: Float) {
        if (this.get_pf() != null && this.aTarget != null) {
            var pf: Platform = this.get_pf();
            var var5: Array<Int> = ([] : Array<Int>);
            var intIterator: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (intIterator.hasNext()) {
                var n: Int = intIterator.next();
                var5.push(n);
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast var5 : Array<Dynamic>));
            for (i in 0...dh.elementsCount) {
                var var85: Bool;
                if (!dh.all[i].out) {
                    var item: Int = cast(dh.all[i].item, Int);
                    var viewport: Viewport = this._level.viewport;
                    var var25: Float = this.get_pf().walkY * 24;
                    var pad: Int = this.onScreenPadding;
                    var var70: Float = item * 24 - viewport.x;
                    var onScreen: Bool;
                    if ((var70 < 0.0 ? -var70 : var70) <= (viewport.wid >> 1) + pad) {
                        var var78: Float = var25 - viewport.y;
                        onScreen = (var78 < 0.0 ? -var78 : var78) <= (viewport.hei >> 1) + pad;
                    } else {
                        onScreen = false;
                    }
                    var85 = !onScreen;
                } else {
                    var85 = false;
                }
                if (var85) {
                    dh.all[i].out = true;
                }
            }
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var var112: Float = this.aTarget.cx - cast(dh.all[i].item, Int);
                    dh.all[i].score += (var112 < 0.0 ? -var112 : var112);
                }
            }
            var nextX: Null<Int> = (cast dh : tool.DecisionHelper<Null<Int>>).getBest();
            this._level.fx.entityTeleport((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(nextX, Int) * 24, this.get_pf().walkY * 24, 8627132);
            this.setPosCase(cast(nextX, Int), this.get_pf().walkY, null, null);
            this.smokeBombAttk.playReleaseSfx(null, null);
            this.spr.get_anim().stopWithStateAnims();
        }
    };
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.flail != null && !this.flail.destroyed && !this.flail.isLaunched && !this._level.destroyed) {
            this.flail.kill();
        }
    }

    public override function behaviourAi(): Void {
        if (this.aTarget != null) {
            var aTarget4: Entity = this.aTarget;
            var var4: Float;
            if (aTarget4 == null) {
                var4 = 99999.0;
            } else {
                var var39: Float;
                if (aTarget4 == null) {
                    var39 = 99999.0;
                } else {
                    var yOff1: Float = 0.020833333333333332;
                    var var45: Float;
                    var45 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var var58: Float;
                    var58 = this.cy + this.yr - yOff1 * this.hei - (aTarget4.cy + aTarget4.yr - yOff1 * aTarget4.hei);
                    var39 = var45 * var45 + var58 * var58;
                }
                var4 = Math.sqrt(var39);
            }
            var var16: Bool;
            if ((cast 5) < var4) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var var66: Float;
                if (aTarget2 == null) {
                    var66 = 99999.0;
                } else {
                    var var68: Float;
                    if (aTarget2 == null) {
                        var68 = 99999.0;
                    } else {
                        var yOff2: Float = 0.020833333333333332;
                        var var78: Float;
                        var78 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var var92: Float;
                        var92 = this.cy + this.yr - yOff2 * this.hei - (aTarget2.cy + aTarget2.yr - yOff2 * aTarget2.hei);
                        var68 = var78 * var78 + var92 * var92;
                    }
                    var66 = Math.sqrt(var68);
                }
                var16 = var66 < cast(super.getOldSkillInfos("launch").props.distance, Float) + cast(super.getOldSkillInfos("launch").props.range, Int);
            } else {
                var16 = false;
            }
            var var22: Bool;
            if (!var16) {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var var106: Float;
                if (aTarget5 == null) {
                    var106 = 99999.0;
                } else {
                    var var108: Float;
                    if (aTarget5 == null) {
                        var108 = 99999.0;
                    } else {
                        var yOff3: Float = 0.020833333333333332;
                        var var118: Float;
                        var118 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var var133: Float;
                        var133 = this.cy + this.yr - yOff3 * this.hei - (aTarget5.cy + aTarget5.yr - yOff3 * aTarget5.hei);
                        var108 = var118 * var118 + var133 * var133;
                    }
                    var106 = Math.sqrt(var108);
                }
                if (var106 < (cast 5)) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    var22 = this.dir == (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                } else {
                    var22 = false;
                }
            } else {
                var22 = true;
            }
            if (var22 || !this.cd.fastCheck.exists(-1637875712)) {
                this.move.stop();
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(-1637875712, 99999.0 * this.cd.baseFps, false);
            }
            if (!this.move.hasTarget()) {
                var aTarget6: Entity;
                aTarget6 = this.aTarget;
                var var183: Float;
                if (aTarget6 == null) {
                    var183 = 99999.0;
                } else {
                    var var185: Float;
                    if (aTarget6 == null) {
                        var185 = 99999.0;
                    } else {
                        var yOff4: Float = 0.020833333333333332;
                        var var195: Float;
                        var195 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                        var var210: Float;
                        var210 = this.cy + this.yr - yOff4 * this.hei - (aTarget6.cy + aTarget6.yr - yOff4 * aTarget6.hei);
                        var185 = var195 * var195 + var210 * var210;
                    }
                    var183 = Math.sqrt(var185);
                }
                if (var183 < (cast 5)) {
                    if (this.smokeBombAttk != null && this.smokeBombAttk.isReady() && super.get_pf() != null && !super.aiLocked() && !super.hasSkillCharging()) {
                        this.smokeBombAttk.prepare(null);
                    } else {
                        var aTarget7: Entity;
                        aTarget7 = this.aTarget;
                        this.move.goto(this.cx - 3 * (aTarget7 == null ? this.dir : ((aTarget7.cx + aTarget7.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1)), this.cy);
                    }
                } else {
                    var aTarget8: Entity;
                    aTarget8 = this.aTarget;
                    var var246: Float;
                    if (aTarget8 == null) {
                        var246 = 99999.0;
                    } else {
                        var var248: Float;
                        if (aTarget8 == null) {
                            var248 = 99999.0;
                        } else {
                            var yOff5: Float = 0.020833333333333332;
                            var var258: Float;
                            var258 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                            var var272: Float;
                            var272 = this.cy + this.yr - yOff5 * this.hei - (aTarget8.cy + aTarget8.yr - yOff5 * aTarget8.hei);
                            var248 = var258 * var258 + var272 * var272;
                        }
                        var246 = Math.sqrt(var248);
                    }
                    if (cast(super.getOldSkillInfos("launch").props.distance, Float) + cast(super.getOldSkillInfos("launch").props.range, Int) < var246) {
                        this.move.goto(this.aTarget.cx, this.aTarget.cy);
                    } else {
                        var aTarget9: Entity;
                        aTarget9 = this.aTarget;
                        if (this.dir != (aTarget9 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget9.cx + aTarget9.xr) * 24.0 ? -1 : 1))) {
                            super.lookAtDelayed(this.aTarget);
                        }
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            cd3._unsetK(-1637875712);
            super.behaviourAi();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.OrbLauncher.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.OrbLauncher.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.flail);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("flail");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.bu.Flail"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.OrbLauncher.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.color = 16777215;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.flail = (cast __ctx.getRef(en.bu.Flail, en.bu.Flail.__clid) : en.bu.Flail);
    }

}
