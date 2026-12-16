// This file has been completely decompiled.
package en.mob;

import level.LevelAudio.Event;
import level.LevelMap;
import level.Room;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;

class Shielder extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.Shielder {
        var e: en.mob.Shielder = new en.mob.Shielder(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [39426, 32068, 38538];
    public var da: Float;
    public var addHS: HSprite;
    public var shieldingSomeone: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        this.da = 0.0;
        super(lvl, x, y, "Shielder", dmgTier, lifeTier);
        this.hei = 50.400000000000006;
        this.radius = 19.200000000000003;
        this.onScreenPadding = 350;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.Shielder);

    public override function init(): Void {
        super.init();
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        var loop: Event = audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/enm/enm_shielder_loop1.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, 1.0, null);
        loop.holdWhile(this.isAlive, true, 0.25, null);
        var audioTmp2 = this._level.lAudio;
        var loaderTmp2 = hxd.Res.get_loader();
        var activeLoop: Event = audioTmp2.playEventOn((cast loaderTmp2.loadCache("sfx/enm/enm_shielder_loop2.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        activeLoop.holdWhile(this.isAlive, true, 0.25, function(chan: hxd.snd.Channel) {
        var target: Float = (this.shieldingSomeone ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "shielder", 0.5, 0.95, null, true, null, null);
        this.spr.get_anim().registerStateAnim("shielder", 0, null, null);
        var var32: Null<Float> = 0.5;
        var var34: Null<Float> = 0.95;
        if (var34 == null) {
            var34 = 0.0;
        }
        if (var32 == null) {
            var32 = 0.0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "shielderAdd", 0, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var32, Float);
        pivot2.centerFactorY = cast(var34, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.addHS = hSprite;
        this.addHS.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.addHS, this.curLayer);
    }

    public override function behaviourAi(): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        var var14: Entity;
        var var23: Entity;
        super.onDamage(a);
        if (a.carrier != null) {
            var14 = a.carrier;
        } else {
            var14 = a.source;
        }
        if (var14 != null) {
            var aRawFinalDmg: Float = a.rawFinalDmg;
            var var20: Float = Std.int((aRawFinalDmg > 0.0 ? aRawFinalDmg + 0.5 : (aRawFinalDmg < 0.0 ? aRawFinalDmg - 0.5 : 0.0))) / 150.0;
            var p: Float = (var20 < 0.0 ? 0.0 : (var20 > 1.0 ? 1.0 : var20));
            var spr2: HSprite = this.spr;
            if (a.carrier != null) {
                var23 = a.carrier;
            } else {
                var23 = a.source;
            }
            spr2.posChanged = true;
            spr2.rotation += -((this.cx + this.xr) * 24.0 < (var23.cx + var23.xr) * 24.0 ? -1 : 1) * (0.1 + 0.8 * p);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var addHS2: HSprite = this.addHS;
        if (addHS2 != null && addHS2.parent != null) {
            addHS2.parent.removeChild(addHS2);
        }
        this.addHS = null;
    }

    public override function postUpdate(): Void {
        var var50: Float;
        var var59: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var sprScaleX: Float = this.spr.scaleX;
        spr2.posChanged = true;
        spr2.scaleX = (sprScaleX < 0.0 ? -sprScaleX : sprScaleX);
        var var22: Float = this.da + (0.0 - this.spr.rotation) * 0.1 * super.get_tmod();
        this.da = var22;
        if ((var22 < 0.0 ? -var22 : var22) >= 0.5) {
            var da2: Float = this.da;
            this.da = (da2 > 0.0 ? 1 : (da2 < 0.0 ? -1 : 0)) * 0.5;
        }
        var spr3: HSprite = this.spr;
        var var37: Float = this.spr.rotation + this.da * super.get_tmod();
        spr3.posChanged = true;
        spr3.rotation = (var37 < -1.57 ? -1.57 : (var37 > 1.57 ? 1.57 : var37));
        this.da *= Math.pow(0.9, super.get_tmod());
        var addHS2: HSprite = this.addHS;
        addHS2.posChanged = true;
        if (this.spr != null) {
            var50 = this.spr.x;
        } else {
            var50 = (this.cx + this.xr) * 24.0;
        }
        addHS2.x = var50;
        addHS2.posChanged = true;
        if (this.spr != null) {
            var59 = this.spr.y;
        } else {
            var59 = (this.cy + this.yr) * 24.0;
        }
        addHS2.y = var59;
        var addHS3: HSprite = this.addHS;
        addHS3.posChanged = true;
        addHS3.rotation = this.spr.rotation;
        var var72: Float = Math.cos(pr.Game.ME.ftime / 10.0);
        this.addHS.alpha = var72 * 0.2 + 0.35;
        var addHS4: HSprite = this.addHS;
        addHS4.posChanged = true;
        addHS4.scaleX = this.spr.scaleX;
        var addHS5: HSprite = this.addHS;
        addHS5.posChanged = true;
        addHS5.scaleY = this.spr.scaleY;
    }

    public override function fixedUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var77: Float;
        var cdInst2: tool.Cooldown.CdInst;
        var cd5: tool.Cooldown;
        var var140: Float;
        var var21: Bool;
        var var148: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var propsRange: Null<Float>;
        var d2: Float;
        var var190: Float;
        var var197: Float;
        var var210: Float;
        var var38: Bool;
        var var39: Room;
        var var40: LevelMap;
        var var41: Room;
        var var221: LevelMap;
        var e1: en.Mob;
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(721420288) && !this.cd.fastCheck.exists(2101346304)) {
            var cd2: tool.Cooldown = this.cd;
            var var55: Float = Math.ffloor(4.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(721420288);
            if (get2 == null || !(var55 < get2.frames) || !false) {
                if (var55 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var55;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(721420288, var55);
                        cd2.fastCheck.set(721420288, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = this.cd.fastCheck.get(721420288);
            if (get3 == null) {
                var77 = 0.0;
            } else {
                var77 = get3.frames;
            }
            var var89: Float = Math.ffloor((var77 / this.cd.baseFps + 1.5) * cd4.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(2101346304);
            if (get4 == null || !(var89 < get4.frames) || !false) {
                if (var89 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd3.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd3.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var89;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(2101346304, var89);
                        cd3.fastCheck.set(2101346304, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        }
        if (!super.isUnconscious()) {
            if (this.affects[23].length <= 0 && this.cd.fastCheck.exists(721420288)) {
                if (this.isOnScreen) {
                    this._level.fx.emitShield((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 14436179);
                }
                cd5 = this.cd;
                var140 = 0.2 * this.cd.baseFps;
                if (cd5.fastCheck.exists(1463812096)) {
                    var21 = true;
                } else {
                    var148 = Math.ffloor(var140 * 1000.0) / 1000.0;
                    get5 = cd5.fastCheck.get(1463812096);
                    if (get5 == null || !(var148 < get5.frames) || !false) {
                        if (var148 <= 0.0 && get5 != null) {
                            if (get5 != null) {
                                cd5.cdList.remove(get5);
                                get5.frames = 0.0;
                                cd5.fastCheck.remove(get5.k);
                            }
                        } else {
                            if (get5 != null) {
                                get5.frames = var148;
                            } else {
                                cdInst3 = new tool.Cooldown.CdInst(1463812096, var148);
                                cd5.fastCheck.set(1463812096, cdInst3);
                                cd5.cdList.push(cdInst3);
                            }
                        }
                    }
                    var21 = false;
                }
                if (!var21) {
                    this.shieldingSomeone = false;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    propsRange = this._infos.props.range;
                    if (this._infos == null) {
                        this._infos = Data.mob.byId.get(this.type);
                    }
                    d2 = cast(propsRange, Float) * cast(this._infos.props.range, Float);
                    for (e in this._team.members) {
                        if (e == this) {
                            continue;
                        }
                        if (!super.isOpponent(e)) {
                            if (e == null) {
                                var190 = 99999.0;
                            } else {
                                var197 = this.cx + this.xr - (e.cx + e.xr);
                                var210 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                                var190 = var197 * var197 + var210 * var210;
                            }
                            var38 = var190 >= d2;
                        } else {
                            var38 = true;
                        }
                        if (!var38) {
                            if (this._level == null) {
                                var39 = null;
                            } else {
                                if (this._level == null) {
                                    var40 = null;
                                } else {
                                    var40 = this._level.map;
                                }
                                var39 = var40.getRoomAt(this.cx, this.cy);
                            }
                            if (e._level == null) {
                                var41 = null;
                            } else {
                                if (e._level == null) {
                                    var221 = null;
                                } else {
                                    var221 = e._level.map;
                                }
                                var41 = var221.getRoomAt(e.cx, e.cy);
                            }
                            if (var39 == var41 && Std.is(e, en.Mob)) {
                                e1 = (cast e : en.Mob);
                                if (e1._infos == null) {
                                    e1._infos = Data.mob.byId.get(e1.type);
                                }
                                if (!cast(e1._infos.props.cannotBeShield, Bool) && !e1.cd.fastCheck.exists(322961408) && !e1.hidden) {
                                    e1.setAffectS(28, 0.4);
                                    if (!this.isOnScreen && !e1.isOnScreen) {
                                        continue;
                                    }
                                    this._level.fx.shielderLink(super.get_headX(), super.get_headY(), (e1.cx + e1.xr) * 24.0, (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5, Math.random() * 10.0, 14436179);
                                    this.shieldingSomeone = true;
                                }
                            }
                        }
                    }
                }
            } else {
                this.shieldingSomeone = false;
            }
        } else {
            this.shieldingSomeone = false;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.Shielder.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.Shielder.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var da2: Float = this.da;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), da2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, da2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("da");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.Shielder.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.da = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.da = float;
    }
}
