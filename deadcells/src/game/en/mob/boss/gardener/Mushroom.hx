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
    @:s public var coll: en.mob.boss.GardenerBoss;
    public var gardenerBoss: en.mob.boss.GardenerBoss;
    public var inf: Rows.MobSkillRow;
    public var inWall: Bool;
    @:s public var unKillable: Bool = false;
    @:s public var excited: Bool = false;
    public var willBeThrown: Bool = false;
    public var thrown: Bool = false;
    @:s public var killCounter: Int;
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
    public var _teamMush: String = "mob";
    @:s public var sideOfTheRoom: Int = 0;
    public var bumpForce: Float = -1.18;

    public function new(level_: pr.Level, cx: Int, cy: Int, coll: en.mob.boss.GardenerBoss, _sideOfTheRoom: Null<Int> = 0) {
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
        var audioTmp1 = this._level.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEventAt((cast loaderTmp1.loadCache("sfx/enm/enm_gardener_mushroom_popUp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.spr.get_anim().resumeCurrentAnim();
        this.spr.get_anim().unsuspend();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1749024768, 0.9 / this.coll.currentSpeed * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(1751121920, 0.9 / this.coll.currentSpeed * this.cd.baseFps, false);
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
            @:bypassAccessor this.dir = var125;
            var spr2: HSprite = this.spr;
            spr2.scaleX = this.sideOfTheRoom;
        }
    }

    public override function init(): Void {
        super.init();
        this.gardenerBoss = (pr.Level.inlineL41(this._level.entitiesByClass, 65130) : Array<en.mob.boss.GardenerBoss>)[0];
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
            var var83: Float;
            var rangeRng: libs.Rand = null;
            var rangeDeterministic: Bool = false;
            if (infPower == null) {
                var83 = 0.0;
            } else {
                var typeof2: Type.ValueType;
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
                                var var41: String = (infPower == null ? null : Std.string(infPower));
                                var83 = cast(Std.parseInt("0x" + var41.substr(1, 999)), Int);
                            }
                        } else {
                            var var30: Array<Float>;
                            var30 = infPower;
                            if (var30.length == 1) {
                                if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                    var var99: Float;
                                    var99 = var30[0];
                                    var var34: Float;
                                    if (rangeRng == null) {
                                        var34 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var109: Float;
                                        var109 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = var109;
                                        var34 = 0.9 + ((Std.int(var109) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var121: Float;
                                    var121 = var99 * var34;
                                    var var134: Float = (Type.typeof(var30[0]) == Type.ValueType.TInt ? Std.int((var121 > 0.0 ? var121 + 0.5 : (var121 < 0.0 ? var121 - 0.5 : 0.0))) : var121);
                                    var83 = var134;
                                } else {
                                    var83 = var30[0];
                                }
                            } else {
                                if (rangeDeterministic) {
                                    var83 = (var30[0] + var30[1]) * 0.5;
                                } else {
                                    if (rangeRng == null) {
                                        var var152: Float;
                                        var152 = var30[0];
                                        var rangeUpper: Float = var30[1];
                                        var83 = var152 + Math.random() * (rangeUpper - var152);
                                    } else {
                                        var var168: Float;
                                        var168 = var30[0];
                                        var var176: Float;
                                        var176 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = var176;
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
            var var206: Float;
            var rangeRng2: libs.Rand = null;
            var rangeDeterministic2: Bool = false;
            if (infPower2 == null) {
                var206 = 0.0;
            } else {
                var typeof3: Type.ValueType;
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
                                var var332: String = (infPower2 == null ? null : Std.string(infPower2));
                                var206 = cast(Std.parseInt("0x" + var332.substr(1, 999)), Int);
                            }
                        } else {
                            var var217: Array<Float>;
                            var217 = infPower2;
                            if (var217.length == 1) {
                                if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                    var var230: Float;
                                    var230 = var217[0];
                                    var var239: Float;
                                    if (rangeRng2 == null) {
                                        var239 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var244: Float;
                                        var244 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = var244;
                                        var239 = 0.9 + ((Std.int(var244) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var256: Float;
                                    var256 = var230 * var239;
                                    var var271: Float = (Type.typeof(var217[0]) == Type.ValueType.TInt ? Std.int((var256 > 0.0 ? var256 + 0.5 : (var256 < 0.0 ? var256 - 0.5 : 0.0))) : var256);
                                    var206 = var271;
                                } else {
                                    var206 = var217[0];
                                }
                            } else {
                                if (rangeDeterministic2) {
                                    var206 = (var217[0] + var217[1]) * 0.5;
                                } else {
                                    if (rangeRng2 == null) {
                                        var var289: Float;
                                        var289 = var217[0];
                                        var rangeUpper2: Float = var217[1];
                                        var206 = var289 + Math.random() * (rangeUpper2 - var289);
                                    } else {
                                        var var305: Float;
                                        var305 = var217[0];
                                        var var313: Float;
                                        var313 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = var313;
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
            var var46: LevelMap = (this._level == null ? null : this._level.map);
            this.cy = var46.getGroundY(this.cx, this.cy);
        }
        this._teamMush = "mob";
        this.hasGravity = false;
        this.baseWeight = 0.0;
        super.set_targetable(true);
        this.hei = this.radius * 2.0;
        this.frict = 1.0;
        var var386: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        this.inWall = var386.hasColl(cx2, cy2);
        this.collisionMode = CollisionMode.None;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1749024768, this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(1751121920, this.cd.baseFps, false);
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
            cd4._setF(1753219072, 0.3 * this.cd.baseFps, false);
            this.spr.get_anim().suspend();
            this.spr.get_anim().pauseCurrentAnim();
        }
        super.setGlowColor(6692408, 6692408, null, null);
        super.set_easeSpritePos(true);
        if (this.coll == null) {
            var var34: LevelMap = (this._level == null ? null : this._level.map);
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
            @:bypassAccessor this.dir = var177;
            var spr2: HSprite = this.spr;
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
        var anim: AnimManager = this.spr.get_anim();
        var var5: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        var indexOf2: Int = var5.indexOf("bounce", null);
        if (indexOf2 != -1) {
            this.spr.get_anim().play("bounce", null, null);
        } else {
            var anim2: AnimManager = this.spr.get_anim();
            var var39: String = (!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[0].group : null);
            var indexOf3: Int = var39.indexOf("throw", null);
            if (indexOf3 != -1) {
                this.spr.get_anim().play("throw", null, null).loop(null);
            } else {
                var anim3: AnimManager;
                anim3 = this.spr.get_anim();
                var var63: String = (!anim3.destroyed && anim3.stack.length > 0 ? anim3.stack[0].group : null);
                if (var63.indexOf("appear", null) != -1) {
                    this.spr.get_anim().play("appear", null, null);
                }
            }
        }
    }

    public function bounce(): Void {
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
                var play2: AnimManager;
                play2 = this.spr.get_anim().play("mushroomSide_bounce", null, null);
                if (!play2.destroyed && play2.stack.length > 0) {
                    play2.stack[play2.stack.length - 1].speed = 1.0;
                }
                this._level.game.hero.bump(0.75 * this.sideOfTheRoom, this.bumpForce * factorBump, null);
                this.sprScaleX = 1.3 * this.sideOfTheRoom;
                this.sprScaleY = 1.3;
                var tw2: Tweenie;
                tw2 = this.tw;
                

                
                

                

                var _tween: Tween;
                _tween = tw2.create_(function(): Dynamic { return this.sprScaleX; }, function(_setV: Dynamic): Void { this.sprScaleX = cast(_setV, Float); }, null, 1.0 * this.sideOfTheRoom, TType.TElasticEnd, 400.0);
                var tw3: Tweenie;
                tw3 = this.tw;
                

                
                

                

                _tween = tw3.create_(function(): Dynamic { return this.sprScaleY; }, function(_setV: Dynamic): Void { this.sprScaleY = cast(_setV, Float); }, null, 1.0, TType.TElasticEnd, 400.0);
            }
            this._level.game.hero.setAffectS(80, 1.0);
            var heroCd: tool.Cooldown = this._level.game.hero.cd;
            heroCd._setF(1092616192, this._level.game.hero.cd.baseFps, false);
            if (this.unKillable != false && this.sideOfTheRoom == 0 || this.gardenerBoss == null) {
            }
            var audioTmp2 = this._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playEventAt((cast loaderTmp2.loadCache("sfx/enm/enm_gardener_mushroom_bounce.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1755316224, 0.5 * this.cd.baseFps, false);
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
        var audioTmp3 = this._level.lAudio;
        var loaderTmp3 = hxd.Res.get_loader();
        audioTmp3.playEventAt((cast loaderTmp3.loadCache("sfx/enm/enm_gardener_mushroom_popUp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        if (this.sideOfTheRoom != 0 && this.coll.isBeaten == false) {
            return;
        }
        if (this.unKillable) {
            return;
        }
        super.kill();
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        var targets: Array<Entity> = ([] : Array<Entity>);
        for (var19 in (cast th.currents : Array<{ var e: Entity; var out: Bool; var score: Float; }>)) {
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
            var distC: Float;
            if (e == null) {
                distC = 99999.0;
            } else {
                var var124: Float;
                if (e == null) {
                    var124 = 99999.0;
                } else {
                    var roundtripScale: Float = 0.020833333333333332;
                    var var132: Float;
                    var132 = this.cx + this.xr - (e.cx + e.xr);
                    var var145: Float;
                    var145 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    var124 = var132 * var132 + var145 * var145;
                }
                distC = Math.sqrt(var124);
            }
            var dmg: Float;
            dmg = 1.0;
            var var153: Float;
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
            if (var153 == 0.0) {
                continue;
            }
            if (Std.is(e, en.Mob)) {
                continue;
            }
            if (distC > 3.0) {
                continue;
            }
            var coll2: en.mob.boss.GardenerBoss;
            coll2 = this.coll;
            var atk: tool.atk.AttackData;
            atk = tool.atk.AttackUtils.createFromMobAndHit(this.coll, dmg, Std.int((coll2.brutalityTier + coll2.survivalTier + coll2.tacticTier) / 3.0), e);
            if (atk.isSuccess()) {
                var dist: Float;
                if (e == null) {
                    dist = 99999.0;
                } else {
                    var var184: Float;
                    var184 = (this.cx + this.xr) * 24.0;
                    var var194: Float;
                    var194 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var var200: Float;
                    var200 = (e.cx + e.xr) * 24.0;
                    var var208: Float;
                    var208 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    dist = Math.sqrt((var184 - var200) * (var184 - var200) + (var194 - var208) * (var194 - var208));
                }
                var forceX: Float;
                forceX = cast(this.inf.props.bump, Float) * ((e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0) / dist;
                var forceY: Float;
                forceY = cast(this.inf.props.bump, Float) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5)) / dist;
                e.bump(forceX * 2.0, forceY * 2.0, null);
                if (Std.is(e, en.Hero) && e.collisionMode == CollisionMode.Ladder) {
                    (cast e : en.Hero).stopClimbing();
                }
            }
        }
        var viewport2: Viewport = this._level.viewport;
        var margin: Int = 100;
        var var274: Float = (this.cx + this.xr) * 24.0 - viewport2.x;
        var var52: Bool;
        if ((var274 < 0.0 ? -var274 : var274) <= ((viewport2.wid >> 1) + margin : Float)) {
            var var293: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport2.y;
            var52 = (var293 < 0.0 ? -var293 : var293) <= ((viewport2.hei >> 1) + margin : Float);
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
        var audioTmp4 = this._level.lAudio;
        var loaderTmp4 = hxd.Res.get_loader();
        audioTmp4.playEventAt((cast loaderTmp4.loadCache("sfx/enm/enm_gardener_mushroom_explode.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var var398: Bool;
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
        var var47: Int = (this.sideOfTheRoom >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var47) {
            this.onDirChange(var47);
        }
        @:bypassAccessor this.dir = var47;
        var var64: Bool;
        if (this.inWall) {
            var var7: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var64 = !(var7.hasColl(cx2, cy2));
        } else {
            var64 = false;
        }
        if (var64) {
            this.inWall = false;
        }
        super.fixedUpdate();
        if (this.sideOfTheRoom == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            var var24: Bool;
            if (gameHero._level != null) {
                var var71: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                if (var71 != null) {
                    var var74: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                    var cx3: Int;
                    cx3 = gameHero.cx;
                    var var79: Int;
                    var79 = gameHero.cy + 1;
                    var var107: LevelMap;
                    var var109: Int;
                    var var110: Int;
                    if ((var74.hasColl(cx3, var79)) && gameHero.yr >= (gameHero._level == null ? null : gameHero._level.map).getGroundYr(gameHero.cx, gameHero.cy, gameHero.xr, gameHero.yr) && gameHero.dy == 0.0) {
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
            var var169: Float;
            if (gameHero2 == null) {
                var169 = 99999.0;
            } else {
                var var170: Float;
                if (gameHero2 == null) {
                    var170 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var177: Float;
                    var177 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var var190: Float;
                    var190 = this.cy + this.yr - roundtripScale * this.hei - (gameHero2.cy + gameHero2.yr - roundtripScale * gameHero2.hei);
                    var170 = var177 * var177 + var190 * var190;
                }
                var169 = Math.sqrt(var170);
            }
            var var246: Bool;
            if (!(var169 < 1.5)) {
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                var var200: Float;
                if (gameHero3 == null) {
                    var200 = 99999.0;
                } else {
                    var var202: Float;
                    if (gameHero3 == null) {
                        var202 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var var212: Float;
                        var212 = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                        var var226: Float;
                        var226 = this.cy + this.yr - roundtripScale * this.hei - (gameHero3.cy + gameHero3.yr - roundtripScale * gameHero3.hei);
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
        var var313: Bool;
        if (this.thrown) {
            var gameHero4: en.Hero = this._level.game.hero;
            var var280: Float;
            if (gameHero4 == null) {
                var280 = 99999.0;
            } else {
                var var282: Float;
                if (gameHero4 == null) {
                    var282 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var var292: Float;
                    var292 = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
                    var var307: Float;
                    var307 = this.cy + this.yr - roundtripScale * this.hei - (gameHero4.cy + gameHero4.yr - roundtripScale * gameHero4.hei);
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
        var var330: Bool;
        if (this.spr != null && this.spr.get_anim() != null && (this.dx != 0.0 || this.dy != 0.0)) {
            var anim: AnimManager = this.spr.get_anim();
            var var37: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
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
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        var var4: Float;
        if (this.spr != null) {
            var4 = this.spr.y;
        } else {
            var4 = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor spr2.y = var4 - this.radius;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        @:bypassAccessor spr3.scaleX = this.sprScaleX;
        var spr4: HSprite = this.spr;
        spr4.posChanged = true;
        @:bypassAccessor spr4.scaleY = this.sprScaleY;
        var var21: Bool;
        if (this._level != null) {
            var var9: LevelMap;
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            if (var9 != null) {
                var var55: LevelMap;
                if (this._level == null) {
                    var55 = null;
                } else {
                    var55 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var var58: Int;
                var58 = this.cy + 1;
                if (var55.hasColl(cx2, var58) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    var21 = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var var82: LevelMap;
                    if (this._level == null) {
                        var82 = null;
                    } else {
                        var82 = this._level.map;
                    }
                    var var84: Int;
                    var84 = this.cx;
                    var var85: Int;
                    var85 = this.cy;
                    var21 = var84 >= 0 && var84 < var82.wid && var85 >= 0 && var85 < var82.hei && var82.collisions[var84 + var85 * var82.wid] & 512 != 0;
                } else {
                    var21 = false;
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (!var21) {
            this._level.fx.tailLine(this, 16773012, 0.8, 1.0, cast 1);
            if (!this.cd._hasSetF(597688320, 0.1 * this.cd.baseFps, false)) {
                tool.OnionSkin.fromEntity(this, null, 16773012, 0.3, 0.2);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.gardener.Mushroom.__eclids;
    }

}
