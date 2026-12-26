// This file has been completely decompiled.
package en;
class FirePillar extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.FirePillar);
    public static var __eclids: Array<Int> = [19840, 38538];

    public var dooku: en.mob.boss.DookuBeast;
    public var dookuPf: en.inter.DookuBreakableFloor;
    public var area: tool.Area;
    public var skillName: String;
    public var skillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var pillarWid: Float;
    public var pillarHei: Float;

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
        var random2: Int = Std.random(2);
        var randomPick1: String = switch (random2) {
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
        var dooku2: en.mob.boss.DookuBeast = this.dooku;
        var o: tool.Team.TeamIterator;
        if (dooku2._team == null) {
            o = null;
        } else {
            var var28: tool.Team = dooku2._team;
            o = var28.opponentsIterator.reset(var28);
        }
        while (o.hasNext()) {
            var o1: Entity;
            o1 = o.next();
            var area2: tool.Area = this.area;
            var var32: Bool;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (area2.isCircle) {
                        var var14: Float;
                        if (area2.relativeTo == null) {
                            var14 = area2.x;
                        } else {
                            var relativeTo2: Entity;
                            relativeTo2 = area2.relativeTo;
                            var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var19: Bool;
                        if (var14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            var var62: Float;
                            if (area2.relativeTo == null) {
                                var62 = area2.x;
                            } else {
                                var relativeTo3: Entity;
                                relativeTo3 = area2.relativeTo;
                                var62 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var19 = var62 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        var var24: Bool;
                        if (var19) {
                            var var93: Float;
                            if (area2.relativeTo == null) {
                                var93 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo4: Entity;
                                    relativeTo4 = area2.relativeTo;
                                    var93 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo5: Entity;
                                    relativeTo5 = area2.relativeTo;
                                    var93 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var24 = var93 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var24 = false;
                        }
                        if (var24) {
                            var var150: Float;
                            if (area2.relativeTo == null) {
                                var150 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo6: Entity;
                                    relativeTo6 = area2.relativeTo;
                                    var150 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo7: Entity;
                                    relativeTo7 = area2.relativeTo;
                                    var150 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var32 = var150 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var32 = false;
                        }
                    } else {
                        var var212: Float;
                        if (area2.relativeTo == null) {
                            var212 = area2.x;
                        } else {
                            var relativeTo8: Entity;
                            relativeTo8 = area2.relativeTo;
                            var212 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var263: Bool;
                        if (var212 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx * 0.5) {
                            var var238: Float;
                            if (area2.relativeTo == null) {
                                var238 = area2.x;
                            } else {
                                var relativeTo9: Entity;
                                relativeTo9 = area2.relativeTo;
                                var238 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var263 = var238 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx * 0.5;
                        } else {
                            var263 = false;
                        }
                        var var318: Bool;
                        if (var263) {
                            var var265: Float;
                            if (area2.relativeTo == null) {
                                var265 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo10: Entity;
                                    relativeTo10 = area2.relativeTo;
                                    var265 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo11: Entity;
                                    relativeTo11 = area2.relativeTo;
                                    var265 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var318 = var265 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var318 = false;
                        }
                        if (var318) {
                            var var320: Float;
                            if (area2.relativeTo == null) {
                                var320 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo12: Entity;
                                    relativeTo12 = area2.relativeTo;
                                    var320 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo13: Entity;
                                    relativeTo13 = area2.relativeTo;
                                    var320 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var32 = var320 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var32 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        var var13: Float;
                        if (area2.relativeTo == null) {
                            var13 = area2.x;
                        } else {
                            var relativeTo14: Entity;
                            relativeTo14 = area2.relativeTo;
                            var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var393: Float;
                        if (area2.relativeTo == null) {
                            var393 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                var relativeTo15: Entity;
                                relativeTo15 = area2.relativeTo;
                                var393 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                var relativeTo16: Entity;
                                relativeTo16 = area2.relativeTo;
                                var393 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var var435: Float;
                        var435 = (o1.cx + o1.xr) * 24.0;
                        var var445: Float;
                        var445 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var32 = (var13 - var435) * (var13 - var435) + (var393 - var445) * (var393 - var445) <= (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        var var473: Float;
                        if (area2.relativeTo == null) {
                            var473 = area2.x;
                        } else {
                            var relativeTo17: Entity;
                            relativeTo17 = area2.relativeTo;
                            var473 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        var var531: Bool;
                        if ((o1.cx + o1.xr) * 24.0 >= var473 - area2.widPx * 0.5 - o1.radius * 0.75) {
                            var var503: Float;
                            if (area2.relativeTo == null) {
                                var503 = area2.x;
                            } else {
                                var relativeTo18: Entity;
                                relativeTo18 = area2.relativeTo;
                                var503 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var531 = (o1.cx + o1.xr) * 24.0 < var503 + area2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var531 = false;
                        }
                        var var589: Bool;
                        if (var531) {
                            var var534: Float;
                            if (area2.relativeTo == null) {
                                var534 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo19: Entity;
                                    relativeTo19 = area2.relativeTo;
                                    var534 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo20: Entity;
                                    relativeTo20 = area2.relativeTo;
                                    var534 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var589 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var534 - area2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var589 = false;
                        }
                        if (var589) {
                            var var592: Float;
                            if (area2.relativeTo == null) {
                                var592 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    var relativeTo21: Entity;
                                    relativeTo21 = area2.relativeTo;
                                    var592 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    var relativeTo22: Entity;
                                    relativeTo22 = area2.relativeTo;
                                    var592 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var32 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var592 + area2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var32 = false;
                        }
                    }
                }
            } else {
                var32 = false;
            }
            if (var32) {
                var ad: tool.atk.AttackData = this.createTouchAttack();
                tool.atk.AttackUtils.hit(ad, o1);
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

    public override function getCLID(): Int {
        return en.FirePillar.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.dooku);
        var skillName2: String = this.skillName;
        if (skillName2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(skillName2, null);
            var var24: Int = ofString2.length + 1;
            if (var24 >= 0 && var24 < 128) {
                var out3: haxe.io.BytesBuffer;
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                var b3: hl.Bytes;
                b3 = (@:privateAccess out3.b);
                var pos3: Int;
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var24;
            } else {
                var out4: haxe.io.BytesBuffer;
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                var b4: hl.Bytes;
                b4 = (@:privateAccess out4.b);
                var pos4: Int;
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                var out5: haxe.io.BytesBuffer;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var24);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var pillarWid2: Float = this.pillarWid;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), pillarWid2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, pillarWid2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var pillarHei2: Float = this.pillarHei;
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
            (@:privateAccess out7.__expand(0));
        }
        if ((@:privateAccess out7.pos) & 3 == 0) {
            (@:privateAccess out7.b).setF32((@:privateAccess out7.pos), pillarHei2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, pillarHei2);
            ((@:privateAccess out7.b)).blit((@:privateAccess out7.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out7.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("dooku");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.DookuBeast"));
        schema.fieldsNames.push("skillName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("pillarWid");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("pillarHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.FirePillar.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.dooku = (cast __ctx.getRef(en.mob.boss.DookuBeast, en.mob.boss.DookuBeast.__clid) : en.mob.boss.DookuBeast);
        var var18: Int = __ctx.input.get(__ctx.inPos++);
        if (var18 == 128) {
            var18 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var12: String;
        if (var18 == 0) {
            var12 = null;
        } else {
            var12 = __ctx.input.getString(__ctx.inPos, var18 - 1, null);
            __ctx.inPos += var18 - 1;
        }
        this.skillName = var12;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.pillarWid = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.pillarHei = float2;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FirePillar.__eclids;
    }
}
