// This file has been completely decompiled.
package en;
class FirePillar extends Entity {
    @:generated public static var __eclids: Array<Int> = [19840, 38538];

    @:s public var dooku: en.mob.boss.DookuBeast;
    public var dookuPf: en.inter.DookuBreakableFloor;
    public var area: tool.Area;
    @:s public var skillName: String;
    public var skillInfos: Rows.MobSkillRow;
    @:s public var pillarWid: Float;
    @:s public var pillarHei: Float;

    public function new(dooku: en.mob.boss.DookuBeast, skillName: String, cx: Int, cy: Int, pillarWid: Float, pillarHei: Float, delay: Float, dookuPf: en.inter.DookuBreakableFloor) {
        super(dooku._level, cx, cy);
        this.xr = 0.0;
        this.dooku = dooku;
        this.skillName = skillName;
        this.pillarWid = pillarWid;
        this.pillarHei = pillarHei;
        super.disableAllPhysics();
        this.isAlwaysUpdated = true;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1633681408, delay * this.cd.baseFps, false);
        if (dookuPf != null) {
            this.dookuPf = dookuPf;
        }
        this.playCreationFx();
    }

    public function playCreationFx(): Void {
        var nLoop: Null<Bool> = null;
        var nTime: Null<Int> = null;
        this._level.fx.playDookuAnim(this.dooku.sbDookuFxAdd, "verticalflame2Load", this.cx * 24, this.dooku.maxBattleZoneY - 432, 1, nLoop, nTime, null, null);
        this._level.fx.attackAnnounceOutOfScreen(null, (this.cx + this.xr) * 24.0, (this.dooku.maxBattleZoneY : Float), this._level.viewport);
    }

    public override function init(): Void {
        super.init();
        this.skillInfos = this.dooku.getOldSkillInfos(this.skillName);
        this.createArea();
    }

    public function createArea(): tool.Area {
        this.area = new tool.Area(this.pillarWid * 24.0, this.pillarHei * 24.0);
        this.area.setRelativePos(this, 0.0, 0.0);
        return this.area;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        super.set_easeSpritePos(true);
    }

    public function initPillar(): Void {
        this.checkTouchOpponents();
        var random: Int = Std.random(2);
        var randomPick1: String = switch (random) {
            case 0: "verticaleflame1/verticalflame1";
            case 1: "verticaleflame2/verticalflame2";
            default: "verticaleflame1/verticalflame1";
        }
        if (this.dookuPf != null) {
            this.dookuPf.addForce(-0.1);
        }
        var gameController: tool.Controller.ControllerAccess = this._level.game.controller;
        if (gameController.parent.mode & tool.Controller.ENABLE_PAD != 0 && Main.ME != null && Main.ME.options != null && Main.ME.options.gamepadRumble && gameController.parent.gc != null) {
            gameController.parent.gc.rumble(0.35, 0.2);
        }
        this.playPillarFx(randomPick1);
        super.destroy();
    }

    public function playPillarFx(id: String): Void {
        this._level.fx.playDookuAnim(this.dooku.sbDookuFx, id, this.cx * 24, this.dooku.maxBattleZoneY - 432, 1);
        this._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_purpleDLC_dookuBeast_kindleFire_release.wav", hxd.res.Sound); }) : hxd.res.Sound), null, null, null);
    }

    public function createTouchAttack(): tool.atk.AttackData {
        var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(this.dooku, this.skillInfos.power, null);
        ad.addTag(14);
        ad.addTag(7);
        return ad;
    }

    public function checkTouchOpponents(): Void {
        var dooku: en.mob.boss.DookuBeast = this.dooku;
        var o: tool.Team.TeamIterator;
        if (dooku._team == null) {
            o = null;
        } else {
            var team: tool.Team = dooku._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o2: Entity;
            o2 = o.next();
            var area: tool.Area = this.area;
            var flag: Bool;
            if (o2.life > 0 && !o2.destroyed) {
                if (o2.useRectHitbox) {
                    if (area.isCircle) {
                        var value: Float;
                        if (area.relativeTo == null) {
                            value = area.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area.relativeTo;
                            value = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag2: Bool;
                        if (value >= (o2.cx + o2.xr) * 24.0 - o2.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value2 < (o2.cx + o2.xr) * 24.0 + o2.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag2 = false;
                        }
                        var flag3: Bool;
                        if (flag2) {
                            var value3: Float;
                            if (area.relativeTo == null) {
                                value3 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area.relativeTo;
                                    value3 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area.relativeTo;
                                    value3 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area.y;
                                }
                            }
                            flag3 = value3 >= (o2.cy + o2.yr) * 24.0 - o2.hei * 0.5 - o2.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag3 = false;
                        }
                        if (flag3) {
                            var value4: Float;
                            if (area.relativeTo == null) {
                                value4 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area.relativeTo;
                                    value4 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area.relativeTo;
                                    value4 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area.y;
                                }
                            }
                            flag = value4 < (o2.cy + o2.yr) * 24.0 - o2.hei * 0.5 + o2.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            flag = false;
                        }
                    } else {
                        var value5: Float;
                        if (area.relativeTo == null) {
                            value5 = area.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area.relativeTo;
                            value5 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag4: Bool;
                        if (value5 >= (o2.cx + o2.xr) * 24.0 - o2.radius - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value6 < (o2.cx + o2.xr) * 24.0 + o2.radius + area.widPx * 0.5;
                        } else {
                            flag4 = false;
                        }
                        var flag5: Bool;
                        if (flag4) {
                            var value7: Float;
                            if (area.relativeTo == null) {
                                value7 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area.relativeTo;
                                    value7 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area.relativeTo;
                                    value7 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area.y;
                                }
                            }
                            flag5 = value7 >= (o2.cy + o2.yr) * 24.0 - o2.hei * 0.5 - o2.hei * 0.5 - area.heiPx * 0.5;
                        } else {
                            flag5 = false;
                        }
                        if (flag5) {
                            var value8: Float;
                            if (area.relativeTo == null) {
                                value8 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area.relativeTo;
                                    value8 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area.relativeTo;
                                    value8 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area.y;
                                }
                            }
                            flag = value8 < (o2.cy + o2.yr) * 24.0 - o2.hei * 0.5 + o2.hei * 0.5 + area.heiPx * 0.5;
                        } else {
                            flag = false;
                        }
                    }
                } else {
                    if (area.isCircle) {
                        var value9: Float;
                        if (area.relativeTo == null) {
                            value9 = area.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area.relativeTo;
                            value9 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var value10: Float;
                        if (area.relativeTo == null) {
                            value10 = area.y;
                        } else {
                            if (area.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area.relativeTo;
                                value10 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area.relativeTo;
                                value10 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area.y;
                            }
                        }
                        var value11: Float;
                        value11 = (o2.cx + o2.xr) * 24.0;
                        var value12: Float;
                        value12 = (o2.cy + o2.yr) * 24.0 - o2.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + o2.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + o2.radius);
                    } else {
                        var value13: Float;
                        if (area.relativeTo == null) {
                            value13 = area.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area.relativeTo;
                            value13 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area.x * area.relativeTo.dir;
                        }
                        var flag6: Bool;
                        if ((o2.cx + o2.xr) * 24.0 >= value13 - area.widPx * 0.5 - o2.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = (o2.cx + o2.xr) * 24.0 < value14 + area.widPx * 0.5 + o2.radius * 0.75;
                        } else {
                            flag6 = false;
                        }
                        var flag7: Bool;
                        if (flag6) {
                            var value15: Float;
                            if (area.relativeTo == null) {
                                value15 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area.relativeTo;
                                    value15 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area.relativeTo;
                                    value15 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area.y;
                                }
                            }
                            flag7 = (o2.cy + o2.yr) * 24.0 - o2.hei * 0.5 >= value15 - area.heiPx * 0.5 - o2.radius * 0.75;
                        } else {
                            flag7 = false;
                        }
                        if (flag7) {
                            var value16: Float;
                            if (area.relativeTo == null) {
                                value16 = area.y;
                            } else {
                                if (area.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area.relativeTo;
                                    value16 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area.relativeTo.hei * 0.5 + area.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area.relativeTo;
                                    value16 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area.y;
                                }
                            }
                            flag = (o2.cy + o2.yr) * 24.0 - o2.hei * 0.5 < value16 + area.heiPx * 0.5 + o2.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            if (flag) {
                var ad: tool.atk.AttackData = this.createTouchAttack();
                tool.atk.AttackUtils.hit(ad, o2);
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "init") {
            this.initPillar();
        }
    }

    public override function onOutOfGameChange(): Void {
    }

    public override function onLeaveMap(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FirePillar.__eclids;
    }
}
