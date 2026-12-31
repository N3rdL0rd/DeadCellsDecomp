// This file has been completely decompiled.
package en.mob.boss.collector;
class CollectorSpikeBall extends Entity {
    @:generated public static var __eclids: Array<Int> = [40219, 38538];

    @:s public var collector: en.mob.boss.Collector;
    @:s public var ang: Float;
    public var area: tool.Area;
    public var speed: Float = 0.3;

    public function new(collector: en.mob.boss.Collector, cx: Int, cy: Int, ang: Float) {
        super(collector._level, cx, cy);
        this.collector = collector;
        this.ang = ang;
        this.hei = 48.0;
        this.radius = 24.0;
        this.hasEntityTouchChecks = false;
        this.isOutOfGame = false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "spikeBall", 0.5, cast 1, this.collector.curLayer, null, null, null);
        this.sprScaleX = this.sprScaleY = 2.0;
        super.set_easeSpritePos(true);
        this.area = new tool.Area(this.radius, null);
        this.area.setRelativePos(this, 0.0, 0.0);
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        var pi: Float = Math.PI;
        var ang: Float = this.ang;
        this.ang = pi - ang;
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var ang: Float = this.ang;
        this.ang = -ang;
    }

    public override function onTouchCeil(): Void {
        super.onTouchCeil();
        var ang: Float = this.ang;
        this.ang = -ang;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        this.dx = Math.cos(this.ang) * this.speed;
        this.dy = Math.sin(this.ang) * this.speed;
        var collector: en.mob.boss.Collector = this.collector;
        var o: tool.Team.TeamIterator;
        if (collector._team == null) {
            o = null;
        } else {
            var team: tool.Team = collector._team;
            o = team.opponentsIterator.reset(team);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var area: tool.Area = this.area;
            var flag: Bool;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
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
                        if (value >= (o1.cx + o1.xr) * 24.0 - o1.radius - area.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var value2: Float;
                            if (area.relativeTo == null) {
                                value2 = area.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area.relativeTo;
                                value2 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag2 = value2 < (o1.cx + o1.xr) * 24.0 + o1.radius + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag3 = value3 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                            flag = value4 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area.widPx / 24.0 * 24.0 * 0.5 * 0.75;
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
                        if (value5 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area.widPx * 0.5) {
                            var value6: Float;
                            if (area.relativeTo == null) {
                                value6 = area.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area.relativeTo;
                                value6 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag4 = value6 < (o1.cx + o1.xr) * 24.0 + o1.radius + area.widPx * 0.5;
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
                            flag5 = value7 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area.heiPx * 0.5;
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
                            flag = value8 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area.heiPx * 0.5;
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
                        value11 = (o1.cx + o1.xr) * 24.0;
                        var value12: Float;
                        value12 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        flag = (value9 - value11) * (value9 - value11) + (value10 - value12) * (value10 - value12) <= (area.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (area.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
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
                        if ((o1.cx + o1.xr) * 24.0 >= value13 - area.widPx * 0.5 - o1.radius * 0.75) {
                            var value14: Float;
                            if (area.relativeTo == null) {
                                value14 = area.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area.relativeTo;
                                value14 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area.x * area.relativeTo.dir;
                            }
                            flag6 = (o1.cx + o1.xr) * 24.0 < value14 + area.widPx * 0.5 + o1.radius * 0.75;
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
                            flag7 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= value15 - area.heiPx * 0.5 - o1.radius * 0.75;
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
                            flag = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < value16 + area.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            flag = false;
                        }
                    }
                }
            } else {
                flag = false;
            }
            var flag8: Bool;
            if (flag) {
                var o1Cd: tool.Cooldown = o1.cd;
                var n: Int = -1583349760 | (this.__uid & 2097151);
                var value17: Float = 0.5 * o1.cd.baseFps;
                var flag9: Bool;
                if (o1Cd.fastCheck.exists(n)) {
                    flag9 = true;
                } else {
                    o1Cd._setF(n, value17, false);
                    flag9 = false;
                }
                flag8 = !flag9;
            } else {
                flag8 = false;
            }
            if (flag8) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this.collector, this.collector.getOldSkillInfos("spikeBall").power, null);
                ad.addTag(14);
                tool.atk.AttackUtils.hit(ad, o1);
                if (ad.hitResult == HitResult.Block) {
                    var ang: Float;
                    ang = this.ang;
                    this.ang = -ang;
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.tailLineDots(this, 16711680, 1.0, 2.0, cast 1);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.collector.CollectorSpikeBall.__eclids;
    }
}
