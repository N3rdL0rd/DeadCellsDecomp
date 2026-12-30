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

enum __ClosureCtx_7697 {
    Ctx(arg0: en.Grenade, arg1: Rows.AffixRow);
}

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
        var var27: Int = (parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var27) {
            this.onDirChange(var27);
        }
        @:bypassAccessor this.dir = var27;
        this.dx = cast(initSpeed, Float);
        var var33: Float = (Math.abs(this.dx) > 0.25 ? cast(friction, Float) : 1.0);
        this.frict = var33;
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
        var var4: LevelMap;
        var var28: LevelMap;
        var arg0Cx: Int;
        var var30: Int;
        var arg0Yr: Float;
        var var10: LevelMap;
        var groundYr: Float;
        var var20: Bool;
        var var53: LevelMap;
        var var55: Int;
        var var56: Int;
        var20 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && { var var53 = (this._level == null ? null : this._level.map); var var55 = this.cx; var var56 = this.cy; var55 >= 0 && var55 < var53.wid && var56 >= 0 && var56 < var53.hei && var53.collisions[var55 + var56 * var53.wid] & 512 != 0; });
        var target: Float = (var20 ? 1.0 : 0.0);
        chan.set_volume(chan.volume + (target - chan.volume) * 0.1);
    });
    }

    public override function initGfx(): Void {
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var var5: String = this.isFromHero ? "cannonballAlly" : "cannonball";
        spr2.set(assetsGameElements, var5);
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var var33: Null<Float> = 0.5;
        var var34: Null<Float> = 0.5;
        if (var34 == null) {
            var34 = 0.0;
        }
        if (var33 == null) {
            var33 = 0.0;
        }
        var var35: Null<Bool> = null;
        var var36: h2d.Object = null;
        var hSprite: HSprite = new HSprite(Assets.gameElements, this.isFromHero ? "cannonballAllyLight" : "cannonballLight", 0, var36);
        if (var36 != null) {
            var36.addChild(hSprite);
        }
        var pivot3: SpritePivot = hSprite.pivot;
        pivot3.centerFactorX = var33;
        pivot3.centerFactorY = var34;
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (var35 != null) {
            hSprite.smooth = var35;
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
            var var10: pr.Level = rtCaptured._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * rtCaptured.dmgMul, null);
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
                var var138: Float;
                var var31: libs.Rand;
                var31 = null;
                var var136: Bool;
                var136 = false;
                if (propsPower == null) {
                    var138 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsPower);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var138 = cast(propsPower, Float);
                        case TBool:
                            var138 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var var40: Array<Float>;
                            var40 = propsPower;
                            if (var40.length == 1) {
                                if (var136 || Cdb.NO_RANDOM) {
                                    var138 = var40[0];
                                } else {
                                    var var154: Float = var40[0];
                                    var var160: Float;
                                    if (var31 == null) {
                                        var160 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var var165: Float = (var31.seed * 16807.0) % 2147483647.0;
                                        var31.seed = var165;
                                        var160 = 0.9 + ((Std.int(var165) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var var177: Float = var154 * var160;
                                    var138 = (Type.typeof(var40[0]) == Type.ValueType.TInt ? Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0))) : var177);
                                }
                            } else {
                                if (var136) {
                                    var138 = (var40[0] + var40[1]) * 0.5;
                                } else {
                                    if (var31 == null) {
                                        var var208: Float = var40[0];
                                        var var214: Float = var40[1];
                                        var138 = var208 + Math.random() * (var214 - var208);
                                    } else {
                                        var var224: Float = var40[0];
                                        var var232: Float = (var31.seed * 16807.0) % 2147483647.0;
                                        var31.seed = var232;
                                        var138 = var224 + ((Std.int(var232) & 1073741823) : Int) % 10007 / 10007.0 * (var40[1] - var224);
                                    }
                                }
                            }
                        case TClass(String):
                            var138 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                        default:
                            var138 = 0.0;
                    }
                }
                var var264: Int;
                var264 = Std.int((var138 > 0.0 ? var138 + 0.5 : (var138 < 0.0 ? var138 - 0.5 : 0.0)));
                var hero2: en.Hero;
                hero2 = pr.Game.ME.hero;
                var var265: Int;
                var265 = 0;
                var rtBound:Int = var264;
                while (var265 < rtBound) {
                    var265++;
                    var create2: en.mob.S_HeroChicken;
                    create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                    hero2.addSideKick(create2);
                    create2.set_team(hero2._team);
                    create2.parent = hero2;
                    create2.dx = 0.2 * hero2.dir;
                    create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                    create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
                        var var25: Rows.AffixRow = Data.affix.byId.get("OilDeploy");
                        var radius = cast(var25.props.radius,Float);
                        Bresenham.iterateDisc(this.cx,this.cy,Std.int(radius),function(inf:Int,var2:Int){
                            if (self.sightCheckCase(inf, var2, (null : Null<Int>))) {
                                self._level.addAreaAffectS(inf, var2, cast(var25.props.aoeDuration, Float), 94, cast(var25.props.aoeDuration, Float), 0.0, null);
                            }
                        });
                    }
                    if (super.hasReceivedAffix("PoisonDeploy")) {
                        var var116: Rows.AffixRow = Data.affix.byId.get("PoisonDeploy");
                        var radius = cast(var116.props.radius,Float);
                        Bresenham.iterateDisc(this.cx,this.cy,Std.int(radius),function(inf:Int,var2:Int){
                            if (self.sightCheckCase(inf, var2, (null : Null<Int>))) {
                                var var10: pr.Level = self._level;
                                var var25: Float = 0.7 + Math.random() * 0.5;
                                var var34: Float = (self.brutalityTier + self.survivalTier + self.tacticTier) / 3.0;
                                var10.addAreaAffectS(inf, var2, var25 * cast(var116.props.aoeDuration, Float), 90, cast(var116.props.duration, Float), Const.scaleHeroValueToTier(var116.props.dps, Std.int(var34)) * self.dmgMul, null);
                            }
                        });
                    }
                    if (super.hasReceivedAffix("MiracleOfLife") && Math.random() < cast((cast Data.affix.byId.get("MiracleOfLife") : Rows.AffixRow).props.prct, Float)) {
                        var var31: Rows.MobRow = Data.mob.byId.get("S_HeroChicken");
                        var var147: Rows.AffixRow = Data.affix.byId.get("MiracleOfLife");
                        var var149: Dynamic = var147.props.power;
                        var randomSource:libs.Rand=null; var average=false; var var152: Float;
                        if (var149 == null) {
                            var152 = 0.0;
                        } else {
                            var var34: Type.ValueType = Type.typeof(var149);
                            switch (var34) {
                                case TInt, TFloat:
                                    var152 = cast(var149, Float);
                                case TBool:
                                    var152 = (cast(var149, Bool) == true ? 1.0 : 0.0);
                                case TClass(Array):
                                    var var41: Array<Float> = var149;
                                    if (var41.length == 1) {
                                        if(average||Cdb.NO_RANDOM){var152 = var41[0];}else{
                                            var var168: Float = var41[0];
                                            var var174: Float;
                                            if (randomSource == null) {
                                                var174 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var var179: Float = (randomSource.seed * 16807.0) % 2147483647.0;
                                                randomSource.seed = var179;
                                                var174 = 0.9 + ((Std.int(var179) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var191: Float = var168 * var174;
                                            var var204:Float = if(Type.typeof(var41[0])==Type.ValueType.TInt) Std.int((var191>0.?var191+0.5:(var191<0.?var191-0.5:0.))) else var191;var152=var204;
                                        }
                                    } else {
                                        if (average) {
                                            var152 = (var41[0] + var41[1]) * 0.5;
                                        } else {
                                            if (randomSource == null) {
                                                var var222: Float = var41[0];
                                                var hi=var41[1];
                                                var152 = var222 + Math.random() * (hi - var222);
                                            } else {
                                                var var238: Float = var41[0];
                                                var var246: Float = (randomSource.seed * 16807.0) % 2147483647.0;
                                                randomSource.seed = var246;
                                                var152 = var238 + ((Std.int(var246) & 1073741823) : Int) % 10007 / 10007.0 * (var41[1] - var238);
                                            }
                                        }
                                    }
                                case TClass(String):
                                    var152=cast(Std.parseInt("0x"+(var149==null?null:Std.string(var149)).substr(1,999)),Int);
                                default:
                                    var152 = 0.0;
                            }
                        }
                        var var277: Int = Std.int((var152 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0)));
                        var var51: en.Hero = pr.Game.ME.hero;
                        for(idx in 0...var277){
                            var var285: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                            var var56=en.Mob.create(var31.id,this._level,this.cx,this.cy,Std.int(var285));
                            var var60: en.mob.S_HeroChicken = (cast var56 : en.mob.S_HeroChicken);
                            var51.addSideKick(var60);
                            var60.set_team(var51._team);
                            var60.parent = var51;
                            var60.dx = 0.2 * var51.dir;
                            var60.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                            var60.setDurationS(cast(var147.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
        var var16: Float = (Math.abs(this.dx) > 0.25 ? this.friction : 1.0);
        this.frict = var16;
        var var18: Float = Math.abs(this.dx);
        if (var18 < 0.25) {
            this.dx = 0.25 * this.dir;
        }
        var var10: Bool;
        if (!this.announced) {
            var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1551892480);
            var var24: Float = (get2 == null ? 0.0 : get2.frames);
            var10 = var24 / this.cd.baseFps <= this.announcedTime;
        } else {
            var10 = false;
        }
        if (var10 && !this.isFromHero) {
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
            var var10: pr.Level = rtCaptured._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = (rtCaptured.brutalityTier + rtCaptured.survivalTier + rtCaptured.tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast(get5.props.aoeDuration, Float), 90, cast(get5.props.duration, Float), Const.scaleHeroValueToTier(get5.props.dps, Std.int(var34)) * rtCaptured.dmgMul, null);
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
                    var var138: Float;
                    var var28: libs.Rand;
                    var28 = null;
                    var var136: Bool;
                    var136 = false;
                    if (propsPower == null) {
                        var138 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsPower);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var138 = cast(propsPower, Float);
                            case TBool:
                                var138 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var var37: Array<Float>;
                                var37 = propsPower;
                                if (var37.length == 1) {
                                    if (var136 || Cdb.NO_RANDOM) {
                                        var138 = var37[0];
                                    } else {
                                        var var154: Float = var37[0];
                                        var var160: Float;
                                        if (var28 == null) {
                                            var160 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var var165: Float = (var28.seed * 16807.0) % 2147483647.0;
                                            var28.seed = var165;
                                            var160 = 0.9 + ((Std.int(var165) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var var177: Float = var154 * var160;
                                        var138 = (Type.typeof(var37[0]) == Type.ValueType.TInt ? Std.int((var177 > 0.0 ? var177 + 0.5 : (var177 < 0.0 ? var177 - 0.5 : 0.0))) : var177);
                                    }
                                } else {
                                    if (var136) {
                                        var138 = (var37[0] + var37[1]) * 0.5;
                                    } else {
                                        if (var28 == null) {
                                            var var208: Float = var37[0];
                                            var var214: Float = var37[1];
                                            var138 = var208 + Math.random() * (var214 - var208);
                                        } else {
                                            var var224: Float = var37[0];
                                            var var232: Float = (var28.seed * 16807.0) % 2147483647.0;
                                            var28.seed = var232;
                                            var138 = var224 + ((Std.int(var232) & 1073741823) : Int) % 10007 / 10007.0 * (var37[1] - var224);
                                        }
                                    }
                                }
                            case TClass(String):
                                var138 = cast(Std.parseInt("0x" + (propsPower == null ? null : Std.string(propsPower)).substr(1, 999)), Int);
                            default:
                                var138 = 0.0;
                        }
                    }
                    var var263: Int;
                    var263 = Std.int((var138 > 0.0 ? var138 + 0.5 : (var138 < 0.0 ? var138 - 0.5 : 0.0)));
                    var hero2: en.Hero;
                    hero2 = pr.Game.ME.hero;
                    var var264: Int;
                    var264 = 0;
                    var rtBound:Int = var263;
                    while (var264 < rtBound) {
                        var264++;
                        var create2: en.mob.S_HeroChicken;
                        create2 = (cast en.Mob.create(get4.id, this._level, this.cx, this.cy, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) : en.mob.S_HeroChicken);
                        hero2.addSideKick(create2);
                        create2.set_team(hero2._team);
                        create2.parent = hero2;
                        create2.dx = 0.2 * hero2.dir;
                        create2.bump((0.4 + Math.random() * 0.4) * (Std.random(2) * 2 - 1), -(0.5 + Math.random() * 0.30000000000000004), null);
                        create2.setDurationS(cast(get6.props.duration, Float) * (0.9 + Math.random() * 0.09999999999999998));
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
        var reflectLight2: HSprite = this.reflectLight;
        if (reflectLight2 != null && reflectLight2.parent != null) {
            reflectLight2.parent.removeChild(reflectLight2);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        var var25: Float = spr2.rotation + this.dx * super.get_tmod();
        spr2.rotation = var25;
        var reflectLight2: HSprite = this.reflectLight;
        reflectLight2.x = this.spr.x;
        reflectLight2.y = this.spr.y;
        var get2: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1551892480);
        var var32: Float = (get2 == null ? 0.0 : get2.frames);
        if (var32 / this.cd.baseFps < this.triggerDelay * 0.25 && !this.cd._hasSetS(1514143744, 0.1, false)) {
            super.colorBlink(16777215, null, null);
        } else {
            var get4: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(1551892480);
            var var74: Float = (get4 == null ? 0.0 : get4.frames);
            if (var74 / this.cd.baseFps < this.triggerDelay * 0.5 && !this.cd._hasSetS(1514143744, 0.3, false)) {
                super.colorBlink(16777215, null, null);
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.gr.RollingBomb.__eclids;
    }

    @:generated public static function __anon_22987(arg0: __ClosureCtx_7697, inf: Int, var2: Int): Void {
        if ((switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).sightCheckCase(inf, var2, false, null)) {
            (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; })._level.addAreaAffectS(inf, var2, cast((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.aoeDuration, Float), 94, cast((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.aoeDuration, Float), 0.0, null);
        }
    }

    @:generated public static function __anon_22988(arg0: __ClosureCtx_7697, inf: Int, var2: Int): Void {
        if ((switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).sightCheckCase(inf, var2, false, null)) {
            var var10: pr.Level = (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; })._level;
            var var25: Float = 0.7 + Math.random() * 0.5;
            var var34: Float = ((switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).brutalityTier + (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).survivalTier + (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).tacticTier) / 3.0;
            var10.addAreaAffectS(inf, var2, var25 * cast((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.aoeDuration, Float), 90, cast((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.duration, Float), Const.scaleHeroValueToTier((switch (arg0) { case __ClosureCtx_7697.Ctx(_, __param): __param; }).props.dps, Std.int(var34)) * (switch (arg0) { case __ClosureCtx_7697.Ctx(__param, _): __param; }).dmgMul, null);
        }
    }
}
