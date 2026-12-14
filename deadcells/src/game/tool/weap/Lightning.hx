// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;
import tool.Cooldown.__ClosureCtx_8229;
import tool.Cooldown.Weapon;
import en.Active;
import UserStats;
class Lightning extends tool.Cooldown.Weapon {
    public var ticks: Int;
    public var curveDir: Int;
    public var active: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.curveDir = Std.random(2) * 2 - 1;
        this.disableSounds = true;
        for (s in this.skills) {
            s.dynOnChargeStart = () -> {
        this.ticks = 0;
        s.playChargeSfx(null, null, false, 0.0, null);
        this.owner.weaponsManager.onWeaponExecute(this);
        return;
    };
            s.dynOnCharging = (this_) -> {
        if (this_ >= 1.0) {
            this.tick();
            var active2: Bool = this.active;
            if (!active2) {
                this.active = true;
                s.playReleaseSfx(1.0, this.isActive, true, 0.2, null);
            }
        }
        return;
    };
            s.dynOnInterrupt = (this_) -> {
        var owner2: en.Hero = this.owner;
        var owner3: en.Hero = this.owner;
        this.owner._level.fx.chargeCancel((owner2.cx + owner2.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0 - owner3.hei * 0.5);
        this.dynOnInterrupt(s, this_);
        if (this.critFeedback) {
            this.stopCritFeedback();
        }
        this.active = false;
        return;
    };
        }
    }

    public function isActive(): Bool {
        if (this.active) {
            return !this.destroyed;
        }
        return false;
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 24;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - 36.0;
    }

