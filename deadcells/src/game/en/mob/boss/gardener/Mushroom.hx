// This file has been completely decompiled.
package en.mob.boss.gardener;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class Mushroom extends en.Interactive {
    public static var __eclids: Array<Int> = [6950, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.gardener.Mushroom);

    public var coll: en.mob.boss.GardenerBoss;
    public var gardenerBoss: en.mob.boss.GardenerBoss;
    public var inf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var inWall: Bool;
    public var unKillable: Bool;
    public var excited: Bool;
    public var willBeThrown: Bool;
    public var thrown: Bool;
    public var killCounter: Int;
    public var duration: Float;
    public var damage: Float;
    public var mobDamage: Float;
    public var range: Float;
    public var breachBonus: Float;
    public var forceX: Float;
    public var forceY: Float;
    public var rotationSpeed: Float;
    public var minTimeAfterHit: Float;
    public var minTimeAfterWallBounce: Float;
    public var _teamMush: String;
    public var sideOfTheRoom: Int;
    public var bumpForce: Float;

    public function new(level_: pr.Level, cx: Int, cy: Int, coll: en.mob.boss.GardenerBoss, _sideOfTheRoom: Null<Int> = 0) {
        this.bumpForce = -1.18;
        this.sideOfTheRoom = 0;
        this._teamMush = "mob";
        this.thrown = false;
        this.willBeThrown = false;
        this.excited = false;
        this.unKillable = false;
        super(level_, cx, cy);
        this.coll = coll;
        this.sideOfTheRoom = cast(_sideOfTheRoom, Int);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "createMushroom") {
            this.createMushroom();
        }
    }

    public function createMushroom(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_mushroom_popUp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.spr.get_anim().resumeCurrentAnim();
        this.spr.get_anim().unsuspend();
        var cd2: tool.Cooldown = this.cd;
        var var58: Float = Math.ffloor(0.9 / this.coll.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1749024768);
        if (get2 == null || var58 >= get2.frames || !false) {
            if (var58 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var58;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1749024768, var58);
                    cd2.fastCheck.set(1749024768, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var84: Float = Math.ffloor(0.9 / this.coll.currentSpeed * this.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(1751121920);
        if (get3 == null || var84 >= get3.frames || !false) {
            if (var84 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    cd3.cdList.remove(get3);
                    get3.frames = 0.0;
                    cd3.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var84;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1751121920, var84);
                    cd3.fastCheck.set(1751121920, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        this.spr.get_anim().play("appear", null, null);
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            anim.stack[anim.stack.length - 1].speed = this.coll.currentSpeed;
        }
        this.updateColorTeam();
        if (this.sideOfTheRoom != 0) {
            var var125: Int = (this.sideOfTheRoom >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var125) {
                this.onDirChange(var125);
            }
            this.dir = var125;
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX = this.sideOfTheRoom;
        }
    }

    public override function init(): Void {
        var var83: Float;
        var typeof2: Type.ValueType;
        var var41: String;
        var var30: Array<Float>;
        var var99: Float;
        var var34: Float;
        var var109: Float;
        var var121: Float;
        var var134: Float;
        var var152: Float;
        var var168: Float;
        var var176: Float;
        var var206: Float;
        var typeof3: Type.ValueType;
        var var332: String;
        var var217: Array<Float>;
        var var230: Float;
        var var239: Float;
        var var244: Float;
        var var256: Float;
        var var271: Float;
        var var289: Float;
        var var305: Float;
        var var313: Float;
        var var46: LevelMap;
        var var386: LevelMap;
        super.init();
        this.gardenerBoss = (pr.Level.inlineL41(this._level.entitiesByClass, 65130) : Array<Dynamic>)[0];
        if (this.coll != null) {
            this.inf = this.coll.getOldSkillInfos("mushroom");
            super.set_team(this.coll._team);
            this.killCounter = Std.int(cast(this.inf.props.duration, Float) * 30.0);
            this.radius = this.inf.radius * 24.0;
            var var69: Float = cast(this.inf.props.life, Float) * 9999.0;
            this.life = Std.int(var69);
            this.maxLife = Std.int(cast(this.inf.props.life, Float) * 9999.0);
            this.duration = cast(this.inf.props.duration, Float);
            var infPower: Dynamic = this.inf.power;
            if (infPower == null) {
                var83 = 0.0;
            } else {
                typeof2 = Type.typeof(infPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        var83 = cast(infPower, Float);
                    case TBool:
                        var83 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var27):
                        if (var27 != hl.types.ArrayBase) {
                            if (var27 != String) {
                                var83 = 0.0;
                            } else {
                                if (infPower == null) {
                                    var41 = null;
                                } else {
                                    var41 = Std.string(infPower);
                                }
                                var83 = cast(Std.parseInt("0x" + var41.substr(1, 999)), Int);
                            }
                        } else {
                            var30 = infPower;
                            if (var30.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var99 = var30[0];
                                    if (null == null) {
                                        var34 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var109 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var109;
                                        var34 = 0.9 + ((Std.int(var109) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var121 = var99 * var34;
                                    if (Type.typeof(var30[0]) == Type.ValueType.TInt) {
                                        var134 = Std.int((var121 > 0.0 ? var121 + 0.5 : (var121 < 0.0 ? var121 - 0.5 : 0.0)));
                                    } else {
                                        var134 = var121;
                                    }
                                    var83 = var134;
                                } else {
                                    var83 = var30[0];
                                }
                            } else {
                                if (false) {
                                    var83 = (var30[0] + var30[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var152 = var30[0];
                                        var83 = var152 + Math.random() * (var30[1] - var152);
                                    } else {
                                        var168 = var30[0];
                                        var176 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var176;
                                        var83 = var168 + ((Std.int(var176) & 1073741823) : Int) % 10007 / 10007.0 * (var30[1] - var168);
                                    }
                                }
                            }
                        }
                    default:
                        var83 = 0.0;
                }
            }
            this.damage = var83;
            var infPower2: Dynamic = this.inf.power;
            if (infPower2 == null) {
                var206 = 0.0;
            } else {
                typeof3 = Type.typeof(infPower2);
                switch (typeof3) {
                    case TInt, TFloat:
                        var206 = cast(infPower2, Float);
                    case TBool:
                        var206 = (cast(infPower2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var213):
                        if (var213 != hl.types.ArrayBase) {
                            if (var213 != String) {
                                var206 = 0.0;
                            } else {
                                if (infPower2 == null) {
                                    var332 = null;
                                } else {
                                    var332 = Std.string(infPower2);
                                }
                                var206 = cast(Std.parseInt("0x" + var332.substr(1, 999)), Int);
                            }
                        } else {
                            var217 = infPower2;
                            if (var217.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var230 = var217[0];
                                    if (null == null) {
                                        var239 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var244 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var244;
                                        var239 = 0.9 + ((Std.int(var244) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var256 = var230 * var239;
                                    if (Type.typeof(var217[0]) == Type.ValueType.TInt) {
                                        var271 = Std.int((var256 > 0.0 ? var256 + 0.5 : (var256 < 0.0 ? var256 - 0.5 : 0.0)));
                                    } else {
                                        var271 = var256;
                                    }
                                    var206 = var271;
                                } else {
                                    var206 = var217[0];
                                }
                            } else {
                                if (false) {
                                    var206 = (var217[0] + var217[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var289 = var217[0];
                                        var206 = var289 + Math.random() * (var217[1] - var289);
                                    } else {
                                        var305 = var217[0];
                                        var313 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var313;
                                        var206 = var305 + ((Std.int(var313) & 1073741823) : Int) % 10007 / 10007.0 * (var217[1] - var305);
                                    }
                                }
                            }
                        }
                    default:
                        var206 = 0.0;
                }
            }
            this.mobDamage = var206;
            this.range = this.inf.radius / 2.0;
            this.breachBonus = this.inf.breachResistance;
            this.forceX = cast(this.inf.props.x, Float);
            this.forceY = cast(this.inf.props.y, Float);
            this.rotationSpeed = Math.PI * cast(this.inf.props.ang, Float);
            this.minTimeAfterHit = cast(this.inf.props.triggerDelay, Float);
            this.minTimeAfterWallBounce = cast(this.inf.props.triggerDelay2, Float);
        } else {
            this.killCounter = 99999;
            this.unKillable = true;
            if (this._level == null) {
                var46 = null;
            } else {
                var46 = this._level.map;
            }
            this.cy = var46.getGroundY(this.cx, this.cy);
        }
        this._teamMush = "mob";
        this.hasGravity = false;
        this.baseWeight = 0.0;
        super.set_targetable(true);
        this.hei = this.radius * 2.0;
        this.frict = 1.0;
        if (this._level == null) {
            var386 = null;
        } else {
            var386 = this._level.map;
        }
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        this.inWall = cx2 < 0 || cx2 >= var386.wid || cy2 < 0 || cy2 >= var386.hei || var386.collisions[cx2 + cy2 * var386.wid] & 1 != 0;
        this.collisionMode = CollisionMode.None;
    }

    public override function initGfx(): Void {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var34: LevelMap;
        super.initGfx();
        var cd2: tool.Cooldown = this.cd;
        var var40: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1749024768);
        if (get2 == null || var40 >= get2.frames || !false) {
            if (var40 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var40;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1749024768, var40);
                    cd2.fastCheck.set(1749024768, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var cd3: tool.Cooldown = this.cd;
        var var60: Float = Math.ffloor(this.cd.baseFps * 1000.0) / 1000.0;
        var get4: tool.Cooldown.CdInst = cd3.fastCheck.get(1751121920);
        if (get4 == null || var60 >= get4.frames || !false) {
            if (var60 <= 0.0 && get4 != null) {
                if (get4 != null) {
                    cd3.cdList.remove(get4);
                    get4.frames = 0.0;
                    cd3.fastCheck.remove(get4.k);
                }
            } else {
                if (get4 != null) {
                    get4.frames = var60;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1751121920, var60);
                    cd3.fastCheck.set(1751121920, cdInst2);
                    cd3.cdList.push(cdInst2);
                }
            }
        }
        if (this.sideOfTheRoom == 0) {
            var get3: SpriteLib = Assets.lib.get("atlas/GardenerMushroom.atlas");
            var loader: hxd.res.Loader = hxd.Res.get_loader();
            super.initSprite(get3, null, 0.5, 0.38, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/GardenerMushroom0_n.png", hxd.res.Image) : hxd.res.Image)));
            this.spr.get_anim().play("appear", null, null);
        } else {
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var var91: Int = Const.DP_ROOM_FRONT_HERO;
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            super.initSprite(assetsGameElements, "mushroomSide_bounce", 0.5, cast 1, var91, true, null, ImageExtender.toNormalMap((cast loader2.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
            this.spr.get_anim().play("mushroomSide_bounce", null, null);
        }
        if (this.coll != null && this.sideOfTheRoom == 0) {
            var cd4: tool.Cooldown = this.cd;
            var var125: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
            var get5: tool.Cooldown.CdInst = cd4.fastCheck.get(1753219072);
            if (get5 == null || var125 >= get5.frames || !false) {
                if (var125 <= 0.0 && get5 != null) {
                    if (get5 != null) {
                        cd4.cdList.remove(get5);
                        get5.frames = 0.0;
                        cd4.fastCheck.remove(get5.k);
                    }
                } else {
                    if (get5 != null) {
                        get5.frames = var125;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1753219072, var125);
                        cd4.fastCheck.set(1753219072, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
            this.spr.get_anim().suspend();
            this.spr.get_anim().pauseCurrentAnim();
        }
        super.setGlowColor(6692408, 6692408, null, null);
        super.set_easeSpritePos(true);
        if (this.coll == null) {
            if (this._level == null) {
                var34 = null;
            } else {
                var34 = this._level.map;
            }
            this.cy = var34.getGroundY(this.cx, this.cy);
            this.yr = 0.5;
        }
        if (this.sideOfTheRoom != 0) {
            this.spr.pivot.centerFactorY = 0.5;
            this.spr.pivot.centerFactorX = 0.25;
            if (this.sideOfTheRoom == 1) {
                this.xr = 0.75;
            } else {
                if (this.sideOfTheRoom == -1) {
                    this.xr = 0.25;
                }
            }
            var var177: Int = (this.sideOfTheRoom >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var177) {
                this.onDirChange(var177);
            }
            this.dir = var177;
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX = this.sideOfTheRoom;
            this.sprScaleX = this.sideOfTheRoom;
        }
    }

    public override function bump(dx: Float, dy: Float, ignoreResist: Null<Bool> = false): Void {
        if (this.thrown) {
            super.bump(dx, dy, ignoreResist);
        }
    }

    public function updateColorTeam(): Void {
        var var5: String;
        var var39: String;
        var anim3: AnimManager;
        var var63: String;
        var anim: AnimManager = this.spr.get_anim();
        if (!anim.destroyed && anim.stack.length > 0) {
            var5 = anim.stack[0].group;
        } else {
            var5 = null;
        }
        var indexOf2: Int = var5.indexOf("bounce", null);
        if (indexOf2 != -1) {
            this.spr.get_anim().play("bounce", null, null);
        } else {
            var anim2: AnimManager = this.spr.get_anim();
            if (!anim2.destroyed && anim2.stack.length > 0) {
                var39 = anim2.stack[0].group;
            } else {
                var39 = null;
            }
            var indexOf3: Int = var39.indexOf("throw", null);
            if (indexOf3 != -1) {
                this.spr.get_anim().play("throw", null, null).loop(null);
            } else {
                anim3 = this.spr.get_anim();
                if (!anim3.destroyed && anim3.stack.length > 0) {
                    var63 = anim3.stack[0].group;
                } else {
                    var63 = null;
                }
                if (var63.indexOf("appear", null) != -1) {
                    this.spr.get_anim().play("appear", null, null);
                }
            }
        }
    }

    public function bounce(): Void {
        var play2: AnimManager;
        var tw2: Tweenie;
        var var27: (Void -> Dynamic);
        var var28: (Void -> Float);
        var var29: ((Dynamic) -> Void);
        var var30: ((Float) -> Void);
        var _tween: Tween;
        var tw3: Tweenie;
        var var128: (Void -> Dynamic);
        var var129: (Void -> Float);
        var var130: ((Dynamic) -> Void);
        var var131: ((Float) -> Void);
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        if (!this.thrown && !this.cd.fastCheck.exists(1749024768)) {
            if (this.cd.fastCheck.exists(1755316224)) {
                return;
            }
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero.life <= 0 || gameHero.destroyed) {
                return;
            }
            this._level.game.hero.dy = 0.0;
            this._level.game.hero.bdy = 0.0;
            var factorBump: Float = 1.0;
            this._level.game.hero.removeAllAffects(80);
            if (this._level.game.hero.affects[11].length > 0) {
                this._level.game.hero.removeAllAffects(11);
                factorBump = 1.15;
            }
            if (this.sideOfTheRoom == 0) {
                this.spr.get_anim().play("bounce", null, null);
                this._level.game.hero.bump(0.0, this.bumpForce * factorBump, null);
            } else {
                play2 = this.spr.get_anim().play("mushroomSide_bounce", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 1.0;
                }
                this._level.game.hero.bump(0.75 * this.sideOfTheRoom, this.bumpForce * factorBump, null);
                this.sprScaleX = 1.3 * this.sideOfTheRoom;
                this.sprScaleY = 1.3;
                tw2 = this.tw;
                var27 = () -> this.sprScaleX;
                if (var27 == null) {
                    var28 = null;
                } else {
                    var28 = () -> cast(var27(), Float);
                }
                var29 = (_setV) -> this.sprScaleX = cast(_setV, Float);
                var30 = var29;
                _tween = tw2.create_(var28, var30, null, 1.0 * this.sideOfTheRoom, TType.TElasticEnd, 400.0);
                tw3 = this.tw;
                var128 = () -> this.sprScaleY;
                if (var128 == null) {
                    var129 = null;
                } else {
                    var129 = () -> cast(var128(), Float);
                }
                var130 = (_setV) -> this.sprScaleY = cast(_setV, Float);
                var131 = var130;
                _tween = tw3.create_(var129, var131, null, 1.0, TType.TElasticEnd, 400.0);
            }
            this._level.game.hero.setAffectS(80, 1.0, 0.0, null);
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            var var155: Float = Math.ffloor(this._level.game.hero.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = heroCd.fastCheck.get(1092616192);
            if (get2 == null || var155 >= get2.frames || !false) {
                if (var155 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        heroCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        heroCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var155;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1092616192, var155);
                        heroCd.fastCheck.set(1092616192, cdInst);
                        heroCd.cdList.push(cdInst);
                    }
                }
            }
            if (this.unKillable != false && this.sideOfTheRoom == 0 || this.gardenerBoss == null) {
            }
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_mushroom_bounce.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var cd2: tool.Cooldown = this.cd;
            var var207: Float = Math.ffloor(0.5 * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd2.fastCheck.get(1755316224);
            if (get3 == null || var207 >= get3.frames || !false) {
                if (var207 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var207;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1755316224, var207);
                        cd2.fastCheck.set(1755316224, cdInst2);
                        cd2.cdList.push(cdInst2);
                    }
                }
            }
            this.willExplode();
            this._level.fx.mushSpores((this.cx + this.xr) * 24.0 - 10.0, (this.cy + this.yr) * 24.0, -6.0, 7682459, null);
            this._level.fx.mushSpores((this.cx + this.xr) * 24.0 + 10.0, (this.cy + this.yr) * 24.0, 6.0, 7682459, null);
            this._level.fx.mushSpores((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, -1.0 + Math.random() * 2.0, 7682459, null);
            return;
        }
    }

    public function popUp(posX: Float): Void {
        if (this.sideOfTheRoom != 0) {
            return;
        }
        if (this.thrown) {
            return;
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_mushroom_popUp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        if (this.spr != null && this.spr.get_anim() != null) {
            this.spr.get_anim().play("throw", null, null).loop(null);
        }
        this.collisionMode = CollisionMode.Normal;
        var diffX: Float = posX - (this.cx + this.xr);
        this.gravity = 0.15;
        this.hasGravity = true;
        this.thrown = true;
        if (diffX < 0.0) {
            this.bump(-1.5, -1.5, null);
        } else {
            this.bump(1.5, -1.5, null);
        }
        this.willExplode();
    }

    public function willExplode(): Void {
        if (this.sideOfTheRoom != 0) {
            return;
        }
        if (this.excited == false) {
            this.killCounter = 30;
            this.excited = true;
        }
    }

    public function flashRed(): Void {
        super.colorBlink(16711680, 0.9, 0.15);
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
    }

    public override function onTouch(e: Entity): Void {
        if (this.cd.fastCheck.exists(1751121920)) {
            return;
        }
        super.onTouch(e);
        if (this.excited == false && this.sideOfTheRoom != 0) {
            if (((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1) > 0 && e.dx > 0.0) {
                if (Std.is(e, en.mob.ThrowableMushroom)) {
                    (cast e : en.mob.ThrowableMushroom).bumpIntoTheAir();
                } else {
                    e.bump(((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1) * -0.075, 0.0, null);
                }
            } else {
                if (((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1) < 0 && e.dx < 0.0) {
                    if (Std.is(e, en.mob.ThrowableMushroom)) {
                        (cast e : en.mob.ThrowableMushroom).bumpIntoTheAir();
                    } else {
                        e.bump(((this.cx + this.xr) * 24.0 < (e.cx + e.xr) * 24.0 ? -1 : 1) * -0.075, 0.0, null);
                    }
                }
            }
        }
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
        if (!(!this.cd.fastCheck.exists(1751121920) && !this.cd.fastCheck.exists(1749024768)) || this.sideOfTheRoom != 0) {
            return;
        }
        this.spr.get_anim().play("bounce", null, null);
        if (!this.cd.fastCheck.exists(1749024768)) {
            this.willExplode();
        }
    }

    public override function onDie(): Void {
        super.onDie();
    }

    public override function kill(): Void {
        var distC: Float;
        var var124: Float;
        var var132: Float;
        var var145: Float;
        var dmg: Float;
        var var153: Float;
        var coll2: en.mob.boss.GardenerBoss;
        var atk: tool.atk.AttackData;
        var dist: Float;
        var var184: Float;
        var var194: Float;
        var var200: Float;
        var var208: Float;
        var forceX: Float;
        var forceY: Float;
        var var52: Bool;
        var var398: Bool;
        if (this.sideOfTheRoom != 0 && this.coll.isBeaten == false) {
            return;
        }
        if (this.unKillable) {
            return;
        }
        super.kill();
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, false, null);
        var targets: Array<Entity> = ([] : Array<Entity>);
        var thCurrents: Array<{ var e: Entity; var out: Bool; var score: Float; }> = cast th.currents;
        for (var19 in thCurrents) {
            if (!var19.out) {
                targets.push(var19.e);
            }
        }
        var touchedWall: Bool = false;
        this._level.fx.mushroomPop((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16711680);
        en.BodyPart.fromEntity(this, [5669022], 1.0, null, null, null, null, null, null);
        en.BodyPart.fromEntity(this, [16724787], 1.0, null, null, null, null, null, null);
        for (e in this._level.entities) {
            if (!Std.is(e, en.Hero) && !Std.is(e, en.Mob)) {
                continue;
            }
            if (e == null) {
                distC = 99999.0;
            } else {
                if (e == null) {
                    var124 = 99999.0;
                } else {
                    var132 = this.cx + this.xr - (e.cx + e.xr);
                    var145 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e.cy + e.yr - 0.020833333333333332 * e.hei);
                    var124 = var132 * var132 + var145 * var145;
                }
                distC = Math.sqrt(var124);
            }
            dmg = 1.0;
            if (e._team == this._level.teamHero) {
                var153 = dmg * this.damage;
                dmg = var153;
            } else {
                if (e._team == this._level.teamMob) {
                    var153 = dmg * this.mobDamage;
                    dmg = var153;
                } else {
                    var153 = dmg * Math.max(this.damage, this.mobDamage);
                    dmg = var153;
                }
            }
            if (var153 == 0.0 || Std.is(e, en.Mob) || distC > 3.0) {
                continue;
            }
            coll2 = this.coll;
            atk = tool.atk.AttackUtils.createFromMobAndHit(this.coll, dmg, Std.int((coll2.brutalityTier + coll2.survivalTier + coll2.tacticTier) / 3.0), e);
            if (atk.isSuccess()) {
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var184 = (this.cx + this.xr) * 24.0;
                    var194 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var200 = (e.cx + e.xr) * 24.0;
                    var208 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    dist = Math.sqrt((var184 - var200) * (var184 - var200) + (var194 - var208) * (var194 - var208));
                }
                forceX = cast(this.inf.props.bump, Float) * ((e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0) / dist;
                forceY = cast(this.inf.props.bump, Float) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / dist;
                e.bump(forceX * 2.0, forceY * 2.0, null);
                if (Std.is(e, en.Hero) && e.collisionMode == CollisionMode.Ladder) {
                    (cast e : en.Hero).stopClimbing();
                }
            }
        }
        var viewport2: Viewport = this._level.viewport;
        var var274: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        if (((viewport2.wid >> 1) + 100 : Float) >= (var274 < 0.0 ? -var274 : var274)) {
            var var293: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            var52 = (var293 < 0.0 ? -var293 : var293) <= ((viewport2.hei >> 1) + 100 : Float);
        } else {
            var52 = false;
        }
        if (var52) {
            var shakeForce: Float = (touchedWall ? 1.0 : 0.5);
            this._level.viewport.shakeS(shakeForce, shakeForce, 1.0);
            var var304: Null<Float> = 0.3;
            var var53: Null<Float> = 0.05;
            if (var53 == null) {
                var53 = 0.1;
            }
            if (var304 == null) {
                var304 = 0.35;
            }
            this._level.fx.customMask(7625956, cast(var304, Float), 0.04, cast(var53, Float), cast(var53, Float) * 1.5, null);
            Boot.ME.slowMo(0.05, 0.0, true, null);
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, 600.0, 2.5, 1.5, null);
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.range * 24.0, 300543, 4871097);
        }
        this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_gardener_mushroom_explode.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        if (this.coll != null) {
            var coll3: en.mob.boss.GardenerBoss = this.coll;
            var398 = !(coll3.life > 0 && !coll3.destroyed);
        } else {
            var398 = false;
        }
        if (var398) {
            this.destroy();
        }
    }

    public override function destroy(): Void {
        super.destroy();
        if (this.coll != null && this.coll.mushes.indexOf(this, null) != -1) {
            (cast this.coll.mushesCx.splice(this.coll.mushesCx.indexOf(this.cx - 1, null), 1) : Array<Int>);
            (cast this.coll.mushesCx.splice(this.coll.mushesCx.indexOf(this.cx, null), 1) : Array<Int>);
            (cast this.coll.mushesCx.splice(this.coll.mushesCx.indexOf(this.cx + 1, null), 1) : Array<Int>);
            this.coll.mushes.remove(this);
        }
    }

    public override function fixedUpdate(): Void {
        var var7: LevelMap;
        var var64: Bool;
        var var71: LevelMap;
        var var74: LevelMap;
        var cx3: Int;
        var var79: Int;
        var yr2: Float;
        var var11: LevelMap;
        var groundYr: Float;
        var var24: Bool;
        var var107: LevelMap;
        var var109: Int;
        var var110: Int;
        var var169: Float;
        var var170: Float;
        var var177: Float;
        var var190: Float;
        var gameHero3: en.Hero;
        var var200: Float;
        var var202: Float;
        var var212: Float;
        var var226: Float;
        var var246: Bool;
        var var280: Float;
        var var282: Float;
        var var292: Float;
        var var307: Float;
        var var313: Bool;
        var var37: String;
        var var330: Bool;
        var var47: Int = (this.sideOfTheRoom >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var47) {
            this.onDirChange(var47);
        }
        this.dir = var47;
        if (this.inWall) {
            if (this._level == null) {
                var7 = null;
            } else {
                var7 = this._level.map;
            }
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var64 = !(cx2 < 0 || cx2 >= var7.wid || cy2 < 0 || cy2 >= var7.hei || var7.collisions[cx2 + cy2 * var7.wid] & 1 != 0);
        } else {
            var64 = false;
        }
        if (var64) {
            this.inWall = false;
        }
        super.fixedUpdate();
        if (this.sideOfTheRoom == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            if (gameHero._level != null) {
                if (gameHero._level == null) {
                    var71 = null;
                } else {
                    var71 = gameHero._level.map;
                }
                if (var71 != null) {
                    if (gameHero._level == null) {
                        var74 = null;
                    } else {
                        var74 = gameHero._level.map;
                    }
                    cx3 = gameHero.cx;
                    var79 = gameHero.cy + 1;
                    if (cx3 < 0 || cx3 >= var74.wid || var79 < 0 || var79 >= var74.hei || var74.collisions[cx3 + var79 * var74.wid] & 1 != 0) {
                        yr2 = gameHero.yr;
                        if (gameHero._level == null) {
                            var11 = null;
                        } else {
                            var11 = gameHero._level.map;
                        }
                        groundYr = var11.getGroundYr(gameHero.cx, gameHero.cy, gameHero.xr, gameHero.yr);
                        if (yr2 >= groundYr && gameHero.dy == 0.0) {
                            var24 = true;
                        } else {
                            if (!gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1) {
                                if (gameHero._level == null) {
                                    var107 = null;
                                } else {
                                    var107 = gameHero._level.map;
                                }
                                var109 = gameHero.cx;
                                var110 = gameHero.cy;
                                var24 = var109 >= 0 && var109 < var107.wid && var110 >= 0 && var110 < var107.hei && var107.collisions[var109 + var110 * var107.wid] & 512 != 0;
                            } else {
                                var24 = false;
                            }
                        }
                    } else {
                        if (!gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1) {
                            if (gameHero._level == null) {
                                var107 = null;
                            } else {
                                var107 = gameHero._level.map;
                            }
                            var109 = gameHero.cx;
                            var110 = gameHero.cy;
                            var24 = var109 >= 0 && var109 < var107.wid && var110 >= 0 && var110 < var107.hei && var107.collisions[var109 + var110 * var107.wid] & 512 != 0;
                        } else {
                            var24 = false;
                        }
                    }
                } else {
                    var24 = false;
                }
            } else {
                var24 = false;
            }
            if (!var24 && this._level.game.hero.dy > 0.0 && (this._level.game.hero.cx == this.cx || this._level.game.hero.cx - 1 == this.cx || this._level.game.hero.cx + 1 == this.cx) && (this._level.game.hero.cy == this.cy - 1 && this._level.game.hero.yr > 0.5 || this._level.game.hero.cy == this.cy)) {
                this.bounce();
            }
        } else {
            var gameHero2: en.Hero = this._level.game.hero;
            if (gameHero2 == null) {
                var169 = 99999.0;
            } else {
                if (gameHero2 == null) {
                    var170 = 99999.0;
                } else {
                    var177 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var190 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero2.cy + gameHero2.yr - 0.020833333333333332 * gameHero2.hei);
                    var170 = var177 * var177 + var190 * var190;
                }
                var169 = Math.sqrt(var170);
            }
            if (!(var169 < 1.5)) {
                gameHero3 = this._level.game.hero;
                if (gameHero3 == null) {
                    var200 = 99999.0;
                } else {
                    if (gameHero3 == null) {
                        var202 = 99999.0;
                    } else {
                        var212 = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                        var226 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero3.cy + gameHero3.yr - 0.020833333333333332 * gameHero3.hei);
                        var202 = var212 * var212 + var226 * var226;
                    }
                    var200 = Math.sqrt(var202);
                }
                var246 = var200 < 2.5 && (this._level.game.hero.cx < this.cx && this.sideOfTheRoom == 1 || this.cx < this._level.game.hero.cx && this.sideOfTheRoom == -1);
            } else {
                var246 = true;
            }
            if (var246) {
                this._level.game.hero.dx = 0.0;
                this._level.game.hero.dy = 0.0;
                this._level.game.hero.bdx = 0.0;
                this._level.game.hero.bdy = 0.0;
                this._level.game.hero.cx = this.cx + this.sideOfTheRoom;
                this._level.game.hero.cy = this.cy - 1;
                this.bounce();
            }
        }
        if (this.thrown) {
            var gameHero4: en.Hero = this._level.game.hero;
            if (gameHero4 == null) {
                var280 = 99999.0;
            } else {
                if (gameHero4 == null) {
                    var282 = 99999.0;
                } else {
                    var292 = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
                    var307 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero4.cy + gameHero4.yr - 0.020833333333333332 * gameHero4.hei);
                    var282 = var292 * var292 + var307 * var307;
                }
                var280 = Math.sqrt(var282);
            }
            var313 = var280 < 2.0;
        } else {
            var313 = false;
        }
        if (var313) {
            this.killCounter = 1;
        }
        if (this.dy < 0.0 && !this.thrown) {
            this.kill();
        }
        if (this.spr != null && this.spr.get_anim() != null && (this.dx != 0.0 || this.dy != 0.0)) {
            var anim: AnimManager = this.spr.get_anim();
            if (!anim.destroyed && anim.stack.length > 0) {
                var37 = anim.stack[0].group;
            } else {
                var37 = null;
            }
            var330 = var37 != "throw";
        } else {
            var330 = false;
        }
        if (var330) {
            this.spr.get_anim().play("throw", null, null);
        }
        if (this.coll != null) {
            this.killCounter--;
            if (this.killCounter == 10) {
                this._level.fx.radiusAlertMushroomExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 0.2, 16711680);
            }
            if (this.killCounter <= 30 && this.killCounter >= 20 && (this.killCounter : Int) % 10 == 0) {
                this.flashRed();
                this.sprScaleX = this.sprScaleY = 1.05;
            }
            if (this.killCounter <= 20 && this.killCounter >= 10 && (this.killCounter : Int) % 5 == 0) {
                this.flashRed();
                this.sprScaleX = this.sprScaleY = 1.1;
            }
            if (this.killCounter <= 10 && (this.killCounter : Int) % 2 == 0) {
                this.flashRed();
                this.sprScaleX = this.sprScaleY = 1.2;
            }
            if (this.killCounter <= 0) {
                this.kill();
            }
        }
    }

    public override function postUpdate(): Void {
        var var4: Float;
        var var9: LevelMap;
        var var55: LevelMap;
        var cx2: Int;
        var var58: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var82: LevelMap;
        var var84: Int;
        var var85: Int;
        var var30: Bool;
        var var25: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        if (this.spr != null) {
            var4 = this.spr.y;
        } else {
            var4 = (this.cy + this.yr) * 24.0;
        }
        spr2.y = var4 - this.radius;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.scaleX = this.sprScaleX;
        var spr4: HSprite = this.spr;
        spr4.posChanged = true;
        spr4.scaleY = this.sprScaleY;
        if (this._level != null) {
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            if (var9 != null) {
                if (this._level == null) {
                    var55 = null;
                } else {
                    var55 = this._level.map;
                }
                cx2 = this.cx;
                var58 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var55.wid || var58 < 0 || var58 >= var55.hei || var55.collisions[cx2 + var58 * var55.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var21 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var82 = null;
                            } else {
                                var82 = this._level.map;
                            }
                            var84 = this.cx;
                            var85 = this.cy;
                            var21 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var82 = null;
                        } else {
                            var82 = this._level.map;
                        }
                        var84 = this.cx;
                        var85 = this.cy;
                        var21 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (!var21) {
            this._level.fx.tailLine(this, 16773012, 0.8, 1.0, cast 1);
            var cd2: tool.Cooldown = this.cd;
            var var107: Float = 0.1 * this.cd.baseFps;
            if (cd2.fastCheck.exists(597688320)) {
                var30 = true;
            } else {
                var25 = Math.ffloor(var107 * 1000.0);
                var25 /= 1000.0;
                get2 = cd2.fastCheck.get(597688320);
                if (get2 == null || var25 >= get2.frames || !false) {
                    if (var25 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var25;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(597688320, var25);
                            cd2.fastCheck.set(597688320, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var30 = false;
            }
            if (!var30) {
                tool.OnionSkin.fromEntity(this, null, 16773012, 0.3, 0.2);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.gardener.Mushroom.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.boss.gardener.Mushroom.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.coll);
        var var5: Int = (this.unKillable ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
        var var17: Int = (this.excited ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var17;
        var killCounter2: Int = this.killCounter;
        if (killCounter2 >= 0 && killCounter2 < 128) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = killCounter2;
        } else {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out5.b);
            var pos5: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos5 + 1;
            b5[pos5] = 128;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), killCounter2);
            @:privateAccess out6.pos += 4;
        }
        var sideOfTheRoom2: Int = this.sideOfTheRoom;
        if (sideOfTheRoom2 >= 0 && sideOfTheRoom2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = sideOfTheRoom2;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out8.b);
            var pos7: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos7 + 1;
            b7[pos7] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), sideOfTheRoom2);
            @:privateAccess out9.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("coll");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.GardenerBoss"));
        schema.fieldsNames.push("unKillable");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("excited");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("killCounter");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("sideOfTheRoom");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.gardener.Mushroom.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.unKillable = false;
        this.excited = false;
        this.willBeThrown = false;
        this.thrown = false;
        this._teamMush = "mob";
        this.sideOfTheRoom = 0;
        this.bumpForce = -1.18;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.coll = (cast __ctx.getRef(en.mob.boss.GardenerBoss, en.mob.boss.GardenerBoss.__clid) : en.mob.boss.GardenerBoss);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.unKillable = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.excited = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var26: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var28: Int = input4.get(inPos4);
        if (var28 == 128) {
            var28 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.killCounter = var28;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        var var37: Int = inPos5;
        __ctx.inPos = inPos5 + 1;
        var var39: Int = input5.get(inPos5);
        if (var39 == 128) {
            var39 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.sideOfTheRoom = var39;
    }
}
