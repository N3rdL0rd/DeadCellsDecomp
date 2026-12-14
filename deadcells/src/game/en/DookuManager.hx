// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.DookuArena;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import cine.FakeKillDooku;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;

class DookuManager extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.DookuManager);
    public static var __eclids: Array<Int> = [23126, 38538];

    public var hero: en.Hero;
    public var phase: Int;
    public var dookuMainTex: h3d.mat.Texture;
    public var dookuHeadTex: SpriteLib;
    public var fakeDooku: en.FakeDooku;
    public var dookuBatManager: en.DookuBatManager;
    public var dookuBeast: en.mob.boss.DookuBeast;
    public var middleM: Marker;
    public var roomMiddle: tool.CPoint;
    public var noDamage: Bool;
    public var ambiantChannel: hxd.snd.Channel;
    public var fe: en.FocusEntity;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        this.noDamage = true;
        this.middleM = null;
        this.phase = 0;
        super(lvl, cx, cy);
        this.hero = hero;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        super.cancelVelocities();
        super.disableAllPhysics();
        this.colLayer = 0;
    }

    public override function init(): Void {
        var var12: Room;
        var var43: LevelMap;
        var var8: Room;
        var var50: LevelMap;
        var var59: Room;
        var var61: LevelMap;
        super.init();
        for (r in this._level.map.rooms) {
            if (this.middleM != null) {
                break;
            }
            if (this._level == null) {
                var12 = null;
            } else {
                if (this._level == null) {
                    var43 = null;
                } else {
                    var43 = this._level.map;
                }
                var12 = var43.getRoomAt(this.cx, this.cy);
            }
            this.middleM = var12.getMarker("CustomSpot", "middle", false);
        }
        if (this.middleM != null) {
            if (this._level == null) {
                var8 = null;
            } else {
                if (this._level == null) {
                    var50 = null;
                } else {
                    var50 = this._level.map;
                }
                var8 = var50.getRoomAt(this.cx, this.cy);
            }
            var var57: Int = var8.x + this.middleM.cx;
            if (this._level == null) {
                var59 = null;
            } else {
                if (this._level == null) {
                    var61 = null;
                } else {
                    var61 = this._level.map;
                }
                var59 = var61.getRoomAt(this.cx, this.cy);
            }
            this.roomMiddle = new tool.CPoint(var57, var59.y + this.middleM.cy);
        }
        var dookuMainTex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("anims/dookuBeast/dookuBeast.png", hxd.res.Image) : hxd.res.Image).toTile().innerTex;
        hxd.Res.get_loader().loadCache("anims/dookuBeast/dookuBeast.satlas", hxd.res.Resource);
        hxd.Res.get_loader().loadCache("anims/dookuBeast/dookuBeast.json", hxd.res.Resource);
        var dookuHeadTex: SpriteLib = Assets.lib.get("atlas/dookuHead.atlas");
        var path: String = "cinematics/purple_end/";
        var endCineFile: Array<String> = ["cinefinal.aep.comp-1-Composition 1", "cinefinal.aep.comp-54-Composition 2", "cinefinal.aep.comp-138-Composition 4", "cinefinal.aep.comp-217-Composition 5", "cinefinal.aep.comp-266-Composition 6"];
        for (file in endCineFile) {
            hxd.Res.load(path + file + ".kf.json");
        }
        if (this.dookuBatManager == null) {
            var dookuBatManager2: en.DookuBatManager = new en.DookuBatManager(this._level);
            dookuBatManager2.init();
            this.dookuBatManager = dookuBatManager2;
        }
        if (this.phase == 0) {
            this.ambiantChannel = this._level.lAudio.addAmbientLoop((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_ambDookuArena.wav", hxd.res.Sound) : hxd.res.Sound), 1.0);
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function postCreate(): Void {
        this.dookuBeast = (pr.Level.inlineL41(this._level.entitiesByClass, 34100) : Array<Dynamic>)[0];
    }

    public override function postDeserialize(): Void {
        var var11: (Void -> Float);
        var var13: ((Float) -> Void);
        super.postDeserialize();
        if (this.phase == 1) {
            this.hero.lockMap = true;
            var viewport2: Viewport = this._level.viewport;
            var tw2: Tweenie = viewport2.tw;
            var var10: (Void -> Dynamic) = () -> viewport2.zoom;
            if (var10 == null) {
                var11 = null;
            } else {
                var11 = () -> cast(var10(), Float);
            }
            var var12: ((Dynamic) -> Void) = (var1) -> viewport2.set_zoom(cast(var1, Float));
            var13 = var12;
            tw2.create_(var11, var13, null, 0.76, null, 150.0).update(viewport2.updateSizes);
            this.startBeastPhase(this.dookuBeast, true);
        } else {
            this._level.fx.gravityFactor = 1.0;
            this.hero.lockMap = false;
        }
    }

    public function startBeastPhase(dooku: en.mob.boss.DookuBeast, noParralax: Bool = false): Void {
        var cdInst: tool.Cooldown.CdInst;
        var var94: CdInst;
        this.ambiantChannel = this._level.lAudio.addAmbientLoop((cast hxd.Res.get_loader().loadCache("sfx/env/purpleDLC_amb_DookuBeastArena.wav", hxd.res.Sound) : hxd.res.Sound), 1.0);
        if (dooku == null) {
            return;
        }
        if (this.hero != null && this.hero.cd != null) {
            var heroCd: tool.Cooldown = this.hero.cd;
            var var50: Float = Math.ffloor(99999.0 * this.hero.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(182452224);
            if (get2 == null || var50 >= get2.frames || !false) {
                if (var50 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        heroCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        heroCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var50;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(182452224, var50);
                        heroCd.fastCheck.set(182452224, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
        }
        this.phase = 1;
        this.hero.lockMap = true;
        this._level.fx.gravityFactor = -1.0;
        var lvlDisp: DookuArena = (cast this._level.lDisp : DookuArena);
        lvlDisp.startPhase(this.phase, noParralax);
        var lvlDispCd: Cooldown = lvlDisp.cd;
        var var74: Float = Math.ffloor(10.0 * lvlDisp.cd.baseFps * 1000.0) / 1000.0;
        var var33: CdInst = lvlDispCd._getCdObject(650117120);
        if (var33 == null || var74 >= var33.frames || !false) {
            if (var74 <= 0.0) {
                if (var33 != null) {
                    lvlDispCd.cdList.remove(var33);
                    var33.frames = 0.0;
                    var33.cb = null;
                    lvlDispCd.fastCheck.remove(var33.k);
                }
            } else {
                lvlDispCd.fastCheck.set(650117120, true);
                if (var33 != null) {
                    var33.frames = var74;
                } else {
                    lvlDispCd.cdList.push(new CdInst(650117120, var74));
                }
            }
            if (null != null) {
                if (var74 <= 0.0) {
                    (null : () -> Dynamic)();
                } else {
                    var94 = lvlDispCd._getCdObject(650117120);
                    if (var94 == null) {
                        throw 'cannot bind onComplete(${650117120}): cooldown ${650117120} isn\'t running';
                    }
                    var94.cb = null;
                }
            }
        }
        dooku.anchorPoint = lvlDisp.getParallax("DBA_moon");
    }

    public override function fixedUpdate(): Void {
        var var12: Bool;
        var var32: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var48: Bool;
        super.fixedUpdate();
        if (this.dookuMainTex != null) {
            this.dookuMainTex.preventAutoDispose();
        }
        if (this.dookuHeadTex != null) {
            this.dookuHeadTex.preventAutoDispose();
        }
        if (this.cd.fastCheck.exists(1665138688) && this.roomMiddle != null) {
            var cd2: tool.Cooldown = this.cd;
            var var26: Float = 0.15 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1667235840)) {
                var12 = true;
            } else {
                var32 = Math.ffloor(var26 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(1667235840);
                if (get2 == null || var32 >= get2.frames || !false) {
                    if (var32 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var32;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1667235840, var32);
                            cd2.fastCheck.set(1667235840, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            var48 = !var12;
        } else {
            var48 = false;
        }
        if (var48) {
            this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 0.1);
        }
    }

    public override function onLeaveMap(): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
    }

    public override function onDie(): Void {
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public function prepareDookuBeast(intensity: Int): Void {
        var focusEntity: en.FocusEntity;
        var var77: Null<Float>;
        var var79: Null<Float>;
        var var110: Null<Float>;
        var var112: Null<Float>;
        var lvlDispDookuCandle: HSprite;
        var var159: Null<Float>;
        var var161: Null<Float>;
        var var207: Null<Float>;
        var var209: Null<Float>;
        var lvlDisp: DookuArena = (cast this.hero._level.lDisp : DookuArena);
        this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/cine/rtc_dracula_impact.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
        if (this.roomMiddle != null && lvlDisp != null) {
            if (this.fe == null) {
                focusEntity = new en.FocusEntity(this._level, this._level.game.hero.cx, this.roomMiddle.cy - 6, false);
                focusEntity.init();
                this.fe = focusEntity;
                this.fe.isActive = true;
            }
            this._level.fx.dispShockWave(this.roomMiddle.cx * 24, (this.roomMiddle.cy - 10) * 24, 720.0, null, null);
            switch (intensity) {
                case 0:
                    this.hero._level.viewport.shakeS(0.4, 0.6, 0.5);
                    var110 = 0.1;
                    var112 = 0.2;
                    if (var112 == null) {
                        var112 = 0.1;
                    }
                    if (var110 == null) {
                        var110 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(var110, Float), 0.04, cast(var112, Float), cast(var112, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.0);
                    lvlDispDookuCandle = lvlDisp.dookuCandle;
                    if (lvlDispDookuCandle != null && lvlDispDookuCandle.parent != null) {
                        lvlDispDookuCandle.parent.removeChild(lvlDispDookuCandle);
                    }
                case 1:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 7, null, null);
                    this.hero._level.viewport.shakeS(0.6, 0.8, 0.5);
                    var159 = 0.15;
                    var161 = 0.3;
                    if (var161 == null) {
                        var161 = 0.1;
                    }
                    if (var159 == null) {
                        var159 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(var159, Float), 0.04, cast(var161, Float), cast(var161, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.0);
                    lvlDisp.incDestroyPhase();
                case 2:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 8, null, null);
                    this.hero._level.viewport.shakeS(1.0, 1.4, 1.0);
                    var207 = 0.2;
                    var209 = 0.3;
                    if (var209 == null) {
                        var209 = 0.1;
                    }
                    if (var207 == null) {
                        var207 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(var207, Float), 0.04, cast(var209, Float), cast(var209, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.5);
                    lvlDisp.incDestroyPhase();
                default:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 9, null, null);
                    this.hero._level.viewport.shakeS(1.3, 1.9, 1.5);
                    var77 = 0.25;
                    var79 = 0.35;
                    if (var79 == null) {
                        var79 = 0.1;
                    }
                    if (var77 == null) {
                        var77 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(var77, Float), 0.04, cast(var79, Float), cast(var79, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 2.0);
                    lvlDisp.incDestroyPhase();
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var cd2: tool.Cooldown;
        var var35: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onCooldownEnd(k, idx);
        if (k == "dookuNextPhase") {
            new FakeKillDooku(this.hero, this);
        } else {
            if (k == "dookuNextPhaseInstant") {
                new FakeKillDooku(this.hero, this, true);
            } else {
                if (k == "startShake") {
                    this.prepareDookuBeast(0);
                    cd2 = this.cd;
                    var35 = Math.ffloor(10.0 * this.cd.baseFps * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(1665138688);
                    if (get2 == null || var35 >= get2.frames || !false) {
                        if (var35 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var35;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1665138688, var35);
                                cd2.fastCheck.set(1665138688, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    this._level.game.delayer.addS(null, function() {
        this.prepareDookuBeast(1);
        this._level.game.delayer.addS(null, function() {
        this.prepareDookuBeast(2);
        this._level.game.delayer.addS(null, () -> this.prepareDookuBeast(3), 1.2);
        }, 1.2);
    }, 1.5);
                }
            }
        }
    }

    public override function getCLID(): Int {
        return en.DookuManager.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.hero);
        var phase2: Int = this.phase;
        if (phase2 >= 0 && phase2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = phase2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), phase2);
            @:privateAccess out4.pos += 4;
        }
        var var38: Int = (this.noDamage ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var38;
        __ctx.addKnownRef(this.fe);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hero");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Hero"));
        schema.fieldsNames.push("phase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("noDamage");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("fe");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.FocusEntity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.DookuManager.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.phase = 0;
        this.middleM = null;
        this.noDamage = true;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.hero = (cast __ctx.getRef(en.Hero, en.Hero.__clid) : en.Hero);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var9: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var17: Int = input2.get(inPos2);
        if (var17 == 128) {
            var17 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.phase = var17;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.noDamage = input3.get(inPos3) != 0;
        this.fe = (cast __ctx.getRef(en.FocusEntity, en.FocusEntity.__clid) : en.FocusEntity);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.DookuManager.__eclids;
    }
}
