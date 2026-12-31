// This file has been completely decompiled.
package en.mob.boss.gardener;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import shader.GlowKey;

class Sickle extends en.Bullet {
    public static var __eclids: Array<Int> = [57926, 1428, 38538];

    public var from: en.mob.boss.GardenerBoss;
    public var inf: Rows.MobSkillRow;
    public var sickleHitBox: tool.Area;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;

    public function new(_from: Entity, a: tool.atk.AttackData, ang: Float, spd: Float = 1.0) {
        super(_from, a, ang, spd, null);
        this.from = (cast _from : en.mob.boss.GardenerBoss);
        this.inf = this.from.getOldSkillInfos("sickle");
        this.hitFrequency = cast(this.inf.props.tick, Float);
        this.pierceCount = 99;
        this.radius = this.inf.radius * 24.0;
        this.hei = this.radius;
        this.radius = cast((this.radius : Null<Float>), Float);
        this.ignoreWalls = true;
        this.ignoreTrashMobs = true;
        this.hasEntityTouchChecks = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1967128576, 0.5 * this.cd.baseFps, false);
    }

    public override function init(): Void {
        super.init();
        this.sickleHitBox = new tool.Area(39.599999999999994, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1969225728, 2.5 * this.cd.baseFps, false);
        var get3: SpriteLib = Assets.lib.get("atlas/Gardener_Sickle_Bullet.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get3, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Gardener_Sickle_Bullet0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.animationTracks = Assets.getAnimationTracks(hxd.Res.load("atlas/Gardener_Sickle_Bullet_tracks.json"));
        this.spr.get_anim().play("spin", null, null).loop(null);
        super.set_easeSpritePos(true);
        var from2: en.mob.boss.GardenerBoss = this.from;
        if (from2._infos == null) {
            from2._infos = Data.mob.byId.get(from2.type);
        }
        var glowInnerColor: Null<Int> = from2._infos.glowInnerColor;
        var from3: en.mob.boss.GardenerBoss = this.from;
        if (from3._infos == null) {
            from3._infos = Data.mob.byId.get(from3.type);
        }
        super.setGlowColor(cast(glowInnerColor, Int), from3._infos.glowOuterColor, null, null);
        var spr2: HSprite = this.spr;
        spr2.rotation = 0.0;
        var spr3: HSprite = this.spr;
        spr3.scaleX *= 1.5;
        spr3.scaleY *= 1.5;
    }

    public override function onTouchWall(wDir: Int): Void {
    }

    public override function destroy(): Void {
        this.from.atkSickleReverse(this);
        super.destroy();
    }

    public override function kill(): Void {
        this.from.atkSickleReverse(this);
        super.kill();
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "sickleTimeLimit") {
            this.kill();
        }
    }

    public function checkCollisions(): Void {
        if (this.cd.fastCheck.exists(1971322880)) {
            return;
        }
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var team: tool.Team = this._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var flag: Bool;
            if (e1.canBeHitBy(this)) {
                var sickleHitBox: tool.Area = this.sickleHitBox;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (sickleHitBox.isCircle) {
                            var value: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value = sickleHitBox.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = sickleHitBox.relativeTo;
                                value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                            }
                            var flag2: Bool;
                            if (value >= (e1.cx + e1.xr) * 24.0 - e1.radius - sickleHitBox.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var value2: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value2 = sickleHitBox.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = sickleHitBox.relativeTo;
                                    value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                                }
                                flag2 = value2 < (e1.cx + e1.xr) * 24.0 + e1.radius + sickleHitBox.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag2 = false;
                            }
                            var flag3: Bool;
                            if (flag2) {
                                var value3: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value3 = sickleHitBox.y;
                                } else {
                                    if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = sickleHitBox.relativeTo;
                                        value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = sickleHitBox.relativeTo;
                                        value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + sickleHitBox.y;
                                    }
                                }
                                flag3 = value3 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - sickleHitBox.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var value4: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value4 = sickleHitBox.y;
                                } else {
                                    if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = sickleHitBox.relativeTo;
                                        value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = sickleHitBox.relativeTo;
                                        value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + sickleHitBox.y;
                                    }
                                }
                                flag = value4 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + sickleHitBox.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                flag = false;
                            }
                        } else {
                            var value6: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value6 = sickleHitBox.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = sickleHitBox.relativeTo;
                                value6 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                            }
                            var flag4: Bool;
                            if (value6 >= (e1.cx + e1.xr) * 24.0 - e1.radius - sickleHitBox.widPx * 0.5) {
                                var value7: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value7 = sickleHitBox.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = sickleHitBox.relativeTo;
                                    value7 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                                }
                                flag4 = value7 < (e1.cx + e1.xr) * 24.0 + e1.radius + sickleHitBox.widPx * 0.5;
                            } else {
                                flag4 = false;
                            }
                            var flag5: Bool;
                            if (flag4) {
                                var value8: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value8 = sickleHitBox.y;
                                } else {
                                    if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = sickleHitBox.relativeTo;
                                        value8 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = sickleHitBox.relativeTo;
                                        value8 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + sickleHitBox.y;
                                    }
                                }
                                flag5 = value8 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - sickleHitBox.heiPx * 0.5;
                            } else {
                                flag5 = false;
                            }
                            if (flag5) {
                                var value9: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value9 = sickleHitBox.y;
                                } else {
                                    if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = sickleHitBox.relativeTo;
                                        value9 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = sickleHitBox.relativeTo;
                                        value9 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + sickleHitBox.y;
                                    }
                                }
                                flag = value9 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + sickleHitBox.heiPx * 0.5;
                            } else {
                                flag = false;
                            }
                        }
                    } else {
                        if (sickleHitBox.isCircle) {
                            var value5: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value5 = sickleHitBox.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = sickleHitBox.relativeTo;
                                value5 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                            }
                            var value10: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value10 = sickleHitBox.y;
                            } else {
                                if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = sickleHitBox.relativeTo;
                                    value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = sickleHitBox.relativeTo;
                                    value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + sickleHitBox.y;
                                }
                            }
                            var value11: Float;
                            value11 = (e1.cx + e1.xr) * 24.0;
                            var value12: Float;
                            value12 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            flag = (value5 - value11) * (value5 - value11) + (value10 - value12) * (value10 - value12) <= (sickleHitBox.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (sickleHitBox.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var value13: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value13 = sickleHitBox.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = sickleHitBox.relativeTo;
                                value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                            }
                            var flag6: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= value13 - sickleHitBox.widPx * 0.5 - e1.radius * 0.75) {
                                var value14: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value14 = sickleHitBox.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = sickleHitBox.relativeTo;
                                    value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                                }
                                flag6 = (e1.cx + e1.xr) * 24.0 < value14 + sickleHitBox.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                flag6 = false;
                            }
                            var flag7: Bool;
                            if (flag6) {
                                var value15: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value15 = sickleHitBox.y;
                                } else {
                                    if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = sickleHitBox.relativeTo;
                                        value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = sickleHitBox.relativeTo;
                                        value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + sickleHitBox.y;
                                    }
                                }
                                flag7 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= value15 - sickleHitBox.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                flag7 = false;
                            }
                            if (flag7) {
                                var value16: Float;
                                if (sickleHitBox.relativeTo == null) {
                                    value16 = sickleHitBox.y;
                                } else {
                                    if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = sickleHitBox.relativeTo;
                                        value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = sickleHitBox.relativeTo;
                                        value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + sickleHitBox.y;
                                    }
                                }
                                flag = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < value16 + sickleHitBox.heiPx * 0.5 + e1.radius * 0.75;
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
            if (flag) {
                super.onTouch(e1);
            }
        }
    }

    public function accelerateTowardsParent(): Void {
        var from2: en.mob.boss.GardenerBoss = this.from;
        var from3: en.mob.boss.GardenerBoss = this.from;
        var targetAngle: Float = Math.atan2((from2.cy + from2.yr) * 24.0 - from2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (from3.cx + from3.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        var speedVector: h2d.col.Point = new h2d.col.Point(Math.cos(targetAngle), Math.sin(targetAngle));
        var from4: en.mob.boss.GardenerBoss = this.from;
        var value: Float;
        if (from4 == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (from4 == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (from4.cx + from4.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (from4.cy + from4.yr - 0.020833333333333332 * from4.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var value5: Float = value / cast(this.inf.props.distance, Float);
        var ratio: Float = (value5 < 0.0 ? 0.0 : (value5 > 1.0 ? 1.0 : value5));
        var from5: en.mob.boss.GardenerBoss = this.from;
        var distCase: Float;
        if (from5 == null) {
            distCase = 99999.0;
        } else {
            var value6: Float;
            if (from5 == null) {
                value6 = 99999.0;
            } else {
                var value7: Float;
                value7 = this.cx + this.xr - (from5.cx + from5.xr);
                var value8: Float;
                value8 = this.cy + this.yr - 0.020833333333333332 * this.hei - (from5.cy + from5.yr - 0.020833333333333332 * from5.hei);
                value6 = value7 * value7 + value8 * value8;
            }
            distCase = Math.sqrt(value6);
        }
        var propsFrict: Float = cast(this.inf.props.frict, Float);
        var value9: Float = 1.0 - ratio;
        var value10: Float;
        if (propsFrict < 1.0) {
            value10 = 1.0;
        } else {
            if (value9 < propsFrict) {
                value10 = value9;
            } else {
                value10 = propsFrict;
            }
        }
        this.frict = value10;
        var frict: Float = this.frict;
        var frict3: Float;
        if (frict == 0.0) {
            frict3 = frict;
        } else {
            var n: Int = 10;
            var n2: Int = 0;
            while (n2 < 3) {
                n2++;
                n *= 10;
            }
            var value11: Float = n * frict;
            frict3 = Std.int((value11 > 0.0 ? value11 + 0.5 : (value11 < 0.0 ? value11 - 0.5 : 0.0))) / n;
        }
        this.frict = frict3;
        var speedVectorX: Float = speedVector.x;
        speedVector.x = this.dx + speedVectorX * cast(this.inf.props.x, Float);
        var speedVectorY: Float = speedVector.y;
        speedVector.y = this.dy + speedVectorY * cast(this.inf.props.y, Float);
        var dx2: Float = this.dx;
        var dy2: Float = this.dy;
        var speedLimit: Float = Math.max(0.7, Math.sqrt(dx2 * dx2 + dy2 * dy2));
        var value12: Float = Math.sqrt(speedVector.x * speedVector.x + speedVector.y * speedVector.y);
        if (speedLimit < value12) {
            speedVector.normalize();
            speedVector.x *= speedLimit;
            speedVector.y *= speedLimit;
        }
        this.dx = speedVector.x;
        this.dy = speedVector.y;
    }

    public function updateTrajectory(): Void {
        this.accelerateTowardsParent();
        var flag: Bool;
        if (!this.cd.fastCheck.exists(1967128576)) {
            var sickleHitBox: tool.Area = this.sickleHitBox;
            var from: en.mob.boss.GardenerBoss = this.from;
            if (from.life > 0 && !from.destroyed) {
                if (from.useRectHitbox) {
                    if (sickleHitBox.isCircle) {
                        var value: Float;
                        if (sickleHitBox.relativeTo == null) {
                            value = sickleHitBox.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = sickleHitBox.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (from.cx + from.xr) * 24.0 - from.radius - sickleHitBox.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value2 = sickleHitBox.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = sickleHitBox.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                            }
                            flag2 = value2 < (from.cx + from.xr) * 24.0 + from.radius + sickleHitBox.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value3 = sickleHitBox.y;
                            } else {
                                if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = sickleHitBox.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = sickleHitBox.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + sickleHitBox.y;
                                }
                            }
                            flag3 = value3 >= (from.cy + from.yr) * 24.0 - from.hei * 0.5 - from.hei * 0.5 - sickleHitBox.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value4 = sickleHitBox.y;
                            } else {
                                if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = sickleHitBox.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = sickleHitBox.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + sickleHitBox.y;
                                }
                            }
                            flag = value4 < (from.cy + from.yr) * 24.0 - from.hei * 0.5 + from.hei * 0.5 + sickleHitBox.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (sickleHitBox.relativeTo == null) {
                            value5 = sickleHitBox.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = sickleHitBox.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (from.cx + from.xr) * 24.0 - from.radius - sickleHitBox.widPx * 0.5) {
                            var value6: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value6 = sickleHitBox.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = sickleHitBox.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                            }
                            flag4 = value6 < (from.cx + from.xr) * 24.0 + from.radius + sickleHitBox.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value7 = sickleHitBox.y;
                            } else {
                                if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = sickleHitBox.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = sickleHitBox.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + sickleHitBox.y;
                                }
                            }
                            flag5 = value7 >= (from.cy + from.yr) * 24.0 - from.hei * 0.5 - from.hei * 0.5 - sickleHitBox.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value8 = sickleHitBox.y;
                            } else {
                                if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = sickleHitBox.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = sickleHitBox.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + sickleHitBox.y;
                                }
                            }
                            flag = value8 < (from.cy + from.yr) * 24.0 - from.hei * 0.5 + from.hei * 0.5 + sickleHitBox.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (sickleHitBox.isCircle) {
                        var value9: Float;
                        if (sickleHitBox.relativeTo == null) {
                            value9 = sickleHitBox.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = sickleHitBox.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                        }
                        var value10: Float;
                        if (sickleHitBox.relativeTo == null) {
                            value10 = sickleHitBox.y;
                        } else {
                            if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = sickleHitBox.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = sickleHitBox.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + sickleHitBox.y;
                            }
                        }
                        var value11: Float;
                        value11 = (from.cx + from.xr) * 24.0;
                        var value12: Float;
                        value12 = (from.cy + from.yr) * 24.0 - from.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (sickleHitBox.widPx / 24.0 * 24.0 * 0.5 + from.radius) * (sickleHitBox.widPx / 24.0 * 24.0 * 0.5 + from.radius);
                    } else {
                        var value13: Float;
                        if (sickleHitBox.relativeTo == null) {
                            value13 = sickleHitBox.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = sickleHitBox.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((from.cx + from.xr) * 24.0 >= value13 - sickleHitBox.widPx * 0.5 - from.radius * 0.75) {
                            var value14: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value14 = sickleHitBox.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = sickleHitBox.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + sickleHitBox.x * sickleHitBox.relativeTo.dir;
                            }
                            flag6 = (from.cx + from.xr) * 24.0 < value14 + sickleHitBox.widPx * 0.5 + from.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value15: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value15 = sickleHitBox.y;
                            } else {
                                if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = sickleHitBox.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = sickleHitBox.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + sickleHitBox.y;
                                }
                            }
                            flag7 = (from.cy + from.yr) * 24.0 - from.hei * 0.5 >= value15 - sickleHitBox.heiPx * 0.5 - from.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (sickleHitBox.relativeTo == null) {
                                value16 = sickleHitBox.y;
                            } else {
                                if (sickleHitBox.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = sickleHitBox.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - sickleHitBox.relativeTo.hei * 0.5 + sickleHitBox.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = sickleHitBox.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + sickleHitBox.y;
                                }
                            }
                            flag = (from.cy + from.yr) * 24.0 - from.hei * 0.5 < value16 + sickleHitBox.heiPx * 0.5 + from.radius * 0.75;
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
        if (flag) {
            this.from.atkSickleReverse(this);
            this.kill();
        }
    }

    public override function fixedUpdate(): Void {
        if (this.life > 0 && !this.destroyed && !this.isOutOfGame && this.life > 0 && this.cd.fastCheck.exists(1969225728)) {
            this.sickleHitBox.setAbsolutePos(this.get_headX(), this.get_headY());
            this.checkCollisions();
            super.fixedUpdate();
            this.updateTrajectory();
            return;
        }
        this.kill();
    }

    public override function get_headX(): Float {
        if (this.life > 0 && !this.destroyed && this.spr != null && this.spr.frameData != null && this.spr.pivot != null && this.animationTracks != null) {
            var v: Float = this.spr.x - this.spr.frameData.realWid * this.spr.pivot.centerFactorX * this.dir;
            var b: Array<Int> = (this.animationTracks.get("spin") : haxe.ds.StringMap<Dynamic>).get("Bone007");
            if (b == null) {
                return 0.0;
            }
            v += (b : tool.AnimationTrack.AnimationTrack).x(this.spr.frame) * this.dir;
            if (v == 0.0) {
                return super.get_headX();
            }
            return v;
        }
        return super.get_headX();
    }

    public override function get_headY(): Float {
        if (this.life > 0 && !this.destroyed && this.spr != null && this.spr.frameData != null && this.spr.pivot != null && this.animationTracks != null) {
            var v: Float = this.spr.y - this.spr.frameData.realHei * this.spr.pivot.centerFactorY;
            var b: Array<Int> = (this.animationTracks.get("spin") : haxe.ds.StringMap<Dynamic>).get("Bone007");
            if (b == null) {
                return 0.0;
            }
            v += (b : tool.AnimationTrack.AnimationTrack).y(this.spr.frame);
            if (v == 0.0) {
                return super.get_headY();
            }
            return v;
        }
        return super.get_headY();
    }

    public override function doTail(): Void {
        this._level.fx.tailLine(this, 16773012, 0.8, 1.0, cast 1);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        spr.posChanged = true;
        var value: Float;
        if (this.spr != null) {
            value = this.spr.y;
        } else {
            value = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor spr.y = value - this.radius;
        this.doTail();
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                if (levelMap2.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap3: LevelMap;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    var cx: Int;
                    cx = this.cx;
                    var cy: Int;
                    cy = this.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            if (this.cd._hasSetF(597688320, 0.2 * this.cd.baseFps, false)) {
                var onion: tool.OnionSkin;
                onion = tool.OnionSkin.fromEntity(this, null, 8545535, 0.2, 0.3, false);
                var from2: en.mob.boss.GardenerBoss;
                from2 = this.from;
                if (from2._infos == null) {
                    from2._infos = Data.mob.byId.get(from2.type);
                }
                var glowInnerColor: Int;
                glowInnerColor = cast(from2._infos.glowInnerColor, Int);
                var from3: en.mob.boss.GardenerBoss;
                from3 = this.from;
                if (from3._infos == null) {
                    from3._infos = Data.mob.byId.get(from3.type);
                }
                var nativeArray: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                nativeArray = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                nativeArray[0] = cast { inner: glowInnerColor, outer: from3._infos.glowOuterColor };
                var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
                colorsData = cast hl.types.ArrayObj.alloc(nativeArray);
                var glowShader: GlowKey;
                glowShader = new GlowKey(colorsData);
                onion.addAdditionnalShader(glowShader);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.gardener.Sickle.__eclids;
    }

    public override dynamic function onBlock(byEntity: Bool): Void {
        this.destroy();
    }

    public override dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
        if (!Std.is(e, en.active.Turret) && !Std.is(e, en.Active)) {
            if (Std.is(e, en.Hero) && atk.isSuccess()) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var value: Float;
                    value = (this.cx + this.xr) * 24.0;
                    var value2: Float;
                    value2 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value3: Float;
                    value3 = (e.cx + e.xr) * 24.0;
                    var value4: Float;
                    value4 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    dist = Math.sqrt((value - value3) * (value - value3) + (value2 - value4) * (value2 - value4));
                }
                var forceX: Float;
                forceX = cast(this.inf.props.bump, Float) * ((e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0) / dist;
                var forceY: Float;
                forceY = cast(this.inf.props.bump, Float) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / dist;
                e.bump(forceX / 8.0, forceY / 8.0, null);
            }
        } else {
            e.kill();
            return;
        }
    }
}
