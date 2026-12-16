// This file has been completely decompiled.
package en.mob;

import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
class FlyingCrow extends en.Mob {
    public static var flyingMagnitude: Float = 0.05;
    public static var flyingSpeedFactor: Float = 0.1;
    public static function create(level_: pr.Level, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int, dx: Float, hero: en.Hero, crowManager: en.CrowManager): en.mob.FlyingCrow {
        var e: en.mob.FlyingCrow = new en.mob.FlyingCrow(level_, cx, cy, dmgTier, lifeTier, dx, hero, crowManager);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [50959, 32068, 38538];
    public var hero: en.Hero;
    public var crowManager: en.CrowManager;
    public var syncGroup: Float;
    public var isNew: Bool;
    public var initDx: Float;

    public function new(level_: pr.Level, cx: Int, cy: Int, dmgTier: Int, lifeTier: Int, dx: Float, hero: en.Hero, crowManager: en.CrowManager) {
        super(level_, cx, cy, "FlyingCrow", dmgTier, lifeTier);
        this.hero = hero;
        this.crowManager = crowManager;
        super.setPosCase(cx, cy, cast 0, cast 1);
        this.hei = 24.0;
        this.radius = 14.399999999999999;
        super.set_targetable(true);
        super.set_team(level_.teamMob);
        super.removeAllAffects(5);
        super.disableAllPhysics(true);
        this.initDx = dx;
        this.dx = dx;
        var var31: Int = ((dx > 0.0 ? 1 : -1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var31) {
            this.onDirChange(var31);
        }
        this.dir = var31;
        this.frict = 1.0;
        this.isAlwaysUpdated = true;
        this.syncGroup = Math.random() * 30.0;
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.FlyingCrow);

    public override function init(): Void {
        super.init();
        var innerColor: Int = 16711932;
        var outerColor: Int = 16580863;
        super.setGlowColor(innerColor, outerColor, null, null);
        var fadeOutTime: Null<Float> = null;
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventOn((cast loaderTmp1.loadCache("sfx/env/trap_crow_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, 1.0, "crow_loop").holdWhile(this.isAlive, true, fadeOutTime, null);
        this.isNew = true;
        if (this.hero == null) {
            this.hero = this._level.game.hero;
        }
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
    }

    public override function onFatalFallDamage(): Void {
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var4: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "crow", 0.6, 0.7, var4, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        var loop2: AnimManager = this.spr.get_anim().play("crow", null, null).loop(null);
        if (!loop2.destroyed && loop2.stack.length > 0) {
            loop2.stack[loop2.stack.length - 1].speed = 0.4;
        }
    }

    public override function dispose(): Void {
        super.dispose();
        if (this.crowManager == null) {
            for (entity in (cast pr.Level.inlineL41(this._level.entitiesByClass, 51893) : Array<en.CrowManager>)) {
                if (entity != null) {
                    this.crowManager = entity;
                    this.crowManager.decrementCrow();
                    return;
                }
            }
        } else {
            this.crowManager.decrementCrow();
        }
    }

    public override function aiLocked(): Bool {
        return true;
    }

    public override function onTouch(e: Entity): Void {
        var var27: Array<Float>;
        var dmg: Float;
        var var99: Float;
        var var106: Float;
        var var111: Float;
        var var123: Float;
        var var137: Float;
        var var140: Float;
        var var156: Float;
        var var164: Float;
        var cd: Float;
        var a: tool.atk.AttackData;
        var eCd: tool.Cooldown;
        var var193: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.onTouch(e);
        if (!Std.is(e, en.Hero)) {
            return;
        }
        if (!e.cd.fastCheck.exists(1155530752)) {
            if (e.affects[11].length <= 0) {
                var27 = [5.0];
                if (var27.length == 1) {
                    if (Cdb.NO_RANDOM) {
                        dmg = var27[0];
                    } else {
                        var99 = var27[0];
                        if (null == null) {
                            var106 = 0.9 + Math.random() * 0.20000000000000007;
                        } else {
                            var111 = (null.seed * 16807.0) % 2147483647.0;
                            null.seed = var111;
                            var106 = 0.9 + ((Std.int(var111) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                        }
                        var123 = var99 * var106;
                        if (Type.typeof(var27[0]) == Type.ValueType.TInt) {
                            var137 = Std.int((var123 > 0.0 ? var123 + 0.5 : (var123 < 0.0 ? var123 - 0.5 : 0.0)));
                        } else {
                            var137 = var123;
                        }
                        dmg = var137;
                    }
                } else {
                    if (null == null) {
                        var140 = var27[0];
                        dmg = var140 + Math.random() * (var27[1] - var140);
                    } else {
                        var156 = var27[0];
                        var164 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var164;
                        dmg = var156 + ((Std.int(var164) & 1073741823) : Int) % 10007 / 10007.0 * (var27[1] - var156);
                    }
                }
                cd = cast 1;
                a = tool.atk.AttackUtils.createFromMob(this, dmg, null);
                a.addTag(19);
                tool.atk.AttackUtils.hit(a, e);
                if (a.isSuccess()) {
                    eCd = e.cd;
                    var193 = Math.ffloor(cd * e.cd.baseFps * 1000.0) / 1000.0;
                    get2 = eCd.fastCheck.get(1155530752);
                    if (get2 == null || !(var193 < get2.frames) || !false) {
                        if (var193 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                eCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                eCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var193;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1155530752, var193);
                                eCd.fastCheck.set(1155530752, cdInst);
                                eCd.cdList.push(cdInst);
                            }
                        }
                    }
                    e.setAffectS(8, 0.3);
                    e.bump(this.dir, 0.0, null);
                    this._level.fx.featherExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir, 6955315);
                    var audioTmp2 = this._level.lAudio;
                    var loaderTmp2 = hxd.Res.get_loader();
                    audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/enm/enm_fly_charge.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    super.destroy();
                }
                return;
            }
        }
        this._level.fx.featherExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, -this.dir, 6955315);
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventAt((cast loaderTmp3.loadCache("sfx/enm/enm_crow_dead.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        var var3: Float;
        var var25: Float;
        var var31: Float;
        var var44: Float;
        super.fixedUpdate();
        var hero2: en.Hero = this.hero;
        if (hero2 == null) {
            var3 = 99999.0;
        } else {
            if (hero2 == null) {
                var25 = 99999.0;
            } else {
                var31 = this.cx + this.xr - (hero2.cx + hero2.xr);
                var44 = this.cy + this.yr - 0.020833333333333332 * this.hei - (hero2.cy + hero2.yr - 0.020833333333333332 * hero2.hei);
                var25 = var31 * var31 + var44 * var44;
            }
            var3 = Math.sqrt(var25);
        }
        if (var3 > 30.0) {
            super.destroy();
        }
        if (this.isNew) {
            this._level.fx.attackAnnounceOutOfScreen(this, null, null, this._level.viewport);
            var audioTmp4 = this._level.lAudio;
            var loaderTmp4 = hxd.Res.get_loader();
            audioTmp4.playEventOn((cast loaderTmp4.loadCache("sfx/env/trap_crow_announce.wav", hxd.res.Sound) : hxd.res.Sound), this, 1.0, 1.0, "crowAnnounce");
            this.isNew = false;
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.dy = Math.cos((pr.Game.ME.ftime + this.syncGroup) * en.mob.FlyingCrow.flyingSpeedFactor) * en.mob.FlyingCrow.flyingMagnitude;
    }

    public override function onDie(): Void {
        this._level.fx.featherExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0, 6955315);
        var audioTmp5 = this._level.lAudio;
        var loaderTmp5 = hxd.Res.get_loader();
        audioTmp5.playEventAt((cast loaderTmp5.loadCache("sfx/env/trap_crow_death.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        super.onDie();
    }

    public override function beforeRender(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        super.beforeRender();
        var cd2: tool.Cooldown = this.cd;
        var var24: Float = 0.03 * this.cd.baseFps;
        if (cd2.fastCheck.exists(377487360)) {
            var9 = true;
        } else {
            var var26: Float = Math.ffloor(var24 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(377487360);
            if (get2 == null || !(var26 < get2.frames) || !false) {
                if (var26 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var26;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(377487360, var26);
                        cd2.fastCheck.set(377487360, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.tailLine(this, 16777215, 1.0, 1.0, cast 1, -this.dir * 24, cast 0);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        this.dx = this.initDx;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.FlyingCrow.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.FlyingCrow.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var syncGroup2: Float = this.syncGroup;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), syncGroup2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, syncGroup2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("syncGroup");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.FlyingCrow.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.syncGroup = float;
    }
}
