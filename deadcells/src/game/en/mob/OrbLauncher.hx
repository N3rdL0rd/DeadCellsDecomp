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

    @:s public var flail: en.bu.Flail;
    public var launchAtk: tool.skill.OldMobSkill;
    public var color: Int = 16777215;
    public var smokeBombAttk: OldSkill;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "OrbLauncher", dmgTier, lifeTier);
        this.hei = 72.0;
        this.onScreenPadding = 0;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/rockLauncher.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/rockLauncher_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("fall", 11, null, function(): Bool {
        var flag: Bool;
        var grounded: Bool;
        if (this._level != null) {
            if ((this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        grounded = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap: LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                    } else {
                        grounded = false;
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap: LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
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
            flag = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag;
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
                        var levelMap: LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                    } else {
                        grounded = false;
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap: LevelMap;
                        if (this._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = this._level.map;
                        }
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        grounded = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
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
        var flail: en.bu.Flail = new en.bu.Flail(this);
        flail.init();
        this.flail = flail;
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
            var list: Array<Int> = ([] : Array<Int>);
            var intIterator: { function hasNext(): Bool; function next(): Int; } = new IntIterator(pf.left, pf.left + pf.wid - 1 + 1);
            while (intIterator.hasNext()) {
                var n: Int = intIterator.next();
                list.push(n);
            }
            var dh: tool.DecisionHelper<Dynamic> = new tool.DecisionHelper((cast list : Array<Dynamic>));
            for (i in 0...dh.elementsCount) {
                var flag: Bool;
                if (!dh.all[i].out) {
                    var item: Int = cast(dh.all[i].item, Int);
                    var viewport: Viewport = this._level.viewport;
                    var value: Float = this.get_pf().walkY * 24;
                    var pad: Int = this.onScreenPadding;
                    var value2: Float = item * 24 - viewport.x;
                    var onScreen: Bool;
                    if ((value2 < 0.0 ? -value2 : value2) <= (viewport.wid >> 1) + pad) {
                        var value3: Float = value - viewport.y;
                        onScreen = (value3 < 0.0 ? -value3 : value3) <= (viewport.hei >> 1) + pad;
                    } else {
                        onScreen = false;
                    }
                    flag = !onScreen;
                } else {
                    flag = false;
                }
                if (flag) {
                    dh.all[i].out = true;
                }
            }
            for (i in 0...dh.elementsCount) {
                if (!dh.all[i].out) {
                    var value4: Float = this.aTarget.cx - cast(dh.all[i].item, Int);
                    dh.all[i].score += (value4 < 0.0 ? -value4 : value4);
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
            var value: Float;
            if (aTarget4 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (aTarget4 == null) {
                    value2 = 99999.0;
                } else {
                    var yOff1: Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (aTarget4.cx + aTarget4.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - yOff1 * this.hei - (aTarget4.cy + aTarget4.yr - yOff1 * aTarget4.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            var flag: Bool;
            if ((cast 5) < value) {
                var aTarget2: Entity;
                aTarget2 = this.aTarget;
                var value5: Float;
                if (aTarget2 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (aTarget2 == null) {
                        value6 = 99999.0;
                    } else {
                        var yOff2: Float = 0.020833333333333332;
                        var value7: Float;
                        value7 = this.cx + this.xr - (aTarget2.cx + aTarget2.xr);
                        var value8: Float;
                        value8 = this.cy + this.yr - yOff2 * this.hei - (aTarget2.cy + aTarget2.yr - yOff2 * aTarget2.hei);
                        value6 = value7 * value7 + value8 * value8;
                    }
                    value5 = Math.sqrt(value6);
                }
                flag = value5 < cast(super.getOldSkillInfos("launch").props.distance, Float) + cast(super.getOldSkillInfos("launch").props.range, Int);
            } else {
                flag = false;
            }
            var flag2: Bool;
            if (!flag) {
                var aTarget5: Entity;
                aTarget5 = this.aTarget;
                var value9: Float;
                if (aTarget5 == null) {
                    value9 = 99999.0;
                } else {
                    var value10: Float;
                    if (aTarget5 == null) {
                        value10 = 99999.0;
                    } else {
                        var yOff3: Float = 0.020833333333333332;
                        var value11: Float;
                        value11 = this.cx + this.xr - (aTarget5.cx + aTarget5.xr);
                        var value12: Float;
                        value12 = this.cy + this.yr - yOff3 * this.hei - (aTarget5.cy + aTarget5.yr - yOff3 * aTarget5.hei);
                        value10 = value11 * value11 + value12 * value12;
                    }
                    value9 = Math.sqrt(value10);
                }
                if (value9 < (cast 5)) {
                    var aTarget3: Entity;
                    aTarget3 = this.aTarget;
                    flag2 = this.dir == (aTarget3 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget3.cx + aTarget3.xr) * 24.0 ? -1 : 1));
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = true;
            }
            if (flag2 || !this.cd.fastCheck.exists(-1637875712)) {
                this.move.stop();
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(-1637875712, 99999.0 * this.cd.baseFps, false);
            }
            if (!this.move.hasTarget()) {
                var aTarget6: Entity;
                aTarget6 = this.aTarget;
                var value13: Float;
                if (aTarget6 == null) {
                    value13 = 99999.0;
                } else {
                    var value14: Float;
                    if (aTarget6 == null) {
                        value14 = 99999.0;
                    } else {
                        var yOff4: Float = 0.020833333333333332;
                        var value15: Float;
                        value15 = this.cx + this.xr - (aTarget6.cx + aTarget6.xr);
                        var value16: Float;
                        value16 = this.cy + this.yr - yOff4 * this.hei - (aTarget6.cy + aTarget6.yr - yOff4 * aTarget6.hei);
                        value14 = value15 * value15 + value16 * value16;
                    }
                    value13 = Math.sqrt(value14);
                }
                if (value13 < (cast 5)) {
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
                    var value17: Float;
                    if (aTarget8 == null) {
                        value17 = 99999.0;
                    } else {
                        var value18: Float;
                        if (aTarget8 == null) {
                            value18 = 99999.0;
                        } else {
                            var yOff5: Float = 0.020833333333333332;
                            var value19: Float;
                            value19 = this.cx + this.xr - (aTarget8.cx + aTarget8.xr);
                            var value20: Float;
                            value20 = this.cy + this.yr - yOff5 * this.hei - (aTarget8.cy + aTarget8.yr - yOff5 * aTarget8.hei);
                            value18 = value19 * value19 + value20 * value20;
                        }
                        value17 = Math.sqrt(value18);
                    }
                    if (cast(super.getOldSkillInfos("launch").props.distance, Float) + cast(super.getOldSkillInfos("launch").props.range, Int) < value17) {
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
}
