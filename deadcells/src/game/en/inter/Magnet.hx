// This file has been completely decompiled.
package en.inter;

import level.LevelAudio.Event;
import level.LevelMap;

class Magnet extends en.Interactive {
    public static var __eclids: Array<Int> = [12610, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Magnet);

    public var infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
    public var item: tool.InventItem;

    public function new(lvl: pr.Level, x: Int, y: Int, radius: Float, tier: Int, i: tool.InventItem) {
        super(lvl, x, y);
        this.item = i;
        super.setBrutalityTier(tier);
        super.setSurvivalTier(tier);
        super.setTacticTier(tier);
        super.set_team(this._level.teamHero);
        this.radius = radius;
        this.hei = 60.0;
        super.set_targetable(false);
        super.disableAllPhysics();
    }

    public override function init(): Void {
        super.init();
        this.infos = Data.item.byId.get("MagnetGrenade");
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(132120576, cast(this.infos.props.duration, Float) * this.cd.baseFps, false);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_grenade_gravityloop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = 0.06 * this.cd.baseFps;
        var var9: Bool;
        if (cd2.fastCheck.exists(-1866465280)) {
            var9 = true;
        } else {
            var var10: Float = Math.ffloor(var36 * 1000.0);
            var10 /= 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1866465280);
            if (get2 == null || !(var10 < get2.frames) || !false) {
                if (var10 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var10;
                    } else {
                        var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(-1866465280, var10);
                        cd2.fastCheck.set(-1866465280, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.electricBall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10.8, 5429502, 5329407);
            var var29: Bool;
            if (this._level != null) {
                if ((this._level == null ? null : this._level.map) != null) {
                    if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            var29 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                var lmap2: LevelMap = (this._level == null ? null : this._level.map);
                                var cx2: Int = this.cx;
                                var cy2: Int = this.cy;
                                var29 = cx2 >= 0 && cx2 < lmap2.wid && cy2 >= 0 && cy2 < lmap2.hei && lmap2.collisions[cx2 + cy2 * lmap2.wid] & 512 != 0;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var lmap3: LevelMap = (this._level == null ? null : this._level.map);
                            var cx3: Int = this.cx;
                            var cy3: Int = this.cy;
                            var29 = cx3 >= 0 && cx3 < lmap3.wid && cy3 >= 0 && cy3 < lmap3.hei && lmap3.collisions[cx3 + cy3 * lmap3.wid] & 512 != 0;
                        } else {
                            var29 = false;
                        }
                    }
                } else {
                    var29 = false;
                }
            } else {
                var29 = false;
            }
            if (var29) {
                this._level.fx.electricGround((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 6245072);
            }
        }
        if (!this.cd._hasSetS(-1864368128, 0.06, false)) {
            this._level.fx.magnetArea((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 5329407);
        }
    }

    public function magnetAll(all: Array<Entity>, pow_: Float): Void {
        for (e in all) {
            if (Std.is(e, en.Mob) && e._team != this._level.teamMob) {
                continue;
            }
            var var25: Bool;
            if (e.canBeHitBy(this)) {
                var var17: Float;
                if (e == null) {
                    var17 = 99999.0;
                } else {
                    var x1: Float = (this.cx + this.xr) * 24.0;
                    var y1: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                    var x2: Float = (e.cx + e.xr) * 24.0;
                    var y2: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var17 = Math.sqrt((x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2));
                }
                var25 = var17 <= this.radius;
            } else {
                var25 = false;
            }
            if (var25) {
                var p: Float;
                p = pow_ * (0.7 / e.frict);
                var a: Float = Math.atan2((this.cy + this.yr) * 24.0 - this.hei * 0.5 - ((e.cy + e.yr) * 24.0 - e.hei * 0.5), (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0);
                var var35: Bool;
                var35 = e._level != null && (e._level == null ? null : e._level.map) != null && ((e._level == null ? null : e._level.map).hasColl(e.cx, e.cy + 1) && e.yr >= (e._level == null ? null : e._level.map).getGroundYr(e.cx, e.cy, e.xr, e.yr) && e.dy == 0.0 || !e.ignoreSlopes && Math.abs(e.dy) < 0.1 && ({ var slopeMap: LevelMap = (e._level == null ? null : e._level.map); var slopeX: Int = e.cx; var slopeY: Int = e.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
                if (var35) {
                    var var155: Float;
                    var155 = Math.cos(a) * p;
                    e.bump(var155, 0.0, null);
                } else {
                    var var158: Float;
                    var158 = Math.cos(a) * p;
                    var var160: Float;
                    var160 = Math.sin(a) * p;
                    e.bump(var158, var160, null);
                }
                var35 = Std.is(e, en.Grenade);
                if (var35 && !Std.is(e, en.gr.RepeledGrenade) && e._team == this._level.teamMob) {
                    var tier: Float = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                    for (g in (cast e : en.Grenade).counter(this.item, Std.int(tier), false)) {
                        g.cancelVelocities();
                    }
                }
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (!this.cd.fastCheck.exists(132120576)) {
            this.explode();
            super.destroy();
        }
        var magnetPower: Dynamic = this.infos.props.power;
        this.magnetAll(pr.Level.inlineL41(this._level.entitiesByClass, 27931), cast(magnetPower, Float));
        this.magnetAll(pr.Level.inlineL41(this._level.entitiesByClass, 32068), 0.33 * cast(magnetPower, Float));
        this.magnetAll(pr.Level.inlineL41(this._level.entitiesByClass, 35645), cast(magnetPower, Float));
    }

    public function explode(): Void {
        var range: Null<Float> = this.infos.props.range;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(cast(range, Float), null);
        var var12: Array<Entity> = ([] : Array<Entity>);
        for (var19 in th.currents) {
            if (!var19.out) {
                var12.push(var19.e);
            }
        }
        var targets: Array<Entity> = var12;
        for (e in targets) {
            var infosProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
            infosProps = this.infos.props;
            var power22: Dynamic;
            power22 = infosProps.power2;
            var a: tool.atk.AttackData;
            a = tool.atk.AttackUtils.createFromHeroItem(this, this.item, infosProps.power2);
            a.setTag(14, this.item.hasTag("Ranged"));
            a.setTag(24, true);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess() && this._level.game.hero != null) {
                var dotDmg: Float;
                dotDmg = this._level.game.hero.getDoTValue(this.item, this.infos.props.dps, e, null);
                e.setAffectS(91, cast(this.infos.props.duration2, Float), dotDmg, null);
            }
        }
        this._level.fx.elecNova((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(range, Float));
        var var96: Null<Float> = 0.2;
        var var36: Null<Float> = 0.1;
        if (var36 == null) {
            var36 = 0.1;
        }
        if (var96 == null) {
            var96 = 0.35;
        }
        this._level.fx.customMask(5429502, cast(var96, Float), 0.04, cast(var36, Float), cast(var36, Float) * 1.5, null);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 3158271, 24.0 * cast(range, Float), 0.8, cast 2, null);
        this._level.viewport.shakeS(0.5, 0.5, 1.0);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/env/explode.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        this.onExplode();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Magnet.__eclids;
    }

    public override function getCLID(): Int {
        return en.inter.Magnet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.Magnet.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
    }

    public dynamic function onExplode(): Void {
    }
}
