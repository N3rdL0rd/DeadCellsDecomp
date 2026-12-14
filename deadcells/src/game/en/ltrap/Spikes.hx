// This file has been completely decompiled.
package en.ltrap;

import achievements.EAchievement;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class Spikes extends en.LevelTrap {
    public static var __eclids: Array<Int> = [22462, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.Spikes);

    public var blood: Bool;
    public var ang: Float;
    public var inGround: Bool;
    public var onOut: (Void -> Void);
    public var natural: Bool;
    public var variant: String;
    public var spikeDirection: Int;

    public function new(l: pr.Level, x: Int, y: Int, ang: Float, spikeDirection: Int, natural: Null<Bool> = false, inGround: Null<Bool> = false, variant: String = "") {
        var var16: LevelMap;
        this.natural = cast(natural, Bool);
        super(l, x, y);
        this.ang = ang;
        this.spikeDirection = spikeDirection;
        this.inGround = cast(inGround, Bool);
        this.variant = variant;
        this.xr = 0.5;
        this.hei = 24.0;
        this.radius = 6.0;
        this.blood = false;
        if (this._level == null) {
            var16 = null;
        } else {
            var16 = this._level.map;
        }
        var16.addPlatformOccupation(this.cx, this.cy, 1);
        this.onScreenPadding = 24;
    }

    public function get_normalSprite(): String {
        return (this.natural ? "secretThorns" : "secretSpikes") + this.variant;
    }

    public function get_bloodySprite(): String {
        return this.get_normalSprite() + "Blood";
    }

    public override function init(): Void {
        var var3: LevelMap;
        var var27: Bool;
        var var11: LevelMap;
        var var98: LevelMap;
        var var108: LevelMap;
        if (this.variant == null) {
            this.variant = "";
        }
        super.init();
        if (this._level == null) {
            var3 = null;
        } else {
            var3 = this._level.map;
        }
        var cx2: Int = this.cx;
        var var32: Float = Math.cos(this.ang - 1.57);
        var var8: Int = cx2 + Std.int((var32 > 0.0 ? var32 + 0.5 : (var32 < 0.0 ? var32 - 0.5 : 0.0)));
        var cy2: Int = this.cy;
        var var41: Float = Math.sin(this.ang - 1.57);
        var3.addSpot(13, var8, cy2 + Std.int((var41 > 0.0 ? var41 + 0.5 : (var41 < 0.0 ? var41 - 0.5 : 0.0))));
        var var49: Float = this.ang;
        while (var49 < -3.141592653589793) {
            var49 += 6.283185307179586;
        }
        while (var49 > 3.141592653589793) {
            var49 -= 6.283185307179586;
        }
        var var55: Float = 1.57;
        while (var55 < -3.141592653589793) {
            var55 += 6.283185307179586;
        }
        while (var55 > 3.141592653589793) {
            var55 -= 6.283185307179586;
        }
        var var61: Float = var49 - var55;
        while (var61 < -3.141592653589793) {
            var61 += 6.283185307179586;
        }
        while (var61 > 3.141592653589793) {
            var61 -= 6.283185307179586;
        }
        if (!(0.2 >= (var61 < 0.0 ? -var61 : var61))) {
            var var22: Float = this.ang;
            while (var22 < -3.141592653589793) {
                var22 += 6.283185307179586;
            }
            while (var22 > 3.141592653589793) {
                var22 -= 6.283185307179586;
            }
            var var76: Float = -1.57;
            while (var76 < -3.141592653589793) {
                var76 += 6.283185307179586;
            }
            while (var76 > 3.141592653589793) {
                var76 -= 6.283185307179586;
            }
            var var82: Float = var22 - var76;
            while (var82 < -3.141592653589793) {
                var82 += 6.283185307179586;
            }
            while (var82 > 3.141592653589793) {
                var82 -= 6.283185307179586;
            }
            var27 = (var82 < 0.0 ? -var82 : var82) <= 0.2;
        } else {
            var27 = true;
        }
        if (var27) {
            if (this._level == null) {
                var11 = null;
            } else {
                var11 = this._level.map;
            }
            var11.addSpot(21, this.cx, this.cy);
            if (this._level == null) {
                var98 = null;
            } else {
                var98 = this._level.map;
            }
            var98.addSpot(21, this.cx, this.cy + 1);
            if (this._level == null) {
                var108 = null;
            } else {
                var108 = this._level.map;
            }
            var108.addSpot(21, this.cx, this.cy + 2);
        }
    }

    public override function initGfx(): Void {
        var lib: SpriteLib;
        var var50: String;
        var var26: Float;
        var var31: Float;
        var var37: Float;
        var var42: Float;
        super.initGfx();
        if (this.variant == "") {
            lib = Assets.gameElements;
        } else {
            lib = Assets.common;
        }
        if (this.blood && Main.ME != null && Main.ME.options.noBlood == false) {
            var50 = this.get_bloodySprite();
        } else {
            var50 = this.get_normalSprite();
        }
        this.initSprite(lib, var50, 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var scrollerFogColor: h3d.Vector = this._level.lDisp.level.scroller.fogColor;
        var w2: Float = scrollerFogColor.w;
        if (w2 < 0.0) {
            var26 = 0.0;
        } else {
            if (w2 > 1.0) {
                var26 = 1.0;
            } else {
                var26 = w2;
            }
        }
        var var59: Int = Std.int(var26 * 255.0 + 0.499) << 24;
        var x2: Float = scrollerFogColor.x;
        if (x2 < 0.0) {
            var31 = 0.0;
        } else {
            if (x2 > 1.0) {
                var31 = 1.0;
            } else {
                var31 = x2;
            }
        }
        var var65: Int = var59 | Std.int(var31 * 255.0 + 0.499) << 16;
        var y2: Float = scrollerFogColor.y;
        if (y2 < 0.0) {
            var37 = 0.0;
        } else {
            if (y2 > 1.0) {
                var37 = 1.0;
            } else {
                var37 = y2;
            }
        }
        var var72: Int = var65 | Std.int(var37 * 255.0 + 0.499) << 8;
        var z2: Float = scrollerFogColor.z;
        if (z2 < 0.0) {
            var42 = 0.0;
        } else {
            if (z2 > 1.0) {
                var42 = 1.0;
            } else {
                var42 = z2;
            }
        }
        super.colorize(var72 | Std.int(var42 * 255.0 + 0.499) & 16777215, 0.3);
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.rotation = this.ang;
        if (this.inGround) {
            this.goIn(true);
        } else {
            this.goOut(true);
        }
    }

    public override function initSprite(lib: SpriteLib, group: String, xr: Null<Float> = 0.5, yr: Null<Float> = 1.0, layer: Null<Int>, lighted: Null<Bool> = false, depth: Null<Float>, nrmTex: h3d.mat.Texture): Void {
        super.initSprite(lib, group, xr, yr, layer, lighted, depth, nrmTex);
        this.outlineColor = -16777216 | Main.ME.options.outlineSpikesColor;
        if (Main.ME.options.outlineSpikes) {
            super.enableOutline();
        }
    }

    public function goIn(instant: Bool): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        if (instant) {
            this.sprScaleY = 0.25;
        } else {
            var tw2: Tweenie = this.tw;
            var var7: (Void -> Dynamic) = () -> this.sprScaleY;
            if (var7 == null) {
                var8 = null;
            } else {
                var8 = () -> cast(var7(), Float);
            }
            var var9: ((Dynamic) -> Void) = (_setV) -> this.sprScaleY = cast(_setV, Float);
            var10 = var9;
            var _tween: Tween = tw2.create_(var8, var10, null, 0.25, TType.TBurnOut, 100.0);
        }
        this.inGround = true;
    }

    public function goOut(instant: Bool, ignoreOnOut: Bool = false): Void {
        var var10: (Void -> Float);
        var var12: ((Float) -> Void);
        var var23: Bool;
        if (instant) {
            this.sprScaleY = 1.0;
        } else {
            var tw2: Tweenie = this.tw;
            var var9: (Void -> Dynamic) = () -> this.sprScaleY;
            if (var9 == null) {
                var10 = null;
            } else {
                var10 = () -> cast(var9(), Float);
            }
            var var11: ((Dynamic) -> Void) = (_setV) -> this.sprScaleY = cast(_setV, Float);
            var12 = var11;
            var _tween: Tween = tw2.create_(var10, var12, null, 1.0, TType.TElasticEnd, 50.0);
        }
        this.inGround = false;
        var viewport2: Viewport = this._level.viewport;
        var var40: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        if (((viewport2.wid >> 1) + 48 : Float) >= (var40 < 0.0 ? -var40 : var40)) {
            var var57: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            var23 = (var57 < 0.0 ? -var57 : var57) <= ((viewport2.hei >> 1) + 48 : Float);
        } else {
            var23 = false;
        }
        if (var23) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/env/trap_spike.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.25, null, null);
        }
        if (!ignoreOnOut && this.onOut != null) {
            this.onOut();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "goOut") {
            this.goOut(false);
        }
        if (k == "goIn") {
            this.goIn(false);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var map2: LevelMap = this._level.map;
        var cx2: Int = this.cx;
        var var15: Float = Math.cos(this.ang - 1.57);
        var var7: Int = cx2 + Std.int((var15 > 0.0 ? var15 + 0.5 : (var15 < 0.0 ? var15 - 0.5 : 0.0)));
        var cy2: Int = this.cy;
        var var24: Float = Math.sin(this.ang - 1.57);
        map2.removeSpot(13, var7, cy2 + Std.int((var24 > 0.0 ? var24 + 0.5 : (var24 < 0.0 ? var24 - 0.5 : 0.0))));
    }

    public override function onTouch(e: Entity): Void {
        var var17: en.Mob;
        var var25: Bool;
        var var26: Array<Float>;
        var dmg: Float;
        var var116: Float;
        var var32: Float;
        var var126: Float;
        var var138: Float;
        var var152: Float;
        var var155: Float;
        var var171: Float;
        var var179: Float;
        var var205: Array<Float>;
        var var219: Float;
        var var228: Float;
        var var233: Float;
        var var246: Float;
        var var262: Float;
        var var265: Float;
        var var281: Float;
        var var289: Float;
        var cd: Float;
        var a: tool.atk.AttackData;
        var eCd: tool.Cooldown;
        var var361: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var spr2: HSprite;
        var bloodySprite: String;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var410: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var414: LibGroup;
        var var417: FrameData;
        var angB: Float;
        super.onTouch(e);
        if (this.inGround) {
            return;
        }
        if (this._level.game.hasCinematic()) {
            return;
        }
        if (e.affects[1].length > 0) {
            return;
        }
        if (e.cd.fastCheck.exists(1826619392)) {
            return;
        }
        if (!Std.is(e, en.Mob) && !Std.is(e, en.Hero) && !Std.is(e, en.inter.ExplosiveBarrel) && !Std.is(e, pow.PolloPower)) {
            return;
        }
        if (Std.is(e, en.Mob)) {
            var17 = (cast e : en.Mob);
            if (var17._infos == null) {
                var17._infos = Data.mob.byId.get(var17.type);
            }
            var25 = cast(var17._infos.props.insensitiveSpike, Bool);
        } else {
            var25 = false;
        }
        if (var25) {
            return;
        }
        if (Std.is(e, en.Hero) && !this.checkAngleCollision(e)) {
            return;
        }
        if (Std.is(e, en.Mob)) {
            var26 = [25.0];
            if (var26.length == 1) {
                if (Cdb.NO_RANDOM) {
                    dmg = var26[0];
                } else {
                    var116 = var26[0];
                    if (null == null) {
                        var32 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var126 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var126;
                        var32 = 0.9 + ((Std.int(var126) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var138 = var116 * var32;
                    if (Type.typeof(var26[0]) == Type.ValueType.TInt) {
                        var152 = Std.int((var138 > 0.0 ? var138 + 0.5 : (var138 < 0.0 ? var138 - 0.5 : 0.0)));
                    } else {
                        var152 = var138;
                    }
                    dmg = var152;
                }
            } else {
                if (null == null) {
                    var155 = var26[0];
                    dmg = var155 + Math.random() * (var26[1] - var155);
                } else {
                    var171 = var26[0];
                    var179 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var179;
                    dmg = var171 + ((Std.int(var179) & 1073741823) : Int) % 10007 / 10007.0 * (var26[1] - var171);
                }
            }
        } else {
            var205 = [22.0];
            if (var205.length == 1) {
                if (Cdb.NO_RANDOM) {
                    dmg = var205[0];
                } else {
                    var219 = var205[0];
                    if (null == null) {
                        var228 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var233 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var233;
                        var228 = 0.9 + ((Std.int(var233) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var246 = var219 * var228;
                    if (Type.typeof(var205[0]) == Type.ValueType.TInt) {
                        var262 = Std.int((var246 > 0.0 ? var246 + 0.5 : (var246 < 0.0 ? var246 - 0.5 : 0.0)));
                    } else {
                        var262 = var246;
                    }
                    dmg = var262;
                }
            } else {
                if (null == null) {
                    var265 = var205[0];
                    dmg = var265 + Math.random() * (var205[1] - var265);
                } else {
                    var281 = var205[0];
                    var289 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var289;
                    dmg = var281 + ((Std.int(var289) & 1073741823) : Int) % 10007 / 10007.0 * (var205[1] - var281);
                }
            }
        }
        if (Std.is(e, en.Mob)) {
            cd = 0.2;
        } else {
            cd = cast 2;
        }
        if (e.collisionMode == CollisionMode.WallGrab) {
            cd *= 0.6;
        }
        if (e._team != this._level.teamHero) {
            a = tool.atk.AttackUtils.createFromHero(this, dmg, null);
        } else {
            a = tool.atk.AttackUtils.createFromMob(this, dmg, null);
        }
        a.addTag(19);
        a.addTag(7);
        var var320: Float = this.ang;
        while (var320 < -3.141592653589793) {
            var320 += 6.283185307179586;
        }
        while (var320 > 3.141592653589793) {
            var320 -= 6.283185307179586;
        }
        var var328: Float = -3.14;
        while (var328 < -3.141592653589793) {
            var328 += 6.283185307179586;
        }
        while (var328 > 3.141592653589793) {
            var328 -= 6.283185307179586;
        }
        var var334: Float = var320 - var328;
        while (var334 < -3.141592653589793) {
            var334 += 6.283185307179586;
        }
        while (var334 > 3.141592653589793) {
            var334 -= 6.283185307179586;
        }
        a.setTag(9, (var334 < 0.0 ? -var334 : var334) > 0.2);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            if (Std.is(e, en.Hero) || Std.is(e, pow.PolloPower)) {
                this.onHitHero();
                e.setAffectS(8, 0.5, 0.0, null);
            }
            eCd = e.cd;
            var361 = Math.ffloor((cd + (Main.ME.options.assistMode.easyTrap ? cd : 0.0)) * e.cd.baseFps * 1000.0) / 1000.0;
            get2 = eCd.fastCheck.get(1826619392);
            if (get2 == null || var361 >= get2.frames || !false) {
                if (var361 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        eCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        eCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var361;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1826619392, var361);
                        eCd.fastCheck.set(1826619392, cdInst);
                        eCd.cdList.push(cdInst);
                    }
                }
            }
            this.blood = true;
            if (Main.ME != null && Main.ME.options.noBlood == false) {
                spr2 = this.spr;
                bloodySprite = this.get_bloodySprite();
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (bloodySprite == null) {
                        spr2.groupName = null;
                        spr2.group = null;
                        spr2.frameData = null;
                    }
                    if (spr2.allocated && spr2.lib != null) {
                        spr2.lib.removeChild(spr2);
                    }
                    spr2.lib = null;
                    if (spr2.allocated) {
                        spr2.lib.addChild(spr2);
                    }
                    if (spr2.pivot.isUndefined) {
                        pivot2 = spr2.pivot;
                        pivot2.centerFactorX = spr2.lib.defaultCenterX;
                        pivot2.centerFactorY = spr2.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                if (bloodySprite != null && bloodySprite != spr2.groupName) {
                    spr2.groupName = bloodySprite;
                }
                if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                    lib3 = spr2.lib;
                    groupName2 = spr2.groupName;
                    if (groupName2 == null) {
                        var410 = lib3.currentGroup;
                    } else {
                        var410 = lib3.groups.get(groupName2);
                    }
                    spr2.group = var410;
                    lib2 = spr2.lib;
                    groupName3 = spr2.groupName;
                    if (groupName3 == null) {
                        var414 = lib2.currentGroup;
                    } else {
                        var414 = lib2.groups.get(groupName3);
                    }
                    if (var414 == null) {
                        var417 = null;
                    } else {
                        var417 = var414.frames[0];
                    }
                    spr2.frameData = var417;
                    if (spr2.frameData == null) {
                        throw 'Unknown frame: ${spr2.groupName}(${0})';
                    }
                    if (spr2.rawTile == null) {
                        spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
                    } else {
                        spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
                    }
                    if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                        spr2.onPageChange();
                    }
                    spr2.lastPage = spr2.frameData.page;
                    spr2.setFrame(0);
                } else {
                    spr2.setEmptyTexture();
                }
            }
        }
        if (e == null) {
            angB = 0.0;
        } else {
            angB = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
        }
        e.bump(Math.cos(angB) * 0.1, Math.sin(angB) * 0.1, null);
        if (e.cd.fastCheck.exists(593494016)) {
            Achievements.setAchievement(EAchievement.FEAT_HANDHOOK_SPIKES);
        }
    }

    public function checkAngleCollision(e: Entity): Bool {
        if (this.spikeDirection == 9 && e.dy >= 0.0 || this.spikeDirection == 1 && e.dy <= 0.0 || this.spikeDirection == 4 && e.dx >= 0.0) {
            return true;
        }
        return this.spikeDirection == 6 && e.dx <= 0.0;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var19: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang + 1.57) * 24.0 * 0.5;
        var var37: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang + 1.57) * 24.0 * 0.5;
        spr2.posChanged = true;
        spr2.x = var19;
        spr2.posChanged = true;
        spr2.y = var37;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.inGround) {
            en.Homunculus.cancelIfHere(this.cx, this.cy);
        }
    }

    public function onHitHero(): Void {
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.Spikes.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.Spikes.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out7: haxe.io.BytesBuffer;
        var b6: hl.Bytes;
        var pos6: Int;
        var out8: haxe.io.BytesBuffer;
        var b7: hl.Bytes;
        var pos7: Int;
        var out9: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var var3: Int = (this.blood ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var ang2: Float = this.ang;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), ang2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, ang2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var45: Int = (this.inGround ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out4.b);
        var pos3: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos3 + 1;
        b3[pos3] = var45;
        var var55: Int = (this.natural ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var55;
        var variant2: String = this.variant;
        if (variant2 == null) {
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
                (@:privateAccess out6.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out6.b);
            var pos5: Int = (@:privateAccess out6.pos);
            @:privateAccess out6.pos = pos5 + 1;
            b5[pos5] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(variant2, null);
            var var75: Int = ofString2.length + 1;
            if (var75 >= 0 && var75 < 128) {
                out7 = __ctx.out;
                if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                    (@:privateAccess out7.__expand(0));
                }
                b6 = (@:privateAccess out7.b);
                pos6 = (@:privateAccess out7.pos);
                @:privateAccess out7.pos = pos6 + 1;
                b6[pos6] = var75;
            } else {
                out8 = __ctx.out;
                if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                    (@:privateAccess out8.__expand(0));
                }
                b7 = (@:privateAccess out8.b);
                pos7 = (@:privateAccess out8.pos);
                @:privateAccess out8.pos = pos7 + 1;
                b7[pos7] = 128;
                out9 = __ctx.out;
                if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                    (@:privateAccess out9.__expand(0));
                }
                (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), var75);
                @:privateAccess out9.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
        var spikeDirection2: Int = this.spikeDirection;
        if (spikeDirection2 >= 0 && spikeDirection2 < 128) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = spikeDirection2;
        } else {
            var out11: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                (@:privateAccess out11.__expand(0));
            }
            var b9: hl.Bytes = (@:privateAccess out11.b);
            var pos9: Int = (@:privateAccess out11.pos);
            @:privateAccess out11.pos = pos9 + 1;
            b9[pos9] = 128;
            var out12: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out12.size) < (@:privateAccess out12.pos) + 4) {
                (@:privateAccess out12.__expand(0));
            }
            (@:privateAccess out12.b).setI32((@:privateAccess out12.pos), spikeDirection2);
            @:privateAccess out12.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("blood");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("inGround");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("natural");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("variant");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.fieldsNames.push("spikeDirection");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.Spikes.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var10: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.blood = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.inGround = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.natural = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var37: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var39: Int = input5.get(inPos5);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var39 == 0) {
            var10 = null;
        } else {
            var10 = __ctx.input.getString(__ctx.inPos, var39 - 1, null);
            __ctx.inPos += var39 - 1;
        }
        this.variant = var10;
        var input6: haxe.io.Bytes = __ctx.input;
        var inPos6: Int = __ctx.inPos;
        var var54: Int = inPos6;
        __ctx.inPos = inPos6 + 1;
        var v0: Int = input6.get(inPos6);
        if (v0 == 128) {
            v0 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.spikeDirection = v0;
    }
}
