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
            var var8: Float;
            if (get2 == null) {
                var8 = 0.0;
            } else {
                var8 = get2.frames;
            }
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
        var var76: String = "";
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
        var var852: pr.Level;
        var fx2: Fx;
        var cx5: Int;
        var cx6: Float;
        var xr3: Float;
        var var856: Float;
        var cy5: Int;
        var cy6: Float;
        var yr3: Float;
        var victim7: en.Mob;
        var dx2: Float;
        var var873: Float;
        var victim8: en.Mob;
        var dy2: Float;
        var var877: Float;
        var victim9: en.Mob;
        var f: Float;
        var cd3: tool.Cooldown;
        var cd2: tool.Cooldown;
        var var94: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var props2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDuration: Float;
        var affectResist: Float;
        var var914: Float;
        var baseFps2: Float;
        var var919: Float;
        var var921: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var get2: Dynamic;
        var var99: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<Dynamic>;
        var var939: pr.Level;
        var lAudio2: LevelAudio;
        var loader: hxd.res.Loader;
        var loadCache2: hxd.res.Resource;
        var var106: hxd.res.Sound;
        var cx7: Int;
        var cx8: Float;
        var xr4: Float;
        var var944: Float;
        var cy7: Int;
        var cy8: Float;
        var yr4: Float;
        var a: tool.atk.AttackData;
        var victim10: en.Mob;
        var var964: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var990: Float;
        var typeof2: Type.ValueType;
        var var1021: String;
        var var116: Array<Float>;
        var var1002: Float;
        var var117: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var victim13: en.Mob;
        var victim2: en.Mob;
        var var1115: Float;
        var victim3: en.Mob;
        super.fixedUpdate();
        var var15: Float;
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
                var victim6: en.Mob;
                victim6 = this.victim;
                var var139: Float;
                if (victim6 == null) {
                    var139 = 99999.0;
                } else {
                    var var140: Float;
                    if (victim6 == null) {
                        var140 = 99999.0;
                    } else {
                        var var145: Float;
                        var145 = this.cx + this.xr - (victim6.cx + victim6.xr);
                        var15 = this.cy + this.yr - 0.020833333333333332 * this.hei - (victim6.cy + victim6.yr - 0.020833333333333332 * victim6.hei);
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
        if (this.victim == null) {
            var var23: tool.Team.TeamMobIterator;
            if (this._team == null) {
                var23 = null;
            } else {
                var var165: tool.Team;
                var165 = this._team;
                var23 = var165.opponentMobsIterator.reset(var165);
            }
            while (true) {
                var team2: tool.Team;
                team2 = var23.team;
                if (var23.team.opposingTeams == null) {
                    break;
                }
                var team3: tool.Team;
                team3 = var23.team;
                if (var23.teamIdx >= var23.team.opposingTeams.length) {
                    break;
                }
                var team4: tool.Team;
                team4 = var23.team;
                var teamOpposingTeams: Array<tool.Team>;
                teamOpposingTeams = cast var23.team.opposingTeams;
                var teamIdx2: Int;
                teamIdx2 = var23.teamIdx;
                if (teamOpposingTeams[var23.teamIdx] != null) {
                    var team5: tool.Team;
                    team5 = var23.team;
                    var teamOpposingTeams2: Array<tool.Team>;
                    teamOpposingTeams2 = cast var23.team.opposingTeams;
                    var teamIdx3: Int;
                    teamIdx3 = var23.teamIdx;
                    if (var23.memberIdx >= teamOpposingTeams2[var23.teamIdx].asMobs.length) {
                        break;
                    }
                    var e: en.Mob;
                    e = var23.next();
                    var activeCells2: haxe.ds.IntMap<Dynamic>;
                    activeCells2 = this.activeCells;
                    var cx2: Int;
                    cx2 = this.cx;
                    var var191: Int;
                    var191 = e.cx - this.cx;
                    var cy2: Int;
                    cy2 = this.cy;
                    var coordId2: Int;
                    coordId2 = Const.coordId(var191, e.cy - this.cy);
                    var exists3: Bool;
                    exists3 = activeCells2.exists(coordId2);
                    var var229: Bool;
                    if (exists3 && e.canBeHitBy(this)) {
                        var is2: Bool;
                        is2 = Std.is(e, en.inter.Door);
                        var var31: Bool;
                        if (!is2 && !Std.is(e, en.active.EtheralDoorSocle)) {
                            var31 = false;
                        } else {
                            var var29: LevelMap;
                            if (this._level == null) {
                                var29 = null;
                            } else {
                                var29 = this._level.map;
                            }
                            var eCx: Int;
                            eCx = e.cx;
                            var eCy: Int;
                            eCy = e.cy;
                            if (eCx >= 0 && eCx < var29.wid && eCy >= 0 && eCy < var29.hei) {
                                var wid2: Int;
                                wid2 = var29.wid;
                                var31 = var29.collisions[eCx + eCy * var29.wid] & 1 != 0;
                            } else {
                                var31 = true;
                            }
                        }
                        if (var31) {
                            var eCx2: Int;
                            eCx2 = e.cx;
                            var var219: Int;
                            var219 = e.cx - 1;
                            var eCy2: Int;
                            eCy2 = e.cy;
                            var229 = super.sightCheckCase(var219, e.cy, false, null) || super.sightCheckCase(e.cx + 1, e.cy, false, null);
                        } else {
                            var cx3: Int;
                            cx3 = this.cx;
                            var cx4: Float;
                            cx4 = this.cx;
                            var xr2: Float;
                            xr2 = this.xr;
                            var var238: Int;
                            var238 = Std.int((cx4 + this.xr) * 24.0 / 24.0);
                            var cy3: Int;
                            cy3 = this.cy;
                            var cy4: Float;
                            cy4 = this.cy;
                            var yr2: Float;
                            yr2 = this.yr;
                            var var244: Float;
                            var244 = (cy4 + this.yr) * 24.0;
                            var hei2: Float;
                            hei2 = this.hei;
                            var var251: Int;
                            var251 = Std.int((var244 - this.hei * 0.5) / 24.0);
                            var eCx3: Int;
                            eCx3 = e.cx;
                            var eCx4: Float;
                            eCx4 = e.cx;
                            var eXr: Float;
                            eXr = e.xr;
                            var var260: Int;
                            var260 = Std.int((eCx4 + e.xr) * 24.0 / 24.0);
                            var eCy3: Int;
                            eCy3 = e.cy;
                            var eCy4: Float;
                            eCy4 = e.cy;
                            var15 = e.yr;
                            var var264: Float;
                            var264 = (eCy4 + var15) * 24.0;
                            var15 = e.hei;
                            var15 = e.hei * 0.5;
                            var var268: Int;
                            var268 = Std.int((var264 - var15) / 24.0);
                            if (null != null) {
                                var var269: Int;
                                var269 = var238;
                                var var40: Int;
                                var40 = var251;
                                var var41: Int;
                                var41 = var260;
                                var var42: Int;
                                var42 = var268;
                                var var271: LevelMap;
                                if (this._level == null) {
                                    var271 = null;
                                } else {
                                    var271 = this._level.map;
                                }
                                var var33: LevelMap;
                                var var309: Array<Int>;
                                var var310: Int;
                                var var312: Int;
                                var var314: Int;
                                var var48: Bool;
                                if (var238 >= 0 && var238 < var271.wid && var251 >= 0 && var251 < var271.hei) {
                                    var var290: Bool;
                                    if (var238 >= 0 && var238 < var271.wid && var251 >= 0 && var251 < var271.hei) {
                                        var wid3: Int;
                                        wid3 = var271.wid;
                                        var290 = var271.collisions[var238 + var251 * var271.wid] & 1 != 0;
                                    } else {
                                        var290 = true;
                                    }
                                    if (var290) {
                                        var wid5: Int;
                                        wid5 = var271.wid;
                                        if (var271.collisions[var238 + var251 * var271.wid] & 4 == 0) {
                                            if (false) {
                                                if (this._level == null) {
                                                    var33 = null;
                                                } else {
                                                    var33 = this._level.map;
                                                }
                                                if (var238 >= 0 && var238 < var33.wid && var251 >= 0 && var251 < var33.hei) {
                                                    var309 = var33.collisions;
                                                    var310 = var33.wid;
                                                    var312 = var238 + var251 * var310;
                                                    var314 = var309[var312];
                                                    if (var314 & 8 != 0) {
                                                        if (var238 < 0 || var238 >= var33.wid || var251 + 1 < 0 || var251 + 1 >= var33.hei || var33.collisions[var238 + (var251 + 1) * var33.wid] & 1 != 0) {
                                                            var48 = var238 >= 0 && var238 < var33.wid && var251 - 1 >= 0 && var251 - 1 < var33.hei && var33.collisions[var238 + (var251 - 1) * var33.wid] & 512 != 0;
                                                        } else {
                                                            var48 = true;
                                                        }
                                                    } else {
                                                        var48 = false;
                                                    }
                                                } else {
                                                    var48 = false;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = true;
                                        }
                                    } else {
                                        var48 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (this._level == null) {
                                            var33 = null;
                                        } else {
                                            var33 = this._level.map;
                                        }
                                        if (var238 >= 0 && var238 < var33.wid && var251 >= 0 && var251 < var33.hei) {
                                            var309 = var33.collisions;
                                            var310 = var33.wid;
                                            var312 = var238 + var251 * var310;
                                            var314 = var309[var312];
                                            if (var314 & 8 != 0) {
                                                if (var238 < 0 || var238 >= var33.wid || var251 + 1 < 0 || var251 + 1 >= var33.hei || var33.collisions[var238 + (var251 + 1) * var33.wid] & 1 != 0) {
                                                    var48 = var238 >= 0 && var238 < var33.wid && var251 - 1 >= 0 && var251 - 1 < var33.hei && var33.collisions[var238 + (var251 - 1) * var33.wid] & 512 != 0;
                                                } else {
                                                    var48 = true;
                                                }
                                            } else {
                                                var48 = false;
                                            }
                                        } else {
                                            var48 = false;
                                        }
                                    } else {
                                        var48 = false;
                                    }
                                }
                                var var50: Bool;
                                if (!var48) {
                                    var var357: LevelMap;
                                    if (this._level == null) {
                                        var357 = null;
                                    } else {
                                        var357 = this._level.map;
                                    }
                                    var var359: Int;
                                    var359 = cast(null, Int);
                                    var wid6: Int;
                                    wid6 = var357.wid;
                                    var var362: Int;
                                    var362 = var238 + var251 * var357.wid;
                                    if (var362 >= var357.fastSpots.length) {
                                        var50 = false;
                                    } else {
                                        var fastSpots2: Array<SpotFlags>;
                                        fastSpots2 = cast var357.fastSpots;
                                        var var51: SpotFlags;
                                        var51 = var357.fastSpots[var362];
                                        if (var51 != null) {
                                            var var370: Int;
                                            if (var359 > 31) {
                                                var370 = var51.high;
                                            } else {
                                                var370 = var51.low;
                                            }
                                            var50 = var370 & 1 << var359 != 0;
                                        } else {
                                            var50 = false;
                                        }
                                    }
                                } else {
                                    var50 = true;
                                }
                                var var486: Bool;
                                if (var50) {
                                    var var376: LevelMap;
                                    if (this._level == null) {
                                        var376 = null;
                                    } else {
                                        var376 = this._level.map;
                                    }
                                    var var46: LevelMap;
                                    var var417: Array<Int>;
                                    var var418: Int;
                                    var var420: Int;
                                    var var422: Int;
                                    var var52: Bool;
                                    if (var260 >= 0 && var260 < var376.wid && var268 >= 0 && var268 < var376.hei) {
                                        var var398: Bool;
                                        if (var260 >= 0 && var260 < var376.wid && var268 >= 0 && var268 < var376.hei) {
                                            var wid7: Int;
                                            wid7 = var376.wid;
                                            var398 = var376.collisions[var260 + var268 * var376.wid] & 1 != 0;
                                        } else {
                                            var398 = true;
                                        }
                                        if (var398) {
                                            var wid8: Int;
                                            wid8 = var376.wid;
                                            if (var376.collisions[var260 + var268 * var376.wid] & 4 == 0) {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var46 = null;
                                                    } else {
                                                        var46 = this._level.map;
                                                    }
                                                    if (var260 >= 0 && var260 < var46.wid && var268 >= 0 && var268 < var46.hei) {
                                                        var417 = var46.collisions;
                                                        var418 = var46.wid;
                                                        var420 = var260 + var268 * var418;
                                                        var422 = var417[var420];
                                                        if (var422 & 8 != 0) {
                                                            if (var260 < 0 || var260 >= var46.wid || var268 + 1 < 0 || var268 + 1 >= var46.hei || var46.collisions[var260 + (var268 + 1) * var46.wid] & 1 != 0) {
                                                                var52 = var260 >= 0 && var260 < var46.wid && var268 - 1 >= 0 && var268 - 1 < var46.hei && var46.collisions[var260 + (var268 - 1) * var46.wid] & 512 != 0;
                                                            } else {
                                                                var52 = true;
                                                            }
                                                        } else {
                                                            var52 = false;
                                                        }
                                                    } else {
                                                        var52 = false;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = true;
                                            }
                                        } else {
                                            var52 = true;
                                        }
                                    } else {
                                        if (false) {
                                            if (this._level == null) {
                                                var46 = null;
                                            } else {
                                                var46 = this._level.map;
                                            }
                                            if (var260 >= 0 && var260 < var46.wid && var268 >= 0 && var268 < var46.hei) {
                                                var417 = var46.collisions;
                                                var418 = var46.wid;
                                                var420 = var260 + var268 * var418;
                                                var422 = var417[var420];
                                                if (var422 & 8 != 0) {
                                                    if (var260 < 0 || var260 >= var46.wid || var268 + 1 < 0 || var268 + 1 >= var46.hei || var46.collisions[var260 + (var268 + 1) * var46.wid] & 1 != 0) {
                                                        var52 = var260 >= 0 && var260 < var46.wid && var268 - 1 >= 0 && var268 - 1 < var46.hei && var46.collisions[var260 + (var268 - 1) * var46.wid] & 512 != 0;
                                                    } else {
                                                        var52 = true;
                                                    }
                                                } else {
                                                    var52 = false;
                                                }
                                            } else {
                                                var52 = false;
                                            }
                                        } else {
                                            var52 = false;
                                        }
                                    }
                                    var var53: Bool;
                                    if (!var52) {
                                        var var467: LevelMap;
                                        if (this._level == null) {
                                            var467 = null;
                                        } else {
                                            var467 = this._level.map;
                                        }
                                        var var469: Int;
                                        var469 = cast(null, Int);
                                        var wid9: Int;
                                        wid9 = var467.wid;
                                        var var472: Int;
                                        var472 = var260 + var268 * var467.wid;
                                        if (var472 >= var467.fastSpots.length) {
                                            var53 = false;
                                        } else {
                                            var fastSpots3: Array<SpotFlags>;
                                            fastSpots3 = cast var467.fastSpots;
                                            var var477: SpotFlags;
                                            var477 = var467.fastSpots[var472];
                                            if (var477 != null) {
                                                var var481: Int;
                                                if (var469 > 31) {
                                                    var481 = var477.high;
                                                } else {
                                                    var481 = var477.low;
                                                }
                                                var53 = var481 & 1 << var469 != 0;
                                            } else {
                                                var53 = false;
                                            }
                                        }
                                    } else {
                                        var53 = true;
                                    }
                                    var486 = !var53;
                                } else {
                                    var486 = true;
                                }
                                if (var486) {
                                    var229 = false;
                                } else {
                                    var var489: Int;
                                    var489 = var268 - var251;
                                    var var490: Int;
                                    var490 = var260 - var238;
                                    var var492: Int;
                                    var492 = (var489 < 0 ? -var489 : var489);
                                    var var494: Int;
                                    var494 = (var490 < 0 ? -var490 : var490);
                                    var var495: Bool;
                                    var495 = var492 > var494;
                                    if (var492 > var494) {
                                        var269 = var251;
                                        var40 = var238;
                                        var41 = var268;
                                        var42 = var260;
                                    }
                                    if (var41 < var269) {
                                        var var496: Int;
                                        var496 = var269;
                                        var269 = var41;
                                        var41 = var496;
                                        var var497: Int;
                                        var497 = var40;
                                        var40 = var42;
                                        var42 = var497;
                                    }
                                    var var498: Int;
                                    var498 = var41 - var269;
                                    var var499: Int;
                                    var499 = var42 - var40;
                                    var15 = (var42 - var40 < 0 ? -var499 : var499);
                                    var var500: Int;
                                    var500 = Math.floor(var15);
                                    var15 = var498;
                                    var15 /= 2.0;
                                    var var502: Int;
                                    var502 = Math.floor(var15);
                                    var var57: Int;
                                    var57 = var40;
                                    var var58: Int;
                                    var58 = (var40 < var42 ? 1 : -1);
                                    var var503: Bool;
                                    var503 = true;
                                    if (var495) {
                                        var var60: Int;
                                        var60 = var41 + 1;
                                        for (var504 in var269...var60) {
                                            var var506: LevelMap;
                                            if (this._level == null) {
                                                var506 = null;
                                            } else {
                                                var506 = this._level.map;
                                            }
                                            var var539: LevelMap;
                                            var var545: Array<Int>;
                                            var var546: Int;
                                            var var548: Int;
                                            var var550: Int;
                                            var var66: Bool;
                                            if (var57 >= 0 && var57 < var506.wid && var504 >= 0 && var504 < var506.hei) {
                                                var var525: Bool;
                                                if (var57 >= 0 && var57 < var506.wid && var504 >= 0 && var504 < var506.hei) {
                                                    var wid4: Int;
                                                    wid4 = var506.wid;
                                                    var525 = var506.collisions[var57 + var504 * var506.wid] & 1 != 0;
                                                } else {
                                                    var525 = true;
                                                }
                                                if (var525) {
                                                    var wid10: Int;
                                                    wid10 = var506.wid;
                                                    if (var506.collisions[var57 + var504 * var506.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var539 = null;
                                                            } else {
                                                                var539 = this._level.map;
                                                            }
                                                            if (var57 >= 0 && var57 < var539.wid && var504 >= 0 && var504 < var539.hei) {
                                                                var545 = var539.collisions;
                                                                var546 = var539.wid;
                                                                var548 = var57 + var504 * var546;
                                                                var550 = var545[var548];
                                                                if (var550 & 8 != 0) {
                                                                    if (var57 < 0 || var57 >= var539.wid || var504 + 1 < 0 || var504 + 1 >= var539.hei || var539.collisions[var57 + (var504 + 1) * var539.wid] & 1 != 0) {
                                                                        var66 = var57 >= 0 && var57 < var539.wid && var504 - 1 >= 0 && var504 - 1 < var539.hei && var539.collisions[var57 + (var504 - 1) * var539.wid] & 512 != 0;
                                                                    } else {
                                                                        var66 = true;
                                                                    }
                                                                } else {
                                                                    var66 = false;
                                                                }
                                                            } else {
                                                                var66 = false;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = true;
                                                    }
                                                } else {
                                                    var66 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var539 = null;
                                                    } else {
                                                        var539 = this._level.map;
                                                    }
                                                    if (var57 >= 0 && var57 < var539.wid && var504 >= 0 && var504 < var539.hei) {
                                                        var545 = var539.collisions;
                                                        var546 = var539.wid;
                                                        var548 = var57 + var504 * var546;
                                                        var550 = var545[var548];
                                                        if (var550 & 8 != 0) {
                                                            if (var57 < 0 || var57 >= var539.wid || var504 + 1 < 0 || var504 + 1 >= var539.hei || var539.collisions[var57 + (var504 + 1) * var539.wid] & 1 != 0) {
                                                                var66 = var57 >= 0 && var57 < var539.wid && var504 - 1 >= 0 && var504 - 1 < var539.hei && var539.collisions[var57 + (var504 - 1) * var539.wid] & 512 != 0;
                                                            } else {
                                                                var66 = true;
                                                            }
                                                        } else {
                                                            var66 = false;
                                                        }
                                                    } else {
                                                        var66 = false;
                                                    }
                                                } else {
                                                    var66 = false;
                                                }
                                            }
                                            var var68: Bool;
                                            if (!var66) {
                                                var var593: LevelMap;
                                                if (this._level == null) {
                                                    var593 = null;
                                                } else {
                                                    var593 = this._level.map;
                                                }
                                                var var595: Int;
                                                var595 = cast(null, Int);
                                                var wid11: Int;
                                                wid11 = var593.wid;
                                                var var598: Int;
                                                var598 = var57 + var504 * var593.wid;
                                                if (var598 >= var593.fastSpots.length) {
                                                    var68 = false;
                                                } else {
                                                    var fastSpots4: Array<SpotFlags>;
                                                    fastSpots4 = cast var593.fastSpots;
                                                    var var603: SpotFlags;
                                                    var603 = var593.fastSpots[var598];
                                                    if (var603 != null) {
                                                        var var607: Int;
                                                        if (var595 > 31) {
                                                            var607 = var603.high;
                                                        } else {
                                                            var607 = var603.low;
                                                        }
                                                        var68 = var607 & 1 << var595 != 0;
                                                    } else {
                                                        var68 = false;
                                                    }
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                            if (!var68) {
                                                var503 = false;
                                                break;
                                            }
                                            var var613: Int;
                                            var613 = var502 - var500;
                                            var502 = var613;
                                            if (var613 < 0) {
                                                var57 += var58;
                                                var502 += var498;
                                            }
                                        }
                                    } else {
                                        var var619: Int;
                                        var619 = var41 + 1;
                                        for (var620 in var269...var619) {
                                            var var622: LevelMap;
                                            if (this._level == null) {
                                                var622 = null;
                                            } else {
                                                var622 = this._level.map;
                                            }
                                            var var658: LevelMap;
                                            var var664: Array<Int>;
                                            var var665: Int;
                                            var var667: Int;
                                            var var669: Int;
                                            var var713: Bool;
                                            if (var620 >= 0 && var620 < var622.wid && var57 >= 0 && var57 < var622.hei) {
                                                var var644: Bool;
                                                if (var620 >= 0 && var620 < var622.wid && var57 >= 0 && var57 < var622.hei) {
                                                    var wid12: Int;
                                                    wid12 = var622.wid;
                                                    var644 = var622.collisions[var620 + var57 * var622.wid] & 1 != 0;
                                                } else {
                                                    var644 = true;
                                                }
                                                if (var644) {
                                                    var wid13: Int;
                                                    wid13 = var622.wid;
                                                    if (var622.collisions[var620 + var57 * var622.wid] & 4 == 0) {
                                                        if (false) {
                                                            if (this._level == null) {
                                                                var658 = null;
                                                            } else {
                                                                var658 = this._level.map;
                                                            }
                                                            if (var620 >= 0 && var620 < var658.wid && var57 >= 0 && var57 < var658.hei) {
                                                                var664 = var658.collisions;
                                                                var665 = var658.wid;
                                                                var667 = var620 + var57 * var665;
                                                                var669 = var664[var667];
                                                                if (var669 & 8 != 0) {
                                                                    if (var620 < 0 || var620 >= var658.wid || var57 + 1 < 0 || var57 + 1 >= var658.hei || var658.collisions[var620 + (var57 + 1) * var658.wid] & 1 != 0) {
                                                                        var713 = var620 >= 0 && var620 < var658.wid && var57 - 1 >= 0 && var57 - 1 < var658.hei && var658.collisions[var620 + (var57 - 1) * var658.wid] & 512 != 0;
                                                                    } else {
                                                                        var713 = true;
                                                                    }
                                                                } else {
                                                                    var713 = false;
                                                                }
                                                            } else {
                                                                var713 = false;
                                                            }
                                                        } else {
                                                            var713 = false;
                                                        }
                                                    } else {
                                                        var713 = true;
                                                    }
                                                } else {
                                                    var713 = true;
                                                }
                                            } else {
                                                if (false) {
                                                    if (this._level == null) {
                                                        var658 = null;
                                                    } else {
                                                        var658 = this._level.map;
                                                    }
                                                    if (var620 >= 0 && var620 < var658.wid && var57 >= 0 && var57 < var658.hei) {
                                                        var664 = var658.collisions;
                                                        var665 = var658.wid;
                                                        var667 = var620 + var57 * var665;
                                                        var669 = var664[var667];
                                                        if (var669 & 8 != 0) {
                                                            if (var620 < 0 || var620 >= var658.wid || var57 + 1 < 0 || var57 + 1 >= var658.hei || var658.collisions[var620 + (var57 + 1) * var658.wid] & 1 != 0) {
                                                                var713 = var620 >= 0 && var620 < var658.wid && var57 - 1 >= 0 && var57 - 1 < var658.hei && var658.collisions[var620 + (var57 - 1) * var658.wid] & 512 != 0;
                                                            } else {
                                                                var713 = true;
                                                            }
                                                        } else {
                                                            var713 = false;
                                                        }
                                                    } else {
                                                        var713 = false;
                                                    }
                                                } else {
                                                    var713 = false;
                                                }
                                            }
                                            var var723: Bool;
                                            if (!var713) {
                                                var var715: LevelMap;
                                                if (this._level == null) {
                                                    var715 = null;
                                                } else {
                                                    var715 = this._level.map;
                                                }
                                                var var717: Int;
                                                var717 = cast(null, Int);
                                                var wid14: Int;
                                                wid14 = var715.wid;
                                                var var720: Int;
                                                var720 = var620 + var57 * var715.wid;
                                                if (var720 >= var715.fastSpots.length) {
                                                    var723 = false;
                                                } else {
                                                    var fastSpots5: Array<SpotFlags>;
                                                    fastSpots5 = cast var715.fastSpots;
                                                    var var726: SpotFlags;
                                                    var726 = var715.fastSpots[var720];
                                                    if (var726 != null) {
                                                        var var730: Int;
                                                        if (var717 > 31) {
                                                            var730 = var726.high;
                                                        } else {
                                                            var730 = var726.low;
                                                        }
                                                        var723 = var730 & 1 << var717 != 0;
                                                    } else {
                                                        var723 = false;
                                                    }
                                                }
                                            } else {
                                                var723 = true;
                                            }
                                            if (!var723) {
                                                var503 = false;
                                                break;
                                            }
                                            var var736: Int;
                                            var736 = var502 - var500;
                                            var502 = var736;
                                            if (var736 < 0) {
                                                var57 += var58;
                                                var502 += var498;
                                            }
                                        }
                                    }
                                    var229 = var503;
                                }
                            } else {
                                var var740: Int;
                                var740 = var238;
                                var var741: Int;
                                var741 = var251;
                                var var742: Int;
                                var742 = var260;
                                var var743: Int;
                                var743 = var268;
                                var var69: ((Int, Int) -> Bool);
                                if (false) {
                                    var69 = this.isPositionEmptyWithoutOneWay;
                                } else {
                                    var69 = this.isPositionEmpty;
                                }
                                if (var69(var238, var251) && var69(var260, var268)) {
                                    var var747: Int;
                                    var747 = var268 - var251;
                                    var var748: Int;
                                    var748 = var260 - var238;
                                    var var750: Int;
                                    var750 = (var747 < 0 ? -var747 : var747);
                                    var var752: Int;
                                    var752 = (var748 < 0 ? -var748 : var748);
                                    var var753: Bool;
                                    var753 = var750 > var752;
                                    if (var750 > var752) {
                                        var740 = var251;
                                        var741 = var238;
                                        var742 = var268;
                                        var743 = var260;
                                    }
                                    if (var742 < var740) {
                                        var var754: Int;
                                        var754 = var740;
                                        var740 = var742;
                                        var742 = var754;
                                        var var755: Int;
                                        var755 = var741;
                                        var741 = var743;
                                        var743 = var755;
                                    }
                                    var var756: Int;
                                    var756 = var742 - var740;
                                    var var757: Int;
                                    var757 = var743 - var741;
                                    var15 = (var743 - var741 < 0 ? -var757 : var757);
                                    var var760: Int;
                                    var760 = Math.floor(var15);
                                    var15 = var756;
                                    var15 /= 2.0;
                                    var var762: Int;
                                    var762 = Math.floor(var15);
                                    var var763: Int;
                                    var763 = var741;
                                    var var764: Int;
                                    var764 = (var741 < var743 ? 1 : -1);
                                    var var765: Bool;
                                    var765 = true;
                                    if (var753) {
                                        var var768: Int;
                                        var768 = var742 + 1;
                                        for (var769 in var740...var768) {
                                            var var770: Bool;
                                            var770 = var69(var763, var769);
                                            if (!var770) {
                                                var765 = false;
                                                break;
                                            }
                                            var var772: Int;
                                            var772 = var762 - var760;
                                            var762 = var772;
                                            if (var772 < 0) {
                                                var763 += var764;
                                                var762 += var756;
                                            }
                                        }
                                    } else {
                                        var var778: Int;
                                        var778 = var742 + 1;
                                        for (var779 in var740...var778) {
                                            var var780: Bool;
                                            var780 = var69(var779, var763);
                                            if (!var780) {
                                                var765 = false;
                                                break;
                                            }
                                            var var782: Int;
                                            var782 = var762 - var760;
                                            var762 = var782;
                                            if (var782 < 0) {
                                                var763 += var764;
                                                var762 += var756;
                                            }
                                        }
                                    }
                                    var229 = var765;
                                } else {
                                    var229 = false;
                                }
                            }
                        }
                    } else {
                        var229 = false;
                    }
                    if (var229) {
                        this.victim = e;
                        var spr2: HSprite;
                        spr2 = this.spr;
                        if (null != null) {
                            if (null.pages == null || null.pages.length == 0) {
                                throw "sprite sheet has no backing texture, please generate one";
                            }
                            if (spr2.allocated && spr2.lib != null) {
                                spr2.lib.removeChild(spr2);
                            }
                            spr2.lib = null;
                            if (spr2.allocated) {
                                spr2.lib.addChild(spr2);
                            }
                            if (spr2.pivot.isUndefined) {
                                var pivot2: SpritePivot;
                                pivot2 = spr2.pivot;
                                var lib4: SpriteLib;
                                lib4 = spr2.lib;
                                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                                var lib5: SpriteLib;
                                lib5 = spr2.lib;
                                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                                pivot2.usingFactor = true;
                                pivot2.isUndefined = false;
                            }
                        }
                        var76 = spr2.groupName;
                        if (var76 != "rootTrapClosed") {
                            spr2.groupName = "rootTrapClosed";
                        }
                        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                            lib6 = spr2.lib;
                            groupName3 = spr2.groupName;
                            if (groupName3 == null) {
                                var77 = lib6.currentGroup;
                            } else {
                                groups2 = lib6.groups;
                                var77 = lib6.groups.get(groupName3);
                            }
                            spr2.group = var77;
                            lib2 = spr2.lib;
                            var76 = spr2.groupName;
                            if (var76 == null) {
                                var813 = lib2.currentGroup;
                            } else {
                                groups3 = lib2.groups;
                                var813 = lib2.groups.get(var76);
                            }
                            if (var813 == null) {
                                var82 = null;
                            } else {
                                var82 = var813.frames[0];
                            }
                            spr2.frameData = var82;
                            if (spr2.frameData == null) {
                                groupName2 = spr2.groupName;
                                throw 'Unknown frame: ${spr2.groupName}(${0})';
                            }
                            if (spr2.rawTile == null) {
                                lib3 = spr2.lib;
                                libPages = cast spr2.lib.pages;
                                frameData2 = spr2.frameData;
                                spr2.rawTile = libPages[spr2.frameData.page].clone();
                            } else {
                                lib7 = spr2.lib;
                                libPages2 = cast spr2.lib.pages;
                                frameData3 = spr2.frameData;
                                spr2.rawTile.setTexture(libPages2[spr2.frameData.page].innerTex);
                            }
                            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                                spr2.onPageChange();
                            }
                            frameData4 = spr2.frameData;
                            spr2.lastPage = spr2.frameData.page;
                            spr2.setFrame(0);
                        } else {
                            spr2.setEmptyTexture();
                        }
                        var852 = this._level;
                        fx2 = this._level.fx;
                        cx5 = this.cx;
                        cx6 = this.cx;
                        xr3 = this.xr;
                        var856 = cx6 + this.xr;
                        cy5 = this.cy;
                        cy6 = this.cy;
                        yr3 = this.yr;
                        fx2.rootTrapClosed(var856 * 24.0, (cy6 + this.yr) * 24.0, 8032689);
                        super.colorBlink(16777215, cast 1, 0.2);
                        victim7 = this.victim;
                        dx2 = victim7.dx;
                        var873 = victim7.dx * 0.5;
                        victim7.dx = var873;
                        victim8 = this.victim;
                        dy2 = victim8.dy;
                        var877 = victim8.dy * 0.5;
                        victim8.dy = var877;
                        super.cancelVelocities();
                        this.dy = -0.2;
                        this.hitDistort = 1.0;
                        victim9 = this.victim;
                        f = this.victim.getDiminishingFactor(62, 4, 15, null);
                        cd3 = this.cd;
                        cd2 = this.cd;
                        if (this.item == null) {
                            var94 = null;
                        } else {
                            item3 = this.item;
                            if (item3._itemData == null) {
                                dataItem = Data.item;
                                kind2 = item3.kind;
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
                                byId2 = dataItem.byId;
                                item3._itemData = dataItem.byId.get(var76);
                            }
                            var94 = item3._itemData;
                        }
                        props2 = var94.props;
                        propsDuration = cast(var94.props.duration, Float);
                        affectResist = this.victim.getAffectResist(15);
                        var914 = propsDuration * (1.0 - affectResist) * f;
                        baseFps2 = cd2.baseFps;
                        var919 = Math.ffloor(var914 * cd2.baseFps * 1000.0);
                        var921 = var919 / 1000.0;
                        fastCheck2 = cd3.fastCheck;
                        get2 = cd3.fastCheck.get(132120576);
                        var99 = get2;
                        if (var99 == null || !(var921 < var99.frames) || !false) {
                            if (var921 <= 0.0 && var99 != null) {
                                if (var99 != null) {
                                    cdList2 = cast cd3.cdList;
                                    cd3.cdList.remove(var99);
                                    var99.frames = 0.0;
                                    cd3.fastCheck.remove(var99.k);
                                }
                            } else {
                                if (var99 != null) {
                                    var99.frames = var921;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(132120576, var921);
                                    fastCheck3 = cd3.fastCheck;
                                    cd3.fastCheck.set(132120576, cdInst);
                                    cd3.cdList.push(cdInst);
                                }
                            }
                        }
                        var939 = this._level;
                        lAudio2 = this._level.lAudio;
                        loader = hxd.Res.get_loader();
                        loadCache2 = loader.loadCache("sfx/active/active_trap_root.wav", hxd.res.Sound);
                        var106 = (cast loadCache2 : hxd.res.Sound);
                        cx7 = this.cx;
                        cx8 = this.cx;
                        xr4 = this.xr;
                        var944 = cx8 + this.xr;
                        cy7 = this.cy;
                        cy8 = this.cy;
                        yr4 = this.yr;
                        lAudio2.playEventAt(var106, var944 * 24.0, (cy8 + this.yr) * 24.0, null, null, null);
                        a = tool.atk.AttackUtils.createFromHeroActive(this, 1);
                        victim10 = this.victim;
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
                item4 = this.item;
                if (item4._itemData == null) {
                    dataItem2 = Data.item;
                    kind3 = item4.kind;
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
                var964 = item4._itemData;
            }
            var propsDps: Dynamic = var964.props.dps;
            if (propsDps == null) {
                var990 = 0.0;
            } else {
                typeof2 = Type.typeof(propsDps);
                switch (typeof2) {
                    case TInt, TFloat:
                        var990 = cast(propsDps, Float);
                    case TBool:
                        var990 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                    case TClass(var113):
                        if (var113 != hl.types.ArrayBase) {
                            if (var113 != String) {
                                var990 = 0.0;
                            } else {
                                if (propsDps == null) {
                                    var1021 = null;
                                } else {
                                    var1021 = Std.string(propsDps);
                                }
                                var76 = var1021.substr(1, 999);
                                var990 = cast(Std.parseInt("0x" + var76), Int);
                            }
                        } else {
                            var116 = propsDps;
                            if (var116.length == 1) {
                                var1002 = var116[0];
                            } else {
                                var1002 = (var116[0] + var116[1]) * 0.5;
                            }
                            var990 = var1002;
                        }
                    default:
                        var990 = 0.0;
                }
            }
            if (this.item == null) {
                var117 = null;
            } else {
                item5 = this.item;
                if (item5._itemData == null) {
                    dataItem3 = Data.item;
                    kind4 = item5.kind;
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
                var117 = item5._itemData;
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
                victim13 = this.victim;
                victim2 = this.victim;
                var1115 = (this.cx + this.xr) * 24.0 - (victim2.cx + victim2.xr) * 24.0;
                victim3 = this.victim;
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
