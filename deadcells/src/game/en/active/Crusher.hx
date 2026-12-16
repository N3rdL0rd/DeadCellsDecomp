// This file has been completely decompiled.
package en.active;

import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;

class Crusher extends en.Active {
    public static function create(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem): en.active.Crusher {
        var e: en.active.Crusher = new en.active.Crusher(h, cx, cy, i);
        e.init();
        return e;
    }
    public static var __eclids: Array<Int> = [63447, 30318, 38538];

    public var maxUses: Int;

    public function new(h: en.Hero, cx: Int, cy: Int, i: tool.InventItem) {
        var var8: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var13: String = "";
        super(h, cx, cy, i);
        if (this.item == null) {
            var8 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam37):
                        var13 = enumParam37;
                    case Active(enumParam38):
                        var13 = enumParam38;
                    case Talisman(enumParam39):
                        var13 = enumParam39;
                    case BagItem(enumParam40):
                        var13 = enumParam40;
                    case __D_Passive:
                        var13 = null;
                    case Consumable(enumParam41):
                        var13 = enumParam41;
                    case PreciousLoot(enumParam42):
                        var13 = enumParam42;
                    case Meta(enumParam43):
                        var13 = enumParam43;
                    case Perk(enumParam44):
                        var13 = enumParam44;
                    case Skin(enumParam45):
                        var13 = enumParam45;
                    case Head(enumParam46):
                        var13 = enumParam46;
                    case Aspect(enumParam47):
                        var13 = enumParam47;
                    case BossRushStatueUnlock(enumParam48):
                        var13 = enumParam48;
                }
                item3._itemData = dataItem.byId.get(var13);
            }
            var8 = item3._itemData;
        }
        this.maxUses = Std.int(cast(var8.props.uses, Int));
    }

    public static var __clid: Int = hxbit.Serializer.registerClass(en.active.Crusher);

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "trinket", 0.5, cast 1, Const.DP_ROOM_BACK, null, null, null);
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = la.playEventAt((cast loader.loadCache("sfx/active/active_crusher_loop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
        super.setGlowColor(47871, null, null, null);
    }

    public override function initStats(): Void {
        var var3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var9: String = "";
        super.initStats();
        if (this.item == null) {
            var3 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam39):
                        var9 = enumParam39;
                    case Active(enumParam40):
                        var9 = enumParam40;
                    case Talisman(enumParam41):
                        var9 = enumParam41;
                    case BagItem(enumParam42):
                        var9 = enumParam42;
                    case __D_Passive:
                        var9 = null;
                    case Consumable(enumParam43):
                        var9 = enumParam43;
                    case PreciousLoot(enumParam44):
                        var9 = enumParam44;
                    case Meta(enumParam45):
                        var9 = enumParam45;
                    case Perk(enumParam46):
                        var9 = enumParam46;
                    case Skin(enumParam47):
                        var9 = enumParam47;
                    case Head(enumParam48):
                        var9 = enumParam48;
                    case Aspect(enumParam49):
                        var9 = enumParam49;
                    case BossRushStatueUnlock(enumParam50):
                        var9 = enumParam50;
                }
                item3._itemData = dataItem.byId.get(var9);
            }
            var3 = item3._itemData;
        }
        var size: Int = Std.int(cast(var3.props.range, Float));
        var var16: Int = size + 1;
        for (i in -size...var16) {
            super.addActiveCell(i, 0);
            super.addActiveCell(i, -1);
            super.addActiveCell(i, -2);
        }
    }

    public function crush(): Void {
        var c1: en.Active.DeltaCell;
        var var28: LevelMap;
        var var29: Bool;
        var var36: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var40: String = "";
        var var45: tool.Team.TeamMobIterator;
        var fx2: Fx;
        var var168: Float;
        var var173: Float;
        var var13: Float;
        var var182: Float;
        var var189: Float;
        var var204: Float;
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_crusher_release.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        this._level.viewport.shakeS(0.2, 0.75, 0.5);
        var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; } = this.activeCells.iterator();
        while (c.hasNext()) {
            c1 = c.next();
            if (c1.dy == 0 && super.sightCheckCase(c1.dx + c1.e.cx, c1.dy + c1.e.cy, false, null)) {
                if (this._level == null) {
                    var28 = null;
                } else {
                    var28 = this._level.map;
                }
                var var78: Int = c1.dx + c1.e.cx;
                var var84: Int = c1.dy + c1.e.cy + 1;
                var29 = var78 < 0 || var78 >= var28.wid || var84 < 0 || var84 >= var28.hei || var28.collisions[var78 + var84 * var28.wid] & 1 != 0;
            } else {
                var29 = false;
            }
            if (var29) {
                this._level.fx.crush((this.cx + this.xr) * 24.0 + c1.dx * 24, (this.cy + this.yr) * 24.0 + c1.dy * 24, 6439167, null);
            }
        }
        if (this.item == null) {
            var36 = null;
        } else {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam228):
                        var40 = enumParam228;
                    case Active(enumParam229):
                        var40 = enumParam229;
                    case Talisman(enumParam230):
                        var40 = enumParam230;
                    case BagItem(enumParam231):
                        var40 = enumParam231;
                    case __D_Passive:
                        var40 = null;
                    case Consumable(enumParam232):
                        var40 = enumParam232;
                    case PreciousLoot(enumParam233):
                        var40 = enumParam233;
                    case Meta(enumParam234):
                        var40 = enumParam234;
                    case Perk(enumParam235):
                        var40 = enumParam235;
                    case Skin(enumParam236):
                        var40 = enumParam236;
                    case Head(enumParam237):
                        var40 = enumParam237;
                    case Aspect(enumParam238):
                        var40 = enumParam238;
                    case BossRushStatueUnlock(enumParam239):
                        var40 = enumParam239;
                }
                item3._itemData = dataItem.byId.get(var40);
            }
            var36 = item3._itemData;
        }
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroActive(this, var36.props.power);
        a.addTag(7);
        if (this._team == null) {
            var45 = null;
        } else {
            var var138: tool.Team = this._team;
            var45 = var138.opponentMobsIterator.reset(var138);
        }
        while (var45.team.opposingTeams != null) {
            if (var45.teamIdx >= var45.team.opposingTeams.length) {
                break;
            }
            if (var45.team.opposingTeams[var45.teamIdx] != null) {
                if (var45.memberIdx >= var45.team.opposingTeams[var45.teamIdx].asMobs.length) {
                    break;
                }
                var e: en.Mob = var45.next();
                if (this.canAttack(e)) {
                    tool.atk.AttackUtils.hit(a, e);
                    fx2 = this._level.fx;
                    var168 = e.cx + e.xr;
                    var173 = e.cy + e.yr;
                    var13 = e.hei;
                    fx2.crush(var168 * 24.0, var173 * 24.0 - e.hei * 0.5, 4246527, null);
                    if (a.isSuccess()) {
                        var182 = 0.1 + Math.random() * 0.1;
                        var189 = Std.random(2) * 2 - 1;
                        var13 = Math.random();
                        var13 *= 0.09999999999999998;
                        e.bump(var182 * var189, -(0.2 + var13), null);
                        var204 = (1.0 + Math.random()) * e.getDiminishingFactor(12, 1, 10, null);
                        e.setAffectS(8, var204);
                    }
                }
            } else {
                break;
            }
        }
        this.maxUses--;
        if (this.maxUses <= 0) {
            this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 10511423, 5255455, 0.7);
            super.kill();
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "charging") {
            this.crush();
        }
    }

    public function canAttack(e: Entity): Bool {
        var var12: LevelMap;
        var var13: Bool;
        var var89: Bool;
        var var19: Null<Int>;
        var var3: Entity;
        var var23: Bool;
        var var92: LevelMap;
        var eCx2: Int;
        var eCy: Int;
        var var165: LevelMap;
        var var15: LevelMap;
        var var41: Bool;
        var var251: LevelMap;
        var var253: Int;
        var var256: Int;
        var var44: Bool;
        var var45: SpotFlags;
        var var261: Int;
        var var267: LevelMap;
        var var39: LevelMap;
        var var47: Bool;
        var var358: LevelMap;
        var var360: Int;
        var var363: Int;
        var var48: Bool;
        var var368: SpotFlags;
        var var372: Int;
        var var377: Bool;
        var var387: Int;
        var var388: Int;
        var var55: Int;
        var var400: LevelMap;
        var wid2: Int;
        var var419: Bool;
        var wid3: Int;
        var var433: LevelMap;
        var var61: Bool;
        var var487: LevelMap;
        var var489: Int;
        var wid4: Int;
        var var492: Int;
        var var63: Bool;
        var var497: SpotFlags;
        var var501: Int;
        var var507: Int;
        var var513: Int;
        var var516: LevelMap;
        var wid5: Int;
        var var538: Bool;
        var wid6: Int;
        var var552: LevelMap;
        var var607: Bool;
        var var609: LevelMap;
        var var611: Int;
        var wid7: Int;
        var var614: Int;
        var var617: Bool;
        var var620: SpotFlags;
        var var624: Int;
        var var630: Int;
        var var64: ((Int, Int) -> Bool);
        var var642: Int;
        var var644: Int;
        var var669: Int;
        var var679: Int;
        if (Std.is(e, en.Mob) && e._team == this._level.teamMob && e.canBeHitBy(this) && this.activeCells.exists(Const.coordId(e.cx - this.cx, e.cy - this.cy))) {
            if (this._level == null) {
                var12 = null;
            } else {
                var12 = this._level.map;
            }
            var eCx: Int = e.cx;
            var var76: Int = this.cy + 1;
            var13 = eCx < 0 || eCx >= var12.wid || var76 < 0 || var76 >= var12.hei || var12.collisions[eCx + var76 * var12.wid] & 1 != 0;
        } else {
            var13 = false;
        }
        if (var13) {
            var89 = false;
            var19 = null;
            var3 = this;
            if (!Std.is(e, en.inter.Door) && !Std.is(e, en.active.EtheralDoorSocle)) {
                var23 = false;
            } else {
                if (this._level == null) {
                    var92 = null;
                } else {
                    var92 = this._level.map;
                }
                eCx2 = e.cx;
                eCy = e.cy;
                var23 = eCx2 < 0 || eCx2 >= var92.wid || eCy < 0 || eCy >= var92.hei || var92.collisions[eCx2 + eCy * var92.wid] & 1 != 0;
            }
        } else {
            return false;
        }
        if (var23) {
            if (!super.sightCheckCase(e.cx - 1, e.cy, false, null)) {
                return super.sightCheckCase(e.cx + 1, e.cy, false, null);
            }
            return true;
        }
        var var131: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
        var var142: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
        var var151: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
        var var162: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
        if (var19 != null) {
            var var163: Int = var131;
            var var33: Int = var142;
            var var34: Int = var151;
            var var35: Int = var162;
            if (this._level == null) {
                var165 = null;
            } else {
                var165 = this._level.map;
            }
            if (var131 >= 0 && var131 < var165.wid && var142 >= 0 && var142 < var165.hei) {
                if (var131 < 0 || var131 >= var165.wid || var142 < 0 || var142 >= var165.hei || var165.collisions[var131 + var142 * var165.wid] & 1 != 0 && var165.collisions[var131 + var142 * var165.wid] & 4 == 0) {
                    if (var89) {
                        if (this._level == null) {
                            var15 = null;
                        } else {
                            var15 = this._level.map;
                        }
                        if (var131 >= 0 && var131 < var15.wid && var142 >= 0 && var142 < var15.hei) {
                            if (var15.collisions[var131 + var142 * var15.wid] & 8 != 0) {
                                if (var131 < 0 || var131 >= var15.wid || var142 + 1 < 0 || var142 + 1 >= var15.hei || var15.collisions[var131 + (var142 + 1) * var15.wid] & 1 != 0) {
                                    var41 = var131 >= 0 && var131 < var15.wid && var142 - 1 >= 0 && var142 - 1 < var15.hei && var15.collisions[var131 + (var142 - 1) * var15.wid] & 512 != 0;
                                } else {
                                    var41 = true;
                                }
                            } else {
                                var41 = false;
                            }
                        } else {
                            var41 = false;
                        }
                    } else {
                        var41 = false;
                    }
                } else {
                    var41 = true;
                }
            } else {
                if (var89) {
                    if (this._level == null) {
                        var15 = null;
                    } else {
                        var15 = this._level.map;
                    }
                    if (var131 >= 0 && var131 < var15.wid && var142 >= 0 && var142 < var15.hei) {
                        if (var15.collisions[var131 + var142 * var15.wid] & 8 != 0) {
                            if (var131 < 0 || var131 >= var15.wid || var142 + 1 < 0 || var142 + 1 >= var15.hei || var15.collisions[var131 + (var142 + 1) * var15.wid] & 1 != 0) {
                                var41 = var131 >= 0 && var131 < var15.wid && var142 - 1 >= 0 && var142 - 1 < var15.hei && var15.collisions[var131 + (var142 - 1) * var15.wid] & 512 != 0;
                            } else {
                                var41 = true;
                            }
                        } else {
                            var41 = false;
                        }
                    } else {
                        var41 = false;
                    }
                } else {
                    var41 = false;
                }
            }
            if (!var41) {
                if (this._level == null) {
                    var251 = null;
                } else {
                    var251 = this._level.map;
                }
                var253 = cast(var19, Int);
                var256 = var131 + var142 * var251.wid;
                if (var256 >= var251.fastSpots.length) {
                    var44 = false;
                } else {
                    var45 = var251.fastSpots[var256];
                    if (var45 != null) {
                        if (var253 > 31) {
                            var261 = var45.high;
                        } else {
                            var261 = var45.low;
                        }
                        var44 = var261 & 1 << var253 != 0;
                    } else {
                        var44 = false;
                    }
                }
            } else {
                var44 = true;
            }
            if (var44) {
                if (this._level == null) {
                    var267 = null;
                } else {
                    var267 = this._level.map;
                }
                if (var151 >= 0 && var151 < var267.wid && var162 >= 0 && var162 < var267.hei) {
                    if (var151 < 0 || var151 >= var267.wid || var162 < 0 || var162 >= var267.hei || var267.collisions[var151 + var162 * var267.wid] & 1 != 0 && var267.collisions[var151 + var162 * var267.wid] & 4 == 0) {
                        if (var89) {
                            if (this._level == null) {
                                var39 = null;
                            } else {
                                var39 = this._level.map;
                            }
                            if (var151 >= 0 && var151 < var39.wid && var162 >= 0 && var162 < var39.hei) {
                                if (var39.collisions[var151 + var162 * var39.wid] & 8 != 0) {
                                    if (var151 < 0 || var151 >= var39.wid || var162 + 1 < 0 || var162 + 1 >= var39.hei || var39.collisions[var151 + (var162 + 1) * var39.wid] & 1 != 0) {
                                        var47 = var151 >= 0 && var151 < var39.wid && var162 - 1 >= 0 && var162 - 1 < var39.hei && var39.collisions[var151 + (var162 - 1) * var39.wid] & 512 != 0;
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        } else {
                            var47 = false;
                        }
                    } else {
                        var47 = true;
                    }
                } else {
                    if (var89) {
                        if (this._level == null) {
                            var39 = null;
                        } else {
                            var39 = this._level.map;
                        }
                        if (var151 >= 0 && var151 < var39.wid && var162 >= 0 && var162 < var39.hei) {
                            if (var39.collisions[var151 + var162 * var39.wid] & 8 != 0) {
                                if (var151 < 0 || var151 >= var39.wid || var162 + 1 < 0 || var162 + 1 >= var39.hei || var39.collisions[var151 + (var162 + 1) * var39.wid] & 1 != 0) {
                                    var47 = var151 >= 0 && var151 < var39.wid && var162 - 1 >= 0 && var162 - 1 < var39.hei && var39.collisions[var151 + (var162 - 1) * var39.wid] & 512 != 0;
                                } else {
                                    var47 = true;
                                }
                            } else {
                                var47 = false;
                            }
                        } else {
                            var47 = false;
                        }
                    } else {
                        var47 = false;
                    }
                }
                if (!var47) {
                    if (this._level == null) {
                        var358 = null;
                    } else {
                        var358 = this._level.map;
                    }
                    var360 = cast(var19, Int);
                    var363 = var151 + var162 * var358.wid;
                    if (var363 >= var358.fastSpots.length) {
                        var48 = false;
                    } else {
                        var368 = var358.fastSpots[var363];
                        if (var368 != null) {
                            if (var360 > 31) {
                                var372 = var368.high;
                            } else {
                                var372 = var368.low;
                            }
                            var48 = var372 & 1 << var360 != 0;
                        } else {
                            var48 = false;
                        }
                    }
                } else {
                    var48 = true;
                }
                var377 = !var48;
            } else {
                var377 = true;
            }
            if (var377) {
                return false;
            }
            var var380: Int = var162 - var142;
            var var381: Int = var151 - var131;
            var var383: Int = (var380 < 0 ? -var380 : var380);
            var var385: Int = (var381 < 0 ? -var381 : var381);
            var var386: Bool = var383 > var385;
            if (var383 > var385) {
                var163 = var142;
                var33 = var131;
                var34 = var162;
                var35 = var151;
            }
            if (var34 < var163) {
                var387 = var163;
                var163 = var34;
                var34 = var387;
                var388 = var33;
                var33 = var35;
                var35 = var388;
            }
            var var389: Int = var34 - var163;
            var var390: Int = var35 - var33;
            var var392: Int = Math.floor((var35 - var33 < 0 ? -var390 : var390));
            var var396: Int = Math.floor(var389 / 2.0);
            var var52: Int = var33;
            var var53: Int = (var33 < var35 ? 1 : -1);
            var var397: Bool = true;
            if (var386) {
                var55 = var34 + 1;
                for (var398 in var163...var55) {
                    if (var3._level == null) {
                        var400 = null;
                    } else {
                        var400 = var3._level.map;
                    }
                    if (var52 >= 0 && var52 < var400.wid && var398 >= 0 && var398 < var400.hei) {
                        if (var52 >= 0 && var52 < var400.wid && var398 >= 0 && var398 < var400.hei) {
                            wid2 = var400.wid;
                            var419 = var400.collisions[var52 + var398 * var400.wid] & 1 != 0;
                        } else {
                            var419 = true;
                        }
                        if (var419) {
                            wid3 = var400.wid;
                            if (var400.collisions[var52 + var398 * var400.wid] & 4 == 0) {
                                if (var89) {
                                    if (var3._level == null) {
                                        var433 = null;
                                    } else {
                                        var433 = var3._level.map;
                                    }
                                    if (var52 >= 0 && var52 < var433.wid && var398 >= 0 && var398 < var433.hei) {
                                        if (var433.collisions[var52 + var398 * var433.wid] & 8 != 0) {
                                            if (var52 < 0 || var52 >= var433.wid || var398 + 1 < 0 || var398 + 1 >= var433.hei || var433.collisions[var52 + (var398 + 1) * var433.wid] & 1 != 0) {
                                                var61 = var52 >= 0 && var52 < var433.wid && var398 - 1 >= 0 && var398 - 1 < var433.hei && var433.collisions[var52 + (var398 - 1) * var433.wid] & 512 != 0;
                                            } else {
                                                var61 = true;
                                            }
                                        } else {
                                            var61 = false;
                                        }
                                    } else {
                                        var61 = false;
                                    }
                                } else {
                                    var61 = false;
                                }
                            } else {
                                var61 = true;
                            }
                        } else {
                            var61 = true;
                        }
                    } else {
                        if (var89) {
                            if (var3._level == null) {
                                var433 = null;
                            } else {
                                var433 = var3._level.map;
                            }
                            if (var52 >= 0 && var52 < var433.wid && var398 >= 0 && var398 < var433.hei) {
                                if (var433.collisions[var52 + var398 * var433.wid] & 8 != 0) {
                                    if (var52 < 0 || var52 >= var433.wid || var398 + 1 < 0 || var398 + 1 >= var433.hei || var433.collisions[var52 + (var398 + 1) * var433.wid] & 1 != 0) {
                                        var61 = var52 >= 0 && var52 < var433.wid && var398 - 1 >= 0 && var398 - 1 < var433.hei && var433.collisions[var52 + (var398 - 1) * var433.wid] & 512 != 0;
                                    } else {
                                        var61 = true;
                                    }
                                } else {
                                    var61 = false;
                                }
                            } else {
                                var61 = false;
                            }
                        } else {
                            var61 = false;
                        }
                    }
                    if (!var61) {
                        if (var3._level == null) {
                            var487 = null;
                        } else {
                            var487 = var3._level.map;
                        }
                        var489 = cast(var19, Int);
                        wid4 = var487.wid;
                        var492 = var52 + var398 * var487.wid;
                        if (var492 >= var487.fastSpots.length) {
                            var63 = false;
                        } else {
                            var497 = var487.fastSpots[var492];
                            if (var497 != null) {
                                if (var489 > 31) {
                                    var501 = var497.high;
                                } else {
                                    var501 = var497.low;
                                }
                                var63 = var501 & 1 << var489 != 0;
                            } else {
                                var63 = false;
                            }
                        }
                    } else {
                        var63 = true;
                    }
                    if (!var63) {
                        var397 = false;
                        break;
                    }
                    var507 = var396 - var392;
                    var396 = var507;
                    if (var507 < 0) {
                        var52 += var53;
                        var396 += var389;
                    }
                }
            } else {
                var513 = var34 + 1;
                for (var514 in var163...var513) {
                    if (var3._level == null) {
                        var516 = null;
                    } else {
                        var516 = var3._level.map;
                    }
                    if (var514 >= 0 && var514 < var516.wid && var52 >= 0 && var52 < var516.hei) {
                        if (var514 >= 0 && var514 < var516.wid && var52 >= 0 && var52 < var516.hei) {
                            wid5 = var516.wid;
                            var538 = var516.collisions[var514 + var52 * var516.wid] & 1 != 0;
                        } else {
                            var538 = true;
                        }
                        if (var538) {
                            wid6 = var516.wid;
                            if (var516.collisions[var514 + var52 * var516.wid] & 4 == 0) {
                                if (var89) {
                                    if (var3._level == null) {
                                        var552 = null;
                                    } else {
                                        var552 = var3._level.map;
                                    }
                                    if (var514 >= 0 && var514 < var552.wid && var52 >= 0 && var52 < var552.hei) {
                                        if (var552.collisions[var514 + var52 * var552.wid] & 8 != 0) {
                                            if (var514 < 0 || var514 >= var552.wid || var52 + 1 < 0 || var52 + 1 >= var552.hei || var552.collisions[var514 + (var52 + 1) * var552.wid] & 1 != 0) {
                                                var607 = var514 >= 0 && var514 < var552.wid && var52 - 1 >= 0 && var52 - 1 < var552.hei && var552.collisions[var514 + (var52 - 1) * var552.wid] & 512 != 0;
                                            } else {
                                                var607 = true;
                                            }
                                        } else {
                                            var607 = false;
                                        }
                                    } else {
                                        var607 = false;
                                    }
                                } else {
                                    var607 = false;
                                }
                            } else {
                                var607 = true;
                            }
                        } else {
                            var607 = true;
                        }
                    } else {
                        if (var89) {
                            if (var3._level == null) {
                                var552 = null;
                            } else {
                                var552 = var3._level.map;
                            }
                            if (var514 >= 0 && var514 < var552.wid && var52 >= 0 && var52 < var552.hei) {
                                if (var552.collisions[var514 + var52 * var552.wid] & 8 != 0) {
                                    if (var514 < 0 || var514 >= var552.wid || var52 + 1 < 0 || var52 + 1 >= var552.hei || var552.collisions[var514 + (var52 + 1) * var552.wid] & 1 != 0) {
                                        var607 = var514 >= 0 && var514 < var552.wid && var52 - 1 >= 0 && var52 - 1 < var552.hei && var552.collisions[var514 + (var52 - 1) * var552.wid] & 512 != 0;
                                    } else {
                                        var607 = true;
                                    }
                                } else {
                                    var607 = false;
                                }
                            } else {
                                var607 = false;
                            }
                        } else {
                            var607 = false;
                        }
                    }
                    if (!var607) {
                        if (var3._level == null) {
                            var609 = null;
                        } else {
                            var609 = var3._level.map;
                        }
                        var611 = cast(var19, Int);
                        wid7 = var609.wid;
                        var614 = var514 + var52 * var609.wid;
                        if (var614 >= var609.fastSpots.length) {
                            var617 = false;
                        } else {
                            var620 = var609.fastSpots[var614];
                            if (var620 != null) {
                                if (var611 > 31) {
                                    var624 = var620.high;
                                } else {
                                    var624 = var620.low;
                                }
                                var617 = var624 & 1 << var611 != 0;
                            } else {
                                var617 = false;
                            }
                        }
                    } else {
                        var617 = true;
                    }
                    if (!var617) {
                        var397 = false;
                        break;
                    }
                    var630 = var396 - var392;
                    var396 = var630;
                    if (var630 < 0) {
                        var52 += var53;
                        var396 += var389;
                    }
                }
            }
            return var397;
        }
        var var634: Int = var131;
        var var635: Int = var142;
        var var636: Int = var151;
        var var637: Int = var162;
        if (var89) {
            var64 = this.isPositionEmptyWithoutOneWay;
        } else {
            var64 = this.isPositionEmpty;
        }
        if (var64(var131, var142) && var64(var151, var162)) {
            var var641: Int = var162 - var142;
            var642 = var151 - var131;
            var644 = (var641 < 0 ? -var641 : var641);
        } else {
            return false;
        }
        var var646: Int = (var642 < 0 ? -var642 : var642);
        var var647: Bool = var644 > var646;
        if (var644 > var646) {
            var634 = var142;
            var635 = var131;
            var636 = var162;
            var637 = var151;
        }
        if (var636 < var634) {
            var var648: Int = var634;
            var634 = var636;
            var636 = var648;
            var var649: Int = var635;
            var635 = var637;
            var637 = var649;
        }
        var var650: Int = var636 - var634;
        var var651: Int = var637 - var635;
        var var655: Int = Math.floor((var637 - var635 < 0 ? -var651 : var651));
        var var659: Int = Math.floor(var650 / 2.0);
        var var660: Int = var635;
        var var661: Int = (var635 < var637 ? 1 : -1);
        var var662: Bool = true;
        if (var647) {
            var var665: Int = var636 + 1;
            for (var666 in var634...var665) {
                if (!var64(var660, var666)) {
                    var662 = false;
                    break;
                }
                var669 = var659 - var655;
                var659 = var669;
                if (var669 < 0) {
                    var660 += var661;
                    var659 += var650;
                }
            }
        } else {
            var var675: Int = var636 + 1;
            for (var676 in var634...var675) {
                if (!var64(var676, var660)) {
                    var662 = false;
                    break;
                }
                var679 = var659 - var655;
                var659 = var679;
                if (var679 < 0) {
                    var660 += var661;
                    var659 += var650;
                }
            }
        }
        return var662;
    }

    public override function fixedUpdate(): Void {
        var cd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var20: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var25: String = "";
        var var29: Float;
        var var31: Bool;
        var var97: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var116: Bool;
        var var119: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var var35: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var37: hl.Ref<Float>;
        var var183: Bool;
        var var187: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var208: Bool;
        var parent3: Entity;
        var var221: tool.Team;
        var cd4: tool.Cooldown;
        var cd5: tool.Cooldown;
        var var229: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item6: tool.InventItem;
        var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind5: tool.InventItemKind;
        var var261: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        var cd6: tool.Cooldown;
        var cd7: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var287: Float;
        var var290: Float;
        var var292: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
        var item7: tool.InventItem;
        var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind6: tool.InventItemKind;
        var var325: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var352: Bool;
        var cdInst5: tool.Cooldown.CdInst;
        var c: { function hasNext(): Bool; function next(): en.Active.DeltaCell; };
        var c1: en.Active.DeltaCell;
        var var46: LevelMap;
        var var402: Int;
        var var408: Int;
        var var48: Bool;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(134217728)) {
            if (this.affects[37].length > 0) {
                cd2 = this.cd;
                get2 = cd2.fastCheck.get(134217728);
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            }
        }
        var parent2: Entity = this.parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var67: tool.Team = parent2._team;
            e = var67.opponentsIterator.reset(var67);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (this.canAttack(e1)) {
                var e1Cd2: tool.Cooldown = e1.cd;
                var e1Cd: tool.Cooldown = e1.cd;
                if (this.item == null) {
                    var20 = null;
                } else {
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam454):
                                var25 = enumParam454;
                            case Active(enumParam455):
                                var25 = enumParam455;
                            case Talisman(enumParam456):
                                var25 = enumParam456;
                            case BagItem(enumParam457):
                                var25 = enumParam457;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam458):
                                var25 = enumParam458;
                            case PreciousLoot(enumParam459):
                                var25 = enumParam459;
                            case Meta(enumParam460):
                                var25 = enumParam460;
                            case Perk(enumParam461):
                                var25 = enumParam461;
                            case Skin(enumParam462):
                                var25 = enumParam462;
                            case Head(enumParam463):
                                var25 = enumParam463;
                            case Aspect(enumParam464):
                                var25 = enumParam464;
                            case BossRushStatueUnlock(enumParam465):
                                var25 = enumParam465;
                        }
                        item3._itemData = dataItem.byId.get(var25);
                    }
                    var20 = item3._itemData;
                }
                var propsDuration: Float = cast(var20.props.duration, Float);
                var29 = e1Cd.baseFps;
                var var91: Float = propsDuration * var29;
                if (e1Cd2.fastCheck.exists(-1891631104)) {
                    var31 = true;
                } else {
                    var97 = Math.ffloor(var91 * 1000.0) / 1000.0;
                    get3 = e1Cd2.fastCheck.get(-1891631104);
                    if (get3 == null || !(var97 < get3.frames) || !false) {
                        if (var97 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                e1Cd2.cdList.remove(get3);
                                get3.frames = 0.0;
                                e1Cd2.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var97;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1891631104, var97);
                                e1Cd2.fastCheck.set(-1891631104, cdInst);
                                e1Cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var31 = false;
                }
                var116 = !var31;
            } else {
                var116 = false;
            }
            if (var116) {
                if (this.item == null) {
                    var119 = null;
                } else {
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam466):
                                var25 = enumParam466;
                            case Active(enumParam467):
                                var25 = enumParam467;
                            case Talisman(enumParam468):
                                var25 = enumParam468;
                            case BagItem(enumParam469):
                                var25 = enumParam469;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam470):
                                var25 = enumParam470;
                            case PreciousLoot(enumParam471):
                                var25 = enumParam471;
                            case Meta(enumParam472):
                                var25 = enumParam472;
                            case Perk(enumParam473):
                                var25 = enumParam473;
                            case Skin(enumParam474):
                                var25 = enumParam474;
                            case Head(enumParam475):
                                var25 = enumParam475;
                            case Aspect(enumParam476):
                                var25 = enumParam476;
                            case BossRushStatueUnlock(enumParam477):
                                var25 = enumParam477;
                        }
                        item4._itemData = dataItem2.byId.get(var25);
                    }
                    var119 = item4._itemData;
                }
                var propsDuration2: Null<Float> = var119.props.duration;
                if (this.item == null) {
                    var35 = null;
                } else {
                    item5 = this.item;
                    if (item5._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam478):
                                var25 = enumParam478;
                            case Active(enumParam479):
                                var25 = enumParam479;
                            case Talisman(enumParam480):
                                var25 = enumParam480;
                            case BagItem(enumParam481):
                                var25 = enumParam481;
                            case __D_Passive:
                                var25 = null;
                            case Consumable(enumParam482):
                                var25 = enumParam482;
                            case PreciousLoot(enumParam483):
                                var25 = enumParam483;
                            case Meta(enumParam484):
                                var25 = enumParam484;
                            case Perk(enumParam485):
                                var25 = enumParam485;
                            case Skin(enumParam486):
                                var25 = enumParam486;
                            case Head(enumParam487):
                                var25 = enumParam487;
                            case Aspect(enumParam488):
                                var25 = enumParam488;
                            case BossRushStatueUnlock(enumParam489):
                                var25 = enumParam489;
                        }
                        item5._itemData = dataItem3.byId.get(var25);
                    }
                    var35 = item5._itemData;
                }
                var var168: Float = cast(propsDuration2, Float);
                var propsCount: Null<Int> = var35.props.count;
                if (propsCount == null) {
                    var37 = null;
                } else {
                    var29 = cast(propsCount, Int);
                    var37 = new hl.Ref(var29);
                }
                e1.setAffectS(133, var168, propsCount, null);
            }
        }
        if (!this.cd.fastCheck.exists(2101346304)) {
            var cd3: tool.Cooldown = this.cd;
            var var179: Float = 0.25 * this.cd.baseFps;
            if (cd3.fastCheck.exists(1463812096)) {
                var183 = true;
            } else {
                var187 = Math.ffloor(var179 * 1000.0) / 1000.0;
                get4 = cd3.fastCheck.get(1463812096);
                if (get4 == null || !(var187 < get4.frames) || !false) {
                    if (var187 <= 0.0 && get4 != null) {
                        if (get4 != null) {
                            cd3.cdList.remove(get4);
                            get4.frames = 0.0;
                            cd3.fastCheck.remove(get4.k);
                        }
                    } else {
                        if (get4 != null) {
                            get4.frames = var187;
                        } else {
                            cdInst3 = new tool.Cooldown.CdInst(1463812096, var187);
                            cd3.fastCheck.set(1463812096, cdInst3);
                            cd3.cdList.push(cdInst3);
                        }
                    }
                }
                var183 = false;
            }
            var208 = !var183;
        } else {
            var208 = false;
        }
        if (var208) {
            if (this.affects[37].length <= 0) {
                parent3 = this.parent;
                if (parent3._team == null) {
                    e = null;
                } else {
                    var221 = parent3._team;
                    e = var221.opponentsIterator.reset(var221);
                }
                while (e.hasNext()) {
                    e1 = e.next();
                    if (this.canAttack(e1)) {
                        cd4 = this.cd;
                        cd5 = this.cd;
                        if (this.item == null) {
                            var229 = null;
                        } else {
                            item6 = this.item;
                            if (item6._itemData == null) {
                                dataItem4 = Data.item;
                                kind5 = item6.kind;
                                switch (kind5) {
                                    case Weapon(enumParam490):
                                        var25 = enumParam490;
                                    case Active(enumParam491):
                                        var25 = enumParam491;
                                    case Talisman(enumParam492):
                                        var25 = enumParam492;
                                    case BagItem(enumParam493):
                                        var25 = enumParam493;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam494):
                                        var25 = enumParam494;
                                    case PreciousLoot(enumParam495):
                                        var25 = enumParam495;
                                    case Meta(enumParam496):
                                        var25 = enumParam496;
                                    case Perk(enumParam497):
                                        var25 = enumParam497;
                                    case Skin(enumParam498):
                                        var25 = enumParam498;
                                    case Head(enumParam499):
                                        var25 = enumParam499;
                                    case Aspect(enumParam500):
                                        var25 = enumParam500;
                                    case BossRushStatueUnlock(enumParam501):
                                        var25 = enumParam501;
                                }
                                item6._itemData = dataItem4.byId.get(var25);
                            }
                            var229 = item6._itemData;
                        }
                        var261 = Math.ffloor(cast(var229.props.effectCharge, Float) * cd5.baseFps * 1000.0) / 1000.0;
                        get5 = cd4.fastCheck.get(134217728);
                        if (get5 == null || !(var261 < get5.frames) || !false) {
                            if (var261 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    cd4.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    cd4.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var261;
                                } else {
                                    cdInst4 = new tool.Cooldown.CdInst(134217728, var261);
                                    cd4.fastCheck.set(134217728, cdInst4);
                                    cd4.cdList.push(cdInst4);
                                }
                            }
                        }
                        cd6 = this.cd;
                        cd7 = this.cd;
                        get6 = this.cd.fastCheck.get(134217728);
                        if (get6 == null) {
                            var287 = 0.0;
                        } else {
                            var287 = get6.frames;
                        }
                        var290 = var287 / this.cd.baseFps;
                        if (this.item == null) {
                            var292 = null;
                        } else {
                            item7 = this.item;
                            if (item7._itemData == null) {
                                dataItem5 = Data.item;
                                kind6 = item7.kind;
                                switch (kind6) {
                                    case Weapon(enumParam502):
                                        var25 = enumParam502;
                                    case Active(enumParam503):
                                        var25 = enumParam503;
                                    case Talisman(enumParam504):
                                        var25 = enumParam504;
                                    case BagItem(enumParam505):
                                        var25 = enumParam505;
                                    case __D_Passive:
                                        var25 = null;
                                    case Consumable(enumParam506):
                                        var25 = enumParam506;
                                    case PreciousLoot(enumParam507):
                                        var25 = enumParam507;
                                    case Meta(enumParam508):
                                        var25 = enumParam508;
                                    case Perk(enumParam509):
                                        var25 = enumParam509;
                                    case Skin(enumParam510):
                                        var25 = enumParam510;
                                    case Head(enumParam511):
                                        var25 = enumParam511;
                                    case Aspect(enumParam512):
                                        var25 = enumParam512;
                                    case BossRushStatueUnlock(enumParam513):
                                        var25 = enumParam513;
                                }
                                item7._itemData = dataItem5.byId.get(var25);
                            }
                            var292 = item7._itemData;
                        }
                        var325 = Math.ffloor((var290 + cast(var292.props.effectCD, Float)) * cd7.baseFps * 1000.0) / 1000.0;
                        get7 = cd6.fastCheck.get(2101346304);
                        if (get7 == null || !(var325 < get7.frames) || !false) {
                            if (var325 <= 0.0 && get7 != null) {
                                if (get7 != null) {
                                    cd6.cdList.remove(get7);
                                    get7.frames = 0.0;
                                    cd6.fastCheck.remove(get7.k);
                                }
                            } else {
                                if (get7 != null) {
                                    get7.frames = var325;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(2101346304, var325);
                                    cd6.fastCheck.set(2101346304, cdInst2);
                                    cd6.cdList.push(cdInst2);
                                }
                            }
                        }
                        break;
                    }
                }
            }
        }
        var cd8: tool.Cooldown = this.cd;
        var var348: Float = 0.06 * this.cd.baseFps;
        if (cd8.fastCheck.exists(2097152000)) {
            var352 = true;
        } else {
            var var357: Float = Math.ffloor(var348 * 1000.0) / 1000.0;
            var get8: tool.Cooldown.CdInst = cd8.fastCheck.get(2097152000);
            if (get8 == null || !(var357 < get8.frames) || !false) {
                if (var357 <= 0.0 && get8 != null) {
                    if (get8 != null) {
                        cd8.cdList.remove(get8);
                        get8.frames = 0.0;
                        cd8.fastCheck.remove(get8.k);
                    }
                } else {
                    if (get8 != null) {
                        get8.frames = var357;
                    } else {
                        cdInst5 = new tool.Cooldown.CdInst(2097152000, var357);
                        cd8.fastCheck.set(2097152000, cdInst5);
                        cd8.cdList.push(cdInst5);
                    }
                }
            }
            var352 = false;
        }
        if (!var352) {
            if (this.affects[37].length <= 0) {
                c = this.activeCells.iterator();
                while (c.hasNext()) {
                    c1 = c.next();
                    if (c1.dy == 0 && super.sightCheckCase(c1.dx + c1.e.cx, c1.dy + c1.e.cy, false, null)) {
                        if (this._level == null) {
                            var46 = null;
                        } else {
                            var46 = this._level.map;
                        }
                        var402 = c1.dx + c1.e.cx;
                        var408 = c1.dy + c1.e.cy + 1;
                        var48 = var402 < 0 || var402 >= var46.wid || var408 < 0 || var408 >= var46.hei || var46.collisions[var402 + var408 * var46.wid] & 1 != 0;
                    } else {
                        var48 = false;
                    }
                    if (var48) {
                        this._level.fx.electricGround((c1.dx + c1.e.cx + 0.5) * 24.0, (this.cy + this.yr) * 24.0 - 3.0, 6439167);
                    }
                }
            }
        }
        if (this.cd.fastCheck.exists(134217728)) {
            this._level.fx.chargeCaster(this, 1.0 - this.cd._getRatio(134217728), 6439167);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.active.Crusher.__eclids;
    }

    public override function getCLID(): Int {
        return en.active.Crusher.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var maxUses2: Int = this.maxUses;
        if (maxUses2 >= 0 && maxUses2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = maxUses2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), maxUses2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("maxUses");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.active.Crusher.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var8: Int = __ctx.input.get(__ctx.inPos++);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.maxUses = var8;
    }
}
