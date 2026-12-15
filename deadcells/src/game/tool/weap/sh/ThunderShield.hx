// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Cooldown.Weapon;
import en.Active;
class ThunderShield extends tool.weap.BaseShield {
    public var hitArea: tool.Area;
    public var hitIdx: Int;
    public var isHoldingAndLightning: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        var var13: String;
        this.hitIdx = 0;
        super(o, i);
        this.holdAnimId = "blockLightningShield";
        this.parryAnimId = "blockEndLightningShield";
        this.isHoldingAndLightning = false;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam49):
                    var13 = enumParam49;
                case Active(enumParam50):
                    var13 = enumParam50;
                case Talisman(enumParam51):
                    var13 = enumParam51;
                case BagItem(enumParam52):
                    var13 = enumParam52;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam53):
                    var13 = enumParam53;
                case PreciousLoot(enumParam54):
                    var13 = enumParam54;
                case Meta(enumParam55):
                    var13 = enumParam55;
                case Perk(enumParam56):
                    var13 = enumParam56;
                case Skin(enumParam57):
                    var13 = enumParam57;
                case Head(enumParam58):
                    var13 = enumParam58;
                case Aspect(enumParam59):
                    var13 = enumParam59;
                case BossRushStatueUnlock(enumParam60):
                    var13 = enumParam60;
            }
            item3._itemData = dataItem.byId.get(var13);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        this.hitArea = new tool.Area(cast(inf.props.width, Float) * 24.0, cast 48);
        this.hitArea.setRelativePos(this.owner, this.hitArea.widPx * 0.5, 0.0);
    }

    public override function onShieldChargeStart(): Void {
        var var15: Bool;
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            var15 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var15 = false;
        }
        if (var15 && this.owner.cd.fastCheck.exists(1470103552)) {
            this.damageNearby(true);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1470103552);
            if (get2 != null) {
                ownerCd.cdList.remove(get2);
                get2.frames = 0.0;
                ownerCd.fastCheck.remove(get2.k);
            }
            super.stopCritFeedback();
        }
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        var dotDmg: Float;
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var43: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1470103552);
            if (get2 == null || !(var43 < get2.frames) || !false) {
                if (var43 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var43;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1470103552, var43);
                        ownerCd.fastCheck.set(1470103552, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            super.setCritFeedback(this.itemInf.props.duration);
            pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_electricshield_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null).holdWhile(this.isBuffed, true, 0.15, null);
            if (sourceAtk != null && sourceAtk.source != null) {
                dotDmg = this.owner.getDoTValue(this.item, this.itemInf.props.dps, sourceAtk.source, this);
                sourceAtk.source.setAffectS(91, cast(this.itemInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public function damageNearby(discharge: Bool = false): Void {
        var e: tool.Team.TeamIterator;
        var var25: Bool;
        var var23: LevelMap;
        var e1Cx: Int;
        var e1Cy: Int;
        var wid2: Int;
        var e1Cx2: Int;
        var var125: Int;
        var e1Cy2: Int;
        var var134: Bool;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var142: Int;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var153: Int;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var var36: Float;
        var var159: Int;
        var e1Cy3: Int;
        var e1Yr: Float;
        var e1Hei2: Float;
        var var165: Int;
        var var166: Int;
        var var39: Int;
        var var40: Int;
        var var41: Int;
        var var168: LevelMap;
        var wid3: Int;
        var var187: Bool;
        var wid5: Int;
        var var28: LevelMap;
        var var206: Array<Int>;
        var var207: Int;
        var var209: Int;
        var var211: Int;
        var var47: Bool;
        var var254: LevelMap;
        var var256: Int;
        var wid6: Int;
        var var259: Int;
        var var50: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var51: SpotFlags;
        var var264: Int;
        var var270: LevelMap;
        var wid7: Int;
        var var292: Bool;
        var wid8: Int;
        var var45: LevelMap;
        var var311: Array<Int>;
        var var312: Int;
        var var314: Int;
        var var316: Int;
        var var54: Bool;
        var var361: LevelMap;
        var var363: Int;
        var wid9: Int;
        var var366: Int;
        var var55: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var371: SpotFlags;
        var var375: Int;
        var var380: Bool;
        var var383: Int;
        var var384: Int;
        var var386: Int;
        var var388: Int;
        var var389: Bool;
        var var390: Int;
        var var391: Int;
        var var392: Int;
        var var393: Int;
        var var395: Int;
        var var399: Int;
        var var59: Int;
        var var60: Int;
        var var400: Bool;
        var var62: Int;
        var var403: LevelMap;
        var wid4: Int;
        var var422: Bool;
        var wid10: Int;
        var var436: LevelMap;
        var var442: Array<Int>;
        var var443: Int;
        var var445: Int;
        var var447: Int;
        var var68: Bool;
        var var490: LevelMap;
        var var492: Int;
        var wid11: Int;
        var var495: Int;
        var var70: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var500: SpotFlags;
        var var504: Int;
        var var510: Int;
        var var516: Int;
        var var519: LevelMap;
        var wid12: Int;
        var var541: Bool;
        var wid13: Int;
        var var555: LevelMap;
        var var561: Array<Int>;
        var var562: Int;
        var var564: Int;
        var var566: Int;
        var var610: Bool;
        var var612: LevelMap;
        var var614: Int;
        var wid14: Int;
        var var617: Int;
        var var620: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var623: SpotFlags;
        var var627: Int;
        var var633: Int;
        var var637: Int;
        var var638: Int;
        var var639: Int;
        var var640: Int;
        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
        var var644: Int;
        var var645: Int;
        var var647: Int;
        var var649: Int;
        var var650: Bool;
        var var651: Int;
        var var652: Int;
        var var653: Int;
        var var654: Int;
        var var658: Int;
        var var662: Int;
        var var663: Int;
        var var664: Int;
        var var665: Bool;
        var var668: Int;
        var var670: Bool;
        var var672: Int;
        var var678: Int;
        var var680: Bool;
        var var682: Int;
        var var690: Float;
        var var692: Float;
        var cx4: Int;
        var xr3: Float;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr: Float;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var703: Float;
        var hei2: Float;
        var var705: Float;
        var e1Cy4: Int;
        var e1Cy5: Float;
        var e1Yr2: Float;
        var var709: Float;
        var e1Hei: Float;
        var var711: Float;
        var var717: Bool;
        var e1Cd: tool.Cooldown;
        var itemInf2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var tick2: Null<Float>;
        var tick3: Float;
        var e1Cd2: tool.Cooldown;
        var var723: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var exists2: Bool;
        var var726: Bool;
        var var728: Float;
        var var729: Float;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: Dynamic;
        var var78: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var746: Bool;
        var var754: Float;
        var typeof2: Type.ValueType;
        var var93: String;
        var var89: Array<Float>;
        var var773: Float;
        var var780: Float;
        var typeof3: Type.ValueType;
        var var91: Type.ValueType;
        var var807: Float;
        var var825: Float;
        var var840: Float;
        var var846: Float;
        var itemInf4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var var873: Null<Float>;
        var itemInf5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var itemInf6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var itemInfProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var duration22: Null<Float>;
        var var893: Float;
        var itemInf7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var propsDps2: Dynamic;
        var item3: tool.InventItem;
        var relevantTierFor: Int;
        var item4: tool.InventItem;
        var damageBonus: Float;
        var owner6: en.Hero;
        var fx2: Fx;
        var owner7: en.Hero;
        var cx5: Int;
        var cx6: Float;
        var xr4: Float;
        var var914: Float;
        var random2: Float;
        var random3: Int;
        var var926: Float;
        var owner3: en.Hero;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var932: Float;
        var hei3: Float;
        var var936: Float;
        var random4: Float;
        var random5: Int;
        var var948: Float;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr2: Float;
        var var954: Float;
        var random6: Float;
        var random7: Int;
        var var965: Float;
        var e1Cy6: Int;
        var e1Cy7: Float;
        var e1Yr3: Float;
        var var971: Float;
        var e1Hei3: Float;
        var var974: Float;
        var random8: Float;
        var random9: Int;
        var range: Float = cast(this.itemInf.props.range, Float) * (discharge ? 1.5 : 1.0);
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var101: tool.Team = owner2._team;
            e = var101.opponentsIterator.reset(var101);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                var owner4: en.Hero = this.owner;
                var is2: Bool = Std.is(e1, en.inter.Door);
                if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var25 = false;
                } else {
                    if (owner4._level == null) {
                        var23 = null;
                    } else {
                        var23 = owner4._level.map;
                    }
                    e1Cx = e1.cx;
                    e1Cy = e1.cy;
                    if (e1Cx >= 0 && e1Cx < var23.wid && e1Cy >= 0 && e1Cy < var23.hei) {
                        wid2 = var23.wid;
                        var25 = var23.collisions[e1Cx + e1Cy * var23.wid] & 1 != 0;
                    } else {
                        var25 = true;
                    }
                }
                if (var25) {
                    e1Cx2 = e1.cx;
                    var125 = e1.cx - 1;
                    e1Cy2 = e1.cy;
                    var134 = owner4.sightCheckCase(var125, e1.cy, false, null) || owner4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    cx2 = owner4.cx;
                    cx3 = owner4.cx;
                    xr2 = owner4.xr;
                    var142 = Std.int((cx3 + owner4.xr) * 24.0 / 24.0);
                    cy2 = owner4.cy;
                    cy3 = owner4.cy;
                    yr2 = owner4.yr;
                    var153 = Std.int(((cy3 + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                    e1Cx3 = e1.cx;
                    e1Cx4 = e1.cx;
                    var36 = e1.xr;
                    var159 = Std.int((e1Cx4 + var36) * 24.0 / 24.0);
                    e1Cy3 = e1.cy;
                    var36 = e1.cy;
                    e1Yr = e1.yr;
                    var36 += e1.yr;
                    var36 *= 24.0;
                    e1Hei2 = e1.hei;
                    var36 -= e1.hei * 0.5;
                    var36 /= 24.0;
                    var165 = Std.int(var36);
                    if (null != null) {
                        var166 = var142;
                        var39 = var153;
                        var40 = var159;
                        var41 = var165;
                        if (owner4._level == null) {
                            var168 = null;
                        } else {
                            var168 = owner4._level.map;
                        }
                        if (var142 >= 0 && var142 < var168.wid && var153 >= 0 && var153 < var168.hei) {
                            if (var142 >= 0 && var142 < var168.wid && var153 >= 0 && var153 < var168.hei) {
                                wid3 = var168.wid;
                                var187 = var168.collisions[var142 + var153 * var168.wid] & 1 != 0;
                            } else {
                                var187 = true;
                            }
                            if (var187) {
                                wid5 = var168.wid;
                                if (var168.collisions[var142 + var153 * var168.wid] & 4 == 0) {
                                    if (owner4._level == null) {
                                        var28 = null;
                                    } else {
                                        var28 = owner4._level.map;
                                    }
                                    if (var142 >= 0 && var142 < var28.wid && var153 >= 0 && var153 < var28.hei) {
                                        var206 = var28.collisions;
                                        var207 = var28.wid;
                                        var209 = var142 + var153 * var207;
                                        var211 = var206[var209];
                                        if (var211 & 8 != 0) {
                                            if (var142 < 0 || var142 >= var28.wid || var153 + 1 < 0 || var153 + 1 >= var28.hei || var28.collisions[var142 + (var153 + 1) * var28.wid] & 1 != 0) {
                                                var47 = var142 >= 0 && var142 < var28.wid && var153 - 1 >= 0 && var153 - 1 < var28.hei && var28.collisions[var142 + (var153 - 1) * var28.wid] & 512 != 0;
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
                                    var47 = true;
                                }
                            } else {
                                var47 = true;
                            }
                        } else {
                            if (owner4._level == null) {
                                var28 = null;
                            } else {
                                var28 = owner4._level.map;
                            }
                            if (var142 >= 0 && var142 < var28.wid && var153 >= 0 && var153 < var28.hei) {
                                var206 = var28.collisions;
                                var207 = var28.wid;
                                var209 = var142 + var153 * var207;
                                var211 = var206[var209];
                                if (var211 & 8 != 0) {
                                    if (var142 < 0 || var142 >= var28.wid || var153 + 1 < 0 || var153 + 1 >= var28.hei || var28.collisions[var142 + (var153 + 1) * var28.wid] & 1 != 0) {
                                        var47 = var142 >= 0 && var142 < var28.wid && var153 - 1 >= 0 && var153 - 1 < var28.hei && var28.collisions[var142 + (var153 - 1) * var28.wid] & 512 != 0;
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        }
                        if (!var47) {
                            if (owner4._level == null) {
                                var254 = null;
                            } else {
                                var254 = owner4._level.map;
                            }
                            var256 = cast(null, Int);
                            wid6 = var254.wid;
                            var259 = var142 + var153 * var254.wid;
                            if (var259 >= var254.fastSpots.length) {
                                var50 = false;
                            } else {
                                fastSpots2 = cast var254.fastSpots;
                                var51 = var254.fastSpots[var259];
                                if (var51 != null) {
                                    if (var256 > 31) {
                                        var264 = var51.high;
                                    } else {
                                        var264 = var51.low;
                                    }
                                    var50 = var264 & 1 << var256 != 0;
                                } else {
                                    var50 = false;
                                }
                            }
                        } else {
                            var50 = true;
                        }
                        if (var50) {
                            if (owner4._level == null) {
                                var270 = null;
                            } else {
                                var270 = owner4._level.map;
                            }
                            if (var159 >= 0 && var159 < var270.wid && var165 >= 0 && var165 < var270.hei) {
                                if (var159 >= 0 && var159 < var270.wid && var165 >= 0 && var165 < var270.hei) {
                                    wid7 = var270.wid;
                                    var292 = var270.collisions[var159 + var165 * var270.wid] & 1 != 0;
                                } else {
                                    var292 = true;
                                }
                                if (var292) {
                                    wid8 = var270.wid;
                                    if (var270.collisions[var159 + var165 * var270.wid] & 4 == 0) {
                                        if (owner4._level == null) {
                                            var45 = null;
                                        } else {
                                            var45 = owner4._level.map;
                                        }
                                        if (var159 >= 0 && var159 < var45.wid && var165 >= 0 && var165 < var45.hei) {
                                            var311 = var45.collisions;
                                            var312 = var45.wid;
                                            var314 = var159 + var165 * var312;
                                            var316 = var311[var314];
                                            if (var316 & 8 != 0) {
                                                if (var159 < 0 || var159 >= var45.wid || var165 + 1 < 0 || var165 + 1 >= var45.hei || var45.collisions[var159 + (var165 + 1) * var45.wid] & 1 != 0) {
                                                    var54 = var159 >= 0 && var159 < var45.wid && var165 - 1 >= 0 && var165 - 1 < var45.hei && var45.collisions[var159 + (var165 - 1) * var45.wid] & 512 != 0;
                                                } else {
                                                    var54 = true;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = true;
                                    }
                                } else {
                                    var54 = true;
                                }
                            } else {
                                if (owner4._level == null) {
                                    var45 = null;
                                } else {
                                    var45 = owner4._level.map;
                                }
                                if (var159 >= 0 && var159 < var45.wid && var165 >= 0 && var165 < var45.hei) {
                                    var311 = var45.collisions;
                                    var312 = var45.wid;
                                    var314 = var159 + var165 * var312;
                                    var316 = var311[var314];
                                    if (var316 & 8 != 0) {
                                        if (var159 < 0 || var159 >= var45.wid || var165 + 1 < 0 || var165 + 1 >= var45.hei || var45.collisions[var159 + (var165 + 1) * var45.wid] & 1 != 0) {
                                            var54 = var159 >= 0 && var159 < var45.wid && var165 - 1 >= 0 && var165 - 1 < var45.hei && var45.collisions[var159 + (var165 - 1) * var45.wid] & 512 != 0;
                                        } else {
                                            var54 = true;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            }
                            if (!var54) {
                                if (owner4._level == null) {
                                    var361 = null;
                                } else {
                                    var361 = owner4._level.map;
                                }
                                var363 = cast(null, Int);
                                wid9 = var361.wid;
                                var366 = var159 + var165 * var361.wid;
                                if (var366 >= var361.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    fastSpots3 = cast var361.fastSpots;
                                    var371 = var361.fastSpots[var366];
                                    if (var371 != null) {
                                        if (var363 > 31) {
                                            var375 = var371.high;
                                        } else {
                                            var375 = var371.low;
                                        }
                                        var55 = var375 & 1 << var363 != 0;
                                    } else {
                                        var55 = false;
                                    }
                                }
                            } else {
                                var55 = true;
                            }
                            var380 = !var55;
                        } else {
                            var380 = true;
                        }
                        if (var380) {
                            var134 = false;
                        } else {
                            var383 = var165 - var153;
                            var384 = var159 - var142;
                            var386 = (var383 < 0 ? -var383 : var383);
                            var388 = (var384 < 0 ? -var384 : var384);
                            var389 = var386 > var388;
                            if (var386 > var388) {
                                var166 = var153;
                                var39 = var142;
                                var40 = var165;
                                var41 = var159;
                            }
                            if (var40 < var166) {
                                var390 = var166;
                                var166 = var40;
                                var40 = var390;
                                var391 = var39;
                                var39 = var41;
                                var41 = var391;
                            }
                            var392 = var40 - var166;
                            var393 = var41 - var39;
                            var395 = Math.floor((var41 - var39 < 0 ? -var393 : var393));
                            var399 = Math.floor(var392 / 2.0);
                            var59 = var39;
                            var60 = (var39 < var41 ? 1 : -1);
                            var400 = true;
                            if (var389) {
                                var62 = var40 + 1;
                                for (var401 in var166...var62) {
                                    if (owner4._level == null) {
                                        var403 = null;
                                    } else {
                                        var403 = owner4._level.map;
                                    }
                                    if (var59 >= 0 && var59 < var403.wid && var401 >= 0 && var401 < var403.hei) {
                                        if (var59 >= 0 && var59 < var403.wid && var401 >= 0 && var401 < var403.hei) {
                                            wid4 = var403.wid;
                                            var422 = var403.collisions[var59 + var401 * var403.wid] & 1 != 0;
                                        } else {
                                            var422 = true;
                                        }
                                        if (var422) {
                                            wid10 = var403.wid;
                                            if (var403.collisions[var59 + var401 * var403.wid] & 4 == 0) {
                                                if (owner4._level == null) {
                                                    var436 = null;
                                                } else {
                                                    var436 = owner4._level.map;
                                                }
                                                if (var59 >= 0 && var59 < var436.wid && var401 >= 0 && var401 < var436.hei) {
                                                    var442 = var436.collisions;
                                                    var443 = var436.wid;
                                                    var445 = var59 + var401 * var443;
                                                    var447 = var442[var445];
                                                    if (var447 & 8 != 0) {
                                                        if (var59 < 0 || var59 >= var436.wid || var401 + 1 < 0 || var401 + 1 >= var436.hei || var436.collisions[var59 + (var401 + 1) * var436.wid] & 1 != 0) {
                                                            var68 = var59 >= 0 && var59 < var436.wid && var401 - 1 >= 0 && var401 - 1 < var436.hei && var436.collisions[var59 + (var401 - 1) * var436.wid] & 512 != 0;
                                                        } else {
                                                            var68 = true;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        if (owner4._level == null) {
                                            var436 = null;
                                        } else {
                                            var436 = owner4._level.map;
                                        }
                                        if (var59 >= 0 && var59 < var436.wid && var401 >= 0 && var401 < var436.hei) {
                                            var442 = var436.collisions;
                                            var443 = var436.wid;
                                            var445 = var59 + var401 * var443;
                                            var447 = var442[var445];
                                            if (var447 & 8 != 0) {
                                                if (var59 < 0 || var59 >= var436.wid || var401 + 1 < 0 || var401 + 1 >= var436.hei || var436.collisions[var59 + (var401 + 1) * var436.wid] & 1 != 0) {
                                                    var68 = var59 >= 0 && var59 < var436.wid && var401 - 1 >= 0 && var401 - 1 < var436.hei && var436.collisions[var59 + (var401 - 1) * var436.wid] & 512 != 0;
                                                } else {
                                                    var68 = true;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                    if (!var68) {
                                        if (owner4._level == null) {
                                            var490 = null;
                                        } else {
                                            var490 = owner4._level.map;
                                        }
                                        var492 = cast(null, Int);
                                        wid11 = var490.wid;
                                        var495 = var59 + var401 * var490.wid;
                                        if (var495 >= var490.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            fastSpots4 = cast var490.fastSpots;
                                            var500 = var490.fastSpots[var495];
                                            if (var500 != null) {
                                                if (var492 > 31) {
                                                    var504 = var500.high;
                                                } else {
                                                    var504 = var500.low;
                                                }
                                                var70 = var504 & 1 << var492 != 0;
                                            } else {
                                                var70 = false;
                                            }
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var400 = false;
                                        break;
                                    }
                                    var510 = var399 - var395;
                                    var399 = var510;
                                    if (var510 < 0) {
                                        var59 += var60;
                                        var399 += var392;
                                    }
                                }
                            } else {
                                var516 = var40 + 1;
                                for (var517 in var166...var516) {
                                    if (owner4._level == null) {
                                        var519 = null;
                                    } else {
                                        var519 = owner4._level.map;
                                    }
                                    if (var517 >= 0 && var517 < var519.wid && var59 >= 0 && var59 < var519.hei) {
                                        if (var517 >= 0 && var517 < var519.wid && var59 >= 0 && var59 < var519.hei) {
                                            wid12 = var519.wid;
                                            var541 = var519.collisions[var517 + var59 * var519.wid] & 1 != 0;
                                        } else {
                                            var541 = true;
                                        }
                                        if (var541) {
                                            wid13 = var519.wid;
                                            if (var519.collisions[var517 + var59 * var519.wid] & 4 == 0) {
                                                if (owner4._level == null) {
                                                    var555 = null;
                                                } else {
                                                    var555 = owner4._level.map;
                                                }
                                                if (var517 >= 0 && var517 < var555.wid && var59 >= 0 && var59 < var555.hei) {
                                                    var561 = var555.collisions;
                                                    var562 = var555.wid;
                                                    var564 = var517 + var59 * var562;
                                                    var566 = var561[var564];
                                                    if (var566 & 8 != 0) {
                                                        if (var517 < 0 || var517 >= var555.wid || var59 + 1 < 0 || var59 + 1 >= var555.hei || var555.collisions[var517 + (var59 + 1) * var555.wid] & 1 != 0) {
                                                            var610 = var517 >= 0 && var517 < var555.wid && var59 - 1 >= 0 && var59 - 1 < var555.hei && var555.collisions[var517 + (var59 - 1) * var555.wid] & 512 != 0;
                                                        } else {
                                                            var610 = true;
                                                        }
                                                    } else {
                                                        var610 = false;
                                                    }
                                                } else {
                                                    var610 = false;
                                                }
                                            } else {
                                                var610 = true;
                                            }
                                        } else {
                                            var610 = true;
                                        }
                                    } else {
                                        if (owner4._level == null) {
                                            var555 = null;
                                        } else {
                                            var555 = owner4._level.map;
                                        }
                                        if (var517 >= 0 && var517 < var555.wid && var59 >= 0 && var59 < var555.hei) {
                                            var561 = var555.collisions;
                                            var562 = var555.wid;
                                            var564 = var517 + var59 * var562;
                                            var566 = var561[var564];
                                            if (var566 & 8 != 0) {
                                                if (var517 < 0 || var517 >= var555.wid || var59 + 1 < 0 || var59 + 1 >= var555.hei || var555.collisions[var517 + (var59 + 1) * var555.wid] & 1 != 0) {
                                                    var610 = var517 >= 0 && var517 < var555.wid && var59 - 1 >= 0 && var59 - 1 < var555.hei && var555.collisions[var517 + (var59 - 1) * var555.wid] & 512 != 0;
                                                } else {
                                                    var610 = true;
                                                }
                                            } else {
                                                var610 = false;
                                            }
                                        } else {
                                            var610 = false;
                                        }
                                    }
                                    if (!var610) {
                                        if (owner4._level == null) {
                                            var612 = null;
                                        } else {
                                            var612 = owner4._level.map;
                                        }
                                        var614 = cast(null, Int);
                                        wid14 = var612.wid;
                                        var617 = var517 + var59 * var612.wid;
                                        if (var617 >= var612.fastSpots.length) {
                                            var620 = false;
                                        } else {
                                            fastSpots5 = cast var612.fastSpots;
                                            var623 = var612.fastSpots[var617];
                                            if (var623 != null) {
                                                if (var614 > 31) {
                                                    var627 = var623.high;
                                                } else {
                                                    var627 = var623.low;
                                                }
                                                var620 = var627 & 1 << var614 != 0;
                                            } else {
                                                var620 = false;
                                            }
                                        }
                                    } else {
                                        var620 = true;
                                    }
                                    if (!var620) {
                                        var400 = false;
                                        break;
                                    }
                                    var633 = var399 - var395;
                                    var399 = var633;
                                    if (var633 < 0) {
                                        var59 += var60;
                                        var399 += var392;
                                    }
                                }
                            }
                            var134 = var400;
                        }
                    } else {
                        var637 = var142;
                        var638 = var153;
                        var639 = var159;
                        var640 = var165;
                        isPositionEmptyWithoutOneWay2 = owner4.isPositionEmptyWithoutOneWay;
                        if (isPositionEmptyWithoutOneWay2(var142, var153) && isPositionEmptyWithoutOneWay2(var159, var165)) {
                            var644 = var165 - var153;
                            var645 = var159 - var142;
                            var647 = (var644 < 0 ? -var644 : var644);
                            var649 = (var645 < 0 ? -var645 : var645);
                            var650 = var647 > var649;
                            if (var647 > var649) {
                                var637 = var153;
                                var638 = var142;
                                var639 = var165;
                                var640 = var159;
                            }
                            if (var639 < var637) {
                                var651 = var637;
                                var637 = var639;
                                var639 = var651;
                                var652 = var638;
                                var638 = var640;
                                var640 = var652;
                            }
                            var653 = var639 - var637;
                            var654 = var640 - var638;
                            var658 = Math.floor((var640 - var638 < 0 ? -var654 : var654));
                            var662 = Math.floor(var653 / 2.0);
                            var663 = var638;
                            var664 = (var638 < var640 ? 1 : -1);
                            var665 = true;
                            if (var650) {
                                var668 = var639 + 1;
                                for (var669 in var637...var668) {
                                    var670 = isPositionEmptyWithoutOneWay2(var663, var669);
                                    if (!var670) {
                                        var665 = false;
                                        break;
                                    }
                                    var672 = var662 - var658;
                                    var662 = var672;
                                    if (var672 < 0) {
                                        var663 += var664;
                                        var662 += var653;
                                    }
                                }
                            } else {
                                var678 = var639 + 1;
                                for (var679 in var637...var678) {
                                    var680 = isPositionEmptyWithoutOneWay2(var679, var663);
                                    if (!var680) {
                                        var665 = false;
                                        break;
                                    }
                                    var682 = var662 - var658;
                                    var662 = var682;
                                    if (var682 < 0) {
                                        var663 += var664;
                                        var662 += var653;
                                    }
                                }
                            }
                            var134 = var665;
                        } else {
                            var134 = false;
                        }
                    }
                }
            } else {
                var134 = false;
            }
            if (var134 && Std.is(e1, en.Mob)) {
                var owner5: en.Hero = this.owner;
                if (e1 == null) {
                    var690 = 99999.0;
                } else {
                    if (e1 == null) {
                        var692 = 99999.0;
                    } else {
                        cx4 = owner5.cx;
                        var36 = owner5.cx;
                        xr3 = owner5.xr;
                        var36 += owner5.xr;
                        e1Cx5 = e1.cx;
                        e1Cx6 = e1.cx;
                        e1Xr = e1.xr;
                        var36 -= e1Cx6 + e1.xr;
                        cy4 = owner5.cy;
                        cy5 = owner5.cy;
                        yr3 = owner5.yr;
                        var703 = cy5 + owner5.yr;
                        hei2 = owner5.hei;
                        var705 = var703 - 0.020833333333333332 * owner5.hei;
                        e1Cy4 = e1.cy;
                        e1Cy5 = e1.cy;
                        e1Yr2 = e1.yr;
                        var709 = e1Cy5 + e1.yr;
                        e1Hei = e1.hei;
                        var711 = var709 - 0.020833333333333332 * e1.hei;
                        var692 = var36 * var36 + (var705 - var711) * (var705 - var711);
                    }
                    var690 = Math.sqrt(var692);
                }
                var717 = var690 <= range;
            } else {
                var717 = false;
            }
            if (var717) {
                if (!discharge) {
                    e1Cd = e1.cd;
                    itemInf2 = this.itemInf;
                    itemInfProps = this.itemInf.props;
                    tick2 = itemInfProps.tick;
                    tick3 = cast(itemInfProps.tick, Float);
                    e1Cd2 = e1.cd;
                    var723 = tick3 * e1.cd.baseFps;
                    fastCheck2 = e1Cd.fastCheck;
                    exists2 = e1Cd.fastCheck.exists(1472200704);
                    if (exists2) {
                        var726 = true;
                    } else {
                        var728 = Math.ffloor(var723 * 1000.0);
                        var729 = var728 / 1000.0;
                        fastCheck3 = e1Cd.fastCheck;
                        get2 = e1Cd.fastCheck.get(1472200704);
                        var78 = get2;
                        if (var78 == null || !(var729 < var78.frames) || !false) {
                            if (var729 <= 0.0 && var78 != null) {
                                if (var78 != null) {
                                    cdList2 = cast e1Cd.cdList;
                                    e1Cd.cdList.remove(var78);
                                    var78.frames = 0.0;
                                    e1Cd.fastCheck.remove(var78.k);
                                }
                            } else {
                                if (var78 != null) {
                                    var78.frames = var729;
                                } else {
                                    cdInst = new tool.Cooldown.CdInst(1472200704, var729);
                                    fastCheck4 = e1Cd.fastCheck;
                                    e1Cd.fastCheck.set(1472200704, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var726 = false;
                    }
                    var746 = !var726;
                } else {
                    var746 = true;
                }
            } else {
                var746 = false;
            }
            if (var746) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var itemInf3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = this.itemInf;
                var propsDps: Dynamic = this.itemInf.props.dps;
                if (propsDps == null) {
                    var754 = 0.0;
                } else {
                    typeof2 = Type.typeof(propsDps);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var754 = cast(propsDps, Float);
                        case TBool:
                            var754 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(var86):
                            if (var86 != hl.types.ArrayBase) {
                                if (var86 != String) {
                                    var754 = 0.0;
                                } else {
                                    if (propsDps == null) {
                                        var93 = null;
                                    } else {
                                        var93 = Std.string(propsDps);
                                    }
                                    var754 = cast(Std.parseInt("0x" + var93.substr(1, 999)), Int);
                                }
                            } else {
                                var89 = propsDps;
                                if (var89.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var773 = var89[0];
                                        if (null == null) {
                                            var780 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var36 = null.seed;
                                            var36 = null.seed * 16807.0;
                                            var36 %= 2147483647.0;
                                            null.seed = var36;
                                            var780 = 0.9 + ((Std.int(var36) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var36 = var773 * var780;
                                        typeof3 = Type.typeof(var89[0]);
                                        var91 = Type.ValueType.TInt;
                                        if (typeof3 == var91) {
                                            var807 = Std.int((var36 > 0.0 ? var36 + 0.5 : (var36 < 0.0 ? var36 - 0.5 : 0.0)));
                                        } else {
                                            var807 = var36;
                                        }
                                        var754 = var807;
                                    } else {
                                        var754 = var89[0];
                                    }
                                } else {
                                    if (false) {
                                        var754 = (var89[0] + var89[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var825 = var89[0];
                                            var754 = var825 + Math.random() * (var89[1] - var825);
                                        } else {
                                            var840 = var89[0];
                                            var846 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var846;
                                            var754 = var840 + ((Std.int(var846) & 1073741823) : Int) % 10007 / 10007.0 * (var89[1] - var840);
                                        }
                                    }
                                }
                            }
                        default:
                            var754 = 0.0;
                    }
                }
                if (discharge) {
                    itemInf4 = this.itemInf;
                    var873 = this.itemInf.props.prct;
                } else {
                    itemInf5 = this.itemInf;
                    var873 = this.itemInf.props.tick;
                }
                var damage: Float = var754 * cast(var873, Float);
                a.overrideBaseDamage(damage);
                a.setTag(2, discharge);
                a.critMul = 1.0;
                a.removeTag(1);
                a.addTag(14);
                a.addTag(12);
                var var94: DamageType = DamageType.Electricity;
                a.dmgType = var94;
                var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
                var breachBonus2: Float = curSkillInf.breachBonus;
                a.breachBonus = curSkillInf.breachBonus;
                tool.atk.AttackUtils.hit(a, e1);
                var isSuccess2: Bool = a.isSuccess();
                if (isSuccess2 && discharge) {
                    itemInf6 = this.itemInf;
                    itemInfProps2 = this.itemInf.props;
                    duration22 = itemInfProps2.duration2;
                    e1.setAffectS(8, cast(itemInfProps2.duration2, Float));
                    var893 = cast 3;
                    itemInf7 = this.itemInf;
                    propsDps2 = this.itemInf.props.dps;
                    item3 = this.item;
                    relevantTierFor = this.owner.getRelevantTierFor(this.item);
                    var36 = Const.scaleHeroValueToTier(propsDps2, relevantTierFor);
                    item4 = this.item;
                    damageBonus = this.item.getDamageBonus();
                    var36 *= 1.0 + damageBonus;
                    e1.setAffectS(91, var893, var36, null);
                }
                var i: Int = 0;
                var var905: Int = (discharge ? 3 : 1);
                while (i < var905) {
                    i++;
                    owner6 = this.owner;
                    fx2 = this.owner._level.fx;
                    owner7 = this.owner;
                    cx5 = owner7.cx;
                    cx6 = owner7.cx;
                    xr4 = owner7.xr;
                    var914 = (cx6 + owner7.xr) * 24.0;
                    random2 = Math.random();
                    random3 = Std.random(2);
                    var926 = var914 + random2 * 10.0 * (random3 * 2 - 1);
                    owner3 = this.owner;
                    cy6 = owner3.cy;
                    cy7 = owner3.cy;
                    yr4 = owner3.yr;
                    var932 = (cy7 + owner3.yr) * 24.0;
                    hei3 = owner3.hei;
                    var936 = var932 - owner3.hei * 0.5;
                    random4 = Math.random();
                    random5 = Std.random(2);
                    var948 = var936 + random4 * 20.0 * (random5 * 2 - 1);
                    e1Cx7 = e1.cx;
                    e1Cx8 = e1.cx;
                    e1Xr2 = e1.xr;
                    var954 = (e1Cx8 + e1.xr) * 24.0;
                    random6 = Math.random();
                    random7 = Std.random(2);
                    var965 = var954 + random6 * 10.0 * (random7 * 2 - 1);
                    e1Cy6 = e1.cy;
                    e1Cy7 = e1.cy;
                    e1Yr3 = e1.yr;
                    var971 = (e1Cy7 + e1.yr) * 24.0;
                    e1Hei3 = e1.hei;
                    var974 = var971 - e1.hei * 0.5;
                    random8 = Math.random();
                    random9 = Std.random(2);
                    fx2.shieldLightningBolt(var926, var948, var965, var974 + random8 * 20.0 * (random9 * 2 - 1), 0.0, (discharge ? 15613457 : 7569860), (discharge ? 16760576 : 4478114), true);
                }
            }
        }
        if (discharge) {
            this.owner._level.fx.electricArea(this.owner, range * 24.0, 15613457, 16760576);
        }
    }

    public override function fixedUpdate(): Void {
        var var10: Bool;
        super.fixedUpdate();
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            var10 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var10 = false;
        }
        if (var10 && this.owner.cd.fastCheck.exists(1470103552)) {
            this.damageNearby();
        }
    }

    public override function postUpdate(): Void {
        var var33: Bool;
        var var12: Bool;
        var var46: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var p: Float;
        var x: Float;
        var y: Float;
        var fx2: Fx;
        var owner6: en.Hero;
        var var73: Float;
        var owner2: en.Hero;
        var var95: Float;
        var owner3: en.Hero;
        var var113: Float;
        var owner4: en.Hero;
        super.postUpdate();
        if (this.owner != null) {
            var owner5: en.Hero = this.owner;
            var33 = owner5.life > 0 && !owner5.destroyed;
        } else {
            var33 = false;
        }
        if (var33 && this.owner.cd.fastCheck.exists(1470103552)) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var40: Float = 0.02 * this.owner.cd.baseFps;
            if (ownerCd.fastCheck.exists(1474297856)) {
                var12 = true;
            } else {
                var46 = Math.ffloor(var40 * 1000.0) / 1000.0;
                get2 = ownerCd.fastCheck.get(1474297856);
                if (get2 == null || !(var46 < get2.frames) || !false) {
                    if (var46 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var46;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1474297856, var46);
                            ownerCd.fastCheck.set(1474297856, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            if (!var12) {
                p = Math.random() * 2.0 * Math.PI;
                x = 28.799999999999997 * Math.cos(p);
                y = 28.799999999999997 * Math.sin(p);
                fx2 = this.owner._level.fx;
                owner6 = this.owner;
                var73 = owner6.cx + owner6.xr;
                owner2 = this.owner;
                var95 = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + Math.random() * 24.0 * (Std.random(2) * 2 - 1);
                owner3 = this.owner;
                var113 = (owner3.cx + owner3.xr) * 24.0 + x + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                owner4 = this.owner;
                fx2.shieldLightningBolt(var73 * 24.0, var95, var113, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 + y + Math.random() * 5.0 * (Std.random(2) * 2 - 1), 0.0, 7569860, 4478114, false);
            }
        }
    }

    public function isBuffed(): Bool {
        var var8: Bool;
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            var8 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var8 = false;
        }
        if (var8) {
            return this.owner.cd.fastCheck.exists(1470103552);
        }
        return false;
    }

    public override function onShieldHolding(ratio: Float): Void {
        var var29: String;
        var var38: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var176: tool.Team;
        var e1: Entity;
        var hitArea2: tool.Area;
        var var189: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var196: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var205: Float;
        var e1Radius: Float;
        var var207: Float;
        var widPx2: Float;
        var var218: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var225: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var236: Float;
        var e1Radius2: Float;
        var var238: Float;
        var widPx3: Float;
        var var57: Bool;
        var var249: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var264: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var277: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var288: Float;
        var e1Hei: Float;
        var var292: Float;
        var e1Hei2: Float;
        var var296: Float;
        var widPx4: Float;
        var var60: Bool;
        var var308: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var324: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var337: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var348: Float;
        var e1Hei3: Float;
        var var352: Float;
        var e1Hei4: Float;
        var var356: Float;
        var widPx5: Float;
        var var186: Bool;
        var var370: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var377: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var388: Float;
        var e1Radius3: Float;
        var var390: Float;
        var widPx6: Float;
        var var396: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var403: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var414: Float;
        var e1Radius4: Float;
        var var416: Float;
        var widPx7: Float;
        var var421: Bool;
        var var423: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var439: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var452: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var463: Float;
        var e1Hei5: Float;
        var var467: Float;
        var e1Hei6: Float;
        var var471: Float;
        var heiPx2: Float;
        var var476: Bool;
        var var478: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var494: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var507: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var518: Float;
        var e1Hei7: Float;
        var var522: Float;
        var e1Hei8: Float;
        var var526: Float;
        var heiPx3: Float;
        var var536: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var541: Float;
        var relativeTo27: Entity;
        var var552: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var566: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var580: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var594: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var600: Float;
        var e1Hei9: Float;
        var var604: Float;
        var widPx8: Float;
        var var617: Float;
        var e1Radius5: Float;
        var var619: Float;
        var widPx9: Float;
        var var621: Float;
        var e1Radius6: Float;
        var var632: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var637: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var651: Float;
        var widPx10: Float;
        var var655: Float;
        var e1Radius7: Float;
        var var662: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var667: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var679: Float;
        var widPx11: Float;
        var var685: Float;
        var e1Radius8: Float;
        var var690: Bool;
        var var693: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var707: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var721: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var735: Float;
        var e1Hei10: Float;
        var var739: Float;
        var heiPx4: Float;
        var var743: Float;
        var e1Radius9: Float;
        var var748: Bool;
        var var751: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var765: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var779: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var793: Float;
        var e1Hei11: Float;
        var var797: Float;
        var heiPx5: Float;
        var var801: Float;
        var e1Radius10: Float;
        var owner5: en.Hero;
        var is2: Bool;
        var var833: Bool;
        var var67: LevelMap;
        var e1Cx15: Int;
        var e1Cy15: Int;
        var wid2: Int;
        var e1Cx16: Int;
        var var836: Int;
        var e1Cy16: Int;
        var var847: Bool;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var856: Int;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var862: Float;
        var hei9: Float;
        var var869: Int;
        var e1Cx17: Int;
        var e1Cx18: Float;
        var e1Xr8: Float;
        var var878: Int;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr8: Float;
        var var884: Float;
        var e1Hei12: Float;
        var var891: Int;
        var var892: Int;
        var var76: Int;
        var var77: Int;
        var var78: Int;
        var var894: LevelMap;
        var wid3: Int;
        var var913: Bool;
        var wid5: Int;
        var var70: LevelMap;
        var var932: Array<Int>;
        var var933: Int;
        var var935: Int;
        var var937: Int;
        var var84: Bool;
        var var980: LevelMap;
        var var982: Int;
        var wid6: Int;
        var var985: Int;
        var var86: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var87: SpotFlags;
        var var993: Int;
        var var999: LevelMap;
        var wid7: Int;
        var var1021: Bool;
        var wid8: Int;
        var var82: LevelMap;
        var var1040: Array<Int>;
        var var1041: Int;
        var var1043: Int;
        var var1045: Int;
        var var88: Bool;
        var var1090: LevelMap;
        var var1092: Int;
        var wid9: Int;
        var var1095: Int;
        var var89: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1100: SpotFlags;
        var var1104: Int;
        var var1109: Bool;
        var var1112: Int;
        var var1113: Int;
        var var1115: Int;
        var var1117: Int;
        var var1118: Bool;
        var var1119: Int;
        var var1120: Int;
        var var1121: Int;
        var var1122: Int;
        var var1124: Int;
        var var1128: Int;
        var var93: Int;
        var var94: Int;
        var var1129: Bool;
        var var96: Int;
        var var1132: LevelMap;
        var wid4: Int;
        var var1151: Bool;
        var wid10: Int;
        var var1165: LevelMap;
        var var1171: Array<Int>;
        var var1172: Int;
        var var1174: Int;
        var var1176: Int;
        var var102: Bool;
        var var1219: LevelMap;
        var var1221: Int;
        var wid11: Int;
        var var1224: Int;
        var var104: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1229: SpotFlags;
        var var1233: Int;
        var var1239: Int;
        var var1245: Int;
        var var1248: LevelMap;
        var wid12: Int;
        var var1270: Bool;
        var wid13: Int;
        var var1284: LevelMap;
        var var1290: Array<Int>;
        var var1291: Int;
        var var1293: Int;
        var var1295: Int;
        var var1339: Bool;
        var var1341: LevelMap;
        var var1343: Int;
        var wid14: Int;
        var var1346: Int;
        var var1349: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1352: SpotFlags;
        var var1356: Int;
        var var1362: Int;
        var var1366: Int;
        var var1367: Int;
        var var1368: Int;
        var var1369: Int;
        var var105: ((Int, Int) -> Bool);
        var var1373: Int;
        var var1374: Int;
        var var1376: Int;
        var var1378: Int;
        var var1379: Bool;
        var var1380: Int;
        var var1381: Int;
        var var1382: Int;
        var var1383: Int;
        var var1387: Int;
        var var1391: Int;
        var var1392: Int;
        var var1393: Int;
        var var1394: Bool;
        var var1397: Int;
        var var1399: Bool;
        var var1401: Int;
        var var1407: Int;
        var var1409: Bool;
        var var1411: Int;
        var a: tool.atk.AttackData;
        var infProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDps: Dynamic;
        var var1420: Float;
        var typeof2: Type.ValueType;
        var var1540: String;
        var var115: Array<Float>;
        var var1439: Float;
        var var1448: Float;
        var seed2: Float;
        var var1453: Float;
        var var1466: Float;
        var typeof3: Type.ValueType;
        var var117: Type.ValueType;
        var var1479: Float;
        var var1497: Float;
        var var1513: Float;
        var seed3: Float;
        var var1521: Float;
        var infProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var var118: DamageType;
        var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
        var breachBonus2: Float;
        var lastHitCd2: tool.Cooldown;
        var infProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsTick: Float;
        var lastHitCd: tool.Cooldown;
        var var1567: Float;
        var var1569: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get3: Dynamic;
        var var1573: tool.Cooldown.CdInst;
        var cdList2: Array<tool.Cooldown.CdInst>;
        var cdInst2: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var infProps4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var owner6: en.Hero;
        var map2: LevelMap;
        var owner7: en.Hero;
        var ownerCx: Int;
        var owner8: en.Hero;
        var var1602: Int;
        var owner9: en.Hero;
        var var1606: Int;
        var wid15: Int;
        var var1623: Bool;
        var var1624: Bool;
        var fx2: Fx;
        var owner13: en.Hero;
        var var1705: Float;
        var ownerDir2: Int;
        var var1713: Float;
        var owner14: en.Hero;
        var var1724: Float;
        var var1727: Float;
        var var1737: Float;
        var var1749: Float;
        var owner3: en.Hero;
        var var1753: Float;
        var ownerDir3: Int;
        var var1760: Float;
        var owner15: en.Hero;
        var var1782: Float;
        var owner16: en.Hero;
        var var1787: Bool;
        var var1793: Int;
        var owner17: en.Hero;
        var var1799: Bool;
        var fx3: Fx;
        var owner18: en.Hero;
        var var1821: Float;
        var ownerDir4: Int;
        var var1830: Float;
        var owner19: en.Hero;
        var var1841: Float;
        var var1844: Float;
        var var1854: Float;
        var var1866: Float;
        var var1884: Float;
        var var1906: Float;
        var owner20: en.Hero;
        var var1912: Bool;
        var var1918: Int;
        var owner21: en.Hero;
        var var1924: Bool;
        var var1967: Float;
        var owner26: en.Hero;
        var var2033: Bool;
        var owner27: en.Hero;
        var var2045: Bool;
        super.onShieldHolding(ratio);
        if (ratio <= 0.66) {
            return;
        }
        if (!this.isHoldingAndLightning) {
            this.isHoldingAndLightning = true;
            pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_electricshield_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null).holdWhile(() -> this.isHoldingAndLightning, true, 0.15, null);
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam2069):
                    var29 = enumParam2069;
                case Active(enumParam2070):
                    var29 = enumParam2070;
                case Talisman(enumParam2071):
                    var29 = enumParam2071;
                case BagItem(enumParam2072):
                    var29 = enumParam2072;
                case __D_Passive:
                    var29 = null;
                case Consumable(enumParam2073):
                    var29 = enumParam2073;
                case PreciousLoot(enumParam2074):
                    var29 = enumParam2074;
                case Meta(enumParam2075):
                    var29 = enumParam2075;
                case Perk(enumParam2076):
                    var29 = enumParam2076;
                case Skin(enumParam2077):
                    var29 = enumParam2077;
                case Head(enumParam2078):
                    var29 = enumParam2078;
                case Aspect(enumParam2079):
                    var29 = enumParam2079;
                case BossRushStatueUnlock(enumParam2080):
                    var29 = enumParam2080;
            }
            item3._itemData = dataItem.byId.get(var29);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var var154: Float = cast(inf.props.tick, Float) * this.owner.cd.baseFps;
        if (ownerCd.fastCheck.exists(1476395008)) {
            var38 = true;
        } else {
            var var158: Float = Math.ffloor(var154 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1476395008);
            if (get2 == null || !(var158 < get2.frames) || !false) {
                if (var158 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var158;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1476395008, var158);
                        ownerCd.fastCheck.set(1476395008, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            var38 = false;
        }
        if (!var38) {
            var lastHit: Entity = null;
            var owner4: en.Hero = this.owner;
            if (owner4._team == null) {
                e = null;
            } else {
                var176 = owner4._team;
                e = var176.opponentsIterator.reset(var176);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                    hitArea2 = this.hitArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea2.isCircle) {
                                if (hitArea2.relativeTo == null) {
                                    var189 = hitArea2.x;
                                } else {
                                    relativeTo3 = hitArea2.relativeTo;
                                    cx2 = relativeTo3.cx;
                                    cx3 = relativeTo3.cx;
                                    xr2 = relativeTo3.xr;
                                    var196 = (cx3 + relativeTo3.xr) * 24.0;
                                    relativeTo2 = hitArea2.relativeTo;
                                    var189 = var196 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var205 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var207 = var205 - e1.radius;
                                widPx2 = hitArea2.widPx;
                                if (var189 >= var207 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (hitArea2.relativeTo == null) {
                                        var218 = hitArea2.x;
                                    } else {
                                        relativeTo4 = hitArea2.relativeTo;
                                        cx4 = relativeTo4.cx;
                                        cx5 = relativeTo4.cx;
                                        xr3 = relativeTo4.xr;
                                        var225 = (cx5 + relativeTo4.xr) * 24.0;
                                        relativeTo5 = hitArea2.relativeTo;
                                        var218 = var225 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var236 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var238 = var236 + e1.radius;
                                    widPx3 = hitArea2.widPx;
                                    var57 = var218 < var238 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var57 = false;
                                }
                                if (var57) {
                                    if (hitArea2.relativeTo == null) {
                                        var249 = hitArea2.y;
                                    } else {
                                        relativeTo6 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo7 = hitArea2.relativeTo;
                                            cy2 = relativeTo7.cy;
                                            cy3 = relativeTo7.cy;
                                            yr2 = relativeTo7.yr;
                                            var264 = (cy3 + relativeTo7.yr) * 24.0;
                                            relativeTo8 = hitArea2.relativeTo;
                                            var249 = var264 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo9 = hitArea2.relativeTo;
                                            cy4 = relativeTo9.cy;
                                            cy5 = relativeTo9.cy;
                                            yr3 = relativeTo9.yr;
                                            var277 = (cy5 + relativeTo9.yr) * 24.0;
                                            hei2 = relativeTo9.hei;
                                            var249 = var277 - relativeTo9.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var288 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei = e1.hei;
                                    var292 = var288 - e1.hei * 0.5;
                                    e1Hei2 = e1.hei;
                                    var296 = var292 - e1.hei * 0.5;
                                    widPx4 = hitArea2.widPx;
                                    var60 = var249 >= var296 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var60 = false;
                                }
                                if (var60) {
                                    if (hitArea2.relativeTo == null) {
                                        var308 = hitArea2.y;
                                    } else {
                                        relativeTo10 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo11 = hitArea2.relativeTo;
                                            cy6 = relativeTo11.cy;
                                            cy7 = relativeTo11.cy;
                                            yr4 = relativeTo11.yr;
                                            var324 = (cy7 + relativeTo11.yr) * 24.0;
                                            relativeTo12 = hitArea2.relativeTo;
                                            var308 = var324 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo13 = hitArea2.relativeTo;
                                            cy8 = relativeTo13.cy;
                                            cy9 = relativeTo13.cy;
                                            yr5 = relativeTo13.yr;
                                            var337 = (cy9 + relativeTo13.yr) * 24.0;
                                            hei3 = relativeTo13.hei;
                                            var308 = var337 - relativeTo13.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var348 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei3 = e1.hei;
                                    var352 = var348 - e1.hei * 0.5;
                                    e1Hei4 = e1.hei;
                                    var356 = var352 + e1.hei * 0.5;
                                    widPx5 = hitArea2.widPx;
                                    var186 = var308 < var356 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var186 = false;
                                }
                            } else {
                                if (hitArea2.relativeTo == null) {
                                    var370 = hitArea2.x;
                                } else {
                                    relativeTo14 = hitArea2.relativeTo;
                                    cx6 = relativeTo14.cx;
                                    cx7 = relativeTo14.cx;
                                    xr4 = relativeTo14.xr;
                                    var377 = (cx7 + relativeTo14.xr) * 24.0;
                                    relativeTo15 = hitArea2.relativeTo;
                                    var370 = var377 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var388 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var390 = var388 - e1.radius;
                                widPx6 = hitArea2.widPx;
                                if (var370 >= var390 - hitArea2.widPx * 0.5) {
                                    if (hitArea2.relativeTo == null) {
                                        var396 = hitArea2.x;
                                    } else {
                                        relativeTo16 = hitArea2.relativeTo;
                                        cx8 = relativeTo16.cx;
                                        cx9 = relativeTo16.cx;
                                        xr5 = relativeTo16.xr;
                                        var403 = (cx9 + relativeTo16.xr) * 24.0;
                                        relativeTo17 = hitArea2.relativeTo;
                                        var396 = var403 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var414 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var416 = var414 + e1.radius;
                                    widPx7 = hitArea2.widPx;
                                    var421 = var396 < var416 + hitArea2.widPx * 0.5;
                                } else {
                                    var421 = false;
                                }
                                if (var421) {
                                    if (hitArea2.relativeTo == null) {
                                        var423 = hitArea2.y;
                                    } else {
                                        relativeTo18 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = hitArea2.relativeTo;
                                            cy10 = relativeTo19.cy;
                                            cy11 = relativeTo19.cy;
                                            yr6 = relativeTo19.yr;
                                            var439 = (cy11 + relativeTo19.yr) * 24.0;
                                            relativeTo20 = hitArea2.relativeTo;
                                            var423 = var439 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo21 = hitArea2.relativeTo;
                                            cy12 = relativeTo21.cy;
                                            cy13 = relativeTo21.cy;
                                            yr7 = relativeTo21.yr;
                                            var452 = (cy13 + relativeTo21.yr) * 24.0;
                                            hei4 = relativeTo21.hei;
                                            var423 = var452 - relativeTo21.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var463 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei5 = e1.hei;
                                    var467 = var463 - e1.hei * 0.5;
                                    e1Hei6 = e1.hei;
                                    var471 = var467 - e1.hei * 0.5;
                                    heiPx2 = hitArea2.heiPx;
                                    var476 = var423 >= var471 - hitArea2.heiPx * 0.5;
                                } else {
                                    var476 = false;
                                }
                                if (var476) {
                                    if (hitArea2.relativeTo == null) {
                                        var478 = hitArea2.y;
                                    } else {
                                        relativeTo22 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo23 = hitArea2.relativeTo;
                                            cy14 = relativeTo23.cy;
                                            cy15 = relativeTo23.cy;
                                            yr8 = relativeTo23.yr;
                                            var494 = (cy15 + relativeTo23.yr) * 24.0;
                                            relativeTo24 = hitArea2.relativeTo;
                                            var478 = var494 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo25 = hitArea2.relativeTo;
                                            cy16 = relativeTo25.cy;
                                            cy17 = relativeTo25.cy;
                                            yr9 = relativeTo25.yr;
                                            var507 = (cy17 + relativeTo25.yr) * 24.0;
                                            hei5 = relativeTo25.hei;
                                            var478 = var507 - relativeTo25.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var518 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei7 = e1.hei;
                                    var522 = var518 - e1.hei * 0.5;
                                    e1Hei8 = e1.hei;
                                    var526 = var522 + e1.hei * 0.5;
                                    heiPx3 = hitArea2.heiPx;
                                    var186 = var478 < var526 + hitArea2.heiPx * 0.5;
                                } else {
                                    var186 = false;
                                }
                            }
                        } else {
                            if (hitArea2.isCircle) {
                                if (hitArea2.relativeTo == null) {
                                    var536 = hitArea2.x;
                                } else {
                                    relativeTo26 = hitArea2.relativeTo;
                                    cx10 = relativeTo26.cx;
                                    cx11 = relativeTo26.cx;
                                    xr6 = relativeTo26.xr;
                                    var541 = cx11 + relativeTo26.xr;
                                    relativeTo27 = hitArea2.relativeTo;
                                    var536 = var541 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                if (hitArea2.relativeTo == null) {
                                    var552 = hitArea2.y;
                                } else {
                                    relativeTo28 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        relativeTo29 = hitArea2.relativeTo;
                                        cy18 = relativeTo29.cy;
                                        cy19 = relativeTo29.cy;
                                        yr10 = relativeTo29.yr;
                                        var566 = cy19 + relativeTo29.yr;
                                        relativeTo30 = hitArea2.relativeTo;
                                        var552 = var566 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        relativeTo31 = hitArea2.relativeTo;
                                        cy20 = relativeTo31.cy;
                                        cy21 = relativeTo31.cy;
                                        yr11 = relativeTo31.yr;
                                        var580 = cy21 + relativeTo31.yr;
                                        hei6 = relativeTo31.hei;
                                        var552 = var580 * 24.0 - relativeTo31.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var594 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var600 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei9 = e1.hei;
                                var604 = var600 - e1.hei * 0.5;
                                widPx8 = hitArea2.widPx;
                                var617 = hitArea2.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var619 = var617 + e1.radius;
                                widPx9 = hitArea2.widPx;
                                var621 = hitArea2.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                var186 = (var536 - var594) * (var536 - var594) + (var552 - var604) * (var552 - var604) <= var619 * (var621 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (hitArea2.relativeTo == null) {
                                    var632 = hitArea2.x;
                                } else {
                                    relativeTo32 = hitArea2.relativeTo;
                                    cx12 = relativeTo32.cx;
                                    cx13 = relativeTo32.cx;
                                    xr7 = relativeTo32.xr;
                                    var637 = cx13 + relativeTo32.xr;
                                    relativeTo33 = hitArea2.relativeTo;
                                    var632 = var637 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                e1Cx11 = e1.cx;
                                e1Cx12 = e1.cx;
                                e1Xr6 = e1.xr;
                                var651 = (e1Cx12 + e1.xr) * 24.0;
                                widPx10 = hitArea2.widPx;
                                var655 = var632 - hitArea2.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var651 >= var655 - e1.radius * 0.75) {
                                    if (hitArea2.relativeTo == null) {
                                        var662 = hitArea2.x;
                                    } else {
                                        relativeTo34 = hitArea2.relativeTo;
                                        cx14 = relativeTo34.cx;
                                        cx15 = relativeTo34.cx;
                                        xr8 = relativeTo34.xr;
                                        var667 = cx15 + relativeTo34.xr;
                                        relativeTo35 = hitArea2.relativeTo;
                                        var662 = var667 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    e1Cx13 = e1.cx;
                                    e1Cx14 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var679 = e1Cx14 + e1.xr;
                                    widPx11 = hitArea2.widPx;
                                    var685 = var662 + hitArea2.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var690 = var679 * 24.0 < var685 + e1.radius * 0.75;
                                } else {
                                    var690 = false;
                                }
                                if (var690) {
                                    if (hitArea2.relativeTo == null) {
                                        var693 = hitArea2.y;
                                    } else {
                                        relativeTo36 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo37 = hitArea2.relativeTo;
                                            cy22 = relativeTo37.cy;
                                            cy23 = relativeTo37.cy;
                                            yr12 = relativeTo37.yr;
                                            var707 = cy23 + relativeTo37.yr;
                                            relativeTo38 = hitArea2.relativeTo;
                                            var693 = var707 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo39 = hitArea2.relativeTo;
                                            cy24 = relativeTo39.cy;
                                            cy25 = relativeTo39.cy;
                                            yr13 = relativeTo39.yr;
                                            var721 = cy25 + relativeTo39.yr;
                                            hei7 = relativeTo39.hei;
                                            var693 = var721 * 24.0 - relativeTo39.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var735 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei10 = e1.hei;
                                    var739 = var735 - e1.hei * 0.5;
                                    heiPx4 = hitArea2.heiPx;
                                    var743 = var693 - hitArea2.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var748 = var739 >= var743 - e1.radius * 0.75;
                                } else {
                                    var748 = false;
                                }
                                if (var748) {
                                    if (hitArea2.relativeTo == null) {
                                        var751 = hitArea2.y;
                                    } else {
                                        relativeTo40 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            relativeTo41 = hitArea2.relativeTo;
                                            cy26 = relativeTo41.cy;
                                            cy27 = relativeTo41.cy;
                                            yr14 = relativeTo41.yr;
                                            var765 = cy27 + relativeTo41.yr;
                                            relativeTo42 = hitArea2.relativeTo;
                                            var751 = var765 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            relativeTo43 = hitArea2.relativeTo;
                                            cy28 = relativeTo43.cy;
                                            cy29 = relativeTo43.cy;
                                            yr15 = relativeTo43.yr;
                                            var779 = cy29 + relativeTo43.yr;
                                            hei8 = relativeTo43.hei;
                                            var751 = var779 * 24.0 - relativeTo43.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var793 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var797 = var793 - e1.hei * 0.5;
                                    heiPx5 = hitArea2.heiPx;
                                    var801 = var751 + hitArea2.heiPx * 0.5;
                                    e1Radius10 = e1.radius;
                                    var186 = var797 < var801 + e1.radius * 0.75;
                                } else {
                                    var186 = false;
                                }
                            }
                        }
                    } else {
                        var186 = false;
                    }
                } else {
                    var186 = false;
                }
                if (var186 && !e1.cd.fastCheck.exists(1478492160)) {
                    owner5 = this.owner;
                    is2 = Std.is(e1, en.inter.Door);
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var833 = false;
                    } else {
                        if (owner5._level == null) {
                            var67 = null;
                        } else {
                            var67 = owner5._level.map;
                        }
                        e1Cx15 = e1.cx;
                        e1Cy15 = e1.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < var67.wid && e1Cy15 >= 0 && e1Cy15 < var67.hei) {
                            wid2 = var67.wid;
                            var833 = var67.collisions[e1Cx15 + e1Cy15 * var67.wid] & 1 != 0;
                        } else {
                            var833 = true;
                        }
                    }
                    if (var833) {
                        e1Cx16 = e1.cx;
                        var836 = e1.cx - 1;
                        e1Cy16 = e1.cy;
                        var847 = owner5.sightCheckCase(var836, e1.cy, false, null) || owner5.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        cx16 = owner5.cx;
                        cx17 = owner5.cx;
                        xr9 = owner5.xr;
                        var856 = Std.int((cx17 + owner5.xr) * 24.0 / 24.0);
                        cy30 = owner5.cy;
                        cy31 = owner5.cy;
                        yr16 = owner5.yr;
                        var862 = (cy31 + owner5.yr) * 24.0;
                        hei9 = owner5.hei;
                        var869 = Std.int((var862 - owner5.hei * 0.5) / 24.0);
                        e1Cx17 = e1.cx;
                        e1Cx18 = e1.cx;
                        e1Xr8 = e1.xr;
                        var878 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                        e1Cy17 = e1.cy;
                        e1Cy18 = e1.cy;
                        e1Yr8 = e1.yr;
                        var884 = (e1Cy18 + e1.yr) * 24.0;
                        e1Hei12 = e1.hei;
                        var891 = Std.int((var884 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var892 = var856;
                            var76 = var869;
                            var77 = var878;
                            var78 = var891;
                            if (owner5._level == null) {
                                var894 = null;
                            } else {
                                var894 = owner5._level.map;
                            }
                            if (var856 >= 0 && var856 < var894.wid && var869 >= 0 && var869 < var894.hei) {
                                if (var856 >= 0 && var856 < var894.wid && var869 >= 0 && var869 < var894.hei) {
                                    wid3 = var894.wid;
                                    var913 = var894.collisions[var856 + var869 * var894.wid] & 1 != 0;
                                } else {
                                    var913 = true;
                                }
                                if (var913) {
                                    wid5 = var894.wid;
                                    if (var894.collisions[var856 + var869 * var894.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner5._level == null) {
                                                var70 = null;
                                            } else {
                                                var70 = owner5._level.map;
                                            }
                                            if (var856 >= 0 && var856 < var70.wid && var869 >= 0 && var869 < var70.hei) {
                                                var932 = var70.collisions;
                                                var933 = var70.wid;
                                                var935 = var856 + var869 * var933;
                                                var937 = var932[var935];
                                                if (var937 & 8 != 0) {
                                                    if (var856 < 0 || var856 >= var70.wid || var869 + 1 < 0 || var869 + 1 >= var70.hei || var70.collisions[var856 + (var869 + 1) * var70.wid] & 1 != 0) {
                                                        var84 = var856 >= 0 && var856 < var70.wid && var869 - 1 >= 0 && var869 - 1 < var70.hei && var70.collisions[var856 + (var869 - 1) * var70.wid] & 512 != 0;
                                                    } else {
                                                        var84 = true;
                                                    }
                                                } else {
                                                    var84 = false;
                                                }
                                            } else {
                                                var84 = false;
                                            }
                                        } else {
                                            var84 = false;
                                        }
                                    } else {
                                        var84 = true;
                                    }
                                } else {
                                    var84 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner5._level == null) {
                                        var70 = null;
                                    } else {
                                        var70 = owner5._level.map;
                                    }
                                    if (var856 >= 0 && var856 < var70.wid && var869 >= 0 && var869 < var70.hei) {
                                        var932 = var70.collisions;
                                        var933 = var70.wid;
                                        var935 = var856 + var869 * var933;
                                        var937 = var932[var935];
                                        if (var937 & 8 != 0) {
                                            if (var856 < 0 || var856 >= var70.wid || var869 + 1 < 0 || var869 + 1 >= var70.hei || var70.collisions[var856 + (var869 + 1) * var70.wid] & 1 != 0) {
                                                var84 = var856 >= 0 && var856 < var70.wid && var869 - 1 >= 0 && var869 - 1 < var70.hei && var70.collisions[var856 + (var869 - 1) * var70.wid] & 512 != 0;
                                            } else {
                                                var84 = true;
                                            }
                                        } else {
                                            var84 = false;
                                        }
                                    } else {
                                        var84 = false;
                                    }
                                } else {
                                    var84 = false;
                                }
                            }
                            if (!var84) {
                                if (owner5._level == null) {
                                    var980 = null;
                                } else {
                                    var980 = owner5._level.map;
                                }
                                var982 = cast(null, Int);
                                wid6 = var980.wid;
                                var985 = var856 + var869 * var980.wid;
                                if (var985 >= var980.fastSpots.length) {
                                    var86 = false;
                                } else {
                                    fastSpots2 = cast var980.fastSpots;
                                    var87 = var980.fastSpots[var985];
                                    if (var87 != null) {
                                        if (var982 > 31) {
                                            var993 = var87.high;
                                        } else {
                                            var993 = var87.low;
                                        }
                                        var86 = var993 & 1 << var982 != 0;
                                    } else {
                                        var86 = false;
                                    }
                                }
                            } else {
                                var86 = true;
                            }
                            if (var86) {
                                if (owner5._level == null) {
                                    var999 = null;
                                } else {
                                    var999 = owner5._level.map;
                                }
                                if (var878 >= 0 && var878 < var999.wid && var891 >= 0 && var891 < var999.hei) {
                                    if (var878 >= 0 && var878 < var999.wid && var891 >= 0 && var891 < var999.hei) {
                                        wid7 = var999.wid;
                                        var1021 = var999.collisions[var878 + var891 * var999.wid] & 1 != 0;
                                    } else {
                                        var1021 = true;
                                    }
                                    if (var1021) {
                                        wid8 = var999.wid;
                                        if (var999.collisions[var878 + var891 * var999.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var82 = null;
                                                } else {
                                                    var82 = owner5._level.map;
                                                }
                                                if (var878 >= 0 && var878 < var82.wid && var891 >= 0 && var891 < var82.hei) {
                                                    var1040 = var82.collisions;
                                                    var1041 = var82.wid;
                                                    var1043 = var878 + var891 * var1041;
                                                    var1045 = var1040[var1043];
                                                    if (var1045 & 8 != 0) {
                                                        if (var878 < 0 || var878 >= var82.wid || var891 + 1 < 0 || var891 + 1 >= var82.hei || var82.collisions[var878 + (var891 + 1) * var82.wid] & 1 != 0) {
                                                            var88 = var878 >= 0 && var878 < var82.wid && var891 - 1 >= 0 && var891 - 1 < var82.hei && var82.collisions[var878 + (var891 - 1) * var82.wid] & 512 != 0;
                                                        } else {
                                                            var88 = true;
                                                        }
                                                    } else {
                                                        var88 = false;
                                                    }
                                                } else {
                                                    var88 = false;
                                                }
                                            } else {
                                                var88 = false;
                                            }
                                        } else {
                                            var88 = true;
                                        }
                                    } else {
                                        var88 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner5._level == null) {
                                            var82 = null;
                                        } else {
                                            var82 = owner5._level.map;
                                        }
                                        if (var878 >= 0 && var878 < var82.wid && var891 >= 0 && var891 < var82.hei) {
                                            var1040 = var82.collisions;
                                            var1041 = var82.wid;
                                            var1043 = var878 + var891 * var1041;
                                            var1045 = var1040[var1043];
                                            if (var1045 & 8 != 0) {
                                                if (var878 < 0 || var878 >= var82.wid || var891 + 1 < 0 || var891 + 1 >= var82.hei || var82.collisions[var878 + (var891 + 1) * var82.wid] & 1 != 0) {
                                                    var88 = var878 >= 0 && var878 < var82.wid && var891 - 1 >= 0 && var891 - 1 < var82.hei && var82.collisions[var878 + (var891 - 1) * var82.wid] & 512 != 0;
                                                } else {
                                                    var88 = true;
                                                }
                                            } else {
                                                var88 = false;
                                            }
                                        } else {
                                            var88 = false;
                                        }
                                    } else {
                                        var88 = false;
                                    }
                                }
                                if (!var88) {
                                    if (owner5._level == null) {
                                        var1090 = null;
                                    } else {
                                        var1090 = owner5._level.map;
                                    }
                                    var1092 = cast(null, Int);
                                    wid9 = var1090.wid;
                                    var1095 = var878 + var891 * var1090.wid;
                                    if (var1095 >= var1090.fastSpots.length) {
                                        var89 = false;
                                    } else {
                                        fastSpots3 = cast var1090.fastSpots;
                                        var1100 = var1090.fastSpots[var1095];
                                        if (var1100 != null) {
                                            if (var1092 > 31) {
                                                var1104 = var1100.high;
                                            } else {
                                                var1104 = var1100.low;
                                            }
                                            var89 = var1104 & 1 << var1092 != 0;
                                        } else {
                                            var89 = false;
                                        }
                                    }
                                } else {
                                    var89 = true;
                                }
                                var1109 = !var89;
                            } else {
                                var1109 = true;
                            }
                            if (var1109) {
                                var847 = false;
                            } else {
                                var1112 = var891 - var869;
                                var1113 = var878 - var856;
                                var1115 = (var1112 < 0 ? -var1112 : var1112);
                                var1117 = (var1113 < 0 ? -var1113 : var1113);
                                var1118 = var1115 > var1117;
                                if (var1115 > var1117) {
                                    var892 = var869;
                                    var76 = var856;
                                    var77 = var891;
                                    var78 = var878;
                                }
                                if (var77 < var892) {
                                    var1119 = var892;
                                    var892 = var77;
                                    var77 = var1119;
                                    var1120 = var76;
                                    var76 = var78;
                                    var78 = var1120;
                                }
                                var1121 = var77 - var892;
                                var1122 = var78 - var76;
                                var1124 = Math.floor((var78 - var76 < 0 ? -var1122 : var1122));
                                var1128 = Math.floor(var1121 / 2.0);
                                var93 = var76;
                                var94 = (var76 < var78 ? 1 : -1);
                                var1129 = true;
                                if (var1118) {
                                    var96 = var77 + 1;
                                    for (var1130 in var892...var96) {
                                        if (owner5._level == null) {
                                            var1132 = null;
                                        } else {
                                            var1132 = owner5._level.map;
                                        }
                                        if (var93 >= 0 && var93 < var1132.wid && var1130 >= 0 && var1130 < var1132.hei) {
                                            if (var93 >= 0 && var93 < var1132.wid && var1130 >= 0 && var1130 < var1132.hei) {
                                                wid4 = var1132.wid;
                                                var1151 = var1132.collisions[var93 + var1130 * var1132.wid] & 1 != 0;
                                            } else {
                                                var1151 = true;
                                            }
                                            if (var1151) {
                                                wid10 = var1132.wid;
                                                if (var1132.collisions[var93 + var1130 * var1132.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner5._level == null) {
                                                            var1165 = null;
                                                        } else {
                                                            var1165 = owner5._level.map;
                                                        }
                                                        if (var93 >= 0 && var93 < var1165.wid && var1130 >= 0 && var1130 < var1165.hei) {
                                                            var1171 = var1165.collisions;
                                                            var1172 = var1165.wid;
                                                            var1174 = var93 + var1130 * var1172;
                                                            var1176 = var1171[var1174];
                                                            if (var1176 & 8 != 0) {
                                                                if (var93 < 0 || var93 >= var1165.wid || var1130 + 1 < 0 || var1130 + 1 >= var1165.hei || var1165.collisions[var93 + (var1130 + 1) * var1165.wid] & 1 != 0) {
                                                                    var102 = var93 >= 0 && var93 < var1165.wid && var1130 - 1 >= 0 && var1130 - 1 < var1165.hei && var1165.collisions[var93 + (var1130 - 1) * var1165.wid] & 512 != 0;
                                                                } else {
                                                                    var102 = true;
                                                                }
                                                            } else {
                                                                var102 = false;
                                                            }
                                                        } else {
                                                            var102 = false;
                                                        }
                                                    } else {
                                                        var102 = false;
                                                    }
                                                } else {
                                                    var102 = true;
                                                }
                                            } else {
                                                var102 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var1165 = null;
                                                } else {
                                                    var1165 = owner5._level.map;
                                                }
                                                if (var93 >= 0 && var93 < var1165.wid && var1130 >= 0 && var1130 < var1165.hei) {
                                                    var1171 = var1165.collisions;
                                                    var1172 = var1165.wid;
                                                    var1174 = var93 + var1130 * var1172;
                                                    var1176 = var1171[var1174];
                                                    if (var1176 & 8 != 0) {
                                                        if (var93 < 0 || var93 >= var1165.wid || var1130 + 1 < 0 || var1130 + 1 >= var1165.hei || var1165.collisions[var93 + (var1130 + 1) * var1165.wid] & 1 != 0) {
                                                            var102 = var93 >= 0 && var93 < var1165.wid && var1130 - 1 >= 0 && var1130 - 1 < var1165.hei && var1165.collisions[var93 + (var1130 - 1) * var1165.wid] & 512 != 0;
                                                        } else {
                                                            var102 = true;
                                                        }
                                                    } else {
                                                        var102 = false;
                                                    }
                                                } else {
                                                    var102 = false;
                                                }
                                            } else {
                                                var102 = false;
                                            }
                                        }
                                        if (!var102) {
                                            if (owner5._level == null) {
                                                var1219 = null;
                                            } else {
                                                var1219 = owner5._level.map;
                                            }
                                            var1221 = cast(null, Int);
                                            wid11 = var1219.wid;
                                            var1224 = var93 + var1130 * var1219.wid;
                                            if (var1224 >= var1219.fastSpots.length) {
                                                var104 = false;
                                            } else {
                                                fastSpots4 = cast var1219.fastSpots;
                                                var1229 = var1219.fastSpots[var1224];
                                                if (var1229 != null) {
                                                    if (var1221 > 31) {
                                                        var1233 = var1229.high;
                                                    } else {
                                                        var1233 = var1229.low;
                                                    }
                                                    var104 = var1233 & 1 << var1221 != 0;
                                                } else {
                                                    var104 = false;
                                                }
                                            }
                                        } else {
                                            var104 = true;
                                        }
                                        if (!var104) {
                                            var1129 = false;
                                            break;
                                        }
                                        var1239 = var1128 - var1124;
                                        var1128 = var1239;
                                        if (var1239 < 0) {
                                            var93 += var94;
                                            var1128 += var1121;
                                        }
                                    }
                                } else {
                                    var1245 = var77 + 1;
                                    for (var1246 in var892...var1245) {
                                        if (owner5._level == null) {
                                            var1248 = null;
                                        } else {
                                            var1248 = owner5._level.map;
                                        }
                                        if (var1246 >= 0 && var1246 < var1248.wid && var93 >= 0 && var93 < var1248.hei) {
                                            if (var1246 >= 0 && var1246 < var1248.wid && var93 >= 0 && var93 < var1248.hei) {
                                                wid12 = var1248.wid;
                                                var1270 = var1248.collisions[var1246 + var93 * var1248.wid] & 1 != 0;
                                            } else {
                                                var1270 = true;
                                            }
                                            if (var1270) {
                                                wid13 = var1248.wid;
                                                if (var1248.collisions[var1246 + var93 * var1248.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner5._level == null) {
                                                            var1284 = null;
                                                        } else {
                                                            var1284 = owner5._level.map;
                                                        }
                                                        if (var1246 >= 0 && var1246 < var1284.wid && var93 >= 0 && var93 < var1284.hei) {
                                                            var1290 = var1284.collisions;
                                                            var1291 = var1284.wid;
                                                            var1293 = var1246 + var93 * var1291;
                                                            var1295 = var1290[var1293];
                                                            if (var1295 & 8 != 0) {
                                                                if (var1246 < 0 || var1246 >= var1284.wid || var93 + 1 < 0 || var93 + 1 >= var1284.hei || var1284.collisions[var1246 + (var93 + 1) * var1284.wid] & 1 != 0) {
                                                                    var1339 = var1246 >= 0 && var1246 < var1284.wid && var93 - 1 >= 0 && var93 - 1 < var1284.hei && var1284.collisions[var1246 + (var93 - 1) * var1284.wid] & 512 != 0;
                                                                } else {
                                                                    var1339 = true;
                                                                }
                                                            } else {
                                                                var1339 = false;
                                                            }
                                                        } else {
                                                            var1339 = false;
                                                        }
                                                    } else {
                                                        var1339 = false;
                                                    }
                                                } else {
                                                    var1339 = true;
                                                }
                                            } else {
                                                var1339 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var1284 = null;
                                                } else {
                                                    var1284 = owner5._level.map;
                                                }
                                                if (var1246 >= 0 && var1246 < var1284.wid && var93 >= 0 && var93 < var1284.hei) {
                                                    var1290 = var1284.collisions;
                                                    var1291 = var1284.wid;
                                                    var1293 = var1246 + var93 * var1291;
                                                    var1295 = var1290[var1293];
                                                    if (var1295 & 8 != 0) {
                                                        if (var1246 < 0 || var1246 >= var1284.wid || var93 + 1 < 0 || var93 + 1 >= var1284.hei || var1284.collisions[var1246 + (var93 + 1) * var1284.wid] & 1 != 0) {
                                                            var1339 = var1246 >= 0 && var1246 < var1284.wid && var93 - 1 >= 0 && var93 - 1 < var1284.hei && var1284.collisions[var1246 + (var93 - 1) * var1284.wid] & 512 != 0;
                                                        } else {
                                                            var1339 = true;
                                                        }
                                                    } else {
                                                        var1339 = false;
                                                    }
                                                } else {
                                                    var1339 = false;
                                                }
                                            } else {
                                                var1339 = false;
                                            }
                                        }
                                        if (!var1339) {
                                            if (owner5._level == null) {
                                                var1341 = null;
                                            } else {
                                                var1341 = owner5._level.map;
                                            }
                                            var1343 = cast(null, Int);
                                            wid14 = var1341.wid;
                                            var1346 = var1246 + var93 * var1341.wid;
                                            if (var1346 >= var1341.fastSpots.length) {
                                                var1349 = false;
                                            } else {
                                                fastSpots5 = cast var1341.fastSpots;
                                                var1352 = var1341.fastSpots[var1346];
                                                if (var1352 != null) {
                                                    if (var1343 > 31) {
                                                        var1356 = var1352.high;
                                                    } else {
                                                        var1356 = var1352.low;
                                                    }
                                                    var1349 = var1356 & 1 << var1343 != 0;
                                                } else {
                                                    var1349 = false;
                                                }
                                            }
                                        } else {
                                            var1349 = true;
                                        }
                                        if (!var1349) {
                                            var1129 = false;
                                            break;
                                        }
                                        var1362 = var1128 - var1124;
                                        var1128 = var1362;
                                        if (var1362 < 0) {
                                            var93 += var94;
                                            var1128 += var1121;
                                        }
                                    }
                                }
                                var847 = var1129;
                            }
                        } else {
                            var1366 = var856;
                            var1367 = var869;
                            var1368 = var878;
                            var1369 = var891;
                            if (false) {
                                var105 = owner5.isPositionEmptyWithoutOneWay;
                            } else {
                                var105 = owner5.isPositionEmpty;
                            }
                            if (var105(var856, var869) && var105(var878, var891)) {
                                var1373 = var891 - var869;
                                var1374 = var878 - var856;
                                var1376 = (var1373 < 0 ? -var1373 : var1373);
                                var1378 = (var1374 < 0 ? -var1374 : var1374);
                                var1379 = var1376 > var1378;
                                if (var1376 > var1378) {
                                    var1366 = var869;
                                    var1367 = var856;
                                    var1368 = var891;
                                    var1369 = var878;
                                }
                                if (var1368 < var1366) {
                                    var1380 = var1366;
                                    var1366 = var1368;
                                    var1368 = var1380;
                                    var1381 = var1367;
                                    var1367 = var1369;
                                    var1369 = var1381;
                                }
                                var1382 = var1368 - var1366;
                                var1383 = var1369 - var1367;
                                var1387 = Math.floor((var1369 - var1367 < 0 ? -var1383 : var1383));
                                var1391 = Math.floor(var1382 / 2.0);
                                var1392 = var1367;
                                var1393 = (var1367 < var1369 ? 1 : -1);
                                var1394 = true;
                                if (var1379) {
                                    var1397 = var1368 + 1;
                                    for (var1398 in var1366...var1397) {
                                        var1399 = var105(var1392, var1398);
                                        if (!var1399) {
                                            var1394 = false;
                                            break;
                                        }
                                        var1401 = var1391 - var1387;
                                        var1391 = var1401;
                                        if (var1401 < 0) {
                                            var1392 += var1393;
                                            var1391 += var1382;
                                        }
                                    }
                                } else {
                                    var1407 = var1368 + 1;
                                    for (var1408 in var1366...var1407) {
                                        var1409 = var105(var1408, var1392);
                                        if (!var1409) {
                                            var1394 = false;
                                            break;
                                        }
                                        var1411 = var1391 - var1387;
                                        var1391 = var1411;
                                        if (var1411 < 0) {
                                            var1392 += var1393;
                                            var1391 += var1382;
                                        }
                                    }
                                }
                                var847 = var1394;
                            } else {
                                var847 = false;
                            }
                        }
                    }
                } else {
                    var847 = false;
                }
                if (var847) {
                    lastHit = e1;
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    infProps = inf.props;
                    propsDps = inf.props.dps;
                    if (propsDps == null) {
                        var1420 = 0.0;
                    } else {
                        typeof2 = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var1420 = cast(propsDps, Float);
                            case TBool:
                                var1420 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var112):
                                if (var112 != hl.types.ArrayBase) {
                                    if (var112 != String) {
                                        var1420 = 0.0;
                                    } else {
                                        if (propsDps == null) {
                                            var1540 = null;
                                        } else {
                                            var1540 = Std.string(propsDps);
                                        }
                                        var1420 = cast(Std.parseInt("0x" + var1540.substr(1, 999)), Int);
                                    }
                                } else {
                                    var115 = propsDps;
                                    if (var115.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var1439 = var115[0];
                                            if (null == null) {
                                                var1448 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                seed2 = null.seed;
                                                var1453 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1453;
                                                var1448 = 0.9 + ((Std.int(var1453) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var1466 = var1439 * var1448;
                                            typeof3 = Type.typeof(var115[0]);
                                            var117 = Type.ValueType.TInt;
                                            if (typeof3 == var117) {
                                                var1479 = Std.int((var1466 > 0.0 ? var1466 + 0.5 : (var1466 < 0.0 ? var1466 - 0.5 : 0.0)));
                                            } else {
                                                var1479 = var1466;
                                            }
                                            var1420 = var1479;
                                        } else {
                                            var1420 = var115[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1420 = (var115[0] + var115[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var1497 = var115[0];
                                                var1420 = var1497 + Math.random() * (var115[1] - var1497);
                                            } else {
                                                var1513 = var115[0];
                                                seed3 = null.seed;
                                                var1521 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1521;
                                                var1420 = var1513 + ((Std.int(var1521) & 1073741823) : Int) % 10007 / 10007.0 * (var115[1] - var1513);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1420 = 0.0;
                        }
                    }
                    infProps2 = inf.props;
                    a.overrideBaseDamage(var1420 * cast(inf.props.tick, Float));
                    a.removeTag(1);
                    a.addTag(14);
                    a.addTag(12);
                    var118 = DamageType.Electricity;
                    a.dmgType = var118;
                    curSkillInf = super.get_curSkillInf();
                    breachBonus2 = curSkillInf.breachBonus;
                    a.breachBonus = curSkillInf.breachBonus;
                    tool.atk.AttackUtils.hit(a, lastHit);
                    lastHitCd2 = lastHit.cd;
                    infProps3 = inf.props;
                    propsTick = cast(inf.props.tick, Float);
                    lastHitCd = lastHit.cd;
                    var1567 = Math.ffloor(propsTick * lastHit.cd.baseFps * 1000.0);
                    var1569 = var1567 / 1000.0;
                    fastCheck2 = lastHitCd2.fastCheck;
                    get3 = lastHitCd2.fastCheck.get(1478492160);
                    var1573 = get3;
                    if (var1573 != null && var1569 < var1573.frames && false) {
                        continue;
                    }
                    if (var1569 <= 0.0 && var1573 != null) {
                        if (var1573 != null) {
                            cdList2 = cast lastHitCd2.cdList;
                            lastHitCd2.cdList.remove(var1573);
                            var1573.frames = 0.0;
                            lastHitCd2.fastCheck.remove(var1573.k);
                        }
                    } else {
                        if (var1573 != null) {
                            var1573.frames = var1569;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(1478492160, var1569);
                            fastCheck3 = lastHitCd2.fastCheck;
                            lastHitCd2.fastCheck.set(1478492160, cdInst2);
                            lastHitCd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
            var dist: Float = 1.0;
            while (true) {
                infProps4 = inf.props;
                if (dist < cast(inf.props.width, Float)) {
                    owner6 = this.owner;
                    map2 = this.owner._level.map;
                    owner7 = this.owner;
                    ownerCx = this.owner.cx;
                    owner8 = this.owner;
                    var1602 = ownerCx + this.owner.dir * Std.int(dist);
                    owner9 = this.owner;
                    var1606 = this.owner.cy - 1;
                    if (var1602 >= 0 && var1602 < map2.wid && var1606 >= 0 && var1606 < map2.hei) {
                        wid15 = map2.wid;
                        var1623 = map2.collisions[var1602 + var1606 * map2.wid] & 1 != 0;
                    } else {
                        var1623 = true;
                    }
                    var1624 = !var1623;
                } else {
                    var1624 = false;
                }
                if (!var1624) {
                    break;
                }
                dist += 1.0;
            }
            if ((this.hitIdx : Int) % 2 == 0) {
                dist -= 0.5 + Math.random();
            }
            dist = (dist > 1.0 ? dist : 1.0);
            var var1637: pr.Level = this.owner._level;
            var owner10: en.Hero = this.owner;
            var var1642: Float = owner10.cx + owner10.xr;
            var owner11: en.Hero = this.owner;
            var var1655: Float = (owner11.cy + owner11.yr) * 24.0 - owner11.hei * 0.5;
            var owner2: en.Hero = this.owner;
            var var1659: Float = owner2.cx + owner2.xr;
            var ownerDir: Int = this.owner.dir;
            var var1667: Float = 10.0 + Math.random() * 10.0;
            var owner12: en.Hero = this.owner;
            var1637.addTickLineAreaAffectS(var1642 * 24.0, var1655, var1659 * 24.0 + ownerDir * (24.0 * dist - var1667), (owner12.cy + owner12.yr) * 24.0 - owner12.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 93, cast(inf.props.aoeDuration, Float), cast(inf.props.dotDps, Float));
            if (lastHit == null) {
                fx2 = this.owner._level.fx;
                owner13 = this.owner;
                var1705 = owner13.cx + owner13.xr;
                ownerDir2 = this.owner.dir;
                var1713 = 13.0 + Math.random() * 2.0;
                owner14 = this.owner;
                var1724 = (owner14.cy + owner14.yr) * 24.0 - owner14.hei * 0.5;
                if (pr.Game.ME == null) {
                    var1727 = 0.0;
                } else {
                    var1727 = pr.Game.ME.ftime;
                }
                var1737 = var1724 + Math.cos(var1727 * cast(inf.props.speed, Float)) * 6.0;
                var1749 = var1737 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                owner3 = this.owner;
                var1753 = owner3.cx + owner3.xr;
                ownerDir3 = this.owner.dir;
                var1760 = 10.0 + Math.random() * 25.0;
                owner15 = this.owner;
                var1782 = (owner15.cy + owner15.yr) * 24.0 - owner15.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                if (this.owner != null) {
                    owner16 = this.owner;
                    var1787 = owner16.life > 0 && !owner16.destroyed;
                } else {
                    var1787 = false;
                }
                var1793 = (var1787 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
                if (this.owner != null) {
                    owner17 = this.owner;
                    var1799 = owner17.life > 0 && !owner17.destroyed;
                } else {
                    var1799 = false;
                }
                fx2.shieldLightningBolt(var1705 * 24.0 + ownerDir2 * var1713, var1749, var1753 * 24.0 + ownerDir3 * (24.0 * dist - var1760), var1782, 0.0, var1793, (var1799 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), false);
            } else {
                fx3 = this.owner._level.fx;
                owner18 = this.owner;
                var1821 = owner18.cx + owner18.xr;
                ownerDir4 = this.owner.dir;
                var1830 = 13.0 + Math.random() * 2.0;
                owner19 = this.owner;
                var1841 = (owner19.cy + owner19.yr) * 24.0 - owner19.hei * 0.5;
                if (pr.Game.ME == null) {
                    var1844 = 0.0;
                } else {
                    var1844 = pr.Game.ME.ftime;
                }
                var1854 = var1841 + Math.cos(var1844 * cast(inf.props.speed, Float)) * 6.0;
                var1866 = var1854 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var1884 = (lastHit.cx + lastHit.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
                var1906 = (lastHit.cy + lastHit.yr) * 24.0 - lastHit.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                if (this.owner != null) {
                    owner20 = this.owner;
                    var1912 = owner20.life > 0 && !owner20.destroyed;
                } else {
                    var1912 = false;
                }
                var1918 = (var1912 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
                if (this.owner != null) {
                    owner21 = this.owner;
                    var1924 = owner21.life > 0 && !owner21.destroyed;
                } else {
                    var1924 = false;
                }
                fx3.shieldLightningBolt(var1821 * 24.0 + ownerDir4 * var1830, var1866, var1884, var1906, 0.0, var1918, (var1924 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), true);
            }
            var fx4: Fx = this.owner._level.fx;
            var owner22: en.Hero = this.owner;
            var var1943: Float = owner22.cx + owner22.xr;
            var ownerDir5: Int = this.owner.dir;
            var var1952: Float = 13.0 + Math.random() * 2.0;
            var owner23: en.Hero = this.owner;
            var var1963: Float = (owner23.cy + owner23.yr) * 24.0 - owner23.hei * 0.5;
            if (pr.Game.ME == null) {
                var1967 = 0.0;
            } else {
                var1967 = pr.Game.ME.ftime;
            }
            var var1978: Float = var1963 + Math.cos(2.5 + var1967 * cast(inf.props.speed, Float)) * 6.0;
            var var1990: Float = var1978 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
            var owner24: en.Hero = this.owner;
            var var1995: Float = owner24.cx + owner24.xr;
            var ownerDir6: Int = this.owner.dir;
            var var2004: Float = 10.0 + Math.random() * 25.0;
            var owner25: en.Hero = this.owner;
            var var2027: Float = (owner25.cy + owner25.yr) * 24.0 - owner25.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
            if (this.owner != null) {
                owner26 = this.owner;
                var2033 = owner26.life > 0 && !owner26.destroyed;
            } else {
                var2033 = false;
            }
            var var2039: Int = (var2033 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
            if (this.owner != null) {
                owner27 = this.owner;
                var2045 = owner27.life > 0 && !owner27.destroyed;
            } else {
                var2045 = false;
            }
            fx4.shieldLightningBolt(var1943 * 24.0 + ownerDir5 * var1952, var1990, var1995 * 24.0 + ownerDir6 * (24.0 * dist - var2004), var2027, 0.0, var2039, (var2045 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), lastHit != null);
            this.hitIdx++;
        }
    }

    public override function onShieldReleased(): Void {
        super.onShieldReleased();
        this.isHoldingAndLightning = false;
    }
}
