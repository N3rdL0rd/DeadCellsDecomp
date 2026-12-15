// This file has been completely decompiled.
package en.mob.boss.collector;
class CollectorSpikeBall extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.collector.CollectorSpikeBall);
    public static var __eclids: Array<Int> = [40219, 38538];

    public var collector: en.mob.boss.Collector;
    public var ang: Float;
    public var area: tool.Area;
    public var speed: Float;

    public function new(collector: en.mob.boss.Collector, cx: Int, cy: Int, ang: Float) {
        this.speed = 0.3;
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
        var var3: Float = Math.PI;
        var ang2: Float = this.ang;
        this.ang = var3 - ang2;
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var ang2: Float = this.ang;
        this.ang = -ang2;
    }

    public override function onTouchCeil(): Void {
        super.onTouchCeil();
        var ang2: Float = this.ang;
        this.ang = -ang2;
    }

    public override function fixedUpdate(): Void {
        var o: tool.Team.TeamIterator;
        var var54: Float;
        var relativeTo2: Entity;
        var var82: Float;
        var relativeTo3: Entity;
        var var20: Bool;
        var var113: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var25: Bool;
        var var170: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var51: Bool;
        var var232: Float;
        var relativeTo8: Entity;
        var var258: Float;
        var relativeTo9: Entity;
        var var283: Bool;
        var var285: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var338: Bool;
        var var340: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var398: Float;
        var relativeTo14: Entity;
        var var414: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var456: Float;
        var var466: Float;
        var var494: Float;
        var relativeTo17: Entity;
        var var524: Float;
        var relativeTo18: Entity;
        var var552: Bool;
        var var555: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var610: Bool;
        var var613: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var678: Bool;
        var var683: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var699: Bool;
        var ang2: Float;
        super.fixedUpdate();
        this.dx = Math.cos(this.ang) * this.speed;
        this.dy = Math.sin(this.ang) * this.speed;
        var collector2: en.mob.boss.Collector = this.collector;
        if (collector2._team == null) {
            o = null;
        } else {
            var var47: tool.Team = collector2._team;
            o = var47.opponentsIterator.reset(var47);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var area2: tool.Area = this.area;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (area2.isCircle) {
                        if (area2.relativeTo == null) {
                            var54 = area2.x;
                        } else {
                            relativeTo2 = area2.relativeTo;
                            var54 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (var54 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area2.relativeTo == null) {
                                var82 = area2.x;
                            } else {
                                relativeTo3 = area2.relativeTo;
                                var82 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var20 = var82 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var20 = false;
                        }
                        if (var20) {
                            if (area2.relativeTo == null) {
                                var113 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = area2.relativeTo;
                                    var113 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo5 = area2.relativeTo;
                                    var113 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var25 = var113 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var25 = false;
                        }
                        if (var25) {
                            if (area2.relativeTo == null) {
                                var170 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = area2.relativeTo;
                                    var170 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo7 = area2.relativeTo;
                                    var170 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var51 = var170 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var51 = false;
                        }
                    } else {
                        if (area2.relativeTo == null) {
                            var232 = area2.x;
                        } else {
                            relativeTo8 = area2.relativeTo;
                            var232 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (var232 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx * 0.5) {
                            if (area2.relativeTo == null) {
                                var258 = area2.x;
                            } else {
                                relativeTo9 = area2.relativeTo;
                                var258 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var283 = var258 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx * 0.5;
                        } else {
                            var283 = false;
                        }
                        if (var283) {
                            if (area2.relativeTo == null) {
                                var285 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = area2.relativeTo;
                                    var285 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo11 = area2.relativeTo;
                                    var285 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var338 = var285 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var338 = false;
                        }
                        if (var338) {
                            if (area2.relativeTo == null) {
                                var340 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = area2.relativeTo;
                                    var340 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo13 = area2.relativeTo;
                                    var340 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var51 = var340 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var51 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        if (area2.relativeTo == null) {
                            var398 = area2.x;
                        } else {
                            relativeTo14 = area2.relativeTo;
                            var398 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (area2.relativeTo == null) {
                            var414 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = area2.relativeTo;
                                var414 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                relativeTo16 = area2.relativeTo;
                                var414 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var456 = (o1.cx + o1.xr) * 24.0;
                        var466 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var51 = (var398 - var456) * (var398 - var456) + (var414 - var466) * (var414 - var466) <= (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (area2.relativeTo == null) {
                            var494 = area2.x;
                        } else {
                            relativeTo17 = area2.relativeTo;
                            var494 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var494 - area2.widPx * 0.5 - o1.radius * 0.75) {
                            if (area2.relativeTo == null) {
                                var524 = area2.x;
                            } else {
                                relativeTo18 = area2.relativeTo;
                                var524 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var552 = (o1.cx + o1.xr) * 24.0 < var524 + area2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var552 = false;
                        }
                        if (var552) {
                            if (area2.relativeTo == null) {
                                var555 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = area2.relativeTo;
                                    var555 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo20 = area2.relativeTo;
                                    var555 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var610 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var555 - area2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var610 = false;
                        }
                        if (var610) {
                            if (area2.relativeTo == null) {
                                var613 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = area2.relativeTo;
                                    var613 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo22 = area2.relativeTo;
                                    var613 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var51 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var613 + area2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var51 = false;
                        }
                    }
                }
            } else {
                var51 = false;
            }
            if (var51) {
                var o1Cd: tool.Cooldown = o1.cd;
                var var673: Int = -1583349760 | (this.__uid & 2097151);
                var var676: Float = 0.5 * o1.cd.baseFps;
                if (o1Cd.fastCheck.exists(var673)) {
                    var678 = true;
                } else {
                    var683 = Math.ffloor(var676 * 1000.0) / 1000.0;
                    get2 = o1Cd.fastCheck.get(var673);
                    if (get2 == null || !(var683 < get2.frames) || !false) {
                        if (var683 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                o1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                o1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var683;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(var673, var683);
                                o1Cd.fastCheck.set(var673, cdInst);
                                o1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var678 = false;
                }
                var699 = !var678;
            } else {
                var699 = false;
            }
            if (var699) {
                var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromCollector(this.collector, this.collector.getOldSkillInfos("spikeBall").power, null);
                ad.addTag(14);
                tool.atk.AttackUtils.hit(ad, o1);
                if (ad.hitResult == HitResult.Block) {
                    ang2 = this.ang;
                    this.ang = -ang2;
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this._level.fx.tailLineDots(this, 16711680, 1.0, 2.0, cast 1);
    }

    public override function getCLID(): Int {
        return en.mob.boss.collector.CollectorSpikeBall.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.collector);
        var ang2: Float = this.ang;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), ang2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, ang2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("collector");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.Collector"));
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.collector.CollectorSpikeBall.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.speed = 0.3;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.collector = (cast __ctx.getRef(en.mob.boss.Collector, en.mob.boss.Collector.__clid) : en.mob.boss.Collector);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.collector.CollectorSpikeBall.__eclids;
    }
}
