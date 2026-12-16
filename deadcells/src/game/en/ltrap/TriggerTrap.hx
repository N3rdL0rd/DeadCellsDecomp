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
class TriggerTrap extends en.LevelTrap {
    public static var __eclids: Array<Int> = [11224, 41441, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.ltrap.TriggerTrap);

    public var ang: Float;
    public var bRadius: Float;
    public var isTemplateFlipped: Bool;
    public var triggered: Bool;
    public var hit: Bool;
    public var end: Bool;
    public var aVelocity: Float;
    public var aAcceleration: Float;
    public var damping: Float;
    public var globalAlpha: Float;
    public var startingAng: Float;
    public var endingAng: Float;
    public var directionPlacement: Int;
    public var ball: HSprite;
    public var chains: Array<HSprite>;

    public function new(lvl: pr.Level, x: Int, y: Int, isTemplateFlipped: Bool, dir: Int, radiusCase: Null<Int> = 4) {
        this.end = false;
        this.hit = false;
        this.triggered = false;
        super(lvl, x, y);
        this.bRadius = 21.6;
        this.radius = 24 * cast(radiusCase, Int);
        this.isTemplateFlipped = isTemplateFlipped;
        super.set_team(this._level.teamProp);
        this.damping = 0.95;
        this.directionPlacement = dir;
    }

    public override function init(): Void {
        super.init();
        if (this.isFromRightSide()) {
            this.ang = Math.PI;
            this.endingAng = Math.PI / 5.0;
        } else {
            this.ang = 0.0;
            this.endingAng = Math.PI - Math.PI / 5.0;
        }
        this.startingAng = this.ang;
        this.globalAlpha = 1.0;
    }

