// This file has been completely decompiled.
package en;

import level.LevelAudio.Event;
import level.LevelMap;

class FireWall extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.FireWall);
    public static var __eclids: Array<Int> = [15413, 38538];

    public var mob: en.Mob;
    public var area: tool.Area;
    public var speed: Float;
    public var curHei: Float;
    public var skillName: String;
    public var skillInfos: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var destroyOnTouch: Bool;
    public var destroyOnBlock: Bool;

    public function new(mob: en.Mob, skillName: String, cx: Int, cy: Int, height: Int, radius: Float, speed: Float = 0.0) {
        this.destroyOnBlock = true;
        this.destroyOnTouch = true;
        super(mob._level, cx, cy);
        this.xr = 0.0;
        this.mob = mob;
        this.skillName = skillName;
        this.curHei = 0.0;
        this.hei = height * 24;
        var var31: Int = ((speed > 0.0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var31) {
            this.onDirChange(var31);
        }
        this.dir = var31;
        this.radius = radius;
        this.speed = speed;
        super.disableAllPhysics();
        this.isAlwaysUpdated = true;
    }

    public override function init(): Void {
        super.init();
        this.skillInfos = this.mob.getOldSkillInfos(this.skillName);
        this.area = new tool.Area(24.0 * this.radius * 2.0, this.hei);
        this.area.setRelativePos(this, 0.0, 0.0);
        var e: Event = this._level.lAudio.playEventOn(this.getSfxLoop(), this, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "empty", 0.5, cast 1, Const.DP_FOREGROUND, null, null, null);
        super.set_easeSpritePos(true);
    }

    public override function fixedUpdate(): Void {
        var var4: LevelMap;
        var var8: Bool;
        this.curHei += 20.0;
        if (this.hei < this.curHei) {
            this.curHei = this.hei;
        }
        this.dx += this.speed;
        super.fixedUpdate();
        if (this.speed != 0.0) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var var25: Int = this.cx + this.dir;
            var cy2: Int = this.cy;
            var8 = var25 < 0 || var25 >= var4.wid || cy2 < 0 || cy2 >= var4.hei || var4.collisions[var25 + cy2 * var4.wid] & 1 != 0;
        } else {
            var8 = false;
        }
        if (var8) {
            super.destroy();
            return;
        }
        this.onFixedUpdate();
        this.checkTouchOpponents();
    }

    public function checkTouchOpponents(): Void {
        var o: tool.Team.TeamIterator;
        var var14: Float;
        var relativeTo2: Entity;
        var var77: Float;
        var relativeTo3: Entity;
        var var19: Bool;
        var var108: Float;
        var relativeTo4: Entity;
        var relativeTo5: Entity;
        var var24: Bool;
        var var165: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var var47: Bool;
        var var227: Float;
        var relativeTo8: Entity;
        var var253: Float;
        var relativeTo9: Entity;
        var var278: Bool;
        var var280: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var var333: Bool;
        var var335: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var var13: Float;
        var relativeTo14: Entity;
        var var408: Float;
        var relativeTo15: Entity;
        var relativeTo16: Entity;
        var var450: Float;
        var var460: Float;
        var var488: Float;
        var relativeTo17: Entity;
        var var518: Float;
        var relativeTo18: Entity;
        var var546: Bool;
        var var549: Float;
        var relativeTo19: Entity;
        var relativeTo20: Entity;
        var var604: Bool;
        var var607: Float;
        var relativeTo21: Entity;
        var relativeTo22: Entity;
        var var669: Bool;
        var var674: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var693: Bool;
        var mob2: en.Mob = this.mob;
        if (mob2._team == null) {
            o = null;
        } else {
            var var43: tool.Team = mob2._team;
            o = var43.opponentsIterator.reset(var43);
        }
        while (o.hasNext()) {
            var o1: Entity = o.next();
            var area2: tool.Area = this.area;
            if (o1.life > 0 && !o1.destroyed) {
                if (o1.useRectHitbox) {
                    if (area2.isCircle) {
                        if (area2.relativeTo == null) {
                            var14 = area2.x;
                        } else {
                            relativeTo2 = area2.relativeTo;
                            var14 = (relativeTo2.cx + relativeTo2.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (var14 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                            if (area2.relativeTo == null) {
                                var77 = area2.x;
                            } else {
                                relativeTo3 = area2.relativeTo;
                                var77 = (relativeTo3.cx + relativeTo3.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var19 = var77 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var19 = false;
                        }
                        if (var19) {
                            if (area2.relativeTo == null) {
                                var108 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo4 = area2.relativeTo;
                                    var108 = (relativeTo4.cy + relativeTo4.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo5 = area2.relativeTo;
                                    var108 = (relativeTo5.cy + relativeTo5.yr) * 24.0 - relativeTo5.hei * 0.5 + area2.y;
                                }
                            }
                            var24 = var108 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var24 = false;
                        }
                        if (var24) {
                            if (area2.relativeTo == null) {
                                var165 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo6 = area2.relativeTo;
                                    var165 = (relativeTo6.cy + relativeTo6.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo7 = area2.relativeTo;
                                    var165 = (relativeTo7.cy + relativeTo7.yr) * 24.0 - relativeTo7.hei * 0.5 + area2.y;
                                }
                            }
                            var47 = var165 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                        } else {
                            var47 = false;
                        }
                    } else {
                        if (area2.relativeTo == null) {
                            var227 = area2.x;
                        } else {
                            relativeTo8 = area2.relativeTo;
                            var227 = (relativeTo8.cx + relativeTo8.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (var227 >= (o1.cx + o1.xr) * 24.0 - o1.radius - area2.widPx * 0.5) {
                            if (area2.relativeTo == null) {
                                var253 = area2.x;
                            } else {
                                relativeTo9 = area2.relativeTo;
                                var253 = (relativeTo9.cx + relativeTo9.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var278 = var253 < (o1.cx + o1.xr) * 24.0 + o1.radius + area2.widPx * 0.5;
                        } else {
                            var278 = false;
                        }
                        if (var278) {
                            if (area2.relativeTo == null) {
                                var280 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo10 = area2.relativeTo;
                                    var280 = (relativeTo10.cy + relativeTo10.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo11 = area2.relativeTo;
                                    var280 = (relativeTo11.cy + relativeTo11.yr) * 24.0 - relativeTo11.hei * 0.5 + area2.y;
                                }
                            }
                            var333 = var280 >= (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 - o1.hei * 0.5 - area2.heiPx * 0.5;
                        } else {
                            var333 = false;
                        }
                        if (var333) {
                            if (area2.relativeTo == null) {
                                var335 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo12 = area2.relativeTo;
                                    var335 = (relativeTo12.cy + relativeTo12.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo13 = area2.relativeTo;
                                    var335 = (relativeTo13.cy + relativeTo13.yr) * 24.0 - relativeTo13.hei * 0.5 + area2.y;
                                }
                            }
                            var47 = var335 < (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 + o1.hei * 0.5 + area2.heiPx * 0.5;
                        } else {
                            var47 = false;
                        }
                    }
                } else {
                    if (area2.isCircle) {
                        if (area2.relativeTo == null) {
                            var13 = area2.x;
                        } else {
                            relativeTo14 = area2.relativeTo;
                            var13 = (relativeTo14.cx + relativeTo14.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if (area2.relativeTo == null) {
                            var408 = area2.y;
                        } else {
                            if (area2.relativeTo.affects[0].length > 0) {
                                relativeTo15 = area2.relativeTo;
                                var408 = (relativeTo15.cy + relativeTo15.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                            } else {
                                relativeTo16 = area2.relativeTo;
                                var408 = (relativeTo16.cy + relativeTo16.yr) * 24.0 - relativeTo16.hei * 0.5 + area2.y;
                            }
                        }
                        var450 = (o1.cx + o1.xr) * 24.0;
                        var460 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5;
                        var47 = (var13 - var450) * (var13 - var450) + (var408 - var460) * (var408 - var460) <= (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius) * (area2.widPx / 24.0 * 24.0 * 0.5 + o1.radius);
                    } else {
                        if (area2.relativeTo == null) {
                            var488 = area2.x;
                        } else {
                            relativeTo17 = area2.relativeTo;
                            var488 = (relativeTo17.cx + relativeTo17.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                        }
                        if ((o1.cx + o1.xr) * 24.0 >= var488 - area2.widPx * 0.5 - o1.radius * 0.75) {
                            if (area2.relativeTo == null) {
                                var518 = area2.x;
                            } else {
                                relativeTo18 = area2.relativeTo;
                                var518 = (relativeTo18.cx + relativeTo18.xr) * 24.0 + area2.x * area2.relativeTo.dir;
                            }
                            var546 = (o1.cx + o1.xr) * 24.0 < var518 + area2.widPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var546 = false;
                        }
                        if (var546) {
                            if (area2.relativeTo == null) {
                                var549 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo19 = area2.relativeTo;
                                    var549 = (relativeTo19.cy + relativeTo19.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo20 = area2.relativeTo;
                                    var549 = (relativeTo20.cy + relativeTo20.yr) * 24.0 - relativeTo20.hei * 0.5 + area2.y;
                                }
                            }
                            var604 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 >= var549 - area2.heiPx * 0.5 - o1.radius * 0.75;
                        } else {
                            var604 = false;
                        }
                        if (var604) {
                            if (area2.relativeTo == null) {
                                var607 = area2.y;
                            } else {
                                if (area2.relativeTo.affects[0].length > 0) {
                                    relativeTo21 = area2.relativeTo;
                                    var607 = (relativeTo21.cy + relativeTo21.yr) * 24.0 - area2.relativeTo.hei * 0.5 + area2.y;
                                } else {
                                    relativeTo22 = area2.relativeTo;
                                    var607 = (relativeTo22.cy + relativeTo22.yr) * 24.0 - relativeTo22.hei * 0.5 + area2.y;
                                }
                            }
                            var47 = (o1.cy + o1.yr) * 24.0 - o1.hei * 0.5 < var607 + area2.heiPx * 0.5 + o1.radius * 0.75;
                        } else {
                            var47 = false;
                        }
                    }
                }
            } else {
                var47 = false;
            }
            if (var47) {
                var o1Cd: tool.Cooldown = o1.cd;
                var var666: Float = cast(this.skillInfos.props.tick, Float) * o1.cd.baseFps;
                if (o1Cd.fastCheck.exists(-1591738368)) {
                    var669 = true;
                } else {
                    var674 = Math.ffloor(var666 * 1000.0) / 1000.0;
                    get2 = o1Cd.fastCheck.get(-1591738368);
                    if (get2 == null || var674 >= get2.frames || !false) {
                        if (var674 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                o1Cd.cdList.remove(get2);
                                get2.frames = 0.0;
                                o1Cd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var674;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1591738368, var674);
                                o1Cd.fastCheck.set(-1591738368, cdInst);
                                o1Cd.cdList.push(cdInst);
                            }
                        }
                    }
                    var669 = false;
                }
                var693 = !var669;
            } else {
                var693 = false;
            }
            if (var693) {
                var ad: tool.atk.AttackData = this.createTouchAttack();
                tool.atk.AttackUtils.hit(ad, o1);
                if (this.destroyOnTouch && ad.isSuccess() && o1 == this._level.game.hero) {
                    super.destroy();
                } else {
                    if (this.destroyOnBlock && ad.hitResult == HitResult.Block) {
                        o1.bump(this.dir, -0.5, null);
                        super.destroy();
                        return;
                    }
                }
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.playFx();
    }

    public override function getCLID(): Int {
        return en.FireWall.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out5: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out6: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out7: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        __ctx.addKnownRef(this.mob);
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
        var curHei2: Float = this.curHei;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), curHei2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, curHei2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var skillName2: String = this.skillName;
        if (skillName2 == null) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out4.b);
            var pos2: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(skillName2, null);
            var var74: Int = ofString2.length + 1;
            if (var74 >= 0 && var74 < 128) {
                out5 = __ctx.out;
                if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                    (@:privateAccess out5.__expand(0));
                }
                b3 = (@:privateAccess out5.b);
                pos3 = (@:privateAccess out5.pos);
                @:privateAccess out5.pos = pos3 + 1;
                b3[pos3] = var74;
            } else {
                out6 = __ctx.out;
                if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                    (@:privateAccess out6.__expand(0));
                }
                b4 = (@:privateAccess out6.b);
                pos4 = (@:privateAccess out6.pos);
                @:privateAccess out6.pos = pos4 + 1;
                b4[pos4] = 128;
                out7 = __ctx.out;
                if ((@:privateAccess out7.size) < (@:privateAccess out7.pos) + 4) {
                    (@:privateAccess out7.__expand(0));
                }
                (@:privateAccess out7.b).setI32((@:privateAccess out7.pos), var74);
                @:privateAccess out7.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("mob");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Mob"));
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("curHei");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("skillName");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.FireWall.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.destroyOnTouch = true;
        this.destroyOnBlock = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var14: String;
        super.unserialize(__ctx);
        this.mob = (cast __ctx.getRef(en.Mob, en.Mob.__clid) : en.Mob);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curHei = float2;
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var26: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var28: Int = input2.get(inPos2);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var28 == 0) {
            var14 = null;
        } else {
            var14 = __ctx.input.getString(__ctx.inPos, var28 - 1, null);
            __ctx.inPos += var28 - 1;
        }
        this.skillName = var14;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.FireWall.__eclids;
    }

    public dynamic function playFx(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = 0.05 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1589641216)) {
            var9 = true;
        } else {
            var var23: Float = Math.ffloor(var20 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1589641216);
            if (get2 == null || var23 >= get2.frames || !false) {
                if (var23 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var23;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1589641216, var23);
                        cd2.fastCheck.set(-1589641216, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.fireWallRock(this, this.radius * 24.0 * 1.1, this.hei);
            this._level.fx.fireWall(this, this.radius * 24.0 * 1.1, this.hei);
        }
    }

    public dynamic function createTouchAttack(): tool.atk.AttackData {
        var ad: tool.atk.AttackData;
        if (Std.is(this.mob, en.mob.boss.Collector)) {
            ad = tool.atk.AttackUtils.createFromCollector((cast this.mob : en.mob.boss.Collector), this.skillInfos.power, null);
        } else {
            ad = tool.atk.AttackUtils.createFromMob(this.mob, this.skillInfos.power, null);
        }
        ad.addTag(14);
        return ad;
    }

    public dynamic function onFixedUpdate(): Void {
    }

    public dynamic function getSfxLoop(): hxd.res.Sound {
        return (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_collector_flame_loop.wav", hxd.res.Sound) : hxd.res.Sound);
    }
}
