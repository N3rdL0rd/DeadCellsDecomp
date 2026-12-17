// This file has been completely decompiled.
package en.active;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class HeavyTurret extends en.active.Turret {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.HeavyTurret);
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.HeavyTurret {
        var e: en.active.HeavyTurret = new en.active.HeavyTurret(h, cx, cy, i);
        e.init();
        return e;
    }

    public var rangeCase: Int;
    public var bow0: HSprite;
    public var bow1: HSprite;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var cdInst: tool.Cooldown.CdInst;
        super(h, cx, cy, i);
        this.hei = 48.0;
        this.radius = 21.6;
        this.set_leftBow(false);
        this.set_rightBow(false);
        var cd2: tool.Cooldown = this.cd;
        var var27: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(966787072);
        if (get2 == null || !(var27 < get2.frames) || !false) {
            if (var27 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var27;
                } else {
                    cdInst = new tool.Cooldown.CdInst(966787072, var27);
                    cd2.fastCheck.set(966787072, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public static var __eclids: Array<Int> = [45164, 41031, 30318, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "horizontalTurret", 0.5, 0.5, null, null, null, null);
        var var34: Null<Int> = 0;
        var var36: Null<Float> = 0.5;
        var var38: Null<Float> = 0.5;
        if (var38 == null) {
            var38 = 0.0;
        }
        if (var36 == null) {
            var36 = 0.0;
        }
        if (var34 == null) {
            var34 = 0;
        }
        var hSprite: HSprite = new HSprite(Assets.gameElements, "turretBow", var34, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var36, Float);
        pivot2.centerFactorY = cast(var38, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.bow0 = hSprite;
        var var50: Null<Int> = 0;
        var var52: Null<Float> = 0.5;
        var var23: Null<Float> = 0.5;
        if (var23 == null) {
            var23 = 0.0;
        }
        if (var52 == null) {
            var52 = 0.0;
        }
        if (var50 == null) {
            var50 = 0;
        }
        var hSprite2: HSprite = new HSprite(Assets.gameElements, "turretBow", var50, null);
        if (null != null) {
            null.addChild(hSprite2);
        }
        var pivot3: SpritePivot = hSprite2.pivot;
        pivot3.centerFactorX = cast(var52, Float);
        pivot3.centerFactorY = cast(var23, Float);
        pivot3.usingFactor = true;
        pivot3.isUndefined = false;
        if (null != null) {
            hSprite2.smooth = null;
        }
        this.bow1 = hSprite2;
        this._level.scroller.addChildAt(this.bow0, Const.DP_ROOM_MAIN);
        this._level.scroller.addChildAt(this.bow1, Const.DP_ROOM_MAIN);
        var bow02: HSprite = this.bow0;
        var bow12: HSprite = this.bow1;
        bow12.posChanged = true;
        bow02.posChanged = true;
        bow02.scaleY = bow12.scaleY = 0.0;
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.bow0 != null) {
            this.bow0.set_visible(!this.isOutOfGame && this.visible);
        }
        if (this.bow1 != null) {
            this.bow1.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function get_shootX(): Float {
        return (this.cx + this.xr) * 24.0;
    }

    public override function get_shootY(): Float {
        return (this.cy + this.yr) * 24.0 - 27.0;
    }

    public override function dispose(): Void {
        super.dispose();
        var bow02: HSprite = this.bow0;
        if (bow02 != null && bow02.parent != null) {
            bow02.parent.removeChild(bow02);
        }
        var bow12: HSprite = this.bow1;
        if (bow12 != null && bow12.parent != null) {
            bow12.parent.removeChild(bow12);
        }
    }

    public override function initStats(): Void {
        super.initStats();
        this.rangeCase = Std.int(cast 11);
        var var10: Int = this.rangeCase + 1;
        for (x in -this.rangeCase...var10) {
            super.addActiveCell(x, -1);
            super.addActiveCell(x, 0);
            super.addActiveCell(x, 1);
        }
    }

    public function get_leftBow(): Bool {
        return this.cd.fastCheck.exists(-1958739968);
    }

    public function set_leftBow(v: Bool): Bool {
        var cdInst: tool.Cooldown.CdInst;
        if (v) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1958739968);
            if (get2 == null || !(var19 < get2.frames) || !false) {
                if (var19 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var19;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1958739968, var19);
                        cd2.fastCheck.set(-1958739968, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1958739968);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
        if (this.get_leftBow() && this.get_rightBow()) {
            this.set_rightBow(false);
        }
        return this.get_leftBow();
    }

    public function get_rightBow(): Bool {
        return this.cd.fastCheck.exists(-1960837120);
    }

    public function set_rightBow(v: Bool): Bool {
        var cdInst: tool.Cooldown.CdInst;
        if (v) {
            var cd2: tool.Cooldown = this.cd;
            var var19: Float = Math.ffloor(2.0 * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1960837120);
            if (get2 == null || !(var19 < get2.frames) || !false) {
                if (var19 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var19;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(-1960837120, var19);
                        cd2.fastCheck.set(-1960837120, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(-1960837120);
            if (get3 != null) {
                cd3.cdList.remove(get3);
                get3.frames = 0.0;
                cd3.fastCheck.remove(get3.k);
            }
        }
        if (this.get_leftBow() && this.get_rightBow()) {
            this.set_leftBow(false);
        }
        return this.get_rightBow();
    }

    public override function getAttackTarget(): Entity {
        if (this.affects[37].length > 0) {
            return null;
        }
        var t: tool.TargetHelper = this._team.get_targetHelper().init(this);
        t.filterByDeltaCells(this.activeCells);
        var src: Entity = null;
        var oneWay: Null<Bool> = null;
        var spot: Null<Int> = null;
        t.filterBySight(src, oneWay, spot);
        t.filterUntargetables();
        t.filterByClass(en.Mob);
        t.importantMob(3.0);
        t.weaks(2.5);
        t.wounded(0.5);
        return t.getBest();
    }

    public override function shoot(e: Entity): Void {
        var sdir: Int;
        var cdInst: tool.Cooldown.CdInst;
        var var19: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var24: String = "";
        var var151: Float;
        var var264: String;
        var var37: Array<Float>;
        var var167: Float;
        var var173: Float;
        var var178: Float;
        var var190: Float;
        var var203: Float;
        var var221: Float;
        var var237: Float;
        var var245: Float;
        var var46: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var298: Float;
        var pivot2: SpritePivot;
        var var57: LibGroup;
        var var354: LibGroup;
        var var60: FrameData;
        var var418: Float;
        super.shoot(e);
        if (e == null) {
            sdir = this.dir;
        } else {
            sdir = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
        }
        if (sdir == -1) {
            this.set_leftBow(true);
            var bow02: HSprite = this.bow0;
            bow02.posChanged = true;
            bow02.scaleX = 0.5;
            var bow03: HSprite = this.bow0;
            bow03.posChanged = true;
            bow03.scaleY += 0.5;
        }
        if (sdir == 1) {
            this.set_rightBow(true);
            var bow12: HSprite = this.bow1;
            bow12.posChanged = true;
            bow12.scaleX = 0.5;
            var bow13: HSprite = this.bow1;
            bow13.posChanged = true;
            bow13.scaleY += 0.5;
        }
        var cd2: tool.Cooldown = this.cd;
        var var117: Float = Math.ffloor(0.2 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(413138944);
        if (get2 == null || !(var117 < get2.frames) || !false) {
            if (var117 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var117;
                } else {
                    cdInst = new tool.Cooldown.CdInst(413138944, var117);
                    cd2.fastCheck.set(413138944, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (this.item == null) {
            var19 = null;
        } else {
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam450):
                        var24 = enumParam450;
                    case Active(enumParam451):
                        var24 = enumParam451;
                    case Talisman(enumParam452):
                        var24 = enumParam452;
                    case BagItem(enumParam453):
                        var24 = enumParam453;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam454):
                        var24 = enumParam454;
                    case PreciousLoot(enumParam455):
                        var24 = enumParam455;
                    case Meta(enumParam456):
                        var24 = enumParam456;
                    case Perk(enumParam457):
                        var24 = enumParam457;
                    case Skin(enumParam458):
                        var24 = enumParam458;
                    case Head(enumParam459):
                        var24 = enumParam459;
                    case Aspect(enumParam460):
                        var24 = enumParam460;
                    case BossRushStatueUnlock(enumParam461):
                        var24 = enumParam461;
                }
                item4._itemData = dataItem2.byId.get(var24);
            }
            var19 = item4._itemData;
        }
        var propsDps: Dynamic = var19.props.dps;
        if (propsDps == null) {
            var151 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsDps);
            switch (typeof2) {
                case TInt, TFloat:
                    var151 = cast(propsDps, Float);
                case TBool:
                    var151 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                case TClass(var34):
                    if (var34 != hl.types.ArrayBase) {
                        if (var34 != String) {
                            var151 = 0.0;
                        } else {
                            if (propsDps == null) {
                                var264 = null;
                            } else {
                                var264 = Std.string(propsDps);
                            }
                            var24 = var264.substr(1, 999);
                            var151 = cast(Std.parseInt("0x" + var24), Int);
                        }
                    } else {
                        var37 = propsDps;
                        if (var37.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var167 = var37[0];
                                if (null == null) {
                                    var173 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var178 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var178;
                                    var173 = 0.9 + ((Std.int(var178) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var190 = var167 * var173;
                                if (Type.typeof(var37[0]) == Type.ValueType.TInt) {
                                    var203 = Std.int((var190 > 0.0 ? var190 + 0.5 : (var190 < 0.0 ? var190 - 0.5 : 0.0)));
                                } else {
                                    var203 = var190;
                                }
                                var151 = var203;
                            } else {
                                var151 = var37[0];
                            }
                        } else {
                            if (false) {
                                var151 = (var37[0] + var37[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var221 = var37[0];
                                    var151 = var221 + Math.random() * (var37[1] - var221);
                                } else {
                                    var237 = var37[0];
                                    var245 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var245;
                                    var151 = var237 + ((Std.int(var245) & 1073741823) : Int) % 10007 / 10007.0 * (var37[1] - var237);
                                }
                            }
                        }
                    }
                default:
                    var151 = 0.0;
            }
        }
        if (this.item == null) {
            var46 = null;
        } else {
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam462):
                        var24 = enumParam462;
                    case Active(enumParam463):
                        var24 = enumParam463;
                    case Talisman(enumParam464):
                        var24 = enumParam464;
                    case BagItem(enumParam465):
                        var24 = enumParam465;
                    case __D_Passive:
                        var24 = null;
                    case Consumable(enumParam466):
                        var24 = enumParam466;
                    case PreciousLoot(enumParam467):
                        var24 = enumParam467;
                    case Meta(enumParam468):
                        var24 = enumParam468;
                    case Perk(enumParam469):
                        var24 = enumParam469;
                    case Skin(enumParam470):
                        var24 = enumParam470;
                    case Head(enumParam471):
                        var24 = enumParam471;
                    case Aspect(enumParam472):
                        var24 = enumParam472;
                    case BossRushStatueUnlock(enumParam473):
                        var24 = enumParam473;
                }
                item5._itemData = dataItem3.byId.get(var24);
            }
            var46 = item5._itemData;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var151 * cast(var46.props.effectCD, Float));
        if (e == null) {
            var298 = 0.0;
        } else {
            var298 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        var var320: Null<Float> = 0.72;
        if (var320 == null) {
            var320 = 1.0;
        }
        var b: en.Bullet = new en.Bullet(this, atk, var298, var320, "smallArrow");
        b.init();
        b.addAllAffixesFrom(this.item);
        var bSpr: HSprite = b.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (bSpr.allocated && bSpr.lib != null) {
                bSpr.lib.removeChild(bSpr);
            }
            bSpr.lib = null;
            if (bSpr.allocated) {
                bSpr.lib.addChild(bSpr);
            }
            if (bSpr.pivot.isUndefined) {
                pivot2 = bSpr.pivot;
                pivot2.centerFactorX = bSpr.lib.defaultCenterX;
                pivot2.centerFactorY = bSpr.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (bSpr.groupName != "bumperArrow") {
            bSpr.groupName = "bumperArrow";
        }
        if (!bSpr.destroyed && bSpr.lib != null && bSpr.groupName != null) {
            var lib3: SpriteLib = bSpr.lib;
            var groupName2: String = bSpr.groupName;
            if (groupName2 == null) {
                var57 = lib3.currentGroup;
            } else {
                var57 = lib3.groups.get(groupName2);
            }
            bSpr.group = var57;
            var lib2: SpriteLib = bSpr.lib;
            var groupName3: String = bSpr.groupName;
            if (groupName3 == null) {
                var354 = lib2.currentGroup;
            } else {
                var354 = lib2.groups.get(groupName3);
            }
            if (var354 == null) {
                var60 = null;
            } else {
                var60 = var354.frames[0];
            }
            bSpr.frameData = var60;
            if (bSpr.frameData == null) {
                throw 'Unknown frame: ${bSpr.groupName}(${0})';
            }
            if (bSpr.rawTile == null) {
                bSpr.rawTile = bSpr.lib.pages[bSpr.frameData.page].clone();
            } else {
                bSpr.rawTile.setTexture(bSpr.lib.pages[bSpr.frameData.page].innerTex);
            }
            if (bSpr.lastPage != bSpr.frameData.page && bSpr.onPageChange != null) {
                bSpr.onPageChange();
            }
            bSpr.lastPage = bSpr.frameData.page;
            bSpr.setFrame(0);
        } else {
            bSpr.setEmptyTexture();
        }
        var bSpr2: HSprite = b.spr;
        bSpr2.posChanged = true;
        bSpr2.scaleX *= 1.5;
        bSpr2.posChanged = true;
        bSpr2.scaleY *= 1.5;
        b.maxDist = this.rangeCase * 1.3 * 24.0;
        b.tail = en.BulletTail.Line(11952445, 0.5, null);
        b.onBulletHit = (this_, e) -> {
        var var8: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var14: String = "";
        if (this.destroyed) {
            return;
        }
        if (this.item == null) {
            var8 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam59):
                        var14 = enumParam59;
                    case Active(enumParam60):
                        var14 = enumParam60;
                    case Talisman(enumParam61):
                        var14 = enumParam61;
                    case BagItem(enumParam62):
                        var14 = enumParam62;
                    case __D_Passive:
                        var14 = null;
                    case Consumable(enumParam63):
                        var14 = enumParam63;
                    case PreciousLoot(enumParam64):
                        var14 = enumParam64;
                    case Meta(enumParam65):
                        var14 = enumParam65;
                    case Perk(enumParam66):
                        var14 = enumParam66;
                    case Skin(enumParam67):
                        var14 = enumParam67;
                    case Head(enumParam68):
                        var14 = enumParam68;
                    case Aspect(enumParam69):
                        var14 = enumParam69;
                    case BossRushStatueUnlock(enumParam70):
                        var14 = enumParam70;
                }
                item3._itemData = dataItem.byId.get(var14);
            }
            var8 = item3._itemData;
        }
        this_.setAffectS(8, cast(var8.props.duration, Float) * this_.getDiminishingFactor(13, 1, 3, null));
        this_.bump(b.dir * 0.3 * this_.getDiminishingFactor(63, 10, 30, null), 0.0, null);
        return;
    };
        this._level.fx.playAnimOld("shot", this.get_shootX(), this.get_shootY(), sdir, null, null, null);
        var fx2: Fx = this._level.fx;
        var shootX: Float = this.get_shootX();
        var shootY: Float = this.get_shootY();
        if (e == null) {
            var418 = 0.0;
        } else {
            var418 = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - this.get_shootY(), (e.cx + e.xr) * 24.0 - this.get_shootX());
        }
        fx2.shoot(shootX, shootY, var418, b.getTailColor());
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_turret_heavy.wav", hxd.res.Sound) : hxd.res.Sound), super.get_headX(), super.get_headY(), 0.5, null, null);
    }

    public override function postUpdate(): Void {
        var d: Float;
        var var43: Float;
        var var88: Float;
        super.postUpdate();
        if (this.cd.fastCheck.exists(413138944)) {
            d = -(Math.random() * 2.0);
        } else {
            d = 0.0;
        }
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y += d;
        var bow02: HSprite = this.bow0;
        var var20: Float = this.get_shootX() - 10.0;
        var var22: Float = this.get_shootY() + d;
        bow02.posChanged = true;
        bow02.x = var20;
        bow02.posChanged = true;
        bow02.y = var22;
        var bow03: HSprite = this.bow0;
        bow03.posChanged = true;
        bow03.rotation = 3.14;
        var bow04: HSprite = this.bow0;
        bow04.posChanged = true;
        var scaleX2: Float = bow04.scaleX;
        var var34: Float = (1.0 - this.bow0.scaleX) * 0.6;
        bow04.scaleX = scaleX2 + var34;
        var bow05: HSprite = this.bow0;
        var scaleY2: Float = bow05.scaleY;
        if (this.get_leftBow()) {
            var43 = (1.0 - this.bow0.scaleY) * 0.5;
        } else {
            var43 = (0.0 - this.bow0.scaleY) * 0.35;
        }
        bow05.posChanged = true;
        bow05.scaleY = scaleY2 + var43;
        var bow12: HSprite = this.bow1;
        var var54: Float = this.get_shootX() + 10.0;
        var var56: Float = this.get_shootY() + d;
        bow12.posChanged = true;
        bow12.x = var54;
        bow12.posChanged = true;
        bow12.y = var56;
        var bow13: HSprite = this.bow1;
        bow13.posChanged = true;
        var scaleX3: Float = bow13.scaleX;
        var var67: Float = (1.0 - this.bow1.scaleX) * 0.5;
        bow13.scaleX = scaleX3 + var67;
        var bow14: HSprite = this.bow1;
        var scaleY3: Float = bow14.scaleY;
        var var72: Int = (this.get_rightBow() ? 1 : 0);
        bow14.posChanged = true;
        var bow1ScaleY: Float = this.bow1.scaleY;
        bow14.scaleY = scaleY3 + (var72 - bow1ScaleY) * 0.5;
        var bow15: HSprite = this.bow1;
        var scaleY4: Float = bow15.scaleY;
        if (this.get_rightBow()) {
            var88 = (1.0 - this.bow1.scaleY) * 0.5;
        } else {
            var88 = (0.0 - this.bow1.scaleY) * 0.35;
        }
        bow15.posChanged = true;
        bow15.scaleY = scaleY4 + var88;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.affects[37].length <= 0) {
            this.parent.setAffectS(51, 0.1);
        }
    }

    public override function getCLID(): Int {
        return en.active.HeavyTurret.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rangeCase2: Int = this.rangeCase;
        if (rangeCase2 >= 0 && rangeCase2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = rangeCase2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), rangeCase2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rangeCase");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.HeavyTurret.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.rangeCase = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.HeavyTurret.__eclids;
    }
}