    public override function initGfx(): Void {
        var var8: Int;
        var var21: Int;
        var var72: Null<Int>;
        var var74: Null<Float>;
        var var76: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        var var92: Float;
        var eFrameData: FrameData;
        var realX2: Float;
        var realY2: Float;
        var realWid2: Float;
        var realHei2: Float;
        var var44: h2d.col.IPoint;
        var rawTileWidth: Float;
        var rawTileHeight: Float;
        var eRawTile: h2d.Tile;
        var eRawTile2: h2d.Tile;
        var eRawTile3: h2d.Tile;
        var var170: Float;
        super.initGfx();
        super.initSprite(Assets.gameElements, "fixation", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        var var57: Float = this.radius / Assets.gameElements.getTile("chain", 0, (null : libs.heaps.slib.TileFlipMode)).width;
        if (var57 > 0.0) {
            var8 = Std.int(var57 + 0.5);
            var21 = (var8 < var57 ? var8 + 1 : var8);
        } else {
            if (var57 < 0.0) {
                var8 = Std.int(var57 - 0.5);
                var21 = (var8 < var57 ? var8 + 1 : var8);
            } else {
                var21 = 0;
            }
        }
        var var24: Array<HSprite> = ([] : Array<HSprite>);
        if (var21 > 0) {
            var24[var21 - 1] = cast null;
        }
        this.chains = var24;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            var72 = 0;
            var74 = cast 0;
            var76 = 0.5;
            if (var76 == null) {
                var76 = 0.0;
            }
            if (var74 == null) {
                var74 = 0.0;
            }
            if (var72 == null) {
                var72 = 0;
            }
            e = new HSprite(Assets.gameElements, "chain", var72, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var74, Float);
            ePivot.centerFactorY = cast(var76, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            var92 = this.radius / this.chains.length;
            if (!e.destroyed && e.lib != null && e.groupName != null && e.frameData != null) {
                eFrameData = e.frameData;
                e.rawTile.setPosition(eFrameData.x, eFrameData.y);
                e.rawTile.setSize(eFrameData.wid, eFrameData.hei);
                realX2 = eFrameData.realX;
                realY2 = eFrameData.realY;
                realWid2 = eFrameData.realWid;
                realHei2 = eFrameData.realHei;
                var44 = new h2d.col.IPoint();
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var44.x = -Std.int(e.pivot.coordX + realX2);
                    var44.y = -Std.int(e.pivot.coordY + realY2);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var44.x = -Std.int(realWid2 * e.pivot.centerFactorX + realX2);
                        var44.y = -Std.int(realHei2 * e.pivot.centerFactorY + realY2);
                    }
                }
            } else {
                rawTileWidth = e.rawTile.width;
                rawTileHeight = e.rawTile.height;
                var44 = new h2d.col.IPoint();
                if (!e.pivot.isUndefined && !e.pivot.usingFactor) {
                    var44.x = -Std.int(e.pivot.coordX);
                    var44.y = -Std.int(e.pivot.coordY);
                } else {
                    if (!e.pivot.isUndefined && e.pivot.usingFactor) {
                        var44.x = -Std.int(rawTileWidth * e.pivot.centerFactorX);
                        var44.y = -Std.int(rawTileHeight * e.pivot.centerFactorY);
                    }
                }
            }
            eRawTile = e.rawTile;
            e.rawTile.dx = var44.x;
            eRawTile2 = e.rawTile;
            e.rawTile.dy = var44.y;
            eRawTile3 = e.rawTile;
            var170 = var92 / e.rawTile.width;
            e.posChanged = true;
            e.scaleX = var170;
            e.posChanged = true;
            e.scaleY = var170;
            this._level.scroller.addChildAt(e, this.curLayer);
            this.chains[i] = e;
        }
        var var177: Null<Int> = 0;
        var var179: Null<Float> = 0.5;
        var var181: Null<Float> = 0.5;
        if (var181 == null) {
            var181 = 0.0;
        }
        if (var179 == null) {
            var179 = 0.0;
        }
        if (var177 == null) {
            var177 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "rondin", var177, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var179, Float);
        pivot2.centerFactorY = cast(var181, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.ball = hSprite;
        if (!this.isTemplateFlipped) {
            var ball2: HSprite = this.ball;
            ball2.posChanged = true;
            ball2.scaleX = -1.2;
            ball2.posChanged = true;
            ball2.scaleY = -1.2;
        } else {
            var ball3: HSprite = this.ball;
            ball3.posChanged = true;
            ball3.scaleX = 1.2;
            ball3.posChanged = true;
            ball3.scaleY = 1.2;
        }
        this._level.scroller.addChildAt(this.ball, this.curLayer);
        this._level.scroller.over(this.spr);
    }

    public function isFromRightSide(): Bool {
        if (this.isTemplateFlipped && this.directionPlacement > 0) {
            return true;
        }
        return !this.isTemplateFlipped && this.directionPlacement < 0;
    }

