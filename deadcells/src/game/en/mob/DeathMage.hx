// This file has been completely decompiled.
package en.mob;

import tool.skill.OldSkill;
import level.LevelMap;
import level.Platform;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib;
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
        var lib: SpriteLib = Assets.lib.get("atlas/deathMage.atlas");
        super.initSprite(lib, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap(hxd.Res.atlas.deathMage0_n));
        this.spr.get_anim().registerStateAnim("dodge", 12, null, () -> this.cd.has("blinking"));
        this.spr.get_anim().registerStateAnim("stun", 11, null, () -> this.affects[8].length > 0 && this.getHighestAffectDurationS(8) > 0.15);
        this.spr.get_anim().registerStateAnim("fall", 10, null, function(): Bool {
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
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
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        var levelMap4: LevelMap;
        var levelMap: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
        var arg0Yr: Float;
        var levelMap2: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var levelMap3: LevelMap;
        var cx: Int;
        var cy: Int;
        if (this._level != null) {
            if (this._level == null) {
                levelMap4 = null;
            } else {
                levelMap4 = this._level.map;
            }
            if (levelMap4 != null) {
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap.hasColl(arg0Cx, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
            return this.cd.has("land");
        }
        return false;
    });
        this.spr.get_anim().registerStateAnim("walk", 1, null, function(): Bool {
        var levelMap: LevelMap;
        var levelMap4: LevelMap;
        var arg0Cx: Int;
        var belowCy: Int;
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
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                if (this._level == null) {
                    levelMap4 = null;
                } else {
                    levelMap4 = this._level.map;
                }
                arg0Cx = this.cx;
                belowCy = this.cy + 1;
                if ((levelMap4.hasColl(arg0Cx, belowCy)) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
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
        var lib2: SpriteLib = Assets.lib.get("atlas/deathMageBook.atlas");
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
        var hSprite: HSprite = new HSprite(lib2, "idle", n3);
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
        atk.canUse = () -> !this.cd.has("blinking");
        atk.addSurroundingCircle((cast 11) * 1.5);
        atk.canUseOn = (e) -> {
        var dir: Float = this.cx - e.cx;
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
        var toolCdInst: tool.Cooldown.ToolCdInst = cd2.fastCheck.get(cd2.key("bookShaking"));
        if (toolCdInst == null || !(frames < toolCdInst.frames) || !false) {
            if (frames <= 0.0 && toolCdInst != null) {
                if (toolCdInst != null) {
                    cd2.cdList.remove(toolCdInst);
                    toolCdInst.frames = 0.0;
                    cd2.fastCheck.remove(toolCdInst.k);
                }
            } else {
                if (toolCdInst != null) {
                    toolCdInst.frames = frames;
                } else {
                    cdInst = new tool.Cooldown.ToolCdInst(-2141192192, frames);
                    cd2.fastCheck.set(cd2.key("bookShaking"), cdInst);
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
        if (arg0Cd.has("chargeFx")) {
            flag = true;
        } else {
            var frames2: Float = Math.ffloor(value * 1000.0) / 1000.0;
            var toolCdInst: tool.Cooldown.ToolCdInst = arg0Cd.fastCheck.get(arg0Cd.key("chargeFx"));
            if (toolCdInst == null || !(frames2 < toolCdInst.frames) || !false) {
                if (frames2 <= 0.0 && toolCdInst != null) {
                    if (toolCdInst != null) {
                        arg0Cd.cdList.remove(toolCdInst);
                        toolCdInst.frames = 0.0;
                        arg0Cd.fastCheck.remove(toolCdInst.k);
                    }
                } else {
                    if (toolCdInst != null) {
                        toolCdInst.frames = frames2;
                    } else {
                        cdInst = new tool.Cooldown.ToolCdInst(987758592, frames2);
                        arg0Cd.fastCheck.set(arg0Cd.key("chargeFx"), cdInst);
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
        atk.dynOnExecute = (e) -> {
        var cdInst: tool.Cooldown.ToolCdInst;
        atk.playReleaseSfx(null, null);
        this.createSkull(this.dir);
        this.createSkull(-this.dir);
        this._level.fx.deathMageInvoke(this.book.x, this.book.y - 24.0, 3629000);
        this.cd.setF("bookLocked", 0.7 * this.cd.baseFps, false);
        return;
    };
        var inf3: Rows.MobSkillRow = super.getOldSkillInfos("blink");
        var s: OldSkill = super.createOldSkill(inf3.id, null);
        this.blink = s;
        this.blinkInfos = inf3;
        s.setTimers(inf3.charge, inf3.coolDown, null);
        s.useSoundsFromMob(inf3);
        s.dynOnChargeStart = () -> {
        var dir2: Int;
        var absDiff: Float;
        var left: Int;
        var pf: Platform;
        var absDiff2: Float;
        var cellX: Float;
        var left2: Int;
        var pf2: Platform;
        var value6: Float;
        var flag2: Bool;
        var absDiff3: Float;
        var left3: Int;
        var pf3: Platform;
        var propsDistance2: Float;
        var loop: AnimManager = this.spr.get_anim().play(inf3.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf3.chargeAnimSpd, Float);
        }
        var aTarget2: Entity = this.aTarget;
        if (aTarget2 == null) {
            dir2 = this.dir;
        } else {
            var xPx: Float = (this.cx + this.xr) * 24.0;
            dir2 = ((aTarget2.cx + aTarget2.xr) * 24.0 < xPx ? -1 : 1);
        }
        var bdir: Int = -dir2;
        if (this.get_pf() == null) {
            absDiff = 0.0;
        } else {
            var cellX: Float = this.cx + this.xr;
            if (bdir == -1) {
                left = this.get_pf().left;
            } else {
                pf = this.get_pf();
                left = pf.left + pf.wid - 1 + 1;
            }
            var diff: Float = cellX - left;
            absDiff = (diff < 0.0 ? -diff : diff);
        }
        var propsRange: Float = cast(inf3.props.range, Int);
        if (propsRange >= absDiff) {
            if (this.get_pf() == null) {
                absDiff2 = 0.0;
            } else {
                cellX = this.cx + this.xr;
                if (-bdir == -1) {
                    left2 = this.get_pf().left;
                } else {
                    pf2 = this.get_pf();
                    left2 = pf2.left + pf2.wid - 1 + 1;
                }
                var diff = cellX - left2;
                absDiff2 = (diff < 0.0 ? -diff : diff);
            }
            flag2 = absDiff2 >= cast(inf3.props.distance, Float);
        } else {
            flag2 = false;
        }
        if (flag2) {
            bdir *= -1;
        }
        var cx2: Int = this.cx;
        if (this.get_pf() == null) {
            absDiff3 = 0.0;
        } else {
            var cellX: Float = this.cx + this.xr;
            if (bdir == -1) {
                left3 = this.get_pf().left;
            } else {
                pf3 = this.get_pf();
                left3 = pf3.left + pf3.wid - 1 + 1;
            }
            var diff: Float = cellX - left3;
            absDiff3 = (diff < 0.0 ? -diff : diff);
        }
        var propsDistance3: Float = absDiff3 - 1.0;
        var propsDistance: Float = cast(inf3.props.distance, Float);
        var cx2_2: Float = cx2;
        var bdir2: Float = bdir;
        if (propsDistance3 < propsDistance) {
            propsDistance2 = propsDistance3;
        } else {
            propsDistance2 = propsDistance;
        }
        var blinkTcx: Int = Std.int(cx2_2 + bdir2 * propsDistance2);
        this.blinkTcx = blinkTcx;
        this._level.fx.chargeStarFree((this.blinkTcx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - 5.0, inf3.charge, 1282002);
        s.playChargeSfx(null, null);
        return;
    };
        s.dynOnAttackAnim = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf3.execAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf3.execAnimSpd, Float);
        }
        s.playReleaseSfx(null, null);
        return;
    };
        s.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 3569090); };
        s.dynOnExecute = function(_arg: Float) {
        var cdInst: tool.Cooldown.ToolCdInst;
        this.cd.setS("blinking", 3.0, false);
        var dir3: Int = ((this.cx < this.blinkTcx ? -1 : 1) >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir3) {
            this.onDirChange(dir3);
        }
        @:bypassAccessor this.dir = dir3;
        tool.OnionSkin.fromEntity(this, null, 16711680, 0.6, false);
    };
        var inf2: Rows.MobSkillRow = super.getOldSkillInfos("dodge");
        var s2: OldSkill = super.createOldSkill(inf2.id, null);
        this.dodge = s2;
        this.dodgeInfos = inf2;
        s2.setTimers(inf2.charge, inf2.coolDown, inf2.lockAiAfter);
        s2.useSoundsFromMob(inf2);
        s2.dynOnChargeStart = () -> {
        var loop: AnimManager = this.spr.get_anim().play(inf2.chargeAnim, null, null).loop(null);
        if (!loop.destroyed && loop.stack.length > 0) {
            loop.stack[loop.stack.length - 1].speed = cast(inf2.chargeAnimSpd, Float);
        }
        s2.playChargeSfx(null, null);
        return;
    };
        s2.dynOnAttackAnim = () -> {
        var play: AnimManager = this.spr.get_anim().play(inf2.execAnim, null, null);
        if (!play.destroyed && play.stack.length > 0) {
            play.stack[play.stack.length - 1].speed = cast(inf2.execAnimSpd, Float);
        }
        s2.playReleaseSfx(null, null);
        return;
    };
        s2.dynOnCharging = function(r): Void { this._level.fx.chargeCaster(this, r, 3569090); };
        s2.dynOnExecute = (inf) -> {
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
            var dx = cast(inf2.props.bump, Float) * -(aTarget3 == null ? this.dir : ((aTarget3.cx + aTarget3.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
            var life: Int = this.life;
            if (life > 0) {
                var destroyed: Bool = this.destroyed;
                if (!destroyed) {
                    var signDx = (dx > 0.0 ? 1 : -1);
                    var absDiff: Float;
                    var value10 = 0.5 + (this.dx + this.bdx + (dx < 0.0 ? -dx : dx)) * 5.0;
                    if (this.get_pf() == null) {
                        absDiff = 0.0;
                    } else {
                        var cellX = this.cx + this.xr;
                        if (signDx == -1) {
                            left4 = this.get_pf().left;
                        } else {
                            pf = this.get_pf();
                            left4 = pf.left + pf.wid - 1 + 1;
                        }
                        var diff = cellX - left4;
                        absDiff = (diff < 0.0 ? -diff : diff);
                    }
                    if (value10 < absDiff) {
                        this.bump(dx, 0.0, true);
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
            return !this.cd.has("blinking");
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
        var dist: Float;
        if (e == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (e == null) {
                distSq = 99999.0;
            } else {
                var dx: Float;
                dx = this.cx + this.xr - (e.cx + e.xr);
                var centerY: Float;
                centerY = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                distSq = dx * dx + centerY * centerY;
            }
            dist = Math.sqrt(distSq);
        }
        return dist <= (cast 15) * (this.affects[33].length > 0 ? 0.4 : 1.0);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            if (anim.stack[0].group == "cast" && !super.aiLocked()) {
                this.spr.get_anim().stopWithStateAnims();
            }
        }
        if (!this.cd.hasSetS("orbFx", 0.1, false)) {
            this._level.fx.shooterOrb(this.get_shootX(), this.get_shootY(), 7819992);
        }
        if (this.cd.has("blinking")) {
            this.spr.alpha = 0.5;
            if (!this.cd.hasSetS("blinkOnion", 0.03, false)) {
                tool.OnionSkin.fromEntity(this, null, 817080);
            }
        } else {
            if (super.isWalking() && !this.cd.hasSetS("mainOnion", 0.06, false)) {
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
        var targetX: Float = this.cd.has("bookLocked") ? this.book.x : (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0) + this.dir * 25 + Math.cos(pr.Game.ME.ftime * 0.11) * 7.0;
        book3.x = x2 + (targetX - this.book.x) * 0.07;
        var book4: HSprite = this.book;
        var y2: Float = book4.y;
        var targetY: Float = this.cd.has("bookLocked") ? this.book.y : (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0) + Math.sin(pr.Game.ME.ftime * 0.17 + this.__uid) * 4.0;
        book4.y = y2 + (targetY - this.book.y) * 0.07;
        if (this.cd.has("bookShaking")) {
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
                var hasColl: Bool;
                if (Std.is(aTarget2, en.inter.Door) || Std.is(aTarget2, en.active.EtheralDoorSocle)) {
                    var levelMap: level.LevelMap;
                    if (this._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = this._level.map;
                    }
                    var tr0_eCx: Int = aTarget2.cx;
                    var tr0_eCy: Int = aTarget2.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr0_var361_2 = super.sightCheckCase(aTarget2.cx - 1, aTarget2.cy, (null : Null<Int>)) || super.sightCheckCase(aTarget2.cx + 1, aTarget2.cy, (null : Null<Int>));
                } else {
                    var cx: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                    var centerCy: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                    var aTargetCx: Int = Std.int((aTarget2.cx + aTarget2.xr) * 24.0 / 24.0);
                    var aTargetCenterCy: Int = Std.int(((aTarget2.cy + aTarget2.yr) * 24.0 - aTarget2.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = cx;
                        var tr0_var29: Int = centerCy;
                        var tr0_var30: Int = aTargetCx;
                        var tr0_var31: Int = aTargetCenterCy;
                        var levelMap: level.LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap = null;
                        } else {
                            levelMap = (this : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) || levelMap.hasColl(cx, centerCy) && levelMap.collisions[cx + centerCy * levelMap.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                if (cx >= 0 && cx < levelMap.wid && centerCy >= 0 && centerCy < levelMap.hei) {
                                    if (levelMap.collisions[cx + centerCy * levelMap.wid] & 8 != 0) {
                                        if (levelMap.hasColl(cx, centerCy + 1)) {
                                            var tr0_rtIndex = centerCy - 1;
                                            tr0_var37 = cx >= 0 && cx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[cx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                            var levelMap: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = cx + centerCy * levelMap.wid;
                            if (cellIdx >= levelMap.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            var levelMap: level.LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap = null;
                            } else {
                                levelMap = (this : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(aTargetCx >= 0 && aTargetCx < levelMap.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap.hei) || levelMap.hasColl(aTargetCx, aTargetCenterCy) && levelMap.collisions[aTargetCx + aTargetCenterCy * levelMap.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    var levelMap: level.LevelMap;
                                    if ((this : Entity)._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = (this : Entity)._level.map;
                                    }
                                    if (aTargetCx >= 0 && aTargetCx < levelMap.wid && aTargetCenterCy >= 0 && aTargetCenterCy < levelMap.hei) {
                                        if (levelMap.collisions[aTargetCx + aTargetCenterCy * levelMap.wid] & 8 != 0) {
                                            if (levelMap.hasColl(aTargetCx, aTargetCenterCy + 1)) {
                                                var tr0_rtIndex = aTargetCenterCy - 1;
                                                tr0_var44 = aTargetCx >= 0 && aTargetCx < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[aTargetCx + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                var levelMap: level.LevelMap;
                                if ((this : Entity)._level == null) {
                                    levelMap = null;
                                } else {
                                    levelMap = (this : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = aTargetCx + aTargetCenterCy * levelMap.wid;
                                if (cellIdx >= levelMap.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                    if (fastSpot != null && (tr0_var324 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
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
                            var diff: Int = aTargetCenterCy - centerCy;
                            var diff2: Int = aTargetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = centerCy;
                                tr0_var29 = cx;
                                tr0_var30 = aTargetCenterCy;
                                tr0_var31 = aTargetCx;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var diff3: Int = tr0_var30 - tr0_var127;
                            var tr0_var354: Int;
                            var diff4: Int = tr0_var31 - tr0_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei ? levelMap.collisions[tr0_var49 + i * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[tr0_var49 + i * levelMap.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap.wid && i >= 0 && i < levelMap.hei) {
                                                if (levelMap.collisions[tr0_var49 + i * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[tr0_var49 + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = tr0_var49 + i * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr0_var453 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    var levelMap: level.LevelMap;
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap = null;
                                    } else {
                                        levelMap = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) || (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei ? levelMap.collisions[i + tr0_var49 * levelMap.wid] & 1 != 0 : true) && levelMap.collisions[i + tr0_var49 * levelMap.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            var levelMap: level.LevelMap;
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap = null;
                                            } else {
                                                levelMap = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap.wid && tr0_var49 >= 0 && tr0_var49 < levelMap.hei) {
                                                if (levelMap.collisions[i + tr0_var49 * levelMap.wid] & 8 != 0) {
                                                    if (levelMap.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap.hei && levelMap.collisions[i + (tr0_rtIndex) * levelMap.wid] & 512 != 0;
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
                                        var levelMap: level.LevelMap;
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap = null;
                                        } else {
                                            levelMap = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = i + tr0_var49 * levelMap.wid;
                                        if (cellIdx >= levelMap.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            var fastSpot: level.LevelTypes.SpotFlags = levelMap.fastSpots[cellIdx];
                                            if (fastSpot != null && (tr0_var575 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = cx;
                        var tr0_var599: Int = centerCy;
                        var tr0_var600: Int = aTargetCx;
                        var tr0_var601: Int = aTargetCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                        if (!(tr0_var61(cx, centerCy) && tr0_var61(aTargetCx, aTargetCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = aTargetCenterCy - centerCy;
                            var diff2: Int = aTargetCx - cx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = centerCy;
                                tr0_var599 = cx;
                                tr0_var600 = aTargetCenterCy;
                                tr0_var601 = aTargetCx;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var diff3: Int = tr0_var600 - tr0_var598;
                            var tr0_var615: Int;
                            var diff4: Int = tr0_var601 - tr0_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, i)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(i, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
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
                var dist: Float;
                if (aTarget3 == null) {
                    dist = 99999.0;
                } else {
                    var distSq: Float;
                    if (aTarget3 == null) {
                        distSq = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var dx: Float = this.cx + this.xr - (aTarget3.cx + aTarget3.xr);
                        var centerY: Float = this.cy + this.yr - ctlHalf * this.hei - (aTarget3.cy + aTarget3.yr - ctlHalf * aTarget3.hei);
                        distSq = dx * dx + centerY * centerY;
                    }
                    dist = Math.sqrt(distSq);
                }
                if (cast(this.blinkInfos.props.range, Int) >= dist) {
                    if (this.move.hasTarget()) {
                        this.move.stop();
                    }
                    var dist: Float;
                    var distSq: Float;
                    var flag3: Bool;
                    var absDiff: Float;
                    var left: Int;
                    var tooFar: Bool;
                    if (this.blink.isReady() && this.affects[9].length <= 0) {
                            this.blink.prepare(null);
                        } else {
                            if (this.dodge.isReady()) {
                                var aTarget = this.aTarget;
                                if (aTarget == null) {
                                    dist = 99999.0;
                                } else {
                                    if (aTarget == null) {
                                        distSq = 99999.0;
                                    } else {
                                        var ctlHalf = 0.020833333333333332;
                                        var dx = this.cx + this.xr - (aTarget.cx + aTarget.xr);
                                        var centerY = this.cy + this.yr - ctlHalf * this.hei - (aTarget.cy + aTarget.yr - ctlHalf * aTarget.hei);
                                        distSq = dx * dx + centerY * centerY;
                                    }
                                    dist = Math.sqrt(distSq);
                                }
                                flag3 = dist <= cast(this.dodgeInfos.props.triggerDistance, Float);
                            } else {
                                flag3 = false;
                            }
                            if (flag3) {
                                var aTarget6 = this.aTarget;
                    var dir = (aTarget6 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget6.cx + aTarget6.xr) * 24.0 ? -1 : 1));
                                if (super.get_pf() == null) {
                                    absDiff = 0.0;
                                } else {
                                    var cellX = this.cx + this.xr;
                                    if (-dir == -1) {
                                        left = super.get_pf().left;
                                    } else {
                                        var pf2 = super.get_pf();
                                        left = pf2.left + pf2.wid - 1 + 1;
                                    }
                                    var diff = cellX - left;
                                    absDiff = (diff < 0.0 ? -diff : diff);
                                }
                                tooFar = absDiff >= cast(this.dodgeInfos.props.triggerDistance, Float) - 1.0;
                            } else {
                                tooFar = false;
                            }
                            if (tooFar && super.lookAtDelayed(this.aTarget)) {
                                this.dodge.prepare(null);
                            }
                        }
                } else {
                    this.move.stop();
                }
            } else {
                if (super.lookAtDelayed(this.aTarget)) {
                    var dx: Float = this.cx - this.aTarget.cx;
                    var tooFar: Bool;
                    if ((dx < 0.0 ? -dx : dx) >= 6.0) {
                        var aTarget4: Entity = this.aTarget;
                        var dir2: Int = (aTarget4 == null ? this.dir : ((this.cx + this.xr) * 24.0 > (aTarget4.cx + aTarget4.xr) * 24.0 ? -1 : 1));
                        var absDiff: Float;
                        if (super.get_pf() == null) {
                            absDiff = 0.0;
                        } else {
                            var cellX: Float = this.cx + this.xr;
                            var left2: Int;
                            if (dir2 == -1) {
                                left2 = super.get_pf().left;
                            } else {
                                var pf: Platform = super.get_pf();
                                left2 = pf.left + pf.wid - 1 + 1;
                            }
                            var diff: Float = cellX - left2;
                            absDiff = (diff < 0.0 ? -diff : diff);
                        }
                        tooFar = absDiff > 1.0;
                    } else {
                        tooFar = false;
                    }
                    if (tooFar) {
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
        if (this.cd.has("blinking")) {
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
                cd2.unset("blinking");
                this.spr.get_anim().stopWithStateAnims();
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.DeathMage.__eclids;
    }
}
