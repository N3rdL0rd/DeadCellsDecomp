// This file has been completely decompiled.
package en.gr;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;

class RollingBomb extends en.Grenade {
    public static var __eclids: Array<Int> = [63613, 27931, 38538];

    public var reflectLight: HSprite;
    public var triggerDelay: Float;
    public var isFromHero: Bool;
    public var friction: Float;
    public var announced: Bool;
    public var announcedTime: Float;

    public function new(parent: Entity, triggerDelay: Float, isFromHero: Null<Bool> = false, initSpeed: Null<Float> = 0.25, friction: Null<Float> = 1.0) {
        super(parent, cast 999);
        this.parent = parent;
        this.triggerDelay = triggerDelay;
        this.isFromHero = cast(isFromHero, Bool);
        this.friction = cast(friction, Float);
        var dir: Int = (parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir) {
            this.onDirChange(dir);
        }
        @:bypassAccessor this.dir = dir;
        this.dx = cast(initSpeed, Float);
        var friction2: Float = (Math.abs(this.dx) > 0.25 ? cast(friction, Float) : 1.0);
        this.frict = friction2;
        if (!cast(isFromHero, Bool)) {
            this.dy = -0.35;
            this.dx *= this.dir;
        }
        this.bounceY = 0.75;
        this.triggerOnTouchOpponent = true;
        this.announced = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1551892480, triggerDelay * this.cd.baseFps, false);
        this.offTailY = 12;
        this.announcedTime = 0.32;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - 12.0;
    }

    public override function init(): Void {
        super.init();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventOn((cast loader.loadCache("sfx/enm/enm_pirate_balls_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.volume = 0.0;
        e.holdWhile(this.isAlive, true, 0.1, function(chan: hxd.snd.Channel) {
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var arg0Cx: Int;
        var n: Int;
        var arg0Yr: Float;
        var levelMap3: LevelMap;
        var groundYr: Float;
        var flag: Bool;
        var value: LevelMap;
        var cx: Int;
        var cy: Int;
        flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var value = (this._level == null ? null : this._level.map); var cx = this.cx; var cy = this.cy; cx >= 0 && cx < value.wid && cy >= 0 && cy < value.hei && value.collisions[cx + cy * value.wid] & 512 != 0; });
        var target: Float = (flag ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var str: String = this.isFromHero ? "cannonballAlly" : "cannonball";
        spr.set(assetsGameElements, str);
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var centerFactorX: Null<Float> = 0.5;
        var centerFactorY: Null<Float> = 0.5;
        if (centerFactorY == null) {
            centerFactorY = 0.0;
        }
        if (centerFactorX == null) {
            centerFactorX = 0.0;
        }
        var smooth: Null<Bool> = null;
        var object: h2d.Object = null;
        var hSprite: HSprite = new HSprite(Assets.gameElements, this.isFromHero ? "cannonballAllyLight" : "cannonballLight", 0, object);
        if (object != null) {
            object.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = centerFactorX;
        pivot.centerFactorY = centerFactorY;
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (smooth != null) {
            hSprite.smooth = smooth;
        }
        this.reflectLight = hSprite;
        this._level.scroller.addChildAt(this.reflectLight, Const.DP_FOREGROUND);
        super.set_easeSpritePos(true);
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/enm/enm_pirate_balls_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        var rtCaptured:en.Grenade = this;
        super.onCooldownEnd(k, idx);
        if (k == "explode" && this.canTrigger() && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
            this.onTrigger();
            if (super.hasReceivedAffix("OilDeploy")) {
                var get3: Rows.AffixRow;
                get3 = Data.affix.byId.get("OilDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("PoisonDeploy")) {
                var get5: Rows.AffixRow;
                get5 = Data.affix.byId.get("PoisonDeploy");
                Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var level2: pr.Level = rtCaptured._level;
            var value: Float = 0.7 + Math.random() * 0.5;
            var value2: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, value * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(value2)) * rtCaptured.dmgMul, null);
        }
        return;
    });
            }
            if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                var get4: Rows.MobRow;
                get4 = Data.mob.byId.get("S_HeroChicken");
                var get6: Rows.AffixRow;
                get6 = Data.affix.byId.get("MiracleOfLife");
                var propsPower: Dynamic;
                propsPower = get6.props.power;
                var propsPower2: Float;
                var rand: libs.Rand;
                rand = null;
                var flag: Bool;
                flag = false;
                if (propsPower == null) {
                    propsPower2 = 0.0;
                } else {
                    var typeof: Type.ValueType;
                    typeof = Type.typeof(propsPower);
                    switch (typeof) {
                        case TInt, TFloat:
                            propsPower2 = cast(propsPower, Float);
                        case TBool:
                            propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var propsPower3: Array<Float>;
                            propsPower3 = propsPower;
                            if (propsPower3.length == 1) {
                                if (flag || Cdb.NO_RANDOM) {
                                    propsPower2 = propsPower3[0];
                                } else {
                                    var propsPower4: Float = propsPower3[0];
                                    var value3: Float;
                                    if (rand == null) {
                                        value3 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed;
                                        value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var value4: Float = propsPower4 * value3;
                                    propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                                }
                            } else {
                                if (flag) {
                                    propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                } else {
                                    if (rand == null) {
                                        var propsPower5: Float = propsPower3[0];
                                        var propsPower6: Float = propsPower3[1];
                                        propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                    } else {
                                        var propsPower7: Float = propsPower3[0];
                                        var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                        rand.seed = seed2;
                                        propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                    }
                                }
                            }
                        case TClass(String):
                            propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            propsPower2 = 0.0;
                    }
                }
                var n: Int;
                n = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                var hero: en.Hero;
                hero = pr.Game.ME.hero;
                var n2: Int;
                n2 = 0;
                var rtBound:Int = n;
                while (n2 < rtBound) {
                    n2++;
                    var create: en.mob.S_HeroChicken;
                    create = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero.addSideKick(create);
                    create.set_team(hero._team);
                    create.parent = hero;
                    create.dx = 0.2 * hero.dir;
                    create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                }
            }
            if (this.explodeSound != null) {
                this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            }
            super.destroy();
        }
    }

    public override function onTouch(e: Entity): Void {
        var self:en.Grenade=this;    if (this.canTrigger() && e.canBeHitBy(this)) {
            if(this.isFromHero && Std.is(e,en.Mob) || !this.isFromHero && Std.is(e,en.Hero) && e.affects[3].length<=0){
                if (this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
                    this.cd._setF(973078528, 99999.0 * this.cd.baseFps, false);
                    this.onTrigger();
                    if (super.hasReceivedAffix("OilDeploy")) {
                        var affix: Rows.AffixRow = Data.affix.byId.get("OilDeploy");
                        var radius = cast(affix.props.radius,Float);
                        Bresenham.iterateDisc(this.cx,this.cy,Std.int(radius),function(inf:Int,var2:Int){
                            if (self.sightCheckCase(inf, var2, (null : Null<Int>))) {
                                self._level.addAreaAffectS(inf, var2, cast(affix.props.aoeDuration, Float), 94, cast(affix.props.aoeDuration, Float), 0.0, null);
                            }
                        });
                    }
                    if (super.hasReceivedAffix("PoisonDeploy")) {
                        var affix2: Rows.AffixRow = Data.affix.byId.get("PoisonDeploy");
                        var radius = cast(affix2.props.radius,Float);
                        Bresenham.iterateDisc(this.cx,this.cy,Std.int(radius),function(inf:Int,var2:Int){
                            if (self.sightCheckCase(inf, var2, (null : Null<Int>))) {
                                var level2: pr.Level = self._level;
                                var affix: Float = 0.7 + Math.random() * 0.5;
                                var value: Float = (self.brutalityTier + self.survivalTier + self.tacticTier) / 3.0;
                                level2.addAreaAffectS(inf, var2, affix * cast(affix2.props.aoeDuration, Float), 90, cast(affix2.props.duration, Float), Const.scaleHeroValueToTier(affix2.props.dps, Std.int(value)) * self.dmgMul, null);
                            }
                        });
                    }
                    if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                        var mob: Rows.MobRow = Data.mob.byId.get("S_HeroChicken");
                        var affix3: Rows.AffixRow = Data.affix.byId.get("MiracleOfLife");
                        var power: Dynamic = affix3.props.power;
                        var randomSource:libs.Rand=null; var average=false; var power2: Float;
                        if (power == null) {
                            power2 = 0.0;
                        } else {
                            var value: Type.ValueType = Type.typeof(power);
                            switch (value) {
                                case TInt, TFloat:
                                    power2 = cast(power, Float);
                                case TBool:
                                    power2 = (cast(power, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var power3: Array<Float> = power;
                                    if (power3.length == 1) {
                                        if(average||Cdb.NO_RANDOM){power2 = power3[0];}else{
                                            var power4: Float = power3[0];
                                            var value2: Float;
                                            if (randomSource == null) {
                                                value2 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed: Float = (randomSource.seed * 16807.0) % 2147483647.0;
                                                randomSource.seed = seed;
                                                value2 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var value3: Float = power4 * value2;
                                            var value4:Float = if(Type.typeof(power3[0])==Type.ValueType.TInt) Std.int((value3>0.?value3+0.5:(value3<0.?value3-0.5:0.))) else value3;power2=value4;
                                        }
                                    } else {
                                        if (average) {
                                            power2 = (power3[0] + power3[1]) * 0.5;
                                        } else {
                                            if (randomSource == null) {
                                                var power5: Float = power3[0];
                                                var hi=power3[1];
                                                power2 = power5 + Math.random() * (hi - power5);
                                            } else {
                                                var power6: Float = power3[0];
                                                var seed2: Float = (randomSource.seed * 16807.0) % 2147483647.0;
                                                randomSource.seed = seed2;
                                                power2 = power6 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (power3[1] - power6);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    power2=cast(Std.parseInt("0x"+(power==null?null:Std.string(power)).substr(1,999)),Int);
                                default:
                                    power2 = 0.0;
                            }
                        }
                        var n: Int = Std.int((power2 > 0.0 ? power2 + 0.5 : (power2 < 0.0 ? power2 - 0.5 : 0.0)));
                        var hero: en.Hero = pr.Game.ME.hero;
                        for(idx in 0...n){
                            var value5: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                            var value6=en.Mob.create(mob.id,this._level,this.cx,this.cy,Std.int(value5));
                            var value7: en.mob.S_HeroChicken = (cast value6 : en.mob.S_HeroChicken);
                            hero.addSideKick(value7);
                            value7.set_team(hero._team);
                            value7.parent = hero;
                            value7.dx = 0.2 * hero.dir;
                            value7.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                            value7.setDurationS(cast(affix3.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                        }
                    }
                    if (this.explodeSound != null) {
                        this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                    }
                    super.destroy();
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var friction: Float = (Math.abs(this.dx) > 0.25 ? this.friction : 1.0);
        this.frict = friction;
        var dx: Float = Math.abs(this.dx);
        if (dx < 0.25) {
            this.dx = 0.25 * this.dir;
        }
        var flag: Bool;
        if (!this.announced) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1551892480);
            var frames: Float = (get2 == null ? 0.0 : get2.frames);
            flag = frames / this.cd.baseFps <= this.announcedTime;
        } else {
            flag = false;
        }
        if (flag && !this.isFromHero) {
            this.announced = true;
            this._level.fx.attackAnnounceFree((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this);
        }
    }

    public override function onOutOfGameChange(): Void {
        var rtCaptured:en.Grenade = this;
        super.onOutOfGameChange();
        if (!this.isOnScreen) {
            this.isAlwaysUpdated = true;
            if (this.canTrigger() && this.canTrigger() && !this.destroyed && !this.cd.fastCheck.exists(973078528)) {
                var cd2: tool.Cooldown;
                cd2 = this.cd;
                cd2._setF(973078528, 99999.0 * this.cd.baseFps, false);
                this.onTrigger();
                if (super.hasReceivedAffix("OilDeploy")) {
                    var get3: Rows.AffixRow;
                    get3 = Data.affix.byId.get("OilDeploy");
                    Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get3.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            rtCaptured._level.addAreaAffectS(inf, var2, cast(get3.props.aoeDuration, Float), 94, cast(get3.props.aoeDuration, Float), 0.0, null);
        }
        return;
    });
                }
                if (super.hasReceivedAffix("PoisonDeploy")) {
                    var get5: Rows.AffixRow;
                    get5 = Data.affix.byId.get("PoisonDeploy");
                    Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(get5.props.radius, Float)), (inf, var2) -> {
        if (rtCaptured.sightCheckCase(inf, var2, (null : Null<Int>))) {
            var level2: pr.Level = rtCaptured._level;
            var value: Float = 0.7 + Math.random() * 0.5;
            var value2: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            level2.addAreaAffectS(inf, var2, value * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(value2)) * rtCaptured.dmgMul, null);
        }
        return;
    });
                }
                if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                    var get4: Rows.MobRow;
                    get4 = Data.mob.byId.get("S_HeroChicken");
                    var get6: Rows.AffixRow;
                    get6 = Data.affix.byId.get("MiracleOfLife");
                    var propsPower: Dynamic;
                    propsPower = get6.props.power;
                    var propsPower2: Float;
                    var rand: libs.Rand;
                    rand = null;
                    var flag: Bool;
                    flag = false;
                    if (propsPower == null) {
                        propsPower2 = 0.0;
                    } else {
                        var typeof: Type.ValueType;
                        typeof = Type.typeof(propsPower);
                        switch (typeof) {
                            case TInt, TFloat:
                                propsPower2 = cast(propsPower, Float);
                            case TBool:
                                propsPower2 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var propsPower3: Array<Float>;
                                propsPower3 = propsPower;
                                if (propsPower3.length == 1) {
                                    if (flag || Cdb.NO_RANDOM) {
                                        propsPower2 = propsPower3[0];
                                    } else {
                                        var propsPower4: Float = propsPower3[0];
                                        var value3: Float;
                                        if (rand == null) {
                                            value3 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var seed: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed;
                                            value3 = 0.9 + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var value4: Float = propsPower4 * value3;
                                        propsPower2 = (Type.typeof(propsPower3[0]) == Type.ValueType.TInt ? Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) : value4);
                                    }
                                } else {
                                    if (flag) {
                                        propsPower2 = (propsPower3[0] + propsPower3[1]) * 0.5;
                                    } else {
                                        if (rand == null) {
                                            var propsPower5: Float = propsPower3[0];
                                            var propsPower6: Float = propsPower3[1];
                                            propsPower2 = propsPower5 + Math.random() * (propsPower6 - propsPower5);
                                        } else {
                                            var propsPower7: Float = propsPower3[0];
                                            var seed2: Float = (rand.seed * 16807.0) % 2147483647.0;
                                            rand.seed = seed2;
                                            propsPower2 = propsPower7 + ((Std.int(seed2) & 1073741823) : Int) % 10007 / 10007.0 * (propsPower3[1] - propsPower7);
                                        }
                                    }
                                }
                            case TClass(String):
                                propsPower2 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                            default:
                                propsPower2 = 0.0;
                        }
                    }
                    var n: Int;
                    n = Std.int((propsPower2 > 0.0 ? propsPower2 + 0.5 : (propsPower2 < 0.0 ? propsPower2 - 0.5 : 0.0)));
                    var hero: en.Hero;
                    hero = pr.Game.ME.hero;
                    var n2: Int;
                    n2 = 0;
                    var rtBound:Int = n;
                    while (n2 < rtBound) {
                        n2++;
                        var create: en.mob.S_HeroChicken;
                        create = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                        hero.addSideKick(create);
                        create.set_team(hero._team);
                        create.parent = hero;
                        create.dx = 0.2 * hero.dir;
                        create.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                        create.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
                    }
                }
                if (this.explodeSound != null) {
                    this._level.lAudio.playEventAt(this.explodeSound, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                }
                super.destroy();
            }
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var reflectLight: HSprite = this.reflectLight;
        if (reflectLight != null && reflectLight.parent != null) {
            reflectLight.parent.removeChild(reflectLight);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr: HSprite = this.spr;
        var rotation: Float = spr.rotation + this.dx * super.get_tmod();
        spr.rotation = rotation;
        var reflectLight: HSprite = this.reflectLight;
        reflectLight.x = this.spr.x;
        reflectLight.y = this.spr.y;
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1551892480);
        var frames: Float = (get2 == null ? 0.0 : get2.frames);
        if (frames / this.cd.baseFps < this.triggerDelay * 0.25 && !this.cd._hasSetS(1514143744, 0.1, false)) {
            super.colorBlink(16777215, null, null);
        } else {
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1551892480);
            var frames2: Float = (get4 == null ? 0.0 : get4.frames);
            if (frames2 / this.cd.baseFps < this.triggerDelay * 0.5 && !this.cd._hasSetS(1514143744, 0.3, false)) {
                super.colorBlink(16777215, null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.RollingBomb.__eclids;
    }
}
