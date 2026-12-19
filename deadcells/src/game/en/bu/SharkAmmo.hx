// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class SharkAmmo extends en.loot.Ammo {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.SharkAmmo);
    public static function create(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, parent: Entity): en.bu.SharkAmmo {
        var e: en.bu.SharkAmmo = new en.bu.SharkAmmo(lvl, x, y, i, parent);
        e.init();
        return e;
    }

    public var victim: Entity;
    public var hero: en.Hero;
    public var hasSnapped: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, parent: Entity) {
        var var19: String = "";
        super(lvl, x, y, i, null);
        this.victim = null;
        this.hero = null;
        if (Std.is(parent, en.Hero)) {
            this.hero = (cast parent : en.Hero);
        }
        this.hasSnapped = false;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam79):
                    var19 = enumParam79;
                case Active(enumParam80):
                    var19 = enumParam80;
                case Talisman(enumParam81):
                    var19 = enumParam81;
                case BagItem(enumParam82):
                    var19 = enumParam82;
                case __D_Passive:
                    var19 = null;
                case Consumable(enumParam83):
                    var19 = enumParam83;
                case PreciousLoot(enumParam84):
                    var19 = enumParam84;
                case Meta(enumParam85):
                    var19 = enumParam85;
                case Perk(enumParam86):
                    var19 = enumParam86;
                case Skin(enumParam87):
                    var19 = enumParam87;
                case Head(enumParam88):
                    var19 = enumParam88;
                case Aspect(enumParam89):
                    var19 = enumParam89;
                case BossRushStatueUnlock(enumParam90):
                    var19 = enumParam90;
            }
            i._itemData = dataItem.byId.get(var19);
        }
        var itemProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; } = i._itemData.props;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(371195904, cast(itemProps.duration2, Float) * this.cd.baseFps, false);
        this.radius *= cast(itemProps.size, Float);
        this.hei *= cast(itemProps.size, Float);
    }

    public static var __eclids: Array<Int> = [11566, 60619, 35645, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Shark_Weapon_Gnaw.atlas");
        var var6: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "gnaw", 0.5, 0.5, var6, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Shark_Weapon_Gnaw0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("gnaw", 0, null, null);
    }

    public override function stickToEntity(b: en.Bullet, e: Entity): Void {
        var var16: Float = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var var17: Float = 0.0;
        while (var17 < -3.141592653589793) {
            var17 += 6.283185307179586;
        }
        while (var17 > 3.141592653589793) {
            var17 -= 6.283185307179586;
        }
        var var24: Float = var16;
        while (var24 < -3.141592653589793) {
            var24 += 6.283185307179586;
        }
        while (var24 > 3.141592653589793) {
            var24 -= 6.283185307179586;
        }
        var var30: Float = var17 - var24;
        while (var30 < -3.141592653589793) {
            var30 += 6.283185307179586;
        }
        while (var30 > 3.141592653589793) {
            var30 -= 6.283185307179586;
        }
        var bDir: Int = ((var30 < 0.0 ? -var30 : var30) <= 1.57 ? 1 : -1);
        this.snapEntity(e, bDir);
        b.initAmmo(this);
    }

    public function snapEntity(e: Entity, bDir: Int): Void {
        var var28: String = "";
        var var153: Null<Float>;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (Std.is(e, en.Mob)) {
            super.setPosPixel((e.cx + e.xr) * 24.0 - bDir * e.radius * (Math.random() * 0.2), (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.radius * (0.2 + Math.random() * 0.3) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5 ? 1 : -1));
        } else {
            var var84: Float = e.cx + e.xr;
            var var90: Float = Math.random() * 7.0;
            super.setPosPixel(var84 * 24.0 - bDir * (8.0 + var90), (this.cy + this.yr) * 24.0);
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.55;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        this.snappedEnt = e;
        var victimIsHero: Bool = false;
        if (Std.is(this.snappedEnt, en.Mob)) {
            this.victim = this.snappedEnt;
        } else {
            if (Std.is(this.snappedEnt, en.Hero)) {
                this.victim = this.snappedEnt;
                this.hero = (cast this.victim : en.Hero);
                victimIsHero = true;
            }
        }
        if (this.victim != null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam279):
                        var28 = enumParam279;
                    case Active(enumParam280):
                        var28 = enumParam280;
                    case Talisman(enumParam281):
                        var28 = enumParam281;
                    case BagItem(enumParam282):
                        var28 = enumParam282;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam283):
                        var28 = enumParam283;
                    case PreciousLoot(enumParam284):
                        var28 = enumParam284;
                    case Meta(enumParam285):
                        var28 = enumParam285;
                    case Perk(enumParam286):
                        var28 = enumParam286;
                    case Skin(enumParam287):
                        var28 = enumParam287;
                    case Head(enumParam288):
                        var28 = enumParam288;
                    case Aspect(enumParam289):
                        var28 = enumParam289;
                    case BossRushStatueUnlock(enumParam290):
                        var28 = enumParam290;
                }
                item3._itemData = dataItem.byId.get(var28);
            }
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = item3._itemData;
            var victim2: Entity = this.victim;
            victim2.dx *= 0.5;
            var victim3: Entity = this.victim;
            victim3.dy *= 0.5;
            super.cancelVelocities();
            var f: Float = this.victim.getDiminishingFactor(62, 1, 10, null);
            var var149: Float = cast(inf.props.duration, Float) * f;
            if (Std.is(this.victim, en.mob.Boss)) {
                var153 = inf.props.prct;
            } else {
                var153 = 1.0;
            }
            var duration: Float = var149 * cast(var153, Float);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(958398464, duration * this.cd.baseFps, false);
            this.victim.setAffectS(15, duration);
            var dotDmg: Float = 0.0;
            if (this.hero != null) {
                dotDmg = this.hero.getDoTValue(this.item, inf.props.dotDps, this.victim, null);
            }
            this.hasEntityTouchChecks = false;
            if (victimIsHero) {
                this.hero.setAffectS(89, duration, dotDmg, null);
            } else {
                (cast this.victim : en.Mob).setAffectS(89, duration, dotDmg, null);
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam291):
                        var28 = enumParam291;
                    case Active(enumParam292):
                        var28 = enumParam292;
                    case Talisman(enumParam293):
                        var28 = enumParam293;
                    case BagItem(enumParam294):
                        var28 = enumParam294;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam295):
                        var28 = enumParam295;
                    case PreciousLoot(enumParam296):
                        var28 = enumParam296;
                    case Meta(enumParam297):
                        var28 = enumParam297;
                    case Perk(enumParam298):
                        var28 = enumParam298;
                    case Skin(enumParam299):
                        var28 = enumParam299;
                    case Head(enumParam300):
                        var28 = enumParam300;
                    case Aspect(enumParam301):
                        var28 = enumParam301;
                    case BossRushStatueUnlock(enumParam302):
                        var28 = enumParam302;
                }
                item4._itemData = dataItem2.byId.get(var28);
            }
            cd3._setF(958398464, cast(item4._itemData.props.duration, Float) * cd4.baseFps, false);
        }
        this.snapOff = { ox: (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0, oy: (this.cy + this.yr) * 24.0 - (e.cy + e.yr) * 24.0, dir: e.dir };
        super.disableAllPhysics(this.hasEntityTouchChecks);
        super.cancelVelocities();
        this.hasSnapped = true;
    }

    public override function init(): Void {
        super.init();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.victim != null && this.cd.fastCheck.exists(958398464)) {
            var victim2: Entity = this.victim;
            victim2.dx *= 0.5;
            var victim3: Entity = this.victim;
            victim3.dy *= 0.5;
        }
    }

    public override function startMagnet(e: Entity): Void {
        super.startMagnet(e);
        this.hasEntityTouchChecks = false;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        var var92: Bool;
        if (this.snappedEnt == null && Std.is(e, en.Mob) && e.canBeHitBy(this)) {
            var var14: Bool;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var14 = false;
            } else {
                var var10: LevelMap;
                if (this._level == null) {
                    var10 = null;
                } else {
                    var10 = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                var14 = eCx < 0 || eCx >= var10.wid || eCy < 0 || eCy >= var10.hei || var10.collisions[eCx + eCy * var10.wid] & 1 != 0;
            }
            if (var14) {
                var92 = super.sightCheckCase(e.cx - 1, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
            } else {
                var var99: Int;
                var99 = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var110: Int;
                var110 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var119: Int;
                var119 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var var130: Int;
                var130 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (null != null) {
                    var var131: Int;
                    var131 = var99;
                    var var30: Int;
                    var30 = var110;
                    var var31: Int;
                    var31 = var119;
                    var var32: Int;
                    var32 = var130;
                    var var133: LevelMap;
                    if (this._level == null) {
                        var133 = null;
                    } else {
                        var133 = this._level.map;
                    }
                    var var17: LevelMap;
                    var var38: Bool;
                    if (var99 >= 0 && var99 < var133.wid && var110 >= 0 && var110 < var133.hei) {
                        if (var99 < 0 || var99 >= var133.wid || var110 < 0 || var110 >= var133.hei || var133.collisions[var99 + var110 * var133.wid] & 1 != 0 && var133.collisions[var99 + var110 * var133.wid] & 4 == 0) {
                            if (false) {
                                if (this._level == null) {
                                    var17 = null;
                                } else {
                                    var17 = this._level.map;
                                }
                                if (var99 >= 0 && var99 < var17.wid && var110 >= 0 && var110 < var17.hei) {
                                    if (var17.collisions[var99 + var110 * var17.wid] & 8 != 0) {
                                        if (var99 < 0 || var99 >= var17.wid || var110 + 1 < 0 || var110 + 1 >= var17.hei || var17.collisions[var99 + (var110 + 1) * var17.wid] & 1 != 0) {
                                            var38 = var99 >= 0 && var99 < var17.wid && var110 - 1 >= 0 && var110 - 1 < var17.hei && var17.collisions[var99 + (var110 - 1) * var17.wid] & 512 != 0;
                                        } else {
                                            var38 = true;
                                        }
                                    } else {
                                        var38 = false;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                    } else {
                        if (false) {
                            if (this._level == null) {
                                var17 = null;
                            } else {
                                var17 = this._level.map;
                            }
                            if (var99 >= 0 && var99 < var17.wid && var110 >= 0 && var110 < var17.hei) {
                                if (var17.collisions[var99 + var110 * var17.wid] & 8 != 0) {
                                    if (var99 < 0 || var99 >= var17.wid || var110 + 1 < 0 || var110 + 1 >= var17.hei || var17.collisions[var99 + (var110 + 1) * var17.wid] & 1 != 0) {
                                        var38 = var99 >= 0 && var99 < var17.wid && var110 - 1 >= 0 && var110 - 1 < var17.hei && var17.collisions[var99 + (var110 - 1) * var17.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    }
                    var var41: Bool;
                    if (!var38) {
                        var var219: LevelMap;
                        if (this._level == null) {
                            var219 = null;
                        } else {
                            var219 = this._level.map;
                        }
                        var var221: Int;
                        var221 = cast(null, Int);
                        var var224: Int;
                        var224 = var99 + var110 * var219.wid;
                        if (var224 >= var219.fastSpots.length) {
                            var41 = false;
                        } else {
                            var var42: SpotFlags;
                            var42 = var219.fastSpots[var224];
                            if (var42 != null) {
                                var var229: Int;
                                if (var221 > 31) {
                                    var229 = var42.high;
                                } else {
                                    var229 = var42.low;
                                }
                                var41 = var229 & 1 << var221 != 0;
                            } else {
                                var41 = false;
                            }
                        }
                    } else {
                        var41 = true;
                    }
                    var var345: Bool;
                    if (var41) {
                        var var235: LevelMap;
                        if (this._level == null) {
                            var235 = null;
                        } else {
                            var235 = this._level.map;
                        }
                        var var36: LevelMap;
                        var var45: Bool;
                        if (var119 >= 0 && var119 < var235.wid && var130 >= 0 && var130 < var235.hei) {
                            if (var119 < 0 || var119 >= var235.wid || var130 < 0 || var130 >= var235.hei || var235.collisions[var119 + var130 * var235.wid] & 1 != 0 && var235.collisions[var119 + var130 * var235.wid] & 4 == 0) {
                                if (false) {
                                    if (this._level == null) {
                                        var36 = null;
                                    } else {
                                        var36 = this._level.map;
                                    }
                                    if (var119 >= 0 && var119 < var36.wid && var130 >= 0 && var130 < var36.hei) {
                                        if (var36.collisions[var119 + var130 * var36.wid] & 8 != 0) {
                                            if (var119 < 0 || var119 >= var36.wid || var130 + 1 < 0 || var130 + 1 >= var36.hei || var36.collisions[var119 + (var130 + 1) * var36.wid] & 1 != 0) {
                                                var45 = var119 >= 0 && var119 < var36.wid && var130 - 1 >= 0 && var130 - 1 < var36.hei && var36.collisions[var119 + (var130 - 1) * var36.wid] & 512 != 0;
                                            } else {
                                                var45 = true;
                                            }
                                        } else {
                                            var45 = false;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = true;
                            }
                        } else {
                            if (false) {
                                if (this._level == null) {
                                    var36 = null;
                                } else {
                                    var36 = this._level.map;
                                }
                                if (var119 >= 0 && var119 < var36.wid && var130 >= 0 && var130 < var36.hei) {
                                    if (var36.collisions[var119 + var130 * var36.wid] & 8 != 0) {
                                        if (var119 < 0 || var119 >= var36.wid || var130 + 1 < 0 || var130 + 1 >= var36.hei || var36.collisions[var119 + (var130 + 1) * var36.wid] & 1 != 0) {
                                            var45 = var119 >= 0 && var119 < var36.wid && var130 - 1 >= 0 && var130 - 1 < var36.hei && var36.collisions[var119 + (var130 - 1) * var36.wid] & 512 != 0;
                                        } else {
                                            var45 = true;
                                        }
                                    } else {
                                        var45 = false;
                                    }
                                } else {
                                    var45 = false;
                                }
                            } else {
                                var45 = false;
                            }
                        }
                        var var46: Bool;
                        if (!var45) {
                            var var326: LevelMap;
                            if (this._level == null) {
                                var326 = null;
                            } else {
                                var326 = this._level.map;
                            }
                            var var328: Int;
                            var328 = cast(null, Int);
                            var var331: Int;
                            var331 = var119 + var130 * var326.wid;
                            if (var331 >= var326.fastSpots.length) {
                                var46 = false;
                            } else {
                                var var336: SpotFlags;
                                var336 = var326.fastSpots[var331];
                                if (var336 != null) {
                                    var var340: Int;
                                    if (var328 > 31) {
                                        var340 = var336.high;
                                    } else {
                                        var340 = var336.low;
                                    }
                                    var46 = var340 & 1 << var328 != 0;
                                } else {
                                    var46 = false;
                                }
                            }
                        } else {
                            var46 = true;
                        }
                        var345 = !var46;
                    } else {
                        var345 = true;
                    }
                    if (var345) {
                        var92 = false;
                    } else {
                        var var348: Int;
                        var348 = var130 - var110;
                        var var349: Int;
                        var349 = var119 - var99;
                        var var351: Int;
                        var351 = (var348 < 0 ? -var348 : var348);
                        var var353: Int;
                        var353 = (var349 < 0 ? -var349 : var349);
                        var var354: Bool;
                        var354 = var351 > var353;
                        if (var351 > var353) {
                            var131 = var110;
                            var30 = var99;
                            var31 = var130;
                            var32 = var119;
                        }
                        if (var31 < var131) {
                            var var355: Int;
                            var355 = var131;
                            var131 = var31;
                            var31 = var355;
                            var var356: Int;
                            var356 = var30;
                            var30 = var32;
                            var32 = var356;
                        }
                        var var357: Int;
                        var357 = var31 - var131;
                        var var358: Int;
                        var358 = var32 - var30;
                        var var360: Int;
                        var360 = Math.floor((var32 - var30 < 0 ? -var358 : var358));
                        var var364: Int;
                        var364 = Math.floor(var357 / 2.0);
                        var var50: Int;
                        var50 = var30;
                        var var51: Int;
                        var51 = (var30 < var32 ? 1 : -1);
                        var var365: Bool;
                        var365 = true;
                        if (var354) {
                            var var53: Int;
                            var53 = var31 + 1;
                            for (var366 in var131...var53) {
                                var var368: LevelMap;
                                if (this._level == null) {
                                    var368 = null;
                                } else {
                                    var368 = this._level.map;
                                }
                                var var401: LevelMap;
                                var var59: Bool;
                                if (var50 >= 0 && var50 < var368.wid && var366 >= 0 && var366 < var368.hei) {
                                    var var387: Bool;
                                    if (var50 >= 0 && var50 < var368.wid && var366 >= 0 && var366 < var368.hei) {
                                        var wid2: Int;
                                        wid2 = var368.wid;
                                        var387 = var368.collisions[var50 + var366 * var368.wid] & 1 != 0;
                                    } else {
                                        var387 = true;
                                    }
                                    if (var387) {
                                        var wid3: Int;
                                        wid3 = var368.wid;
                                        if (var368.collisions[var50 + var366 * var368.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var401 = null;
                                                } else {
                                                    var401 = this._level.map;
                                                }
                                                if (var50 >= 0 && var50 < var401.wid && var366 >= 0 && var366 < var401.hei) {
                                                    if (var401.collisions[var50 + var366 * var401.wid] & 8 != 0) {
                                                        if (var50 < 0 || var50 >= var401.wid || var366 + 1 < 0 || var366 + 1 >= var401.hei || var401.collisions[var50 + (var366 + 1) * var401.wid] & 1 != 0) {
                                                            var59 = var50 >= 0 && var50 < var401.wid && var366 - 1 >= 0 && var366 - 1 < var401.hei && var401.collisions[var50 + (var366 - 1) * var401.wid] & 512 != 0;
                                                        } else {
                                                            var59 = true;
                                                        }
                                                    } else {
                                                        var59 = false;
                                                    }
                                                } else {
                                                    var59 = false;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = true;
                                        }
                                    } else {
                                        var59 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var401 = null;
                                        } else {
                                            var401 = this._level.map;
                                        }
                                        if (var50 >= 0 && var50 < var401.wid && var366 >= 0 && var366 < var401.hei) {
                                            if (var401.collisions[var50 + var366 * var401.wid] & 8 != 0) {
                                                if (var50 < 0 || var50 >= var401.wid || var366 + 1 < 0 || var366 + 1 >= var401.hei || var401.collisions[var50 + (var366 + 1) * var401.wid] & 1 != 0) {
                                                    var59 = var50 >= 0 && var50 < var401.wid && var366 - 1 >= 0 && var366 - 1 < var401.hei && var401.collisions[var50 + (var366 - 1) * var401.wid] & 512 != 0;
                                                } else {
                                                    var59 = true;
                                                }
                                            } else {
                                                var59 = false;
                                            }
                                        } else {
                                            var59 = false;
                                        }
                                    } else {
                                        var59 = false;
                                    }
                                }
                                var var61: Bool;
                                if (!var59) {
                                    var var455: LevelMap;
                                    if (this._level == null) {
                                        var455 = null;
                                    } else {
                                        var455 = this._level.map;
                                    }
                                    var var457: Int;
                                    var457 = cast(null, Int);
                                    var wid4: Int;
                                    wid4 = var455.wid;
                                    var var460: Int;
                                    var460 = var50 + var366 * var455.wid;
                                    if (var460 >= var455.fastSpots.length) {
                                        var61 = false;
                                    } else {
                                        var var465: SpotFlags;
                                        var465 = var455.fastSpots[var460];
                                        if (var465 != null) {
                                            var var469: Int;
                                            if (var457 > 31) {
                                                var469 = var465.high;
                                            } else {
                                                var469 = var465.low;
                                            }
                                            var61 = var469 & 1 << var457 != 0;
                                        } else {
                                            var61 = false;
                                        }
                                    }
                                } else {
                                    var61 = true;
                                }
                                if (!var61) {
                                    var365 = false;
                                    break;
                                }
                                var var475: Int;
                                var475 = var364 - var360;
                                var364 = var475;
                                if (var475 < 0) {
                                    var50 += var51;
                                    var364 += var357;
                                }
                            }
                        } else {
                            var var481: Int;
                            var481 = var31 + 1;
                            for (var482 in var131...var481) {
                                var var484: LevelMap;
                                if (this._level == null) {
                                    var484 = null;
                                } else {
                                    var484 = this._level.map;
                                }
                                var var520: LevelMap;
                                var var575: Bool;
                                if (var482 >= 0 && var482 < var484.wid && var50 >= 0 && var50 < var484.hei) {
                                    var var506: Bool;
                                    if (var482 >= 0 && var482 < var484.wid && var50 >= 0 && var50 < var484.hei) {
                                        var wid5: Int;
                                        wid5 = var484.wid;
                                        var506 = var484.collisions[var482 + var50 * var484.wid] & 1 != 0;
                                    } else {
                                        var506 = true;
                                    }
                                    if (var506) {
                                        var wid6: Int;
                                        wid6 = var484.wid;
                                        if (var484.collisions[var482 + var50 * var484.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var520 = null;
                                                } else {
                                                    var520 = this._level.map;
                                                }
                                                if (var482 >= 0 && var482 < var520.wid && var50 >= 0 && var50 < var520.hei) {
                                                    if (var520.collisions[var482 + var50 * var520.wid] & 8 != 0) {
                                                        if (var482 < 0 || var482 >= var520.wid || var50 + 1 < 0 || var50 + 1 >= var520.hei || var520.collisions[var482 + (var50 + 1) * var520.wid] & 1 != 0) {
                                                            var575 = var482 >= 0 && var482 < var520.wid && var50 - 1 >= 0 && var50 - 1 < var520.hei && var520.collisions[var482 + (var50 - 1) * var520.wid] & 512 != 0;
                                                        } else {
                                                            var575 = true;
                                                        }
                                                    } else {
                                                        var575 = false;
                                                    }
                                                } else {
                                                    var575 = false;
                                                }
                                            } else {
                                                var575 = false;
                                            }
                                        } else {
                                            var575 = true;
                                        }
                                    } else {
                                        var575 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var520 = null;
                                        } else {
                                            var520 = this._level.map;
                                        }
                                        if (var482 >= 0 && var482 < var520.wid && var50 >= 0 && var50 < var520.hei) {
                                            if (var520.collisions[var482 + var50 * var520.wid] & 8 != 0) {
                                                if (var482 < 0 || var482 >= var520.wid || var50 + 1 < 0 || var50 + 1 >= var520.hei || var520.collisions[var482 + (var50 + 1) * var520.wid] & 1 != 0) {
                                                    var575 = var482 >= 0 && var482 < var520.wid && var50 - 1 >= 0 && var50 - 1 < var520.hei && var520.collisions[var482 + (var50 - 1) * var520.wid] & 512 != 0;
                                                } else {
                                                    var575 = true;
                                                }
                                            } else {
                                                var575 = false;
                                            }
                                        } else {
                                            var575 = false;
                                        }
                                    } else {
                                        var575 = false;
                                    }
                                }
                                var var585: Bool;
                                if (!var575) {
                                    var var577: LevelMap;
                                    if (this._level == null) {
                                        var577 = null;
                                    } else {
                                        var577 = this._level.map;
                                    }
                                    var var579: Int;
                                    var579 = cast(null, Int);
                                    var wid7: Int;
                                    wid7 = var577.wid;
                                    var var582: Int;
                                    var582 = var482 + var50 * var577.wid;
                                    if (var582 >= var577.fastSpots.length) {
                                        var585 = false;
                                    } else {
                                        var var588: SpotFlags;
                                        var588 = var577.fastSpots[var582];
                                        if (var588 != null) {
                                            var var592: Int;
                                            if (var579 > 31) {
                                                var592 = var588.high;
                                            } else {
                                                var592 = var588.low;
                                            }
                                            var585 = var592 & 1 << var579 != 0;
                                        } else {
                                            var585 = false;
                                        }
                                    }
                                } else {
                                    var585 = true;
                                }
                                if (!var585) {
                                    var365 = false;
                                    break;
                                }
                                var var598: Int;
                                var598 = var364 - var360;
                                var364 = var598;
                                if (var598 < 0) {
                                    var50 += var51;
                                    var364 += var357;
                                }
                            }
                        }
                        var92 = var365;
                    }
                } else {
                    var var602: Int;
                    var602 = var99;
                    var var603: Int;
                    var603 = var110;
                    var var604: Int;
                    var604 = var119;
                    var var605: Int;
                    var605 = var130;
                    var var62: ((Int, Int) -> Bool);
                    if (false) {
                        var62 = this.isPositionEmptyWithoutOneWay;
                    } else {
                        var62 = this.isPositionEmpty;
                    }
                    if (var62(var99, var110) && var62(var119, var130)) {
                        var var609: Int;
                        var609 = var130 - var110;
                        var var610: Int;
                        var610 = var119 - var99;
                        var var612: Int;
                        var612 = (var609 < 0 ? -var609 : var609);
                        var var614: Int;
                        var614 = (var610 < 0 ? -var610 : var610);
                        var var615: Bool;
                        var615 = var612 > var614;
                        if (var612 > var614) {
                            var602 = var110;
                            var603 = var99;
                            var604 = var130;
                            var605 = var119;
                        }
                        if (var604 < var602) {
                            var var616: Int;
                            var616 = var602;
                            var602 = var604;
                            var604 = var616;
                            var var617: Int;
                            var617 = var603;
                            var603 = var605;
                            var605 = var617;
                        }
                        var var618: Int;
                        var618 = var604 - var602;
                        var var619: Int;
                        var619 = var605 - var603;
                        var var623: Int;
                        var623 = Math.floor((var605 - var603 < 0 ? -var619 : var619));
                        var var627: Int;
                        var627 = Math.floor(var618 / 2.0);
                        var var628: Int;
                        var628 = var603;
                        var var629: Int;
                        var629 = (var603 < var605 ? 1 : -1);
                        var var630: Bool;
                        var630 = true;
                        if (var615) {
                            var var633: Int;
                            var633 = var604 + 1;
                            for (var634 in var602...var633) {
                                if (!var62(var628, var634)) {
                                    var630 = false;
                                    break;
                                }
                                var var637: Int;
                                var637 = var627 - var623;
                                var627 = var637;
                                if (var637 < 0) {
                                    var628 += var629;
                                    var627 += var618;
                                }
                            }
                        } else {
                            var var643: Int;
                            var643 = var604 + 1;
                            for (var644 in var602...var643) {
                                if (!var62(var644, var628)) {
                                    var630 = false;
                                    break;
                                }
                                var var647: Int;
                                var647 = var627 - var623;
                                var627 = var647;
                                if (var647 < 0) {
                                    var628 += var629;
                                    var627 += var618;
                                }
                            }
                        }
                        var92 = var630;
                    } else {
                        var92 = false;
                    }
                }
            }
        } else {
            var92 = false;
        }
        if (var92) {
            var var652: Int;
            if (e == null) {
                var652 = this.dir;
            } else {
                var652 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
            }
            var var666: Int = (var652 >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != var666) {
                this.onDirChange(var666);
            }
            this.dir = var666;
            var var669: Float;
            if (e == null) {
                var669 = 0.0;
            } else {
                var669 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            this.baseAng = var669 + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
            this.ang = this.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
            this.snapEntity(e, this.dir);
        }
    }

    public override function stickInWall(b: en.Bullet): Void {
        super.stickInWall(b);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_shark_hitfloor.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function getCLID(): Int {
        return en.bu.SharkAmmo.__clid;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.SharkAmmo.__eclids;
    }

    public override dynamic function beforeFallFromEntity(): Void {
        this.victim = null;
        this.hasGravity = false;
    }
}
