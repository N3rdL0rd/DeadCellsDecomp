// This file has been completely decompiled.
package en.mob.boss.gardener;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie.TType;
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
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_gardener_mushroom_popUp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
            var dir: Int = (this.sideOfTheRoom >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            var spr: HSprite = this.spr;
            spr.scaleX = this.sideOfTheRoom;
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
            var value: Float = cast(this.inf.props.life, Float) * 9999.0;
            this.life = Std.int(value);
            this.maxLife = Std.int(cast(this.inf.props.life, Float) * 9999.0);
            this.duration = cast(this.inf.props.duration, Float);
            var infPower: Dynamic = this.inf.power;
            var infPower3: Float;
            var rangeRng: libs.Rand = null;
            var rangeDeterministic: Bool = false;
            if (infPower == null) {
                infPower3 = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(infPower);
                switch (typeof2) {
                    case TInt, TFloat:
                        infPower3 = cast(infPower, Float);
                    case TBool:
                        infPower3 = (cast(infPower, Bool) == true ? 1.0 : 0.0);
                    case TClass(var27):
                        if (var27 != hl.types.ArrayBase) {
                            if (var27 != String) {
                                infPower3 = 0.0;
                            } else {
                                var infPower4: String = (infPower == null ? null : Std.string(infPower));
                                infPower3 = cast(Std.parseInt("0x" + infPower4.substr(1, 999)), Int);
                            }
                        } else {
                            var infPower5: Array<Float>;
                            infPower5 = infPower;
                            if (infPower5.length == 1) {
                                if (!rangeDeterministic && !Cdb.NO_RANDOM) {
                                    var infPower6: Float;
                                    infPower6 = infPower5[0];
                                    var value2: Float;
                                    if (rangeRng == null) {
                                        value2 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float;
                                        seed = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = seed;
                                        value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value3: Float;
                                    value3 = infPower6 * value2;
                                    var value4: Float = (Type.typeof(infPower5[0]) == Type.ValueType.TInt ? Std.int((value3 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) : value3);
                                    infPower3 = value4;
                                } else {
                                    infPower3 = infPower5[0];
                                }
                            } else {
                                if (rangeDeterministic) {
                                    infPower3 = (infPower5[0] + infPower5[1]) * 0.5;
                                } else {
                                    if (rangeRng == null) {
                                        var infPower7: Float;
                                        infPower7 = infPower5[0];
                                        var rangeUpper: Float = infPower5[1];
                                        infPower3 = infPower7 + Math.random() * (rangeUpper - infPower7);
                                    } else {
                                        var infPower8: Float;
                                        infPower8 = infPower5[0];
                                        var seed2: Float;
                                        seed2 = (rangeRng.seed * 16807.0) % 2147483647.0;
                                        rangeRng.seed = seed2;
                                        infPower3 = infPower8 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (infPower5[1] - infPower8);
                                    }
                                }
                            }
                        }
                    default:
                        infPower3 = 0.0;
                }
            }
            this.damage = infPower3;
            var infPower2: Dynamic = this.inf.power;
            var infPower9: Float;
            var rangeRng2: libs.Rand = null;
            var rangeDeterministic2: Bool = false;
            if (infPower2 == null) {
                infPower9 = 0.0;
            } else {
                var typeof3: Type.ValueType;
                typeof3 = Type.typeof(infPower2);
                switch (typeof3) {
                    case TInt, TFloat:
                        infPower9 = cast(infPower2, Float);
                    case TBool:
                        infPower9 = (cast(infPower2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var213):
                        if (var213 != hl.types.ArrayBase) {
                            if (var213 != String) {
                                infPower9 = 0.0;
                            } else {
                                var infPower10: String = (infPower2 == null ? null : Std.string(infPower2));
                                infPower9 = cast(Std.parseInt("0x" + infPower10.substr(1, 999)), Int);
                            }
                        } else {
                            var infPower11: Array<Float>;
                            infPower11 = infPower2;
                            if (infPower11.length == 1) {
                                if (!rangeDeterministic2 && !Cdb.NO_RANDOM) {
                                    var infPower12: Float;
                                    infPower12 = infPower11[0];
                                    var value5: Float;
                                    if (rangeRng2 == null) {
                                        value5 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed3: Float;
                                        seed3 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = seed3;
                                        value5 = 0.9 + ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value6: Float;
                                    value6 = infPower12 * value5;
                                    var value7: Float = (Type.typeof(infPower11[0]) == Type.ValueType.TInt ? Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) : value6);
                                    infPower9 = value7;
                                } else {
                                    infPower9 = infPower11[0];
                                }
                            } else {
                                if (rangeDeterministic2) {
                                    infPower9 = (infPower11[0] + infPower11[1]) * 0.5;
                                } else {
                                    if (rangeRng2 == null) {
                                        var infPower13: Float;
                                        infPower13 = infPower11[0];
                                        var rangeUpper2: Float = infPower11[1];
                                        infPower9 = infPower13 + Math.random() * (rangeUpper2 - infPower13);
                                    } else {
                                        var infPower14: Float;
                                        infPower14 = infPower11[0];
                                        var seed4: Float;
                                        seed4 = (rangeRng2.seed * 16807.0) % 2147483647.0;
                                        rangeRng2.seed = seed4;
                                        infPower9 = infPower14 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (infPower11[1] - infPower14);
                                    }
                                }
                            }
                        }
                    default:
                        infPower9 = 0.0;
                }
            }
            this.mobDamage = infPower9;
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
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            this.cy = levelMap.getGroundY(this.cx, this.cy);
        }
        this._teamMush = "mob";
        this.hasGravity = false;
        this.baseWeight = 0.0;
        super.set_targetable(true);
        this.hei = this.radius * 2.0;
        this.frict = 1.0;
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        var cx2: Int = this.cx;
        var cy2: Int = this.cy;
        this.inWall = levelMap2.hasColl(cx2, cy2);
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
            var dpRoomFrontHero: Int = Const.DP_ROOM_FRONT_HERO;
            var loader2: hxd.res.Loader = hxd.Res.get_loader();
            super.initSprite(assetsGameElements, "mushroomSide_bounce", 0.5, cast 1, dpRoomFrontHero, true, null, ImageExtender.toNormalMap((cast loader2.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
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
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            this.cy = levelMap.getGroundY(this.cx, this.cy);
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
            var dir: Int = (this.sideOfTheRoom >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir) {
                this.onDirChange(dir);
            }
            @:bypassAccessor this.dir = dir;
            var spr: HSprite = this.spr;
            spr.scaleX = this.sideOfTheRoom;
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
        var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
        var indexOf2: Int = group.indexOf("bounce", null);
        if (indexOf2 != -1) {
            this.spr.get_anim().play("bounce", null, null);
        } else {
            var anim2: AnimManager = this.spr.get_anim();
            var group2: String = (!anim2.destroyed && anim2.stack.length > 0 ? anim2.stack[0].group : null);
            var indexOf3: Int = group2.indexOf("throw", null);
            if (indexOf3 != -1) {
                this.spr.get_anim().play("throw", null, null).loop(null);
            } else {
                var anim3: AnimManager;
                anim3 = this.spr.get_anim();
                var group3: String = (!anim3.destroyed && anim3.stack.length > 0 ? anim3.stack[0].group : null);
                if (group3.indexOf("appear", null) != -1) {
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
                var play: AnimManager;
                play = this.spr.get_anim().play("mushroomSide_bounce", null, null);
                if (!play.destroyed && play.stack.length > 0) {
                    play.stack[play.stack.length - 1].speed = 1.0;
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
            var audioTmp = this._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_gardener_mushroom_bounce.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_gardener_mushroom_popUp.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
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
        for (current in (cast th.currents : Array<{ var e: Entity; var out: Bool; var score: Float; }>)) {
            if (!current.out) {
                targets.push(current.e);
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
                var value: Float;
                if (e == null) {
                    value = 99999.0;
                } else {
                    var roundtripScale: Float = 0.020833333333333332;
                    var value2: Float;
                    value2 = this.cx + this.xr - (e.cx + e.xr);
                    var value3: Float;
                    value3 = this.cy + this.yr - roundtripScale * this.hei - (e.cy + e.yr - roundtripScale * e.hei);
                    value = value2 * value2 + value3 * value3;
                }
                distC = Math.sqrt(value);
            }
            var dmg: Float;
            dmg = 1.0;
            var value4: Float;
            if (e._team == this._level.teamHero) {
                value4 = dmg * this.damage;
                dmg = value4;
            } else {
                if (e._team == this._level.teamMob) {
                    value4 = dmg * this.mobDamage;
                    dmg = value4;
                } else {
                    value4 = dmg * Math.max(this.damage, this.mobDamage);
                    dmg = value4;
                }
            }
            if (value4 == 0.0) {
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
                    var value5: Float;
                    value5 = (this.cx + this.xr) * 24.0;
                    var value6: Float;
                    value6 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var value7: Float;
                    value7 = (e.cx + e.xr) * 24.0;
                    var value8: Float;
                    value8 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    dist = Math.sqrt((value5 - value7) * (value5 - value7) + (value6 - value8) * (value6 - value8));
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
        var viewport: Viewport = this._level.viewport;
        var margin: Int = 100;
        var value9: Float = (this.cx + this.xr) * 24.0 - viewport.x;
        var flag: Bool;
        if ((value9 < 0.0 ? -value9 : value9) <= ((viewport.wid >> 1) + margin : Float)) {
            var value10: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5 - viewport.y;
            flag = (value10 < 0.0 ? -value10 : value10) <= ((viewport.hei >> 1) + margin : Float);
        } else {
            flag = false;
        }
        if (flag) {
            var shakeForce: Float = (touchedWall ? 1.0 : 0.5);
            this._level.viewport.shakeS(shakeForce, shakeForce, 1.0);
            var value11: Null<Float> = 0.3;
            var value12: Null<Float> = 0.05;
            if (value12 == null) {
                value12 = 0.1;
            }
            if (value11 == null) {
                value11 = 0.35;
            }
            this._level.fx.customMask(7625956, cast(value11, Float), 0.04, cast(value12, Float), cast(value12, Float) * 1.5, null);
            Boot.ME.slowMo(0.05, 0.0, true, null);
            FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 7625956, 600.0, 2.5, 1.5, null);
            this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.range * 24.0, 300543, 4871097);
        }
        var audioTmp = this._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/enm/enm_gardener_mushroom_explode.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        var flag2: Bool;
        if (this.coll != null) {
            var coll3: en.mob.boss.GardenerBoss = this.coll;
            flag2 = !(coll3.life > 0 && !coll3.destroyed);
        } else {
            flag2 = false;
        }
        if (flag2) {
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
        var dir: Int = (this.sideOfTheRoom >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        var flag: Bool;
        if (this.inWall) {
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            flag = !(levelMap.hasColl(cx2, cy2));
        } else {
            flag = false;
        }
        if (flag) {
            this.inWall = false;
        }
        super.fixedUpdate();
        if (this.sideOfTheRoom == 0) {
            var gameHero: en.Hero = this._level.game.hero;
            var flag2: Bool;
            if (gameHero._level != null) {
                var levelMap2: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                if (levelMap2 != null) {
                    var levelMap3: LevelMap = (gameHero._level == null ? null : gameHero._level.map);
                    var cx3: Int;
                    cx3 = gameHero.cx;
                    var n: Int;
                    n = gameHero.cy + 1;
                    var levelMap4: LevelMap;
                    var cx: Int;
                    var cy: Int;
                    if ((levelMap3.hasColl(cx3, n)) && gameHero.yr >= (gameHero._level == null ? null : gameHero._level.map).getGroundYr(gameHero.cx, gameHero.cy, gameHero.xr, gameHero.yr) && gameHero.dy == 0.0) {
                        flag2 = true;
                    } else {
                        if (!gameHero.ignoreSlopes && Math.abs(gameHero.dy) < 0.1) {
                            if (gameHero._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = gameHero._level.map;
                            }
                            cx = gameHero.cx;
                            cy = gameHero.cy;
                            flag2 = cx >= 0 && cx < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && levelMap4.collisions[cx + cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag2 = false;
                        }
                    }
                } else {
                    flag2 = false;
                }
            } else {
                flag2 = false;
            }
            if (!flag2 && this._level.game.hero.dy > 0.0 && (this._level.game.hero.cx == this.cx || this._level.game.hero.cx - 1 == this.cx || this._level.game.hero.cx + 1 == this.cx) && (this._level.game.hero.cy == this.cy - 1 && this._level.game.hero.yr > 0.5 || this._level.game.hero.cy == this.cy)) {
                this.bounce();
            }
        } else {
            var gameHero2: en.Hero = this._level.game.hero;
            var value: Float;
            if (gameHero2 == null) {
                value = 99999.0;
            } else {
                var value2: Float;
                if (gameHero2 == null) {
                    value2 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value3: Float;
                    value3 = this.cx + this.xr - (gameHero2.cx + gameHero2.xr);
                    var value4: Float;
                    value4 = this.cy + this.yr - roundtripScale * this.hei - (gameHero2.cy + gameHero2.yr - roundtripScale * gameHero2.hei);
                    value2 = value3 * value3 + value4 * value4;
                }
                value = Math.sqrt(value2);
            }
            var flag3: Bool;
            if (!(value < 1.5)) {
                var gameHero3: en.Hero;
                gameHero3 = this._level.game.hero;
                var value5: Float;
                if (gameHero3 == null) {
                    value5 = 99999.0;
                } else {
                    var value6: Float;
                    if (gameHero3 == null) {
                        value6 = 99999.0;
                    } else {
                        var roundtripScale:Float = 0.020833333333333332;
                        var value7: Float;
                        value7 = this.cx + this.xr - (gameHero3.cx + gameHero3.xr);
                        var value8: Float;
                        value8 = this.cy + this.yr - roundtripScale * this.hei - (gameHero3.cy + gameHero3.yr - roundtripScale * gameHero3.hei);
                        value6 = value7 * value7 + value8 * value8;
                    }
                    value5 = Math.sqrt(value6);
                }
                flag3 = value5 < 2.5 && (this._level.game.hero.cx < this.cx && this.sideOfTheRoom == 1 || this.cx < this._level.game.hero.cx && this.sideOfTheRoom == -1);
            } else {
                flag3 = true;
            }
            if (flag3) {
                this._level.game.hero.dx = 0.0;
                this._level.game.hero.dy = 0.0;
                this._level.game.hero.bdx = 0.0;
                this._level.game.hero.bdy = 0.0;
                this._level.game.hero.cx = this.cx + this.sideOfTheRoom;
                this._level.game.hero.cy = this.cy - 1;
                this.bounce();
            }
        }
        var flag4: Bool;
        if (this.thrown) {
            var gameHero4: en.Hero = this._level.game.hero;
            var value9: Float;
            if (gameHero4 == null) {
                value9 = 99999.0;
            } else {
                var value10: Float;
                if (gameHero4 == null) {
                    value10 = 99999.0;
                } else {
                    var roundtripScale:Float = 0.020833333333333332;
                    var value11: Float;
                    value11 = this.cx + this.xr - (gameHero4.cx + gameHero4.xr);
                    var value12: Float;
                    value12 = this.cy + this.yr - roundtripScale * this.hei - (gameHero4.cy + gameHero4.yr - roundtripScale * gameHero4.hei);
                    value10 = value11 * value11 + value12 * value12;
                }
                value9 = Math.sqrt(value10);
            }
            flag4 = value9 < 2.0;
        } else {
            flag4 = false;
        }
        if (flag4) {
            this.killCounter = 1;
        }
        if (this.dy < 0.0 && !this.thrown) {
            this.kill();
        }
        var flag5: Bool;
        if (this.spr != null && this.spr.get_anim() != null && (this.dx != 0.0 || this.dy != 0.0)) {
            var anim: AnimManager = this.spr.get_anim();
            var group: String = (!anim.destroyed && anim.stack.length > 0 ? anim.stack[0].group : null);
            flag5 = group != "throw";
        } else {
            flag5 = false;
        }
        if (flag5) {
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
        var value: Float;
        if (this.spr != null) {
            value = this.spr.y;
        } else {
            value = (this.cy + this.yr) * 24.0;
        }
        @:bypassAccessor spr2.y = value - this.radius;
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        @:bypassAccessor spr3.scaleX = this.sprScaleX;
        var spr4: HSprite = this.spr;
        spr4.posChanged = true;
        @:bypassAccessor spr4.scaleY = this.sprScaleY;
        var flag: Bool;
        if (this._level != null) {
            var levelMap: LevelMap;
            if (this._level == null) {
                levelMap = null;
            } else {
                levelMap = this._level.map;
            }
            if (levelMap != null) {
                var levelMap2: LevelMap;
                if (this._level == null) {
                    levelMap2 = null;
                } else {
                    levelMap2 = this._level.map;
                }
                var cx2: Int;
                cx2 = this.cx;
                var n: Int;
                n = this.cy + 1;
                if (levelMap2.hasColl(cx2, n) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                    flag = true;
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap3: LevelMap;
                    if (this._level == null) {
                        levelMap3 = null;
                    } else {
                        levelMap3 = this._level.map;
                    }
                    var cx: Int;
                    cx = this.cx;
                    var cy: Int;
                    cy = this.cy;
                    flag = cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei && levelMap3.collisions[cx + cy * levelMap3.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (!flag) {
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