    public function trigger(): Void {
        var cdInst: tool.Cooldown.CdInst;
        this.triggered = true;
        var cd2: tool.Cooldown = this.cd;
        var var31: Float = Math.ffloor(0.32 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(924844032);
        if (get2 == null || !(var31 < get2.frames) || !false) {
            if (var31 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var31;
                } else {
                    cdInst = new tool.Cooldown.CdInst(924844032, var31);
                    cd2.fastCheck.set(924844032, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this._level.fx.triggerTrapSparks((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius);
        this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/env/trap_log.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var var8: (Void -> Float);
        var var10: ((Float) -> Void);
        super.onCooldownEnd(k, subIndex);
        if (k == "triggerCD") {
            var tw2: Tweenie = this.tw;
            var var7: (Void -> Dynamic) = () -> this.ang;
            if (var7 == null) {
                var8 = null;
            } else {
                var8 = () -> cast(var7(), Float);
            }
            var var9: ((Dynamic) -> Void) = (_setV) -> this.ang = cast(_setV, Float);
            var10 = var9;
            var _tween: Tween = tw2.create_(var8, var10, null, this.endingAng, TType.TBurnIn, 0.5 * 1000.0);
            var tween: Tween = _tween;
            _tween.onUpdateT = function(t: Float) {
        if (this.triggered && t > 0.7) {
            this.triggered = false;
        }
    };
            _tween.onEnd = function() {
        var e: HSprite;
        this.end = true;
        this.setDepth(Const.DP_ROOM_MAIN_BACK);
        this._level.scroller.addChildAt(this.ball, this.curLayer);
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            e = this.chains[i];
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
        }
    };
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.ball != null) {
            this.ball.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.chains != null) {
            for (s in this.chains) {
                s.set_visible(!this.isOutOfGame && this.visible);
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var ball2: HSprite = this.ball;
        if (ball2 != null && ball2.parent != null) {
            ball2.parent.removeChild(ball2);
        }
        for (e in this.chains) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var e: tool.Team.TeamIterator;
        var var63: tool.Team;
        var e1: Entity;
        var var72: Float;
        var var86: Float;
        var var92: Float;
        var var100: Float;
        var var107: Float;
        var e1Cd: tool.Cooldown;
        var var114: Float;
        var var20: Bool;
        var var119: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var133: Bool;
        var hero: en.Hero;
        var var30: Array<Float>;
        var var151: Float;
        var var154: Float;
        var var159: Float;
        var var16: Float;
        var var186: Float;
        var var189: Float;
        var var204: Float;
        var var210: Float;
        var a: tool.atk.AttackData;
        var dir: Int;
        var cd2: tool.Cooldown;
        var var248: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var mob: en.Mob;
        var var276: Array<Float>;
        var var288: Float;
        var var291: Float;
        var var298: Float;
        var var328: Float;
        var var331: Float;
        var var346: Float;
        var var352: Float;
        var cd3: tool.Cooldown;
        var var412: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.triggered && !this.isBallInCollision()) {
            var anyHit: Bool = false;
            if (this._team == null) {
                e = null;
            } else {
                var63 = this._team;
                e = var63.opponentsIterator.reset(var63);
            }
            while (e.hasNext()) {
                e1 = e.next();
                var72 = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
                var86 = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
                var92 = (e1.cx + e1.xr) * 24.0;
                var100 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                var107 = Math.sqrt((var92 - var72) * (var92 - var72) + (var100 - var86) * (var100 - var86));
                if (this.bRadius + e1.radius >= var107) {
                    e1Cd = e1.cd;
                    var114 = (cast 1) * e1.cd.baseFps;
                    if (e1Cd.fastCheck.exists(926941184)) {
                        var20 = true;
                    } else {
                        var119 = Math.ffloor(var114 * 1000.0) / 1000.0;
                        get2 = e1Cd.fastCheck.get(926941184);
                        if (get2 == null || !(var119 < get2.frames) || !false) {
                            if (var119 <= 0.0 && get2 != null) {
                                if (get2 != null) {
                                    e1Cd.cdList.remove(get2);
                                    get2.frames = 0.0;
                                    e1Cd.fastCheck.remove(get2.k);
                                }
                            } else {
                                if (get2 != null) {
                                    get2.frames = var119;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(926941184, var119);
                                    e1Cd.fastCheck.set(926941184, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var20 = false;
                    }
                    var133 = !var20;
                } else {
                    var133 = false;
                }
                if (var133) {
                    if (Std.is(e1, en.Hero)) {
                        hero = this._level.game.hero;
                        var30 = [15.0];
                        if (var30.length == 1) {
                            if (Cdb.NO_RANDOM) {
                                var151 = var30[0];
                            } else {
                                var154 = var30[0];
                                if (null == null) {
                                    var159 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var16 = null.seed;
                                    var16 = null.seed * 16807.0;
                                    var16 %= 2147483647.0;
                                    null.seed = var16;
                                    var159 = 0.9 + ((Std.int(var16) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var16 = var154 * var159;
                                if (Type.typeof(var30[0]) == Type.ValueType.TInt) {
                                    var186 = Std.int((var16 > 0.0 ? var16 + 0.5 : (var16 < 0.0 ? var16 - 0.5 : 0.0)));
                                } else {
                                    var186 = var16;
                                }
                                var151 = var186;
                            }
                        } else {
                            if (null == null) {
                                var189 = var30[0];
                                var151 = var189 + Math.random() * (var30[1] - var189);
                            } else {
                                var204 = var30[0];
                                var210 = (null.seed * 16807.0) % 2147483647.0;
                                null.seed = var210;
                                var151 = var204 + ((Std.int(var210) & 1073741823) : Int) % 10007 / 10007.0 * (var30[1] - var204);
                            }
                        }
                        a = tool.atk.AttackUtils.createFromMob(this, var151, null);
                        a.addTag(19);
                        tool.atk.AttackUtils.hit(a, hero);
                        if (a.isSuccess()) {
                            dir = (this.isFromRightSide() ? -1 : 1);
                            this.hitFx();
                            hero.cancelVelocities();
                            hero.cancelMainSkills(null);
                            hero.setAffectS(8, 0.15);
                            hero.bump(-dir * (cast 3), -0.25, null);
                            Boot.ME.slowMo(0.4, 0.3, null, null);
                            cd2 = this.cd;
                            var248 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                            get3 = cd2.fastCheck.get(931135488);
                            if (get3 == null || !(var248 < get3.frames) || !false) {
                                if (var248 <= 0.0 && get3 != null) {
                                    if (get3 != null) {
                                        cd2.cdList.remove(get3);
                                        get3.frames = 0.0;
                                        cd2.fastCheck.remove(get3.k);
                                    }
                                } else {
                                    if (get3 != null) {
                                        get3.frames = var248;
                                    } else {
                                        cdInst2 = new tool.Cooldown.CdInst(931135488, var248);
                                        cd2.fastCheck.set(931135488, cdInst2);
                                        cd2.cdList.push(cdInst2);
                                    }
                                }
                            }
                            anyHit = true;
                        }
                    } else {
                        if (Std.is(e1, en.Mob)) {
                            mob = (cast e1 : en.Mob);
                            var276 = [30.0];
                            if (var276.length == 1) {
                                if (Cdb.NO_RANDOM) {
                                    var288 = var276[0];
                                } else {
                                    var291 = var276[0];
                                    if (null == null) {
                                        var298 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var16 = null.seed;
                                        var16 = null.seed * 16807.0;
                                        var16 %= 2147483647.0;
                                        null.seed = var16;
                                        var298 = 0.9 + ((Std.int(var16) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var16 = var291 * var298;
                                    if (Type.typeof(var276[0]) == Type.ValueType.TInt) {
                                        var328 = Std.int((var16 > 0.0 ? var16 + 0.5 : (var16 < 0.0 ? var16 - 0.5 : 0.0)));
                                    } else {
                                        var328 = var16;
                                    }
                                    var288 = var328;
                                }
                            } else {
                                if (null == null) {
                                    var331 = var276[0];
                                    var288 = var331 + Math.random() * (var276[1] - var331);
                                } else {
                                    var346 = var276[0];
                                    var352 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var352;
                                    var288 = var346 + ((Std.int(var352) & 1073741823) : Int) % 10007 / 10007.0 * (var276[1] - var346);
                                }
                            }
                            a = tool.atk.AttackUtils.createFromHero(this, var288, Std.int((mob.brutalityTier + mob.survivalTier + mob.tacticTier) / 3.0));
                            tool.atk.AttackUtils.hit(a, mob);
                            if (a.isSuccess()) {
                                Achievements.setAchievement(EAchievement.FEAT_PENDULO_TRAP_KILL);
                                dir = (this.isFromRightSide() ? -1 : 1);
                                this.hitFx();
                                mob.cancelVelocities();
                                mob.setAffectS(17, 3.0);
                                mob.setAffectS(65, 5.0);
                                mob.setAffectS(104, 0.66, cast 10, null);
                                mob.setAffectS(8, 0.5);
                                mob.bump(-dir * (cast 3), -0.25, null);
                                cd3 = this.cd;
                                var412 = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
                                get4 = cd3.fastCheck.get(931135488);
                                if (get4 == null || !(var412 < get4.frames) || !false) {
                                    if (var412 <= 0.0 && get4 != null) {
                                        if (get4 != null) {
                                            cd3.cdList.remove(get4);
                                            get4.frames = 0.0;
                                            cd3.fastCheck.remove(get4.k);
                                        }
                                    } else {
                                        if (get4 != null) {
                                            get4.frames = var412;
                                        } else {
                                            cdInst3 = new tool.Cooldown.CdInst(931135488, var412);
                                            cd3.fastCheck.set(931135488, cdInst3);
                                            cd3.cdList.push(cdInst3);
                                        }
                                    }
                                }
                                anyHit = true;
                            }
                        }
                    }
                }
            }
            if (anyHit) {
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/env/trap_log_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, null, null, null);
            }
        }
    }

    public function isBallInCollision(): Bool {
        var var46: Int;
        var map2: LevelMap = this._level.map;
        var var24: Int = Std.int(((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius) * 0.041666666666666664);
        var var40: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius) * 0.041666666666666664);
        if (var24 >= 0 && var24 < map2.wid && var40 >= 0 && var40 < map2.hei) {
            var46 = map2.collisions[var24 + var40 * map2.wid];
        } else {
            return true;
        }
        return var46 & 1 != 0;
    }

    public function hitFx(): Void {
        var var7: (Void -> Float);
        var var9: ((Float) -> Void);
        var var22: Bool;
        var var64: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var ball2: HSprite;
        var pivot2: SpritePivot;
        var lib3: SpriteLib;
        var groupName2: String;
        var var37: LibGroup;
        var lib2: SpriteLib;
        var groupName3: String;
        var var105: LibGroup;
        var var42: FrameData;
        if (!this.hit) {
            var dir: Int = (this.isFromRightSide() ? -1 : 1);
            var tw2: Tweenie = this.tw;
            var var6: (Void -> Dynamic) = () -> this.globalAlpha;
            if (var6 == null) {
                var7 = null;
            } else {
                var7 = () -> cast(var6(), Float);
            }
            var var8: ((Dynamic) -> Void) = (_setV) -> this.globalAlpha = cast(_setV, Float);
            var9 = var8;
            var _tween: Tween = tw2.create_(var7, var9, null, 0.0, TType.TBurn, 0.5 * 1000.0);
            var twAlpha: Tween = _tween;
            _tween.onEnd = () -> this.destroy();
            this.hit = true;
            var cd2: tool.Cooldown = this.cd;
            var var59: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(929038336)) {
                var22 = true;
            } else {
                var64 = Math.ffloor(var59 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(929038336);
                if (get2 == null || !(var64 < get2.frames) || !false) {
                    if (var64 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var64;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(929038336, var64);
                            cd2.fastCheck.set(929038336, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var22 = false;
            }
            if (!var22) {
                ball2 = this.ball;
                if (null != null) {
                    if (null.pages == null || null.pages.length == 0) {
                        throw "sprite sheet has no backing texture, please generate one";
                    }
                    if (ball2.allocated && ball2.lib != null) {
                        ball2.lib.removeChild(ball2);
                    }
                    ball2.lib = null;
                    if (ball2.allocated) {
                        ball2.lib.addChild(ball2);
                    }
                    if (ball2.pivot.isUndefined) {
                        pivot2 = ball2.pivot;
                        pivot2.centerFactorX = ball2.lib.defaultCenterX;
                        pivot2.centerFactorY = ball2.lib.defaultCenterY;
                        pivot2.usingFactor = true;
                        pivot2.isUndefined = false;
                    }
                }
                if (ball2.groupName != "rondinBroken") {
                    ball2.groupName = "rondinBroken";
                }
                if (!ball2.destroyed && ball2.lib != null && ball2.groupName != null) {
                    lib3 = ball2.lib;
                    groupName2 = ball2.groupName;
                    if (groupName2 == null) {
                        var37 = lib3.currentGroup;
                    } else {
                        var37 = lib3.groups.get(groupName2);
                    }
                    ball2.group = var37;
                    lib2 = ball2.lib;
                    groupName3 = ball2.groupName;
                    if (groupName3 == null) {
                        var105 = lib2.currentGroup;
                    } else {
                        var105 = lib2.groups.get(groupName3);
                    }
                    if (var105 == null) {
                        var42 = null;
                    } else {
                        var42 = var105.frames[0];
                    }
                    ball2.frameData = var42;
                    if (ball2.frameData == null) {
                        throw 'Unknown frame: ${ball2.groupName}(${0})';
                    }
                    if (ball2.rawTile == null) {
                        ball2.rawTile = ball2.lib.pages[ball2.frameData.page].clone();
                    } else {
                        ball2.rawTile.setTexture(ball2.lib.pages[ball2.frameData.page].innerTex);
                    }
                    if (ball2.lastPage != ball2.frameData.page && ball2.onPageChange != null) {
                        ball2.onPageChange();
                    }
                    ball2.lastPage = ball2.frameData.page;
                    ball2.setFrame(0);
                } else {
                    ball2.setEmptyTexture();
                }
            }
            this._level.fx.wood((this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius - dir * 36, (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius, 100, dir);
        }
    }

    public override function postUpdate(): Void {
        var e: HSprite;
        var var34: Float;
        var var46: Float;
        var var58: Float;
        var var68: Float;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.x = (this.cx + this.xr) * 24.0;
        spr2.posChanged = true;
        spr2.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        if (this.hit) {
            this.updateGlobalAlpha();
        }
        if (this.end) {
            this.updatePendulumState();
        }
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            e = this.chains[i];
            var34 = this.cx + this.xr;
            var46 = Math.cos(this.ang) * i * this.radius / this.chains.length;
            e.posChanged = true;
            e.x = var34 * 24.0 + var46;
            var58 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var68 = Math.sin(this.ang) * i * this.radius / this.chains.length;
            e.posChanged = true;
            e.y = var58 + var68;
            e.posChanged = true;
            e.rotation = this.ang;
        }
        var ball2: HSprite = this.ball;
        var var84: Float = (this.cx + this.xr) * 24.0 + Math.cos(this.ang) * this.radius;
        ball2.posChanged = true;
        ball2.x = var84;
        var ball3: HSprite = this.ball;
        var var101: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 + Math.sin(this.ang) * this.radius;
        ball3.posChanged = true;
        ball3.y = var101;
    }

    public function updateGlobalAlpha(): Void {
        var e: HSprite;
        this.ball.alpha = this.globalAlpha;
        this.spr.alpha = this.globalAlpha;
        var chainsLength: Int = this.chains.length;
        for (i in 0...chainsLength) {
            e = this.chains[i];
            e.alpha = this.globalAlpha;
        }
    }

    public function updatePendulumState(): Void {
        this.aAcceleration = this.gravity / (this.radius / 24.0) * Math.cos(this.ang);
        this.aVelocity += this.aAcceleration;
        this.ang += this.aVelocity;
        this.aVelocity *= this.damping;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.TriggerTrap.__eclids;
    }

    public override function getCLID(): Int {
        return en.ltrap.TriggerTrap.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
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
        var bRadius2: Float = this.bRadius;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), bRadius2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, bRadius2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var58: Int = (this.isTemplateFlipped ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out4.b);
        var pos2: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos2 + 1;
        b2[pos2] = var58;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("ang");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("bRadius");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("isTemplateFlipped");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.ltrap.TriggerTrap.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.triggered = false;
        this.hit = false;
        this.end = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.ang = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.bRadius = float2;
        this.isTemplateFlipped = __ctx.input.get(__ctx.inPos++) != 0;
    }
}