    public function tick(): Void {
        var var14: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var c: Null<Int>;
        var var195: Int;
        var var30: String = "";
        var var35: tool.Area;
        var var229: tool.Area;
        var dotDmg: Float;
        var d1: Float;
        var eCd: tool.Cooldown;
        var var294: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var map2: LevelMap;
        var var379: Int;
        var var383: Int;
        var map3: LevelMap;
        var var408: Int;
        var var70: Bool;
        var var71: SpotFlags;
        var var416: Int;
        var var45: Float;
        var var444: Float = 0.0;
        var var509: Float;
        var typeof2: Type.ValueType;
        var var621: String;
        var var84: Array<Float>;
        var var527: Float;
        var var540: Float;
        var var553: Float;
        var var566: Float;
        var var582: Float;
        var var597: Float;
        var owner13: en.Hero;
        var var649: LevelMap;
        var var652: LevelMap;
        var cx2: Int;
        var var657: Int;
        var yr2: Float;
        var var677: LevelMap;
        var var710: Bool;
        var var690: LevelMap;
        var var692: Int;
        var var693: Int;
        var fxElectricGround: ((Float, Float, Int) -> Void);
        var owner14: en.Hero;
        var var717: Float;
        var owner2: en.Hero;
        var var92: (Void -> Void);
        var fxElectricGround2: ((Float, Float, Int) -> Void);
        var owner15: en.Hero;
        var var736: Float;
        var owner3: en.Hero;
        var var95: (Void -> Void);
        var fxElectricGround3: ((Float, Float, Int) -> Void);
        var owner16: en.Hero;
        var var757: Float;
        var owner4: en.Hero;
        var var99: (Void -> Void);
        var fxElectricGround4: ((Float, Float, Int) -> Void);
        var owner17: en.Hero;
        var var776: Float;
        var owner5: en.Hero;
        var var104: (Void -> Void);
        var fxElectricGround5: ((Float, Float, Int) -> Void);
        var owner18: en.Hero;
        var var795: Float;
        var owner6: en.Hero;
        var var110: (Void -> Void);
        var fxElectricGround6: ((Float, Float, Int) -> Void);
        var owner19: en.Hero;
        var var814: Float;
        var owner7: en.Hero;
        var var116: (Void -> Void);
        var fxElectricGround7: ((Float, Float, Int) -> Void);
        var owner20: en.Hero;
        var var833: Float;
        var owner8: en.Hero;
        var var122: (Void -> Void);
        var fxElectricGround8: ((Float, Float, Int) -> Void);
        var owner21: en.Hero;
        var var852: Float;
        var owner9: en.Hero;
        var var128: (Void -> Void);
        var fxElectricGround9: ((Float, Float, Int) -> Void);
        var owner22: en.Hero;
        var var870: Float;
        var owner10: en.Hero;
        var var134: (Void -> Void);
        var fxElectricGround10: ((Float, Float, Int) -> Void);
        var owner23: en.Hero;
        var var888: Float;
        var owner11: en.Hero;
        var var140: (Void -> Void);
        var owner24: en.Hero;
        var ownerDir: Int;
        var var909: Float;
        var userUserStats: UserStats;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var153: Float = cast(super.get_curSkillInf().props.tick, Float) * ownerCd2.baseFps;
        if (ownerCd.fastCheck.exists(1281359872)) {
            var14 = true;
        } else {
            var var156: Float = Math.ffloor(var153 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1281359872);
            if (get2 == null || var156 >= get2.frames || !false) {
                if (var156 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var156;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1281359872, var156);
                        ownerCd.fastCheck.set(1281359872, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            var14 = false;
        }
        if (var14) {
            return;
        }
        var ratio: Float = this.ticks / cast(super.get_curSkillInf().props.limit, Float);
        var propsThreshold: Float = cast(super.get_curSkillInf().props.threshold, Float);
        if (ratio >= propsThreshold && !this.critFeedback) {
            super.setCritFeedback(null);
        }
        this.ticks++;
        var propsThreshold2: Float = cast(super.get_curSkillInf().props.threshold, Float);
        if (ratio < propsThreshold2) {
            c = super.get_curSkillInf().glowColor;
        } else {
            var propsScale: Float = cast(super.get_curSkillInf().props.scale, Float);
            if (propsScale >= ratio) {
                var195 = 16762368;
            } else {
                var195 = (!(this.ticks >= cast(super.get_curSkillInf().props.limit, Float)) ? 16728064 : 16711680);
            }
            c = var195;
        }
        var range: Int = Std.int(cast 11);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam931):
                    var30 = enumParam931;
                case Active(enumParam932):
                    var30 = enumParam932;
                case Talisman(enumParam933):
                    var30 = enumParam933;
                case BagItem(enumParam934):
                    var30 = enumParam934;
                case __D_Passive:
                    var30 = null;
                case Consumable(enumParam935):
                    var30 = enumParam935;
                case PreciousLoot(enumParam936):
                    var30 = enumParam936;
                case Meta(enumParam937):
                    var30 = enumParam937;
                case Perk(enumParam938):
                    var30 = enumParam938;
                case Skin(enumParam939):
                    var30 = enumParam939;
                case Head(enumParam940):
                    var30 = enumParam940;
                case Aspect(enumParam941):
                    var30 = enumParam941;
                case BossRushStatueUnlock(enumParam942):
                    var30 = enumParam942;
            }
            item3._itemData = dataItem.byId.get(var30);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
        var owner12: en.Hero = this.owner;
        var th: tool.TargetHelper = owner12._team.get_targetHelper().init(owner12);
        if (this.areas != null) {
            var35 = this.areas[super.get_cycle()];
        } else {
            var35 = null;
        }
        th.filterByArea(var35);
        th.filterBySight(null, 30);
        th.filterUntargetables();
        th.breakables(-10.0);
        if (this.areas != null) {
            var229 = this.areas[super.get_cycle()];
        } else {
            var229 = null;
        }
        th.closestTo(th.owner, var229.widPx / 24.0, 1.0);
        var e: Entity = th.getBest();
        if (e != null) {
            this.owner._level.fx.lightningBolt(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, (8.0 + Math.random() * 7.0) * this.curveDir, cast(c, Int), cast(c, Int), null, null, null);
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            a.addTag(14);
            a.dmgType = DamageType.Electricity;
            a.setTag(2, ratio >= cast(super.get_curSkillInf().props.threshold, Float));
            a.setTag(1, !(this.ticks >= cast(super.get_curSkillInf().props.limit, Float)));
            tool.atk.AttackUtils.hit(a, e);
            if (a.isSuccess()) {
                dotDmg = this.owner.getDoTValue(this.item, this.itemInf.props.dps, e, this);
                e.setAffectS(91, cast 3, dotDmg, null);
                if (!e.cd.fastCheck.exists(1283457024)) {
                    d1 = 0.1 + Math.random() * 0.19999999999999998;
                    e.setAffectS(16, d1, 0.0, null);
                    eCd = e.cd;
                    var294 = Math.ffloor((d1 + 0.2) * e.cd.baseFps * 1000.0) / 1000.0;
                    get3 = eCd.fastCheck.get(1283457024);
                    if (get3 == null || var294 >= get3.frames || !false) {
                        if (var294 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                eCd.cdList.remove(get3);
                                get3.frames = 0.0;
                                eCd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var294;
                            } else {
                                cdInst2 = new tool.Cooldown.CdInst(1283457024, var294);
                                eCd.fastCheck.set(1283457024, cdInst2);
                                eCd.cdList.push(cdInst2);
                            }
                        }
                    }
                }
            }
            this.curveDir *= -1;
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            FlashLight.create(e._level, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, cast(c, Int), 144.0, 0.8, null, null);
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5);
        } else {
            var d: Int = 0;
            while (true) {
                if (d < range) {
                    map2 = this.owner._level.map;
                    var379 = this.owner.cx + this.owner.dir * d;
                    var383 = Std.int(this.get_shootY() / 24.0);
                    if (var379 < 0 || var379 >= map2.wid || var383 < 0 || var383 >= map2.hei || map2.collisions[var379 + var383 * map2.wid] & 1 != 0) {
                        map3 = this.owner._level.map;
                        var408 = this.owner.cx + this.owner.dir * d + Std.int(this.get_shootY() / 24.0) * map3.wid;
                        if (var408 >= map3.fastSpots.length) {
                            var70 = false;
                        } else {
                            var71 = map3.fastSpots[var408];
                            if (var71 != null) {
                                if (31 < 30) {
                                    var416 = var71.high;
                                } else {
                                    var416 = var71.low;
                                }
                                var70 = var416 & 1 << 30 != 0;
                            } else {
                                var70 = false;
                            }
                        }
                    } else {
                        var70 = true;
                    }
                } else {
                    var70 = false;
                }
                if (!var70) {
                    break;
                }
                d++;
            }
            var var434: Float = (this.owner.cx + 0.5) * 24.0 + this.owner.dir * d * 24;
            var shootY: Float = this.get_shootY();
            var45 = Math.random() * 30.0;
            var45 *= Std.random(2) * 2 - 1;
            this.owner._level.addTickLineAreaAffectS(this.get_shootX(), this.get_shootY(), var434, shootY + var45, 93, cast(inf.props.duration, Float), cast(inf.props.dps, Float));
            this.owner._level.fx.lightningBolt(this.get_shootX(), this.get_shootY(), var434, var444, (8.0 + Math.random() * 7.0) * this.curveDir, cast(c, Int), cast(c, Int), null, null, null);
            FlashLight.create(this.owner._level, var434, var444, cast(c, Int), 144.0, 0.8, null, null);
            this.checkForQuadTreeElementsOnWay(this.get_shootX(), this.get_shootY(), var434, var444);
        }
        var var482: Null<Float> = 0.1 + ratio * 0.08;
        var var484: Null<Float> = 0.1;
        if (var484 == null) {
            var484 = 0.1;
        }
        if (var482 == null) {
            var482 = 0.35;
        }
        var fx2: Fx = this.owner._level.fx;
        var var492: Int = cast(c, Int);
        var var493: Float = cast(var482, Float);
        var45 = cast(var484, Float);
        fx2.customMask(var492, var493, 0.04, var45, cast(var484, Float) * 1.5, null);
        var ticks2: Float = this.ticks;
        var propsLimit: Float = cast(super.get_curSkillInf().props.limit, Float);
        if (ticks2 >= propsLimit) {
            var propsPower2: Dynamic = inf.props.power2;
            if (propsPower2 == null) {
                var509 = 0.0;
            } else {
                typeof2 = Type.typeof(propsPower2);
                switch (typeof2) {
                    case TInt, TFloat:
                        var509 = cast(propsPower2, Float);
                    case TBool:
                        var509 = (cast(propsPower2, Bool) == true ? 1.0 : 0.0);
                    case TClass(var81):
                        if (var81 != hl.types.ArrayBase) {
                            if (var81 != String) {
                                var509 = 0.0;
                            } else {
                                if (propsPower2 == null) {
                                    var621 = null;
                                } else {
                                    var621 = Std.string(propsPower2);
                                }
                                var509 = cast(Std.parseInt("0x" + var621.substr(1, 999)), Int);
                            }
                        } else {
                            var84 = propsPower2;
                            if (var84.length == 1) {
                                if (!false && !Cdb.NO_RANDOM) {
                                    var527 = var84[0];
                                    if (null == null) {
                                        var45 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var540 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var540;
                                        var45 = 0.9 + ((Std.int(var540) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var553 = var527 * var45;
                                    if (Type.typeof(var84[0]) == Type.ValueType.TInt) {
                                        var566 = Std.int((var553 > 0.0 ? var553 + 0.5 : (var553 < 0.0 ? var553 - 0.5 : 0.0)));
                                    } else {
                                        var566 = var553;
                                    }
                                    var509 = var566;
                                } else {
                                    var509 = var84[0];
                                }
                            } else {
                                if (false) {
                                    var509 = (var84[0] + var84[1]) * 0.5;
                                } else {
                                    if (null == null) {
                                        var582 = var84[0];
                                        var509 = var582 + Math.random() * (var84[1] - var582);
                                    } else {
                                        var597 = var84[0];
                                        var45 = (null.seed * 16807.0) % 2147483647.0;
                                        null.seed = var45;
                                        var509 = var597 + ((Std.int(var45) & 1073741823) : Int) % 10007 / 10007.0 * (var84[1] - var597);
                                    }
                                }
                            }
                        }
                    default:
                        var509 = 0.0;
                }
            }
            var ad: tool.atk.AttackData = tool.atk.AttackUtils.createFromMob(null, var509 * (1.0 + this.item.getDamageBonus()), this.owner._level.map.mobDmgTier + 1);
            ad.dmgType = DamageType.ElectricityOverflow;
            ad.addTag(8);
            ad.addTag(7);
            tool.atk.AttackUtils.hit(ad, this.owner);
            if (this.owner != null) {
                owner13 = this.owner;
                if (owner13._level != null) {
                    if (owner13._level == null) {
                        var649 = null;
                    } else {
                        var649 = owner13._level.map;
                    }
                    if (var649 != null) {
                        if (owner13._level == null) {
                            var652 = null;
                        } else {
                            var652 = owner13._level.map;
                        }
                        cx2 = owner13.cx;
                        var657 = owner13.cy + 1;
                        if (cx2 < 0 || cx2 >= var652.wid || var657 < 0 || var657 >= var652.hei || var652.collisions[cx2 + var657 * var652.wid] & 1 != 0) {
                            yr2 = owner13.yr;
                            if (owner13._level == null) {
                                var677 = null;
                            } else {
                                var677 = owner13._level.map;
                            }
                            var45 = var677.getGroundYr(owner13.cx, owner13.cy, owner13.xr, owner13.yr);
                            if (yr2 >= var45 && owner13.dy == 0.0) {
                                var710 = true;
                            } else {
                                if (!owner13.ignoreSlopes && Math.abs(owner13.dy) < 0.1) {
                                    if (owner13._level == null) {
                                        var690 = null;
                                    } else {
                                        var690 = owner13._level.map;
                                    }
                                    var692 = owner13.cx;
                                    var693 = owner13.cy;
                                    var710 = var692 >= 0 && var692 < var690.wid && var693 >= 0 && var693 < var690.hei && var690.collisions[var692 + var693 * var690.wid] & 512 != 0;
                                } else {
                                    var710 = false;
                                }
                            }
                        } else {
                            if (!owner13.ignoreSlopes && Math.abs(owner13.dy) < 0.1) {
                                if (owner13._level == null) {
                                    var690 = null;
                                } else {
                                    var690 = owner13._level.map;
                                }
                                var692 = owner13.cx;
                                var693 = owner13.cy;
                                var710 = var692 >= 0 && var692 < var690.wid && var693 >= 0 && var693 < var690.hei && var690.collisions[var692 + var693 * var690.wid] & 512 != 0;
                            } else {
                                var710 = false;
                            }
                        }
                    } else {
                        var710 = false;
                    }
                } else {
                    var710 = false;
                }
                if (var710) {
                    fxElectricGround = this.owner._level.fx.electricGround;
                    owner14 = this.owner;
                    var717 = owner14.cx + owner14.xr;
                    owner2 = this.owner;
                    var92 = (__anon_36218).bind(__ClosureCtx_8229.Ctx(fxElectricGround, var717 * 24.0, (owner2.cy + owner2.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var92, 0.0);
                    fxElectricGround2 = this.owner._level.fx.electricGround;
                    owner15 = this.owner;
                    var736 = owner15.cx + owner15.xr;
                    owner3 = this.owner;
                    var95 = (__anon_36219).bind(__ClosureCtx_8229.Ctx(fxElectricGround2, var736 * 24.0, (owner3.cy + owner3.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var95, 0.1);
                    fxElectricGround3 = this.owner._level.fx.electricGround;
                    owner16 = this.owner;
                    var757 = owner16.cx + owner16.xr;
                    owner4 = this.owner;
                    var99 = (__anon_36220).bind(__ClosureCtx_8229.Ctx(fxElectricGround3, var757 * 24.0, (owner4.cy + owner4.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var99, 0.2);
                    fxElectricGround4 = this.owner._level.fx.electricGround;
                    owner17 = this.owner;
                    var776 = owner17.cx + owner17.xr;
                    owner5 = this.owner;
                    var104 = (__anon_36221).bind(__ClosureCtx_8229.Ctx(fxElectricGround4, var776 * 24.0, (owner5.cy + owner5.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var104, 0.30000000000000004);
                    fxElectricGround5 = this.owner._level.fx.electricGround;
                    owner18 = this.owner;
                    var795 = owner18.cx + owner18.xr;
                    owner6 = this.owner;
                    var110 = (__anon_36222).bind(__ClosureCtx_8229.Ctx(fxElectricGround5, var795 * 24.0, (owner6.cy + owner6.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var110, 0.4);
                    fxElectricGround6 = this.owner._level.fx.electricGround;
                    owner19 = this.owner;
                    var814 = owner19.cx + owner19.xr;
                    owner7 = this.owner;
                    var116 = (__anon_36223).bind(__ClosureCtx_8229.Ctx(fxElectricGround6, var814 * 24.0, (owner7.cy + owner7.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var116, 0.5);
                    fxElectricGround7 = this.owner._level.fx.electricGround;
                    owner20 = this.owner;
                    var833 = owner20.cx + owner20.xr;
                    owner8 = this.owner;
                    var122 = (__anon_36224).bind(__ClosureCtx_8229.Ctx(fxElectricGround7, var833 * 24.0, (owner8.cy + owner8.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var122, 0.6000000000000001);
                    fxElectricGround8 = this.owner._level.fx.electricGround;
                    owner21 = this.owner;
                    var852 = owner21.cx + owner21.xr;
                    owner9 = this.owner;
                    var128 = (__anon_36225).bind(__ClosureCtx_8229.Ctx(fxElectricGround8, var852 * 24.0, (owner9.cy + owner9.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var128, 0.7000000000000001);
                    fxElectricGround9 = this.owner._level.fx.electricGround;
                    owner22 = this.owner;
                    var870 = owner22.cx + owner22.xr;
                    owner10 = this.owner;
                    var134 = (__anon_36226).bind(__ClosureCtx_8229.Ctx(fxElectricGround9, var870 * 24.0, (owner10.cy + owner10.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var134, 0.8);
                    fxElectricGround10 = this.owner._level.fx.electricGround;
                    owner23 = this.owner;
                    var888 = owner23.cx + owner23.xr;
                    owner11 = this.owner;
                    var140 = (__anon_36227).bind(__ClosureCtx_8229.Ctx(fxElectricGround10, var888 * 24.0, (owner11.cy + owner11.yr) * 24.0, cast(c, Int)));
                    this.owner.delayer.addS(null, var140, 0.9);
                }
                owner24 = this.owner;
                ownerDir = this.owner.dir;
                var909 = Math.random() * 0.02;
                owner24.bump(-ownerDir * (0.02 + var909), 0.0, null);
            }
            if (ad.lastHitTarget != null && Std.is(ad.lastHitTarget, en.Hero) && ad.lastHitTarget.life <= 0) {
                userUserStats = pr.Game.ME.user.userStats;
                userUserStats.deathBySuicide++;
            }
        }
    }

    public function checkForQuadTreeElementsOnWay(startX: Float, startY: Float, endX: Float, endY: Float): Void {
        var var17: Bool;
        var var66: Bool;
        var a: tool.atk.AttackData;
        if (this.owner._level != null) {
            var var11: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                var17 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var17 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var11 != null) {
                        var17 = infosFlagsProps.gameplayFlags & 1 << cast(var11, Int) != 0;
                    } else {
                        if (null != null) {
                            var17 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            var17 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
            var66 = !var17;
        } else {
            var66 = true;
        }
        if (var66) {
            return;
        }
        var startCaseX: Int = Std.int(startX * 0.041666666666666664);
        var startCaseY: Int = Std.int(startY * 0.041666666666666664);
        var endCaseX: Int = Std.int(endX * 0.041666666666666664);
        var endCaseY: Int = Std.int(endY * 0.041666666666666664);
        var casesOnWay: Array<{ var x: Int; var y: Int; }> = Bresenham.getFatLine(startCaseX, startCaseY, endCaseX, endCaseY, null);
        for (checkCase in casesOnWay) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == checkCase.x && entity.cy == checkCase.y) {
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    tool.atk.AttackUtils.hit(a, entity);
                    break;
                }
            }
        }
    }

    public static function __anon_36218(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36219(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36220(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36221(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36222(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36223(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36224(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36225(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36226(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }

    public static function __anon_36227(f: __ClosureCtx_8229): Void {
        (switch (f) { case __ClosureCtx_8229.Ctx(__param, _, _, _): __param; })((switch (f) { case __ClosureCtx_8229.Ctx(_, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_8229.Ctx(_, _, _, __param): __param; }));
    }
}
