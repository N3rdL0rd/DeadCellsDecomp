// This file has been completely decompiled.
package en.active;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;
class RootTrap extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.RootTrap {
        var e: en.active.RootTrap = new en.active.RootTrap(h, cx, cy, i);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [37695, 30318, 38538];

    public var victim: en.Mob;
    public var targetLoss: Float;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        this.targetLoss = 0.0;
        super(h, cx, cy, i);
        this.dy = -(0.1 + Math.random() * 0.24999999999999997);
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.RootTrap);

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "rootTrapOpen", 0.5, cast 1, Const.DP_ROOM_FRONT, null, null, null);
    }

    public override function initStats(): Void {
        super.initStats();
        super.clearActiveCells();
        super.addActiveCell(-1, 0);
        super.addActiveCell(-1, -1);
        super.addActiveCell(0, 0);
        super.addActiveCell(0, -1);
        super.addActiveCell(1, 0);
        super.addActiveCell(1, -1);
    }

    public function remove(): Void {
        this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 7838143, 3362668, 0.5);
        super.triggerOnDestroyAffixes();
        super.destroy();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.victim != null) {
            var get2: tool.Cooldown.CdInst = this.cd.fastCheck.get(132120576);
            var var8: Float = (get2 == null ? 0.0 : get2.frames);
            if (var8 / this.cd.baseFps <= 2.0 && !this.cd._hasSetS(1514143744, 0.2, false)) {
                super.colorBlink(16711680, 0.5, 0.1);
            }
            if (!this.cd._hasSetS(-1889533952, Math.random() * 0.2, false)) {
                var spr2: HSprite;
                spr2 = this.spr;
                var var104: Float;
                var104 = spr2.x + Math.random() * (Std.random(2) * 2 - 1);
                spr2.posChanged = true;
                spr2.x = var104;
            }
            if (!this.cd._hasSetS(-1887436800, Math.random() * 0.2, false)) {
                var spr3: HSprite;
                spr3 = this.spr;
                var var148: Float;
                var148 = spr3.y + Math.random() * (Std.random(2) * 2 - 1);
                spr3.posChanged = true;
                spr3.y = var148;
            }
        }
    }

    public override function fixedUpdate(): Void {
        var lib6: SpriteLib;
        var groupName3: String;
        var var77: LibGroup;
        var groups2: haxe.ds.StringMap<Dynamic>;
        var lib2: SpriteLib;
        var var813: LibGroup;
        var groups3: haxe.ds.StringMap<Dynamic>;
        var var82: FrameData;
        var groupName2: String;
        var lib3: SpriteLib;
        var libPages: Array<h2d.Tile>;
        var frameData2: FrameData;
        var lib7: SpriteLib;
        var libPages2: Array<h2d.Tile>;
        var frameData3: FrameData;
        var frameData4: FrameData;
        var var94: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var964: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var117: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        super.fixedUpdate();
        if (this.victim != null) {
            var victim4: en.Mob = this.victim;
            if (victim4.life <= 0 || victim4.destroyed || !this.victim.canBeHitBy(this)) {
                this.remove();
            }
            if (this.victim.getAffectResist(15) >= 1.0) {
                this.remove();
            }
            var victim5: en.Mob = this.victim;
            var exists2: Bool = this.activeCells.exists(Const.coordId(victim5.cx - this.cx, victim5.cy - this.cy));
            var var19: Bool;
            if (!exists2) {
                var victim6: en.Mob = this.victim;
                var var139: Float;
                if (victim6 == null) {
                    var139 = 99999.0;
                } else {
                    var var140: Float;
                    if (victim6 == null) {
                        var140 = 99999.0;
                    } else {
                        var ctlHalf = 0.020833333333333332;
                        var var145: Float = this.cx + this.xr - (victim6.cx + victim6.xr);
                        var var15: Float = this.cy + this.yr - ctlHalf * this.hei - (victim6.cy + victim6.yr - ctlHalf * victim6.hei);
                        var140 = var145 * var145 + var15 * var15;
                    }
                    var139 = Math.sqrt(var140);
                }
                var19 = var139 >= 3.0;
            } else {
                var19 = false;
            }
            if (var19) {
                this.remove();
            } else {
                if (!this.cd.fastCheck.exists(132120576)) {
                    this.remove();
                }
            }
            if (this.destroyed) {
                return;
            }
        }
        var var76: String;
        if (this.victim == null) {
            var var23: tool.Team.TeamMobIterator;
            if (this._team == null) {
                var23 = null;
            } else {
                var var165: tool.Team = this._team;
                var23 = var165.opponentMobsIterator.reset(var165);
            }
            while (true) {
                if (var23.team.opposingTeams == null) {
                    break;
                }
                if (var23.teamIdx >= var23.team.opposingTeams.length) {
                    break;
                }
                var teamOpposingTeams: Array<tool.Team> = cast var23.team.opposingTeams;
                if (teamOpposingTeams[var23.teamIdx] != null) {
                    var teamOpposingTeams2: Array<tool.Team> = cast var23.team.opposingTeams;
                    if (var23.memberIdx >= teamOpposingTeams2[var23.teamIdx].asMobs.length) {
                        break;
                    }
                    var e: en.Mob = var23.next();
                    var exists3 = this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy));
                    var var229: Bool;
                    if (exists3 && e.canBeHitBy(this)) {
                        var is2: Bool;
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = this;
                        var tr0_var13: Bool;
                        if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                            if (this._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = this._level.map;
                            }
                            var tr0_eCx: Int = e.cx;
                            var tr0_eCy: Int = e.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            var229 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if ((this : Entity)._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = (this : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = (this : Entity)._level.map;
                                        }
                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = (this : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = (this : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = (this : Entity)._level.map;
                                            }
                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = (this : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    var229 = false;
                                } else {
                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                    if (tr0_var350) {
                                        tr0_var127 = tr0_var106;
                                        tr0_var29 = tr0_var95;
                                        tr0_var30 = tr0_var126;
                                        tr0_var31 = tr0_var115;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var397 = null;
                                                    } else {
                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var451 = null;
                                                } else {
                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var471;
                                            if (tr0_var471 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    } else {
                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var516 = null;
                                                    } else {
                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var573 = null;
                                                } else {
                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var594;
                                            if (tr0_var594 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    }
                                    var229 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    var229 = false;
                                } else {
                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                    if (tr0_var611) {
                                        tr0_var598 = tr0_var106;
                                        tr0_var599 = tr0_var95;
                                        tr0_var600 = tr0_var126;
                                        tr0_var601 = tr0_var115;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var633;
                                            if (tr0_var633 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    } else {
                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var643;
                                            if (tr0_var643 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    }
                                    var229 = tr0_var626;
                                }
                            }
                        }
                    } else {
                        var229 = false;
                    }
                    if (var229) {
                        this.victim = e;
                        var spr2: HSprite = this.spr;

                        spr2.set(null, "rootTrapClosed");
                        var var852: pr.Level = this._level;
                        var fx2: Fx = var852.fx;
                        fx2.rootTrapClosed((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 8032689);
                        super.colorBlink(16777215, cast 1, 0.2);
                        var victim7: en.Mob = this.victim;
                        victim7.dx *= 0.5;
                        var victim8: en.Mob = this.victim;
                        victim8.dy *= 0.5;
                        super.cancelVelocities();
                        this.dy = -0.2;
                        this.hitDistort = 1.0;

                        var f: Float = this.victim.getDiminishingFactor(62, 4, 15, null);
                        var cd3: tool.Cooldown = this.cd;
                        var cd2: tool.Cooldown = this.cd;
                        if (this.item == null) {
                            var94 = null;
                        } else {
                            var item3: tool.InventItem = this.item;
                            if (item3._itemData == null) {
                                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                                var kind2: tool.InventItemKind = item3.kind;
                                switch (kind2) {
                                    case Weapon(enumParam1141):
                                        var76 = enumParam1141;
                                    case Active(enumParam1142):
                                        var76 = enumParam1142;
                                    case Talisman(enumParam1143):
                                        var76 = enumParam1143;
                                    case BagItem(enumParam1144):
                                        var76 = enumParam1144;
                                    case __D_Passive:
                                        var76 = null;
                                    case Consumable(enumParam1145):
                                        var76 = enumParam1145;
                                    case PreciousLoot(enumParam1146):
                                        var76 = enumParam1146;
                                    case Meta(enumParam1147):
                                        var76 = enumParam1147;
                                    case Perk(enumParam1148):
                                        var76 = enumParam1148;
                                    case Skin(enumParam1149):
                                        var76 = enumParam1149;
                                    case Head(enumParam1150):
                                        var76 = enumParam1150;
                                    case Aspect(enumParam1151):
                                        var76 = enumParam1151;
                                    case BossRushStatueUnlock(enumParam1152):
                                        var76 = enumParam1152;
                                }
                                item3._itemData = dataItem.byId.get(var76);
                            }
                            var94 = (cast item3._itemData);
                        }
                        props2 = var94.props;
                        var propsDuration: Float = cast(var94.props.duration, Float);
                        var affectResist: Float = this.victim.getAffectResist(15);
                        var var914: Float = propsDuration * (1.0 - affectResist) * f;

                        var var919: Float = Math.ffloor(var914 * cd2.baseFps * 1000.0);
                        var var921: Float = var919 / 1000.0;

                        var get2: Dynamic = cd3.fastCheck.get(132120576);
                        var var99: tool.Cooldown.CdInst = get2;
                        if (var99 == null || !(var921 < var99.frames) || !false) {
                            if (var921 <= 0.0 && var99 != null) {
                                if (var99 != null) {
                                    cd3.cdList.remove(var99);
                                    var99.frames = 0.0;
                                    cd3.fastCheck.remove(var99.k);
                                }
                            } else {
                                if (var99 != null) {
                                    var99.frames = var921;
                                } else {
                                    var cdInst: tool.Cooldown.CdInst = new tool.Cooldown.CdInst(132120576, var921);
                                    cd3.fastCheck.set(132120576, cdInst);
                                    cd3.cdList.push(cdInst);
                                }
                            }
                        }

                        var lAudio2: LevelAudio = this._level.lAudio;
                        var loader: hxd.res.Loader = hxd.Res.get_loader();
                        lAudio2.playEventAt((cast loader.loadCache("sfx/active/active_trap_root.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
                        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, 1);
                        tool.atk.AttackUtils.hit(a, this.victim);
                        break;
                    }
                } else {
                    break;
                }
            }
        }
        if (this.victim != null) {
            this.victim.setAffectS(15, 0.4);
            if (this.item == null) {
                var964 = null;
            } else {
                var item4: tool.InventItem = this.item;
                if (item4._itemData == null) {
                    var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind3: tool.InventItemKind = item4.kind;
                    switch (kind3) {
                        case Weapon(enumParam1153):
                            var76 = enumParam1153;
                        case Active(enumParam1154):
                            var76 = enumParam1154;
                        case Talisman(enumParam1155):
                            var76 = enumParam1155;
                        case BagItem(enumParam1156):
                            var76 = enumParam1156;
                        case __D_Passive:
                            var76 = null;
                        case Consumable(enumParam1157):
                            var76 = enumParam1157;
                        case PreciousLoot(enumParam1158):
                            var76 = enumParam1158;
                        case Meta(enumParam1159):
                            var76 = enumParam1159;
                        case Perk(enumParam1160):
                            var76 = enumParam1160;
                        case Skin(enumParam1161):
                            var76 = enumParam1161;
                        case Head(enumParam1162):
                            var76 = enumParam1162;
                        case Aspect(enumParam1163):
                            var76 = enumParam1163;
                        case BossRushStatueUnlock(enumParam1164):
                            var76 = enumParam1164;
                    }
                    item4._itemData = dataItem2.byId.get(var76);
                }
                var964 = (cast item4._itemData);
            }
            var propsDps: Dynamic = var964.props.dps;
            var var990: Float;
            if (propsDps == null) {
                var990 = 0.0;
            } else {
                var typeof2: Type.ValueType = Type.typeof(propsDps);
                switch (typeof2) {
                    case TInt, TFloat:
                        var990 = cast(propsDps, Float);
                    case TBool:
                        var990 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                        var var116: Array<Float> = propsDps;
                        var990 = (var116.length == 1 ? var116[0] : (var116[0] + var116[1]) * 0.5);
                    case TClass(String):
                        var var1021: String;
                        if (propsDps == null) {
                            var1021 = null;
                        } else {
                            var1021 = Std.string(propsDps);
                        }
                        var76 = var1021.substr(1, 999);
                        var990 = cast(Std.parseInt("0x" + var76), Int);
                    default:
                        var990 = 0.0;
                }
            }
            if (this.item == null) {
                var117 = null;
            } else {
                var item5: tool.InventItem = this.item;
                if (item5._itemData == null) {
                    var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                    var kind4: tool.InventItemKind = item5.kind;
                    switch (kind4) {
                        case Weapon(enumParam1165):
                            var76 = enumParam1165;
                        case Active(enumParam1166):
                            var76 = enumParam1166;
                        case Talisman(enumParam1167):
                            var76 = enumParam1167;
                        case BagItem(enumParam1168):
                            var76 = enumParam1168;
                        case __D_Passive:
                            var76 = null;
                        case Consumable(enumParam1169):
                            var76 = enumParam1169;
                        case PreciousLoot(enumParam1170):
                            var76 = enumParam1170;
                        case Meta(enumParam1171):
                            var76 = enumParam1171;
                        case Perk(enumParam1172):
                            var76 = enumParam1172;
                        case Skin(enumParam1173):
                            var76 = enumParam1173;
                        case Head(enumParam1174):
                            var76 = enumParam1174;
                        case Aspect(enumParam1175):
                            var76 = enumParam1175;
                        case BossRushStatueUnlock(enumParam1176):
                            var76 = enumParam1176;
                    }
                    item5._itemData = dataItem3.byId.get(var76);
                }
                var117 = (cast item5._itemData);
            }
            var dmg: Float = Const.scaleHeroValueToTier(var990 * cast(var117.props.effectCD, Float), Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0)) * (1.0 + this.item.getDamageBonus());
            this.victim.setAffectS(107, 0.4, dmg, null);
            if (Std.is(this.victim.attackTarget, tool.atk.atkTargets.MobAttackTarget)) {
                (cast this.victim.attackTarget : tool.atk.atkTargets.MobAttackTarget).addTargetAffixes(107, cast this.item.affixes);
            }
            var victim11: en.Mob = this.victim;
            victim11.bdx *= 0.4;
            var victim12: en.Mob = this.victim;
            var var1098: Float = (this.cx + this.xr) * 24.0 - (victim12.cx + victim12.xr) * 24.0;
            if ((var1098 < 0.0 ? -var1098 : var1098) >= 2.0) {
                var victim13: en.Mob = this.victim;
                var victim2: en.Mob = this.victim;
                var var1115: Float = (this.cx + this.xr) * 24.0 - (victim2.cx + victim2.xr) * 24.0;
                var victim3: en.Mob = this.victim;
                victim3.dx += ((this.cx + this.xr) * 24.0 < (victim13.cx + victim13.xr) * 24.0 ? -1 : 1) * (var1115 < 0.0 ? -var1115 : var1115) / 24.0 * 0.4;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.RootTrap.__eclids;
    }

    public override function getCLID(): Int {
        return en.active.RootTrap.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.victim);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("victim");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Mob"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.RootTrap.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.targetLoss = 0.0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.victim = (cast __ctx.getRef(en.Mob, en.Mob.__clid) : en.Mob);
    }
}
