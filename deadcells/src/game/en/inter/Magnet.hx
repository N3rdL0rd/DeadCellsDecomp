// This file has been completely decompiled.
package en.inter;

import level.LevelAudio.Event;
import level.LevelMap;

class Magnet extends en.Interactive {
    public static var __eclids: Array<Int> = [12610, 47977, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.Magnet);

    public var infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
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
        var cdInst: tool.Cooldown.CdInst;
        super.init();
        this.infos = Data.item.byId.get("MagnetGrenade");
        var cd2: tool.Cooldown = this.cd;
        var var38: Float = Math.ffloor(cast(this.infos.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(132120576);
        if (get2 == null || !(var38 < get2.frames) || !false) {
            if (var38 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var38;
                } else {
                    cdInst = new tool.Cooldown.CdInst(132120576, var38);
                    cd2.fastCheck.set(132120576, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_grenade_gravityloop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function canBeActivated(by: en.Hero): Bool {
        return false;
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var var10: Float;
        var cdInst: tool.Cooldown.CdInst;
        var var20: LevelMap;
        var var67: LevelMap;
        var cx2: Int;
        var var71: Int;
        var yr2: Float;
        var var23: LevelMap;
        var var29: Bool;
        var var98: LevelMap;
        var var100: Int;
        var var101: Int;
        var var137: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(-1866465280)) {
            var9 = true;
        } else {
            var10 = Math.ffloor(var36 * 1000.0);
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
                        cdInst = new tool.Cooldown.CdInst(-1866465280, var10);
                        cd2.fastCheck.set(-1866465280, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            this._level.fx.electricBall((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10.8, 5429502, 5329407);
            if (this._level != null) {
                if (this._level == null) {
                    var20 = null;
                } else {
                    var20 = this._level.map;
                }
                if (var20 != null) {
                    if (this._level == null) {
                        var67 = null;
                    } else {
                        var67 = this._level.map;
                    }
                    cx2 = this.cx;
                    var71 = this.cy + 1;
                    if (cx2 < 0 || cx2 >= var67.wid || var71 < 0 || var71 >= var67.hei || var67.collisions[cx2 + var71 * var67.wid] & 1 != 0) {
                        yr2 = this.yr;
                        if (this._level == null) {
                            var23 = null;
                        } else {
                            var23 = this._level.map;
                        }
                        var10 = var23.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= var10 && this.dy == 0.0) {
                            var29 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var98 = null;
                                } else {
                                    var98 = this._level.map;
                                }
                                var100 = this.cx;
                                var101 = this.cy;
                                var29 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
                            } else {
                                var29 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var98 = null;
                            } else {
                                var98 = this._level.map;
                            }
                            var100 = this.cx;
                            var101 = this.cy;
                            var29 = var100 >= 0 && var100 < var98.wid && var101 >= 0 && var101 < var98.hei && var98.collisions[var100 + var101 * var98.wid] & 512 != 0;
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
        var cd3: tool.Cooldown = this.cd;
        var var133: Float = 0.06 * this.cd.baseFps;
        if (cd3.fastCheck.exists(-1864368128)) {
            var137 = true;
        } else {
            var var141: Float = Math.ffloor(var133 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1864368128);
            if (get3 == null || !(var141 < get3.frames) || !false) {
                if (var141 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var141;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(-1864368128, var141);
                        cd3.fastCheck.set(-1864368128, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
            var137 = false;
        }
        if (!var137) {
            this._level.fx.magnetArea((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.radius, 5329407);
        }
    }

    public function magnetAll(all: Array<Entity>, pow_: Float): Void {
        var var17: Float;
        var var49: Float;
        var var53: Float;
        var var20: Float;
        var var54: Float;
        var var65: Float;
        var var25: Bool;
        var p: Float;
        var var85: Float;
        var var88: Float;
        var var92: Float;
        var var95: Float;
        var a: Float;
        var var26: LevelMap;
        var var105: LevelMap;
        var eCx: Int;
        var var109: Int;
        var eYr: Float;
        var var29: LevelMap;
        var var35: Bool;
        var var136: LevelMap;
        var var138: Int;
        var var139: Int;
        var var155: Float;
        var var158: Float;
        var var160: Float;
        var var173: Float;
        var var41: en.Grenade;
        var item2: tool.InventItem;
        var var174: Int;
        for (e in all) {
            if (Std.is(e, en.Mob) && e._team != this._level.teamMob) {
                continue;
            }
            if (e.canBeHitBy(this)) {
                if (e == null) {
                    var17 = 99999.0;
                } else {
                    var49 = (this.cx + this.xr) * 24.0;
                    var53 = (this.cy + this.yr) * 24.0;
                    var20 = this.hei;
                    var54 = var53 - this.hei * 0.5;
                    var20 = e.cx;
                    var20 += e.xr;
                    var20 *= 24.0;
                    var65 = (e.cy + e.yr) * 24.0 - e.hei * 0.5;
                    var17 = Math.sqrt((var49 - var20) * (var49 - var20) + (var54 - var65) * (var54 - var65));
                }
                var25 = var17 <= this.radius;
            } else {
                var25 = false;
            }
            if (var25) {
                p = pow_ * (0.7 / e.frict);
                var85 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                var88 = e.cy + e.yr;
                var20 = e.hei;
                var92 = var85 - (var88 * 24.0 - e.hei * 0.5);
                var95 = this.cx + this.xr;
                var20 = e.cx;
                var20 += e.xr;
                var20 *= 24.0;
                a = Math.atan2(var92, var95 * 24.0 - var20);
                if (e._level != null) {
                    if (e._level == null) {
                        var26 = null;
                    } else {
                        var26 = e._level.map;
                    }
                    if (var26 != null) {
                        if (e._level == null) {
                            var105 = null;
                        } else {
                            var105 = e._level.map;
                        }
                        eCx = e.cx;
                        var109 = e.cy + 1;
                        if (eCx < 0 || eCx >= var105.wid || var109 < 0 || var109 >= var105.hei || var105.collisions[eCx + var109 * var105.wid] & 1 != 0) {
                            eYr = e.yr;
                            if (e._level == null) {
                                var29 = null;
                            } else {
                                var29 = e._level.map;
                            }
                            var20 = e.xr;
                            var20 = var29.getGroundYr(e.cx, e.cy, e.xr, e.yr);
                            if (eYr >= var20 && e.dy == 0.0) {
                                var35 = true;
                            } else {
                                if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                    if (e._level == null) {
                                        var136 = null;
                                    } else {
                                        var136 = e._level.map;
                                    }
                                    var138 = e.cx;
                                    var139 = e.cy;
                                    var35 = var138 >= 0 && var138 < var136.wid && var139 >= 0 && var139 < var136.hei && var136.collisions[var138 + var139 * var136.wid] & 512 != 0;
                                } else {
                                    var35 = false;
                                }
                            }
                        } else {
                            if (!e.ignoreSlopes && Math.abs(e.dy) < 0.1) {
                                if (e._level == null) {
                                    var136 = null;
                                } else {
                                    var136 = e._level.map;
                                }
                                var138 = e.cx;
                                var139 = e.cy;
                                var35 = var138 >= 0 && var138 < var136.wid && var139 >= 0 && var139 < var136.hei && var136.collisions[var138 + var139 * var136.wid] & 512 != 0;
                            } else {
                                var35 = false;
                            }
                        }
                    } else {
                        var35 = false;
                    }
                } else {
                    var35 = false;
                }
                if (var35) {
                    var155 = Math.cos(a) * p;
                    e.bump(var155, 0.0, null);
                } else {
                    var158 = Math.cos(a) * p;
                    var160 = Math.sin(a) * p;
                    e.bump(var158, var160, null);
                }
                var35 = Std.is(e, en.Grenade);
                if (var35 && !Std.is(e, en.gr.RepeledGrenade) && e._team == this._level.teamMob) {
                    var173 = (this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0;
                    var41 = (cast e : en.Grenade);
                    item2 = this.item;
                    var174 = Std.int(var173);
                    var35 = false;
                    for (g in var41.counter(item2, var174, false)) {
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
        var infosProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var power22: Dynamic;
        var a: tool.atk.AttackData;
        var dotDmg: Float;
        var range: Null<Float> = this.infos.props.range;
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, false, null);
        th.filterByGrenadeDistance(cast(range, Float), null);
        var var12: Array<Entity> = ([] : Array<Entity>);
        for (var19 in th.currents) {
            if (!var19.out) {
                var12.push(var19.e);
            }
        }
        var targets: Array<Entity> = var12;
        for (e in targets) {
            infosProps = this.infos.props;
            power22 = infosProps.power2;
            a = tool.atk.AttackUtils.createFromHeroItem(this, this.item, infosProps.power2);
            a.setTag(14, this.item.hasTag("Ranged"));
            a.setTag(24, true);
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess() && this._level.game.hero != null) {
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
