// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;

class DeathMage extends en.Mob {
    public static function create(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int): en.mob.DeathMage {
        var e: en.mob.DeathMage = new en.mob.DeathMage(lvl, x, y, dmgTier, lifeTier);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [64883, 32068, 38538];

    public var atk: tool.skill.OldMobSkill;
    public var book: HSprite;
    public var dodge: OldSkill;
    public var dodgeInfos: Rows.MobSkillRow;
    public var blink: OldSkill;
    public var blinkInfos: Rows.MobSkillRow;
    @:s public var blinkTcx: Int = 0;

    public function new(lvl: pr.Level, x: Int, y: Int, dmgTier: Int, lifeTier: Int) {
        super(lvl, x, y, "DeathMage", dmgTier, lifeTier);
        this.hei = 57.599999999999994;
    }

    public override function init(): Void {
        super.init();
    }

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/deathMage.atlas");
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/deathMage0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("dodge", 12, null, () -> this.cd.fastCheck.exists(-2143289344));
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        var flag2: Bool;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
            flag2 = this.collisionMode == CollisionMode.Ladder || this.collisionMode == CollisionMode.WallGrab;
        } else {
            return false;
        }
        return !flag2;
    });
        this.spr.get_anim().registerStateAnim("land", 9, null, function(): Bool {
        var get2: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                n = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, n)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap3 = null;
                        } else {
                            levelMap3 = this._level.map;
                        }
                        cx = this.cx;
                        cy = this.cy;
                        flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            return this.cd.fastCheck.exists(65011712);
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var get2: LevelMap;
        var levelMap4: LevelMap;
        var arg0Cx: Int;
        var n2: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap5: LevelMap;
        var cx2: Int;
        var cx: Int;
        var flag2: Float;
        if (this._level != null) {
            if (this._level == null) {
                get2 = null;
            } else {
                get2 = this._level.map;
            }
            if (get2 != null) {
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                arg0Cx = this.cx;
                n2 = this.cy + 1;
                if ((levelMap4.hasColl(arg0Cx, n2)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = this._level.map;
                        }
                        cx2 = this.cx;
                        cx = this.cy;
                        flag = cx2 >= 0 && cx2 < levelMap5.wid && cx >= 0 && cx < levelMap5.hei && levelMap5.collisions[cx2 + cx * levelMap5.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            var value: Float = this.dx + this.bdx;
            flag2 = (value < 0.0 ? -value : value);
        } else {
            return false;
        }
        return flag2 >= 0.01;
    });
        this.spr.get_anim().registerStateAnim("idle", 0, null, null);
        this.spr.get_anim().registerTransition("*", "dodgeLoad", "idleDodgeLoad", null, null, null);
        this.spr.get_anim().registerTransition("dodge", "*", "dodgeIdle", null, null, null);
        this.spr.get_anim().registerTransition("*", "atkLoad", "idleAtkLoad", null, null, null);
        this.spr.get_anim().registerTransition("atk", "*", "atkIdle", null, null, null);
        this.spr.get_anim().registerTransition("stun", "idle", "stunIdle", null, null, null);
        var anim: AnimManager = this.spr.get_anim();
        var value2 = ["land"];
        var list: Array<String> = ["idle", "walk"];
        for (item in value2) {
            for (item2 in list) {
                anim.registerTransition(item, item2, "rise", 1.0, false, null);
            }
        }
        var get3: SpriteLib = Assets.lib.get("atlas/deathMageBook.atlas");
        var n3: Null<Int> = 0;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        if (n3 == null) {
            n3 = 0;
        }
        var hSprite: HSprite = new HSprite(get3, "idle", n3);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX, Float);
        pivot.centerFactorY = cast(centerFactorY, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.book = hSprite;
        this._level.scroller.addChildAt(this.book, Const.DP_ROOM_MAIN);
        var book: HSprite = this.book;
        book.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        book.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var glowInnerColor: Int = cast(this._infos.glowInnerColor, Int);
        if (this._infos == null) {
            this._infos = Data.mob.byId.get(this.type);
        }
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = [{ inner: glowInnerColor, outer: this._infos.glowOuterColor }];
        var glowShader: GlowKey = new GlowKey(colorsData);
        (cast this.book.addShader(glowShader) : GlowKey);
    }

    public override function dispose(): Void {
        super.dispose();
        var book: HSprite = this.book;
        if (book != null && book.parent != null) {
            book.parent.removeChild(book);
        }
        this.book = null;
        this.atk = null;
        this.blink = null;
        this.blinkInfos = null;
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 72.0;
    }

    public override function initSkills(): Void {
        super.initSkills();
        var inf: Rows.MobSkillRow = super.getOldSkillInfos("shoot");
        var atk: tool.skill.OldMobSkill = super.createOldMobSkill(inf);
        this.atk = atk;
        atk.canUse = () -> !this.cd.fastCheck.exists(-2143289344);
        atk.addSurroundingCircle((cast 11) * 1.5);
        atk.canUseOn = (this_) -> {
        var dir: Float = this.cx - this_.cx;
        return (dir < 0.0 ? -dir : dir) >= cast(inf.props.triggerDistance, Float);
    };
        atk.dynOnChargeStart = () -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.lookAt(this.aTarget);
        atk.playChargeSfx(null, null);
        var loop: AnimManager = this.spr.get_anim().play(inf.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf.chargeAnimSpd, Float);
        }
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = Math.ffloor(inf.charge * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(-2141192192);
        if (get2 == null || !(frames < get2.frames) || !false) {
            if (frames <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = frames;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(-2141192192, frames);
                    cd2.fastCheck.set(-2141192192, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        return;
    };
        atk.dynOnCharging = function(r: Float) {
        var flag: Bool;
        var cdInst: tool.Cooldown.ToolCdInst;
        var arg0Cd: tool.Cooldown = this.cd;
        var value: Float = 0.03 * this.cd.baseFps;
        if (arg0Cd.fastCheck.exists(987758592)) {
            flag = true;
        } else {
            var frames2: Float = Math.ffloor(value * 1000.0) / 1000.0;
            var get2: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(987758592);
            if (get2 == null || !(frames2 < get2.frames) || !false) {
                if (frames2 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        arg0Cd.cdList.remove(get2);
                        get2.frames = 0.0;
                        arg0Cd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = frames2;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(987758592, frames2);
                        arg0Cd.fastCheck.set(987758592, cdInst);
                        arg0Cd.cdList.push(cdInst);
                    }
                }
            }
            flag = false;
        }
        if (!flag) {
            this._level.fx.deathMageBookCharge(this, this.book.x - this.dir * 7, this.book.y - 24.0, 2727382);
        }
    };
        atk.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf.execAnimSpd, Float);
        }
        return;
    };
        atk.dynOnExecute = (this_) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        atk.playReleaseSfx(null, null);
        this.createSkull(this.dir);
        this.createSkull(-this.dir);
        this._level.fx.deathMageInvoke(this.book.x, this.book.y - 24.0, 3629000);
        this.cd._setF(-2136997888, 0.7 * this.cd.baseFps, false);
        return;
    };
        var inf1: Rows.MobSkillRow = super.getOldSkillInfos("blink");
        var s: OldSkill = super.createOldSkill(inf1.id, null);
        this.blink = s;
        this.blinkInfos = inf1;
        s.setTimers(inf1.charge, inf1.coolDown, null);
        s.useSoundsFromMob(inf1);
        s.dynOnChargeStart = () -> {
        var dir2: Int;
        var value2: Float;
        var left: Int;
        var pf: Platform;
        var value4: Float;
        var value5: Float;
        var left2: Int;
        var pf2: Platform;
        var value6: Float;
        var flag2: Bool;
        var value7: Float;
        var left3: Int;
        var pf3: Platform;
        var propsDistance2: Float;
        var loop: AnimManager = this.spr.get_anim().play(inf1.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.chargeAnimSpd, Float);
        }
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            dir2 = this.dir;
        } else {
            var value8: Float = (this.cx + this.xr) * 24.0;
            dir2 = ((aTarget2.cx + aTarget2.xr) * 24.0 < value8 ? -1 : 1);
        }
        var bdir: Int = -dir2;
        if (this.get_pf() == null) {
            value2 = 0.0;
        } else {
            var value9: Float = this.cx + this.xr;
            if (bdir == -1) {
                left = this.get_pf().left;
            } else {
                pf = this.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var value10: Float = value9 - left;
            value2 = (value10 < 0.0 ? -value10 : value10);
        }
        var propsRange: Float = cast(inf1.props.range, Int);
        if (propsRange >= value2) {
            if (this.get_pf() == null) {
                value4 = 0.0;
            } else {
                value5 = this.cx + this.xr;
                if (-bdir == -1) {
                    left2 = this.get_pf().left;
                } else {
                    pf2 = this.get_pf();
                    left2 = pf2.left + pf2.wid - 1 + 1;
                }
                var value11 = value5 - left2;
                value4 = (value11 < 0.0 ? -value11 : value11);
            }
            flag2 = value4 >= cast(inf1.props.distance, Float);
        } else {
            flag2 = false;
        }
        if (flag2) {
            bdir *= -1;
        }
        var cx2: Int = this.cx;
        if (this.get_pf() == null) {
            value7 = 0.0;
        } else {
            var value12: Float = this.cx + this.xr;
            if (bdir == -1) {
                left3 = this.get_pf().left;
            } else {
                pf3 = this.get_pf();
                left3 = pf3.left + pf3.wid - 1 + 1;
            }
            var value13: Float = value12 - left3;
            value7 = (value13 < 0.0 ? -value13 : value13);
        }
        var value14: Float = value7 - 1.0;
        var propsDistance: Float = cast(inf1.props.distance, Float);
        var cx2_2: Float = cx2;
        var bdir2: Float = bdir;
        if (value14 < propsDistance) {
            propsDistance2 = value14;
        } else {
            propsDistance2 = propsDistance;
        }
        var blinkTcx: Int = Std.int(cx2_2 + bdir2 * propsDistance2);
        this.blinkTcx = blinkTcx;
        this._level.fx.chargeStarFree((this.blinkTcx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - 5.0, inf1.charge, 1282002);
        s.playChargeSfx(null, null);
        return;
    };
        s.dynOnAttackAnim = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf1.execAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf1.execAnimSpd, Float);
        }
        s.playReleaseSfx(null, null);
        return;
    };
        s.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 3569090); };
        s.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.cd._setS(-2143289344, 3.0, false);
        var dir3: Int = ((this.cx < this.blinkTcx ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir3) {
            this.onDirChange(dir3);
        }
        @:bypassAccessor this.dir = dir3;
        tool.OnionSkin.fromEntity(this, null, 16711680, 0.6, false);
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("dodge");
        var s1: OldSkill = super.createOldSkill(inf2.id, null);
        this.dodge = s1;
        this.dodgeInfos = inf2;
        s1.setTimers(inf2.charge, inf2.coolDown, inf2.lockAiAfter);
        s1.useSoundsFromMob(inf2);
        s1.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        s1.playChargeSfx(null, null);
        return;
    };
        s1.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        s1.playReleaseSfx(null, null);
        return;
    };
        s1.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 3569090); };
        s1.dynOnExecute = (inf) -> {
        var dir: Int;
        var dir2: Int;
        var left4: Int;
        var pf: Platform;
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            dir = this.dir;
        } else {
            var rtCenter = (this.cx + this.xr) * 24.0;
            dir = ((aTarget2.cx + aTarget2.xr) * 24.0 < rtCenter ? -1 : 1);
        }
        var dir4: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir4) {
            this.onDirChange(dir4);
        }
        @:bypassAccessor this.dir = dir4;
        {
            var aTarget3: Entity = this.aTarget;
            var value3 = cast(inf2.props.bump, Float) * -(aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var life: Int = this.life;
            if (life > 0) {
                var destroyed: Bool = this.destroyed;
                if (!destroyed) {
                    var value9 = (value3 > 0.0 ? 1 : -1);
                    var value15: Float;
                    var value10 = 0.5 + (this.dx + this.bdx + (value3 < 0.0 ? -value3 : value3)) * 5.0;
                    if (this.get_pf() == null) {
                        value15 = 0.0;
                    } else {
                        var value4 = this.cx + this.xr;
                        if (value9 == -1) {
                            left4 = this.get_pf().left;
                        } else {
                            pf = this.get_pf();
                            left4 = pf.left + pf.wid - 1 + 1;
                        }
                        var value16 = value4 - left4;
                        value15 = (value16 < 0.0 ? -value16 : value16);
                    }
                    if (value10 < value15) {
                        this.bump(value3, 0.0, true);
                    }
                }
            }
        }
        tool.OnionSkin.fromEntity(this, null, 16711680, 0.6, false);
        return;
    };
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return !this.cd.fastCheck.exists(-2143289344);
        }
        return false;
    }

    public function createSkull(sdir: Int): Void {
        var e: en.mob.Skull = new en.mob.Skull(this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        e.init();
        e.setNemesisTarget(this.aTarget);
        e.moveDir = sdir;
        var dir: Int = (sdir >= 0 ? 1 : -1);
        if (e.onDirChange != null && e.dir != dir) {
            e.onDirChange(dir);
        }
        @:bypassAccessor e.dir = dir;
        e.setPosPixel(this.book.x, this.book.y - 24.0);
        e.bump(sdir * 0.1, -(0.3 + Math.random() * 0.10000000000000003), null);
        e.floatLineY = (this.cy + this.yr) * 24.0 - 24.0 * (1.1 + Math.random() * 0.19999999999999996);
        e.unlockAi();
    }

    public override function inDetectArea(e: Entity): Bool {
        var value: Float;
        if (e == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (e == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = this.cx + this.xr - (e.cx + e.xr);
                var value4: Float;
                value4 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        return value <= (cast 15) * (this.affects[33].length > 0 ? 0.4 : 1.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "cast" && !super.aiLocked()) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
        if (!this.cd._hasSetF(-2134900736, 0.1 * this.cd.baseFps, false)) {
            this._level.fx.shooterOrb(this.get_shootX(), this.get_shootY(), 7819992);
        }
        if (this.cd.fastCheck.exists(-2143289344)) {
            this.spr.alpha = 0.5;
            if (!this.cd._hasSetF(-2132803584, 0.03 * this.cd.baseFps, false)) {
                tool.OnionSkin.fromEntity(this, null, 817080);
            }
        } else {
            if (super.isWalking() && !this.cd._hasSetF(-2130706432, 0.06 * this.cd.baseFps, false)) {
                tool.OnionSkin.fromEntity(this, null, 16348672);
            }
        }
        var bookLib: SpriteLib = this.book.lib;
        var sprGroupName: String = this.spr.groupName;
        var sprFrame: Int = this.spr.frame;
        if (sprGroupName != null && sprFrame >= 0 && bookLib.groups.exists(sprGroupName) && sprFrame < (bookLib.groups.get(sprGroupName) : LibGroup).frames.length) {
            this.book.set(null, this.spr.groupName, this.spr.frame);
        } else {
            ui.Console.ME.logError('DeathMage book has no frame ${this.spr.groupName}#${this.spr.frame}');
        }
        var book3: HSprite = this.book;
        var x2: Float = book3.x;
        var targetX: Float = this.cd.fastCheck.exists(-2136997888) ? this.book.x : (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.dir * 25 + Math.cos(pr.Game.ME.ftime * 0.11) * 7.0;
        book3.x = x2 + (targetX - this.book.x) * 0.07;
        var book4: HSprite = this.book;
        var y2: Float = book4.y;
        var targetY: Float = this.cd.fastCheck.exists(-2136997888) ? this.book.y : (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + Math.sin(pr.Game.ME.ftime * 0.17 + this.__uid) * 4.0;
        book4.y = y2 + (targetY - this.book.y) * 0.07;
        if (this.cd.fastCheck.exists(-2141192192)) {
            var book5: HSprite = this.book;
            var nx: Float = book5.x + Math.random() * (Std.random(2) * 2 - 1);
            book5.x = nx;
            var book6: HSprite = this.book;
            var ny: Float = book6.y + Math.random() * 2.0 * (Std.random(2) * 2 - 1);
            book6.y = ny;
        }
        var book7: HSprite = this.book;
        book7.scaleX = this.spr.scaleX;
        var book8: HSprite = this.book;
        book8.scaleY = this.spr.scaleY;
        var book9: HSprite = this.book;
        book9.rotation = this.spr.rotation;
    }

    public override function behaviourAi(): Void {
        var flag: Bool = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
        if (!flag) {
            return;
        }
        if (this.aTarget == null) {
            super.behaviour_platformPatrol();
        } else {
            var tr0_var361_2: Bool;
            if (this.atk.getTouchingAreaFor(this.aTarget) != null) {
                var aTarget2: Entity = this.aTarget;
                var flag2: Bool;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = this;
                var tr0_var13: Bool;
                if (Std.is(aTarget2, en.inter.Door) || Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var tr0_var9: level.LevelMap;
                    if (this._level == null) {
                        tr0_var9 = null;
                    } else {
                        tr0_var9 = this._level.map;
                    }
                    var tr0_eCx: Int = aTarget2.cx;
                    var tr0_eCy: Int = aTarget2.cy;
                    tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    tr0_var13 = false;
                }
                if (tr0_var13) {
                    tr0_var361_2 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, (null : Null<Int>));
                } else {
                    var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var tr0_var115: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var tr0_var126: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = tr0_var95;
                        var tr0_var29: Int = tr0_var106;
                        var tr0_var30: Int = tr0_var115;
                        var tr0_var31: Int = tr0_var126;
                        var tr0_var129: level.LevelMap;
                        if ((this : Entity)._level == null) {
                            tr0_var129 = null;
                        } else {
                            tr0_var129 = (this : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var tr0_var16: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr0_var16 = null;
                                } else {
                                    tr0_var16 = (this : Entity)._level.map;
                                }
                                if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                    if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                        if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                            var tr0_rtIndex = tr0_var106 - 1;
                                            tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            var tr0_var215: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr0_var215 = null;
                            } else {
                                tr0_var215 = (this : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                            if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var tr0_var41: level.LevelTypes.SpotFlags = tr0_var215.fastSpots[tr0_var220];
                                if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var tr0_var231: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                tr0_var231 = null;
                            } else {
                                tr0_var231 = (this : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var tr0_var35: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        tr0_var35 = null;
                                    } else {
                                        tr0_var35 = (this : Entity)._level.map;
                                    }
                                    if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                        if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                            if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                var tr0_rtIndex = tr0_var126 - 1;
                                                tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                var tr0_var322: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    tr0_var322 = null;
                                } else {
                                    tr0_var322 = (this : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var tr0_var332: level.LevelTypes.SpotFlags = tr0_var322.fastSpots[tr0_var327];
                                    if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var344: Int = tr0_var126 - tr0_var106;
                            var tr0_var345: Int = tr0_var115 - tr0_var95;
                            var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                            var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                            var tr0_var350: Bool = tr0_var347 > tr0_var349;
                            if (tr0_var350) {
                                tr0_var127 = tr0_var106;
                                tr0_var29 = tr0_var95;
                                tr0_var30 = tr0_var126;
                                tr0_var31 = tr0_var115;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var tr0_var353: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var tr0_var354: Int = tr0_var31 - tr0_var29;
                            var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                            var tr0_var356: Int = Math.floor(tr0_var356T);
                            var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var364: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var364 = null;
                                    } else {
                                        tr0_var364 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var397: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var397 = null;
                                            } else {
                                                tr0_var397 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                    if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                        var tr0_rtIndex = tr0_var362 - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        var tr0_var451: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var451 = null;
                                        } else {
                                            tr0_var451 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                        if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var tr0_var461: level.LevelTypes.SpotFlags = tr0_var451.fastSpots[tr0_var456];
                                            if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var471: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var471;
                                    if (tr0_var471 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            } else {
                                for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                    var tr0_var480: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        tr0_var480 = null;
                                    } else {
                                        tr0_var480 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var tr0_var516: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var516 = null;
                                            } else {
                                                tr0_var516 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                    if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        var tr0_var573: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            tr0_var573 = null;
                                        } else {
                                            tr0_var573 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                        if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var tr0_var584: level.LevelTypes.SpotFlags = tr0_var573.fastSpots[tr0_var578];
                                            if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var tr0_var594: Int = tr0_var360 - tr0_var356;
                                    tr0_var360 = tr0_var594;
                                    if (tr0_var594 < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += tr0_var353;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = tr0_var95;
                        var tr0_var599: Int = tr0_var106;
                        var tr0_var600: Int = tr0_var115;
                        var tr0_var601: Int = tr0_var126;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                            tr0_var361_2 = false;
                        } else {
                            var tr0_var605: Int = tr0_var126 - tr0_var106;
                            var tr0_var606: Int = tr0_var115 - tr0_var95;
                            var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                            var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                            var tr0_var611: Bool = tr0_var608 > tr0_var610;
                            if (tr0_var611) {
                                tr0_var598 = tr0_var106;
                                tr0_var599 = tr0_var95;
                                tr0_var600 = tr0_var126;
                                tr0_var601 = tr0_var115;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var tr0_var614: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var tr0_var615: Int = tr0_var601 - tr0_var599;
                            var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                            var tr0_var619: Int = Math.floor(tr0_var619T);
                            var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, tr0_var630)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var633: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var633;
                                    if (tr0_var633 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            } else {
                                for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var640, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var tr0_var643: Int = tr0_var623 - tr0_var619;
                                    tr0_var623 = tr0_var643;
                                    if (tr0_var643 < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += tr0_var614;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                var aTarget3: Entity = this.aTarget;
                var value: Float;
                if (aTarget3 == null) {
                    value = 99999.0;
                } else {
                    var value2: Float;
                    if (aTarget3 == null) {
                        value2 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var value3: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var value4: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                        value2 = value3 * value3 + value4 * value4;
                    }
                    value = Math.sqrt(value2);
                }
                if (cast(this.blinkInfos.props.range, Int) >= value) {
                    if (this.move.hasTarget()) {
                        this.move.stop();
                    }
                    var value5: Float;
                    var value6: Float;
                    var flag3: Bool;
                    var value7: Float;
                    var left: Int;
                    var flag4: Bool;
                    if (this.blink.isReady() && this.affects[9].length <= 0) {
                            this.blink.prepare(null);
                        } else {
                            if (this.dodge.isReady()) {
                                var aTarget = this.aTarget;
                                if (aTarget == null) {
                                    value5 = 99999.0;
                                } else {
                                    if (aTarget == null) {
                                        value6 = 99999.0;
                                    } else {
                                        var ctlHalf = 0.020833333333333332;
                                        var value8 = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                                        var value9 = this.cy + this.yr - ctlHalf * this.hei - (aTarget.cy + aTarget.yr - ctlHalf * aTarget.hei);
                                        value6 = value8 * value8 + value9 * value9;
                                    }
                                    value5 = Math.sqrt(value6);
                                }
                                flag3 = value5 <= cast(this.dodgeInfos.props.triggerDistance, Float);
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var aTarget6 = this.aTarget;
                    var dir = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                                if (super.get_pf() == null) {
                                    value7 = 0.0;
                                } else {
                                    var value10 = this.cx + this.xr;
                                    if (-dir == -1) {
                                        left = super.get_pf().left;
                                    } else {
                                        var pf2 = super.get_pf();
                                        left = pf2.left + pf2.wid - 1 + 1;
                                    }
                                    var value11 = value10 - left;
                                    value7 = (value11 < 0.0 ? -value11 : value11);
                                }
                                flag4 = value7 >= cast(this.dodgeInfos.props.triggerDistance, Float) - 1.0;
                            } else {
                                flag4 = false;
                            }
                            if (flag4 && super.lookAtDelayed(this.aTarget)) {
                                this.dodge.prepare(null);
                            }
                        }
                } else {
                    this.move.stop();
                }
            } else {
                if (super.lookAtDelayed(this.aTarget)) {
                    var value12: Float = this.cx - this.aTarget.cx;
                    var flag5: Bool;
                    if ((value12 < 0.0 ? -value12 : value12) >= 6.0) {
                        var aTarget4: Entity = this.aTarget;
                        var dir2: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                        var value13: Float;
                        if (super.get_pf() == null) {
                            value13 = 0.0;
                        } else {
                            var value14: Float = this.cx + this.xr;
                            var left2: Int;
                            if (dir2 == -1) {
                                left2 = super.get_pf().left;
                            } else {
                                var pf: Platform = super.get_pf();
                                left2 = pf.left + pf.wid - 1 + 1;
                            }
                            var value15: Float = value14 - left2;
                            value13 = (value15 < 0.0 ? -value15 : value15);
                        }
                        flag5 = value13 > 1.0;
                    } else {
                        flag5 = false;
                    }
                    if (flag5) {
                        var aTarget5: Entity = this.aTarget;
                        var move: tool.AutoMove = this.move;
                        move.goto(this.cx + (aTarget5 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget5.cx + aTarget5.xr) * 24.0 ? -1 : 1)), this.cy);
                    } else {
                        this.move.stop();
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-2143289344)) {
            super.disableRepellingForS(0.1, true);
            super.cancelVelocities();
            this.dx = (this.cx < this.blinkTcx ? 1 : -1) * cast(this.blinkInfos.props.speed, Float);
            if (this.cx == this.blinkTcx) {
                if (this.aTarget != null) {
                    super.lookAt(this.aTarget);
                }
                this.xr = 0.5;
                super.cancelVelocities();
                super.lockAiS(this.blinkInfos.lockAiAfter);
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._unsetK(-2143289344);
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.DeathMage.__eclids;
    }
}
