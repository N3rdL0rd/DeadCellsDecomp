// This file has been completely decompiled.
package en.mob.boss.gardener;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import shader.GlowKey;
class Sickle extends en.Bullet {
    public static var __eclids: Array<Int> = [57926, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.gardener.Sickle);

    public var from: en.mob.boss.GardenerBoss;
    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var sickleHitBox: tool.Area;
    public var animationTracks: haxe.ds.StringMap<haxe.ds.StringMap<Dynamic>>;

    public function new(_from: Entity, a: tool.atk.AttackData, ang: Float, spd: Float = 1.0) {
        var cdInst: tool.Cooldown.CdInst;
        super(_from, a, ang, spd, null);
        this.from = (cast _from : en.mob.boss.GardenerBoss);
        this.inf = this.from.getOldSkillInfos("sickle");
        this.hitFrequency = cast(this.inf.props.tick, Float);
        this.pierceCount = 99;
        this.radius = this.inf.radius * 24.0;
        this.hei = this.radius;
        this.ignoreWalls = true;
        this.ignoreTrashMobs = true;
        this.hasEntityTouchChecks = false;
        var cd2: tool.Cooldown = this.cd;
        var var45: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1967128576);
        if (get2 == null || !(var45 < get2.frames) || !false) {
            if (var45 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var45;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1967128576, var45);
                    cd2.fastCheck.set(1967128576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function init(): Void {
        super.init();
        this.sickleHitBox = new tool.Area(39.599999999999994, null);
    }

    public override function initGfx(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.initGfx();
        var cd2: tool.Cooldown = this.cd;
        var var43: Float = Math.ffloor(2.5 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1969225728);
        if (get2 == null || !(var43 < get2.frames) || !false) {
            if (var43 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var43;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1969225728, var43);
                    cd2.fastCheck.set(1969225728, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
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
        var glowInnerColor2: Null<Int> = from2._infos.glowInnerColor;
        var from3: en.mob.boss.GardenerBoss = this.from;
        if (from3._infos == null) {
            from3._infos = Data.mob.byId.get(from3.type);
        }
        super.setGlowColor(cast(glowInnerColor2, Int), from3._infos.glowOuterColor, null, null);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = 0.0;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.scaleX *= 1.5;
        spr3.posChanged = true;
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
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var16: Float;
        var relativeTo2: Entity;
        var var65: Float;
        var relativeTo3: Entity;
        var var21: Bool;
        var var96: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var25: Bool;
        var var153: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var35: Bool;
        var var215: Float;
        var relativeTo8: Entity;
        var var241: Float;
        var relativeTo9: Entity;
        var var266: Bool;
        var var268: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var321: Bool;
        var var323: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var15: Float;
        var relativeTo14: Entity;
        var var396: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var438: Float;
        var var448: Float;
        var var476: Float;
        var relativeTo17: Entity;
        var var506: Float;
        var relativeTo18: Entity;
        var var534: Bool;
        var var537: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var592: Bool;
        var var595: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        if (this.cd.fastCheck.exists(1971322880)) {
            return;
        }
        if (this._team == null) {
            e = null;
        } else {
            var var28: tool.Team = this._team;
            e = var28.opponentsIterator.reset(var28);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1.canBeHitBy(this)) {
                var sickleHitBox2: tool.Area = this.sickleHitBox;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (sickleHitBox2.isCircle) {
                            if (sickleHitBox2.relativeTo == null) {
                                var16 = sickleHitBox2.x;
                            } else {
                                relativeTo2 = sickleHitBox2.relativeTo;
                                var16 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                            }
                            if (var16 >= (e1.cx + e1.xr) * 24.0 - e1.radius - sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var65 = sickleHitBox2.x;
                                } else {
                                    relativeTo3 = sickleHitBox2.relativeTo;
                                    var65 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                                }
                                var21 = var65 < (e1.cx + e1.xr) * 24.0 + e1.radius + sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var21 = false;
                            }
                            if (var21) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var96 = sickleHitBox2.y;
                                } else {
                                    if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = sickleHitBox2.relativeTo;
                                        var96 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                    } else {
                                        relativeTo5 = sickleHitBox2.relativeTo;
                                        var96 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + sickleHitBox2.y;
                                    }
                                }
                                var25 = var96 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var25 = false;
                            }
                            if (var25) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var153 = sickleHitBox2.y;
                                } else {
                                    if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = sickleHitBox2.relativeTo;
                                        var153 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                    } else {
                                        relativeTo7 = sickleHitBox2.relativeTo;
                                        var153 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + sickleHitBox2.y;
                                    }
                                }
                                var35 = var153 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var35 = false;
                            }
                        } else {
                            if (sickleHitBox2.relativeTo == null) {
                                var215 = sickleHitBox2.x;
                            } else {
                                relativeTo8 = sickleHitBox2.relativeTo;
                                var215 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                            }
                            if (var215 >= (e1.cx + e1.xr) * 24.0 - e1.radius - sickleHitBox2.widPx * 0.5) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var241 = sickleHitBox2.x;
                                } else {
                                    relativeTo9 = sickleHitBox2.relativeTo;
                                    var241 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                                }
                                var266 = var241 < (e1.cx + e1.xr) * 24.0 + e1.radius + sickleHitBox2.widPx * 0.5;
                            } else {
                                var266 = false;
                            }
                            if (var266) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var268 = sickleHitBox2.y;
                                } else {
                                    if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = sickleHitBox2.relativeTo;
                                        var268 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                    } else {
                                        relativeTo11 = sickleHitBox2.relativeTo;
                                        var268 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + sickleHitBox2.y;
                                    }
                                }
                                var321 = var268 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - sickleHitBox2.heiPx * 0.5;
                            } else {
                                var321 = false;
                            }
                            if (var321) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var323 = sickleHitBox2.y;
                                } else {
                                    if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = sickleHitBox2.relativeTo;
                                        var323 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                    } else {
                                        relativeTo13 = sickleHitBox2.relativeTo;
                                        var323 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + sickleHitBox2.y;
                                    }
                                }
                                var35 = var323 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + sickleHitBox2.heiPx * 0.5;
                            } else {
                                var35 = false;
                            }
                        }
                    } else {
                        if (sickleHitBox2.isCircle) {
                            if (sickleHitBox2.relativeTo == null) {
                                var15 = sickleHitBox2.x;
                            } else {
                                relativeTo14 = sickleHitBox2.relativeTo;
                                var15 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                            }
                            if (sickleHitBox2.relativeTo == null) {
                                var396 = sickleHitBox2.y;
                            } else {
                                if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = sickleHitBox2.relativeTo;
                                    var396 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                } else {
                                    relativeTo16 = sickleHitBox2.relativeTo;
                                    var396 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + sickleHitBox2.y;
                                }
                            }
                            var438 = (e1.cx + e1.xr) * 24.0;
                            var448 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var35 = (var15 - var438) * (var15 - var438) + (var396 - var448) * (var396 - var448) <= (sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (sickleHitBox2.relativeTo == null) {
                                var476 = sickleHitBox2.x;
                            } else {
                                relativeTo17 = sickleHitBox2.relativeTo;
                                var476 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                            }
                            if ((e1.cx + e1.xr) * 24.0 >= var476 - sickleHitBox2.widPx * 0.5 - e1.radius * 0.75) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var506 = sickleHitBox2.x;
                                } else {
                                    relativeTo18 = sickleHitBox2.relativeTo;
                                    var506 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                                }
                                var534 = (e1.cx + e1.xr) * 24.0 < var506 + sickleHitBox2.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var534 = false;
                            }
                            if (var534) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var537 = sickleHitBox2.y;
                                } else {
                                    if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = sickleHitBox2.relativeTo;
                                        var537 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                    } else {
                                        relativeTo20 = sickleHitBox2.relativeTo;
                                        var537 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + sickleHitBox2.y;
                                    }
                                }
                                var592 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var537 - sickleHitBox2.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var592 = false;
                            }
                            if (var592) {
                                if (sickleHitBox2.relativeTo == null) {
                                    var595 = sickleHitBox2.y;
                                } else {
                                    if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = sickleHitBox2.relativeTo;
                                        var595 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                    } else {
                                        relativeTo22 = sickleHitBox2.relativeTo;
                                        var595 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + sickleHitBox2.y;
                                    }
                                }
                                var35 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var595 + sickleHitBox2.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var35 = false;
                            }
                        }
                    }
                } else {
                    var35 = false;
                }
            } else {
                var35 = false;
            }
            if (var35) {
                super.onTouch(e1);
            }
        }
    }

    public function accelerateTowardsParent(): Void {
        var var52: Float;
        var var53: Float;
        var var60: Float;
        var var73: Float;
        var distCase: Float;
        var var84: Float;
        var var93: Float;
        var var106: Float;
        var var117: Float;
        var var120: Float;
        var from2: en.mob.boss.GardenerBoss = this.from;
        var from3: en.mob.boss.GardenerBoss = this.from;
        var targetAngle: Float = Math.atan2((from2.cy + from2.yr) * 24.0 - from2.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (from3.cx + from3.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        var speedVector: h2d.col.Point = new h2d.col.Point(Math.cos(targetAngle), Math.sin(targetAngle));
        var from4: en.mob.boss.GardenerBoss = this.from;
        if (from4 == null) {
            var52 = 99999.0;
        } else {
            if (from4 == null) {
                var53 = 99999.0;
            } else {
                var60 = this.cx + this.xr - (from4.cx + from4.xr);
                var73 = this.cy + this.yr - 0.020833333333333332 * this.hei - (from4.cy + from4.yr - 0.020833333333333332 * from4.hei);
                var53 = var60 * var60 + var73 * var73;
            }
            var52 = Math.sqrt(var53);
        }
        var var79: Float = var52 / cast(this.inf.props.distance, Float);
        var ratio: Float = (var79 < 0.0 ? 0.0 : (var79 > 1.0 ? 1.0 : var79));
        var from5: en.mob.boss.GardenerBoss = this.from;
        if (from5 == null) {
            distCase = 99999.0;
        } else {
            if (from5 == null) {
                var84 = 99999.0;
            } else {
                var93 = this.cx + this.xr - (from5.cx + from5.xr);
                var106 = this.cy + this.yr - 0.020833333333333332 * this.hei - (from5.cy + from5.yr - 0.020833333333333332 * from5.hei);
                var84 = var93 * var93 + var106 * var106;
            }
            distCase = Math.sqrt(var84);
        }
        var propsFrict: Float = cast(this.inf.props.frict, Float);
        var var115: Float = 1.0 - ratio;
        if (propsFrict < 1.0) {
            var117 = 1.0;
        } else {
            if (var115 < propsFrict) {
                var117 = var115;
            } else {
                var117 = propsFrict;
            }
        }
        this.frict = var117;
        var frict2: Float = this.frict;
        if (frict2 == 0.0) {
            var120 = frict2;
        } else {
            var var121: Int = 10;
            var var26: Int = 0;
            while (var26 < 3) {
                var26++;
                var121 *= 10;
            }
            var var123: Float = var121 * frict2;
            var120 = Std.int((var123 > 0.0 ? var123 + 0.5 : (var123 < 0.0 ? var123 - 0.5 : 0.0))) / var121;
        }
        this.frict = var120;
        var speedVectorX: Float = speedVector.x;
        speedVector.x = this.dx + speedVectorX * cast(this.inf.props.x, Float);
        var speedVectorY: Float = speedVector.y;
        speedVector.y = this.dy + speedVectorY * cast(this.inf.props.y, Float);
        var dx2: Float = this.dx;
        var dy2: Float = this.dy;
        var speedLimit: Float = Math.max(0.7, Math.sqrt(dx2 * dx2 + dy2 * dy2));
        var var160: Float = Math.sqrt(speedVector.x * speedVector.x + speedVector.y * speedVector.y);
        if (speedLimit < var160) {
            speedVector.normalize();
            speedVector.x *= speedLimit;
            speedVector.y *= speedLimit;
        }
        this.dx = speedVector.x;
        this.dy = speedVector.y;
    }

    public function updateTrajectory(): Void {
        var var12: Float;
        var relativeTo2: Entity;
        var var57: Float;
        var relativeTo3: Entity;
        var var17: Bool;
        var var88: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var22: Bool;
        var var145: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var27: Bool;
        var var207: Float;
        var relativeTo8: Entity;
        var var233: Float;
        var relativeTo9: Entity;
        var var258: Bool;
        var var260: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var313: Bool;
        var var315: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var11: Float;
        var relativeTo14: Entity;
        var var388: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var430: Float;
        var var440: Float;
        var var468: Float;
        var relativeTo17: Entity;
        var var498: Float;
        var relativeTo18: Entity;
        var var526: Bool;
        var var529: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var584: Bool;
        var var587: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        this.accelerateTowardsParent();
        if (!this.cd.fastCheck.exists(1967128576)) {
            var sickleHitBox2: tool.Area = this.sickleHitBox;
            var from2: en.mob.boss.GardenerBoss = this.from;
            if (from2.life > 0 && !from2.destroyed) {
                if (from2.useRectHitbox) {
                    if (sickleHitBox2.isCircle) {
                        if (sickleHitBox2.relativeTo == null) {
                            var12 = sickleHitBox2.x;
                        } else {
                            relativeTo2 = sickleHitBox2.relativeTo;
                            var12 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                        }
                        if (var12 >= (from2.cx + from2.xr) * 24.0 - from2.radius - sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (sickleHitBox2.relativeTo == null) {
                                var57 = sickleHitBox2.x;
                            } else {
                                relativeTo3 = sickleHitBox2.relativeTo;
                                var57 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                            }
                            var17 = var57 < (from2.cx + from2.xr) * 24.0 + from2.radius + sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var17 = false;
                        }
                        if (var17) {
                            if (sickleHitBox2.relativeTo == null) {
                                var88 = sickleHitBox2.y;
                            } else {
                                if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = sickleHitBox2.relativeTo;
                                    var88 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                } else {
                                    relativeTo5 = sickleHitBox2.relativeTo;
                                    var88 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + sickleHitBox2.y;
                                }
                            }
                            var22 = var88 >= (from2.cy + from2.yr) * 24.0 - from2.hei * 0.5 - from2.hei * 0.5 - sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var22 = false;
                        }
                        if (var22) {
                            if (sickleHitBox2.relativeTo == null) {
                                var145 = sickleHitBox2.y;
                            } else {
                                if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = sickleHitBox2.relativeTo;
                                    var145 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                } else {
                                    relativeTo7 = sickleHitBox2.relativeTo;
                                    var145 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + sickleHitBox2.y;
                                }
                            }
                            var27 = var145 < (from2.cy + from2.yr) * 24.0 - from2.hei * 0.5 + from2.hei * 0.5 + sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var27 = false;
                        }
                    } else {
                        if (sickleHitBox2.relativeTo == null) {
                            var207 = sickleHitBox2.x;
                        } else {
                            relativeTo8 = sickleHitBox2.relativeTo;
                            var207 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                        }
                        if (var207 >= (from2.cx + from2.xr) * 24.0 - from2.radius - sickleHitBox2.widPx * 0.5) {
                            if (sickleHitBox2.relativeTo == null) {
                                var233 = sickleHitBox2.x;
                            } else {
                                relativeTo9 = sickleHitBox2.relativeTo;
                                var233 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                            }
                            var258 = var233 < (from2.cx + from2.xr) * 24.0 + from2.radius + sickleHitBox2.widPx * 0.5;
                        } else {
                            var258 = false;
                        }
                        if (var258) {
                            if (sickleHitBox2.relativeTo == null) {
                                var260 = sickleHitBox2.y;
                            } else {
                                if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = sickleHitBox2.relativeTo;
                                    var260 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                } else {
                                    relativeTo11 = sickleHitBox2.relativeTo;
                                    var260 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + sickleHitBox2.y;
                                }
                            }
                            var313 = var260 >= (from2.cy + from2.yr) * 24.0 - from2.hei * 0.5 - from2.hei * 0.5 - sickleHitBox2.heiPx * 0.5;
                        } else {
                            var313 = false;
                        }
                        if (var313) {
                            if (sickleHitBox2.relativeTo == null) {
                                var315 = sickleHitBox2.y;
                            } else {
                                if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = sickleHitBox2.relativeTo;
                                    var315 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                } else {
                                    relativeTo13 = sickleHitBox2.relativeTo;
                                    var315 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + sickleHitBox2.y;
                                }
                            }
                            var27 = var315 < (from2.cy + from2.yr) * 24.0 - from2.hei * 0.5 + from2.hei * 0.5 + sickleHitBox2.heiPx * 0.5;
                        } else {
                            var27 = false;
                        }
                    }
                } else {
                    if (sickleHitBox2.isCircle) {
                        if (sickleHitBox2.relativeTo == null) {
                            var11 = sickleHitBox2.x;
                        } else {
                            relativeTo14 = sickleHitBox2.relativeTo;
                            var11 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                        }
                        if (sickleHitBox2.relativeTo == null) {
                            var388 = sickleHitBox2.y;
                        } else {
                            if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = sickleHitBox2.relativeTo;
                                var388 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                            } else {
                                relativeTo16 = sickleHitBox2.relativeTo;
                                var388 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + sickleHitBox2.y;
                            }
                        }
                        var430 = (from2.cx + from2.xr) * 24.0;
                        var440 = (from2.cy + from2.yr) * 24.0 - from2.hei * 0.5;
                        var27 = (var11 - var430) * (var11 - var430) + (var388 - var440) * (var388 - var440) <= (sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 + from2.radius) * (sickleHitBox2.widPx / 24.0 * 24.0 * 0.5 + from2.radius);
                    } else {
                        if (sickleHitBox2.relativeTo == null) {
                            var468 = sickleHitBox2.x;
                        } else {
                            relativeTo17 = sickleHitBox2.relativeTo;
                            var468 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                        }
                        if ((from2.cx + from2.xr) * 24.0 >= var468 - sickleHitBox2.widPx * 0.5 - from2.radius * 0.75) {
                            if (sickleHitBox2.relativeTo == null) {
                                var498 = sickleHitBox2.x;
                            } else {
                                relativeTo18 = sickleHitBox2.relativeTo;
                                var498 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + sickleHitBox2.x * sickleHitBox2.relativeTo.dir;
                            }
                            var526 = (from2.cx + from2.xr) * 24.0 < var498 + sickleHitBox2.widPx * 0.5 + from2.radius * 0.75;
                        } else {
                            var526 = false;
                        }
                        if (var526) {
                            if (sickleHitBox2.relativeTo == null) {
                                var529 = sickleHitBox2.y;
                            } else {
                                if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = sickleHitBox2.relativeTo;
                                    var529 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                } else {
                                    relativeTo20 = sickleHitBox2.relativeTo;
                                    var529 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + sickleHitBox2.y;
                                }
                            }
                            var584 = (from2.cy + from2.yr) * 24.0 - from2.hei * 0.5 >= var529 - sickleHitBox2.heiPx * 0.5 - from2.radius * 0.75;
                        } else {
                            var584 = false;
                        }
                        if (var584) {
                            if (sickleHitBox2.relativeTo == null) {
                                var587 = sickleHitBox2.y;
                            } else {
                                if (sickleHitBox2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = sickleHitBox2.relativeTo;
                                    var587 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - sickleHitBox2.relativeTo.hei * 0.5 + sickleHitBox2.y;
                                } else {
                                    relativeTo22 = sickleHitBox2.relativeTo;
                                    var587 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + sickleHitBox2.y;
                                }
                            }
                            var27 = (from2.cy + from2.yr) * 24.0 - from2.hei * 0.5 < var587 + sickleHitBox2.heiPx * 0.5 + from2.radius * 0.75;
                        } else {
                            var27 = false;
                        }
                    }
                }
            } else {
                var27 = false;
            }
        } else {
            var27 = false;
        }
        if (var27) {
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
        var var4: Float;
        var var9: LevelMap;
        var var59: LevelMap;
        var cx2: Int;
        var var62: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var86: LevelMap;
        var var88: Int;
        var var89: Int;
        var var27: Bool;
        var var28: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var onion: tool.OnionSkin;
        var from2: en.mob.boss.GardenerBoss;
        var glowInnerColor2: Int;
        var from3: en.mob.boss.GardenerBoss;
        var var47: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>;
        var glowShader: GlowKey;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.y;
        } else {
            var4 = (this.cy + this.yr) * 24.0;
        }
        spr2.y = var4 - this.radius;
        this.doTail();
        if (this._level != null) {
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            if (var9 != null) {
                if (this._level == null) {
                    var59 = null;
                } else {
                    var59 = this._level.map;
                }
                cx2 = this.cx;
                var62 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var59.wid || var62 < 0 || var62 >= var59.hei || var59.collisions[cx2 + var62 * var59.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var21 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var86 = null;
                            } else {
                                var86 = this._level.map;
                            }
                            var88 = this.cx;
                            var89 = this.cy;
                            var21 = var88 >= 0 && var88 < var86.wid && var89 >= 0 && var89 < var86.hei && var86.collisions[var88 + var89 * var86.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var86 = null;
                        } else {
                            var86 = this._level.map;
                        }
                        var88 = this.cx;
                        var89 = this.cy;
                        var21 = var88 >= 0 && var88 < var86.wid && var89 >= 0 && var89 < var86.hei && var86.collisions[var88 + var89 * var86.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (!var21) {
            var cd2: tool.Cooldown = this.cd;
            var var105: Float = 0.2 * this.cd.baseFps;
            if (cd2.fastCheck.exists(597688320)) {
                var27 = true;
            } else {
                var28 = Math.ffloor(var105 * 1000.0);
                var28 /= 1000.0;
                get2 = cd2.fastCheck.get(597688320);
                if (get2 == null || !(var28 < get2.frames) || !false) {
                    if (var28 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var28;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(597688320, var28);
                            cd2.fastCheck.set(597688320, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var27 = false;
            }
            if (var27) {
                onion = tool.OnionSkin.fromEntity(this, null, 8545535, 0.2, 0.3, false);
                from2 = this.from;
                if (from2._infos == null) {
                    from2._infos = Data.mob.byId.get(from2.type);
                }
                glowInnerColor2 = cast(from2._infos.glowInnerColor, Int);
                from3 = this.from;
                if (from3._infos == null) {
                    from3._infos = Data.mob.byId.get(from3.type);
                }
                var47 = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
                var47[0] = cast { inner: glowInnerColor2, outer: from3._infos.glowOuterColor };
                colorsData = cast hl.types.ArrayObj.alloc(var47);
                glowShader = new GlowKey(colorsData);
                onion.addAdditionnalShader(glowShader);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.gardener.Sickle.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.boss.gardener.Sickle.__clid;
    }

    public override dynamic function onBulletHit(e: Entity, atk: tool.atk.AttackData): Void {
        var dist: Float;
        var var27: Float;
        var var35: Float;
        var var41: Float;
        var var49: Float;
        var forceX: Float;
        var forceY: Float;
        if (!Std.is(e, en.active.Turret) && !Std.is(e, en.Active)) {
            if (Std.is(e, en.Hero) && atk.isSuccess()) {
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var27 = (this.cx + this.xr) * 24.0;
                    var35 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var41 = (e.cx + e.xr) * 24.0;
                    var49 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    dist = Math.sqrt((var27 - var41) * (var27 - var41) + (var35 - var49) * (var35 - var49));
                }
                forceX = cast(this.inf.props.bump, Float) * ((e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0) / dist;
                forceY = cast(this.inf.props.bump, Float) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / dist;
                e.bump(forceX / 8.0, forceY / 8.0, null);
            }
        } else {
            e.kill();
            return;
        }
    }

    public override dynamic function onBlock(byEntity: Bool): Void {
        this.destroy();
    }
}
