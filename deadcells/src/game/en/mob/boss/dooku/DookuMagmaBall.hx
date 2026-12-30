// This file has been completely decompiled.
package en.mob.boss.dooku;
class DookuMagmaBall extends Entity {
    @:generated public static var __eclids: Array<Int> = [49525, 38538];

    public var sprite: en.mob.boss.dooku.DookuMagmaBallSpr;
    @:s public var dooku: en.mob.boss.DookuBeast;
    @:s public var speed: Float;
    @:s public var pfSpawnDist: Float;
    @:s public var destroyDist: Float;
    @:s public var damage: Int;
    @:s public var ox: Float;
    @:s public var oy: Float;
    public var a: tool.Area;

    public function new(lvl: pr.Level, x: Int, y: Int, dooku: en.mob.boss.DookuBeast, speed: Float, pfSpawnDist: Float, destroyDist: Float, damage: Int) {
        super(lvl, x, y);
        this.dooku = dooku;
        this.speed = speed;
        this.pfSpawnDist = pfSpawnDist;
        this.destroyDist = destroyDist;
        this.damage = damage;
        this.hei = 120.0;
        this.radius = 216.0;
        super.set_team(this._level.teamMob);
        this.ox = x;
        this.oy = y;
        this.frict = 1.0;
        super.setAffectS(5, 99999.0);
        this.isAlwaysUpdated = true;
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
        this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0 - 72.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0, this._level.viewport);
        this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0 + 72.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 120.0, this._level.viewport);
        var r: Float = 204.0;
        this.a = new tool.Area(r, null);
        this.a.setAbsolutePos((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "todoRed", cast 0, cast 0, Const.DP_FOREGROUND_FX, null, null, null);
        this.sprite = new en.mob.boss.dooku.DookuMagmaBallSpr(this, 0.0, 0.0);
        super.set_easeSpritePos(true);
        this.spr.color.w = 0.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.sprite.update();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd._hasSetF(1619001344, 0.3 * this.cd.baseFps, false)) {
            this._level.fx.dookuGiantMagmaBall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        }
        this.a.setAbsolutePos((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 72.0);
        var e: tool.Team.TeamIterator;
        if (this._team == null) {
            e = null;
        } else {
            var var109: tool.Team = this._team;
            e = var109.opponentsIterator.reset(var109);
        }
        while (e.hasNext()) {
            var e1: Entity;
            e1 = e.next();
            var var118: Bool;
            if (e1 != this && e1.life > 0) {
                var a2: tool.Area = this.a;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (a2.isCircle) {
                            var var121: Float;
                            if (a2.relativeTo == null) {
                                var121 = a2.x;
                            } else {
                                var relativeTo2: Entity;
                                relativeTo2 = a2.relativeTo;
                                var121 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                            }
                            var var29: Bool;
                            if (var121 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                var var151: Float;
                                if (a2.relativeTo == null) {
                                    var151 = a2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = a2.relativeTo;
                                    var151 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                                }
                                var29 = var151 < (e1.cx + e1.xr) * 24.0 + e1.radius + a2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var29 = false;
                            }
                            var var32: Bool;
                            if (var29) {
                                var var182: Float;
                                if (a2.relativeTo == null) {
                                    var182 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        var relativeTo4: Entity;
                                        relativeTo4 = a2.relativeTo;
                                        var182 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        var relativeTo5: Entity;
                                        relativeTo5 = a2.relativeTo;
                                        var182 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + a2.y;
                                    }
                                }
                                var32 = var182 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var32 = false;
                            }
                            if (var32) {
                                var var241: Float;
                                if (a2.relativeTo == null) {
                                    var241 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        var relativeTo6: Entity;
                                        relativeTo6 = a2.relativeTo;
                                        var241 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        var relativeTo7: Entity;
                                        relativeTo7 = a2.relativeTo;
                                        var241 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + a2.y;
                                    }
                                }
                                var118 = var241 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var118 = false;
                            }
                        } else {
                            var var303: Float;
                            if (a2.relativeTo == null) {
                                var303 = a2.x;
                            } else {
                                var relativeTo8: Entity;
                                relativeTo8 = a2.relativeTo;
                                var303 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                            }
                            var var354: Bool;
                            if (var303 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a2.widPx * 0.5) {
                                var var329: Float;
                                if (a2.relativeTo == null) {
                                    var329 = a2.x;
                                } else {
                                    var relativeTo9: Entity;
                                    relativeTo9 = a2.relativeTo;
                                    var329 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                                }
                                var354 = var329 < (e1.cx + e1.xr) * 24.0 + e1.radius + a2.widPx * 0.5;
                            } else {
                                var354 = false;
                            }
                            var var409: Bool;
                            if (var354) {
                                var var356: Float;
                                if (a2.relativeTo == null) {
                                    var356 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        var relativeTo10: Entity;
                                        relativeTo10 = a2.relativeTo;
                                        var356 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        var relativeTo11: Entity;
                                        relativeTo11 = a2.relativeTo;
                                        var356 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + a2.y;
                                    }
                                }
                                var409 = var356 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a2.heiPx * 0.5;
                            } else {
                                var409 = false;
                            }
                            if (var409) {
                                var var411: Float;
                                if (a2.relativeTo == null) {
                                    var411 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        var relativeTo12: Entity;
                                        relativeTo12 = a2.relativeTo;
                                        var411 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        var relativeTo13: Entity;
                                        relativeTo13 = a2.relativeTo;
                                        var411 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + a2.y;
                                    }
                                }
                                var118 = var411 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a2.heiPx * 0.5;
                            } else {
                                var118 = false;
                            }
                        }
                    } else {
                        if (a2.isCircle) {
                            var var469: Float;
                            if (a2.relativeTo == null) {
                                var469 = a2.x;
                            } else {
                                var relativeTo14: Entity;
                                relativeTo14 = a2.relativeTo;
                                var469 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                            }
                            var var485: Float;
                            if (a2.relativeTo == null) {
                                var485 = a2.y;
                            } else {
                                if (a2.relativeTo.affects[0].length > 0) {
                                    var relativeTo15: Entity;
                                    relativeTo15 = a2.relativeTo;
                                    var485 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                } else {
                                    var relativeTo16: Entity;
                                    relativeTo16 = a2.relativeTo;
                                    var485 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + a2.y;
                                }
                            }
                            var var527: Float;
                            var527 = (e1.cx + e1.xr) * 24.0;
                            var var537: Float;
                            var537 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var118 = (var469 - var527) * (var469 - var527) + (var485 - var537) * (var485 - var537) <= (a2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            var var565: Float;
                            if (a2.relativeTo == null) {
                                var565 = a2.x;
                            } else {
                                var relativeTo17: Entity;
                                relativeTo17 = a2.relativeTo;
                                var565 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                            }
                            var var623: Bool;
                            if ((e1.cx + e1.xr) * 24.0 >= var565 - a2.widPx * 0.5 - e1.radius * 0.75) {
                                var var595: Float;
                                if (a2.relativeTo == null) {
                                    var595 = a2.x;
                                } else {
                                    var relativeTo18: Entity;
                                    relativeTo18 = a2.relativeTo;
                                    var595 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                                }
                                var623 = (e1.cx + e1.xr) * 24.0 < var595 + a2.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var623 = false;
                            }
                            var var681: Bool;
                            if (var623) {
                                var var626: Float;
                                if (a2.relativeTo == null) {
                                    var626 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        var relativeTo19: Entity;
                                        relativeTo19 = a2.relativeTo;
                                        var626 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        var relativeTo20: Entity;
                                        relativeTo20 = a2.relativeTo;
                                        var626 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + a2.y;
                                    }
                                }
                                var681 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var626 - a2.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var681 = false;
                            }
                            if (var681) {
                                var var684: Float;
                                if (a2.relativeTo == null) {
                                    var684 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        var relativeTo21: Entity;
                                        relativeTo21 = a2.relativeTo;
                                        var684 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = a2.relativeTo;
                                        var684 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + a2.y;
                                    }
                                }
                                var118 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 < var684 + a2.heiPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var118 = false;
                            }
                        }
                    }
                } else {
                    var118 = false;
                }
            } else {
                var118 = false;
            }
            if (var118 && !e1.cd._hasSetF(1621098496, 0.8 * e1.cd.baseFps, false) && super.isOpponent(e1)) {
                var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.dooku, this.damage, null);
                atk.addTag(9);
                atk.addTag(7);
                atk.addTag(5);
                tool.atk.AttackUtils.hit(atk, e1);
            }
        }
        var leftX: Float = this.dooku.floatingPlatforms[1].get_leftX();
        var floorY: Float = this.dooku.floatingPlatforms[1].get_floorY();
        var var803: Float = this.cx + this.xr;
        var var811: Float = this.cy + this.yr - 0.020833333333333332 * this.hei;
        var var813: Float = leftX + 0.5;
        if (Math.sqrt((var803 - var813) * (var803 - var813) + (var811 - (floorY + 0.5)) * (var811 - (floorY + 0.5))) < 11.0) {
            this.dooku.floatingPlatforms[1].killPf(cast 20);
        }
        var cx2: Float = this.cx;
        var cy2: Float = this.cy;
        var ox2: Float = this.ox;
        var oy2: Float = this.oy;
        var distToMax: Float = Math.sqrt((cx2 - ox2) * (cx2 - ox2) + (cy2 - oy2) * (cy2 - oy2));
        if (this.pfSpawnDist < distToMax && !this.cd.fastCheck.exists(1625292800)) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1625292800, 99999.0 * this.cd.baseFps, false);
            this.dooku.spawnTempPlatforms();
        }
        if (this.destroyDist < distToMax) {
            this.dooku.onMagmaBallHitBottom(this.cx, this.cy);
            super.destroy();
            return;
        }
        if (Main.ME.options.lightFlashes) {
            this.dooku.flashBangMask.spr.alpha = distToMax / this.destroyDist / 2.5;
            this.dooku.flashBangMask.spr.alpha = distToMax / this.destroyDist / 2.5;
        }
        if (this.dooku.alertGradients.length > 0) {
            for (ag in this.dooku.alertGradients) {
                ag.alpha = distToMax / this.destroyDist / 3.0;
            }
        }
        if (Main.ME.options.screenShakes) {
            this._level.viewport.shakeX = distToMax / this.destroyDist / 2.5 + 0.1;
            this._level.viewport.shakeY = distToMax / this.destroyDist / 2.5 + 0.1;
        }
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(distToMax / this.destroyDist / 4.0, 0.05);
        }
        this.dy = this.speed;
        this.dx = 0.0;
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        if (k == "alterTick") {
            this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0 - 168.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.destroyDist * 24.0, this._level.viewport);
            this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.destroyDist * 24.0, this._level.viewport);
            this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0 + 168.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.destroyDist * 24.0, this._level.viewport);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1627389952, 1.2 * this.cd.baseFps, false);
        }
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.dooku.DookuMagmaBall.__eclids;
    }
}
