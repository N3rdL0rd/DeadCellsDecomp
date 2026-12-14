// This file has been completely decompiled.
package en.mob.boss.dooku;
class DookuMagmaBall extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.dooku.DookuMagmaBall);
    public static var __eclids: Array<Int> = [49525, 38538];

    public var sprite: en.mob.boss.dooku.DookuMagmaBallSpr;
    public var dooku: en.mob.boss.DookuBeast;
    public var speed: Float;
    public var pfSpawnDist: Float;
    public var destroyDist: Float;
    public var damage: Int;
    public var ox: Float;
    public var oy: Float;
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
        super.setAffectS(5, 99999.0, 0.0, null);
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
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var121: Float;
        var relativeTo2: Entity;
        var var151: Float;
        var relativeTo3: Entity;
        var var29: Bool;
        var var182: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var32: Bool;
        var var241: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var118: Bool;
        var var303: Float;
        var relativeTo8: Entity;
        var var329: Float;
        var relativeTo9: Entity;
        var var354: Bool;
        var var356: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var409: Bool;
        var var411: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var469: Float;
        var relativeTo14: Entity;
        var var485: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var527: Float;
        var var537: Float;
        var var565: Float;
        var relativeTo17: Entity;
        var var595: Float;
        var relativeTo18: Entity;
        var var623: Bool;
        var var626: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var681: Bool;
        var var684: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var749: Bool;
        var var754: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var775: Bool;
        var cdInst3: tool.Cooldown.CdInst;
        super.fixedUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var61: Float = 0.3 * this.cd.baseFps;
        if (cd2.fastCheck.exists(1619001344)) {
            var9 = true;
        } else {
            var var64: Float = Math.ffloor(var61 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1619001344);
            if (get2 == null || var64 >= get2.frames || !false) {
                if (var64 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var64;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1619001344, var64);
                        cd2.fastCheck.set(1619001344, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (var9) {
            this._level.fx.dookuGiantMagmaBall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        }
        this.a.setAbsolutePos((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + 72.0);
        if (this._team == null) {
            e = null;
        } else {
            var var109: tool.Team = this._team;
            e = var109.opponentsIterator.reset(var109);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 != this && e1.life > 0) {
                var a2: tool.Area = this.a;
                if (e1.life > 0 && !e1.destroyed) {
                    if (e1.useRectHitbox) {
                        if (a2.isCircle) {
                            if (a2.relativeTo == null) {
                                var121 = a2.x;
                            } else {
                                relativeTo2 = a2.relativeTo;
                                var121 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                            }
                            if (var121 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                if (a2.relativeTo == null) {
                                    var151 = a2.x;
                                } else {
                                    relativeTo3 = a2.relativeTo;
                                    var151 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                                }
                                var29 = var151 < (e1.cx + e1.xr) * 24.0 + e1.radius + a2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var29 = false;
                            }
                            if (var29) {
                                if (a2.relativeTo == null) {
                                    var182 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        relativeTo4 = a2.relativeTo;
                                        var182 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        relativeTo5 = a2.relativeTo;
                                        var182 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + a2.y;
                                    }
                                }
                                var32 = var182 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var32 = false;
                            }
                            if (var32) {
                                if (a2.relativeTo == null) {
                                    var241 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        relativeTo6 = a2.relativeTo;
                                        var241 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        relativeTo7 = a2.relativeTo;
                                        var241 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + a2.y;
                                    }
                                }
                                var118 = var241 < (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 + e1.hei * 0.5 + a2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                            } else {
                                var118 = false;
                            }
                        } else {
                            if (a2.relativeTo == null) {
                                var303 = a2.x;
                            } else {
                                relativeTo8 = a2.relativeTo;
                                var303 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                            }
                            if (var303 >= (e1.cx + e1.xr) * 24.0 - e1.radius - a2.widPx * 0.5) {
                                if (a2.relativeTo == null) {
                                    var329 = a2.x;
                                } else {
                                    relativeTo9 = a2.relativeTo;
                                    var329 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                                }
                                var354 = var329 < (e1.cx + e1.xr) * 24.0 + e1.radius + a2.widPx * 0.5;
                            } else {
                                var354 = false;
                            }
                            if (var354) {
                                if (a2.relativeTo == null) {
                                    var356 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        relativeTo10 = a2.relativeTo;
                                        var356 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        relativeTo11 = a2.relativeTo;
                                        var356 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + a2.y;
                                    }
                                }
                                var409 = var356 >= (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - e1.hei * 0.5 - a2.heiPx * 0.5;
                            } else {
                                var409 = false;
                            }
                            if (var409) {
                                if (a2.relativeTo == null) {
                                    var411 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        relativeTo12 = a2.relativeTo;
                                        var411 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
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
                            if (a2.relativeTo == null) {
                                var469 = a2.x;
                            } else {
                                relativeTo14 = a2.relativeTo;
                                var469 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                            }
                            if (a2.relativeTo == null) {
                                var485 = a2.y;
                            } else {
                                if (a2.relativeTo.affects[0].length > 0) {
                                    relativeTo15 = a2.relativeTo;
                                    var485 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                } else {
                                    relativeTo16 = a2.relativeTo;
                                    var485 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + a2.y;
                                }
                            }
                            var527 = (e1.cx + e1.xr) * 24.0;
                            var537 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                            var118 = (var469 - var527) * (var469 - var527) + (var485 - var537) * (var485 - var537) <= (a2.widPx / 24.0 * 24.0 * 0.5 + e1.radius) * (a2.widPx / 24.0 * 24.0 * 0.5 + e1.radius);
                        } else {
                            if (a2.relativeTo == null) {
                                var565 = a2.x;
                            } else {
                                relativeTo17 = a2.relativeTo;
                                var565 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                            }
                            if ((e1.cx + e1.xr) * 24.0 >= var565 - a2.widPx * 0.5 - e1.radius * 0.75) {
                                if (a2.relativeTo == null) {
                                    var595 = a2.x;
                                } else {
                                    relativeTo18 = a2.relativeTo;
                                    var595 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + a2.x * a2.relativeTo.dir;
                                }
                                var623 = (e1.cx + e1.xr) * 24.0 < var595 + a2.widPx * 0.5 + e1.radius * 0.75;
                            } else {
                                var623 = false;
                            }
                            if (var623) {
                                if (a2.relativeTo == null) {
                                    var626 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        relativeTo19 = a2.relativeTo;
                                        var626 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
                                        relativeTo20 = a2.relativeTo;
                                        var626 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + a2.y;
                                    }
                                }
                                var681 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 >= var626 - a2.heiPx * 0.5 - e1.radius * 0.75;
                            } else {
                                var681 = false;
                            }
                            if (var681) {
                                if (a2.relativeTo == null) {
                                    var684 = a2.y;
                                } else {
                                    if (a2.relativeTo.affects[0].length > 0) {
                                        relativeTo21 = a2.relativeTo;
                                        var684 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - a2.relativeTo.hei * 0.5 + a2.y;
                                    } else {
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
            if (var118) {
                var e1Cd: tool.Cooldown = e1.cd;
                var var745: Float = 0.8 * e1.cd.baseFps;
                if (e1Cd.fastCheck.exists(1621098496)) {
                    var749 = true;
                } else {
                    var754 = Math.ffloor(var745 * 1000.0) / 1000.0;
                    get3 = e1Cd.fastCheck.get(1621098496);
                    if (get3 == null || var754 >= get3.frames || !false) {
                        if (var754 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                e1Cd.cdList.remove(get3);
                                get3.frames = 0.0;
                                e1Cd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var754;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1621098496, var754);
                                e1Cd.fastCheck.set(1621098496, cdInst2);
                                e1Cd.cdList.push(cdInst2);
                            }
                        }
                    }
                    var749 = false;
                }
                var775 = !var749;
            } else {
                var775 = false;
            }
            if (var775 && super.isOpponent(e1)) {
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
            var var855: Float = Math.ffloor(99999.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(1625292800);
            if (get4 == null || var855 >= get4.frames || !false) {
                if (var855 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd3.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var855;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1625292800, var855);
                        cd3.fastCheck.set(1625292800, cdInst3);
                        cd3.cdList.push(cdInst3);
                    }
                }
            }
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
        var cdInst: tool.Cooldown.CdInst;
        if (k == "alterTick") {
            this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0 - 168.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.destroyDist * 24.0, this._level.viewport);
            this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.destroyDist * 24.0, this._level.viewport);
            this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0 + 168.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + this.destroyDist * 24.0, this._level.viewport);
            var cd2: tool.Cooldown = this.cd;
            var var105: Float = Math.ffloor(1.2 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1627389952);
            if (get2 == null || var105 >= get2.frames || !false) {
                if (var105 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var105;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1627389952, var105);
                        cd2.fastCheck.set(1627389952, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        }
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public override function getCLID(): Int {
        return en.mob.boss.dooku.DookuMagmaBall.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.dooku);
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
        var pfSpawnDist2: Float = this.pfSpawnDist;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), pfSpawnDist2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, pfSpawnDist2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var destroyDist2: Float = this.destroyDist;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), destroyDist2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, destroyDist2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
        var damage2: Int = this.damage;
        if (damage2 >= 0 && damage2 < 128) {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out5.b);
            var pos2: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos2 + 1;
            b2[pos2] = damage2;
        } else {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out6.b);
            var pos3: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos3 + 1;
            b3[pos3] = 128;
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                (@:privateAccess out7.__expand(0));
            }
            (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), damage2);
            @:privateAccess out7.pos += 4;
        }
        var ox2: Float = this.ox;
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.size) < (@:privateAccess out8.pos) + 4) {
            (@:privateAccess out8.__expand(0));
        }
        if ((@:privateAccess out8.pos) & 3 == 0) {
            (@:privateAccess out8.b).setF32((@:privateAccess out8.pos), ox2);
        } else {
            var bytesAlignBuffer4: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer4.setF32(0, ox2);
            ((@:privateAccess out8.b)).blit((@:privateAccess out8.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out8.pos += 4;
        var oy2: Float = this.oy;
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
            (@:privateAccess out9.__expand(0));
        }
        if ((@:privateAccess out9.pos) & 3 == 0) {
            (@:privateAccess out9.b).setF32((@:privateAccess out9.pos), oy2);
        } else {
            var bytesAlignBuffer5: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer5.setF32(0, oy2);
            ((@:privateAccess out9.b)).blit((@:privateAccess out9.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out9.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dooku");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.DookuBeast"));
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("pfSpawnDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("destroyDist");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("damage");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("ox");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("oy");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.dooku.DookuMagmaBall.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.dooku = (cast __ctx.getRef(en.mob.boss.DookuBeast, en.mob.boss.DookuBeast.__clid) : en.mob.boss.DookuBeast);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.pfSpawnDist = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.destroyDist = float3;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var31: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var33: Int = input2.get(inPos2);
        if (var33 == 128) {
            var33 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.damage = var33;
        var float4: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ox = float4;
        var float5: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.oy = float5;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.dooku.DookuMagmaBall.__eclids;
    }
}
