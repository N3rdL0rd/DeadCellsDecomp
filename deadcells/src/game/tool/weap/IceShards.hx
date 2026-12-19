// This file has been completely decompiled.
package tool.weap;

import en.bu.MiniGrenade;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Cooldown.Weapon;
import en.Active;
class IceShards extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - (this.owner.affects[0].length > 0 ? 24.0 : 33.599999999999994);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        var c: Null<Int> = super.get_curSkillInf().glowColor;
        this.owner._level.viewport.bumpDir(-this.owner.dir, 0.3);
        var n: Null<Int> = super.get_curSkillInf().props.count;
        for (i in 0...cast(n, Int)) {
            var owner4: Entity;
            owner4 = this.owner;
            var createFromHero2: tool.atk.AttackData;
            createFromHero2 = tool.atk.AttackUtils.createFromHero(this.owner, 0, null);
            var item6: tool.InventItem;
            item6 = this.item;
            var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf = super.get_curSkillInf();
            var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props2 = curSkillInf.props;
            var var68: Null<Float>;
            var68 = cast(curSkillInf.props.speed, Float) * (0.8 + 0.4 * i / (cast(n, Int) - 1));
            var curSkillInf2: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf2 = super.get_curSkillInf();
            var props3: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props3 = curSkillInf2.props;
            var var79: Null<Float>;
            var79 = cast(curSkillInf2.props.range, Float) * i / (cast(n, Int) - 1);
            if (var79 == null) {
                var79 = 0.3;
            }
            if (var68 == null) {
                var68 = 1.0;
            }
            var b: MiniGrenade;
            b = new MiniGrenade(owner4, createFromHero2, item6, var68, var79);
            b.init();
            b.shootFromWeapon(this);
            b.tail = en.BulletTail.Line(cast(c, Int), 0.4, null);
            var var88: Null<Float>;
            var88 = cast 2;
            if (var88 == null) {
                var88 = 1.0;
            }
            b.removeAllLights(true);
            var var95: Float;
            var95 = 0.9 + Math.random() * 0.20000000000000007;
            b.createLight(cast(c, Int), 1.2 * cast(var88, Float), 5.0 * var95, 0.35);
            var curSkillInf3: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
            curSkillInf3 = super.get_curSkillInf();
            var props4: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; };
            props4 = curSkillInf3.props;
            var var114: Float;
            var114 = cast(curSkillInf3.props.duration, Float) * i / (cast(n, Int) - 1);
            b.bulletDelayF = (var114 <= 0.0 ? 0.0 : 60.0 * var114);
            b.canHit = function(e: Entity): Bool {
        if (!b.destroyed && e.canBeHitBy(b)) {
            return !e.cd.fastCheck.exists(1509949440);
        }
        return false;
    };
            var shootY: Float;
            b.onExplode = () -> {
        var var13: String;
        var e: tool.Team.TeamIterator;
        var var144: Float;
        var var145: MiniGrenade;
        var cx3: Int;
        var var147: MiniGrenade;
        var xr2: Float;
        var var150: MiniGrenade;
        var cy2: Int;
        var cy3: Float;
        var var153: MiniGrenade;
        var yr2: Float;
        var var157: Float;
        var var158: MiniGrenade;
        var hei2: Float;
        var var161: Float;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var167: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var172: Float;
        var e1Hei: Float;
        var var175: Float;
        var var176: Float;
        var var41: Bool;
        var wid2: Int;
        var var200: Bool;
        var var202: MiniGrenade;
        var var35: Entity;
        var is2: Bool;
        var var53: Bool;
        var var204: MiniGrenade;
        var var45: LevelMap;
        var e1Cx4: Int;
        var e1Cy4: Int;
        var wid3: Int;
        var var224: MiniGrenade;
        var e1Cx5: Int;
        var var227: Int;
        var e1Cy5: Int;
        var sightCheckCase2: Bool;
        var var230: MiniGrenade;
        var e1Cx6: Int;
        var var233: Int;
        var e1Cy6: Int;
        var var238: Bool;
        var var239: Bool;
        var var240: MiniGrenade;
        var cx4: Int;
        var cx5: Float;
        var var243: MiniGrenade;
        var var244: Float;
        var var245: Float;
        var var246: Float;
        var var247: Int;
        var var248: MiniGrenade;
        var cy4: Int;
        var var250: MiniGrenade;
        var yr3: Float;
        var var253: MiniGrenade;
        var hei3: Float;
        var var258: Int;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr2: Float;
        var var267: Int;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr2: Float;
        var var273: Float;
        var e1Hei2: Float;
        var var280: Int;
        var var281: Int;
        var var59: Int;
        var var60: Int;
        var var61: Int;
        var var283: LevelMap;
        var wid4: Int;
        var var302: Bool;
        var wid6: Int;
        var var55: LevelMap;
        var var321: Array<Int>;
        var var322: Int;
        var var324: Int;
        var var326: Int;
        var var67: Bool;
        var var369: LevelMap;
        var var371: Int;
        var wid7: Int;
        var var374: Int;
        var props3: Bool;
        var fastSpots2: Array<Dynamic>;
        var var71: SpotFlags;
        var var380: Int;
        var var386: LevelMap;
        var wid8: Int;
        var var408: Bool;
        var wid9: Int;
        var var65: LevelMap;
        var var427: Array<Int>;
        var var428: Int;
        var var430: Int;
        var var432: Int;
        var var73: Bool;
        var var477: LevelMap;
        var var479: Int;
        var wid10: Int;
        var var482: Int;
        var var74: Bool;
        var fastSpots3: Array<Dynamic>;
        var var487: SpotFlags;
        var var491: Int;
        var var496: Bool;
        var var499: Int;
        var var500: Int;
        var var502: Int;
        var var504: Int;
        var var505: Bool;
        var var506: Int;
        var var507: Int;
        var var508: Int;
        var var509: Int;
        var var511: Int;
        var var515: Int;
        var var78: Int;
        var var79: Int;
        var var516: Bool;
        var var81: Int;
        var var519: LevelMap;
        var wid5: Int;
        var var538: Bool;
        var wid11: Int;
        var var552: LevelMap;
        var var558: Array<Int>;
        var var559: Int;
        var var561: Int;
        var var563: Int;
        var var87: Bool;
        var var606: LevelMap;
        var var608: Int;
        var wid12: Int;
        var var611: Int;
        var var89: Bool;
        var fastSpots4: Array<Dynamic>;
        var var616: SpotFlags;
        var var620: Int;
        var var626: Int;
        var var632: Int;
        var var635: LevelMap;
        var wid13: Int;
        var var657: Bool;
        var wid14: Int;
        var var671: LevelMap;
        var var677: Array<Int>;
        var var678: Int;
        var var680: Int;
        var var682: Int;
        var var726: Bool;
        var var728: LevelMap;
        var var730: Int;
        var wid15: Int;
        var var733: Int;
        var var736: Bool;
        var fastSpots5: Array<Dynamic>;
        var var739: SpotFlags;
        var var743: Int;
        var var749: Int;
        var var753: Int;
        var var754: Int;
        var var755: Int;
        var var756: Int;
        var var90: ((Int, Int) -> Bool);
        var var762: Int;
        var var763: Int;
        var var765: Int;
        var var767: Int;
        var var768: Bool;
        var var769: Int;
        var var770: Int;
        var var771: Int;
        var var772: Int;
        var var776: Int;
        var var780: Int;
        var var781: Int;
        var var782: Int;
        var var783: Bool;
        var var786: Int;
        var var788: Bool;
        var var790: Int;
        var var796: Int;
        var var798: Bool;
        var var800: Int;
        var e1Cd2: tool.Cooldown;
        var e1Cd: tool.Cooldown;
        var var822: Float;
        var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var get2: Dynamic;
        var var96: tool.Cooldown.CdInst;
        var cdList2: Array<Dynamic>;
        var cdInst: tool.Cooldown.CdInst;
        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
        var var841: tool.weap.IceShards;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var byId2: haxe.ds.StringMap<Dynamic>;
        var var863: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var propsDuration: Null<Float>;
        var var866: tool.weap.IceShards;
        var item5: tool.InventItem;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var byId3: haxe.ds.StringMap<Dynamic>;
        var var889: Float;
        var var890: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
        var propsCount: Null<Int>;
        var var99: hl.Ref<Float>;
        if (this.destroyed) {
            return;
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam1226):
                    var13 = enumParam1226;
                case Active(enumParam1227):
                    var13 = enumParam1227;
                case Talisman(enumParam1228):
                    var13 = enumParam1228;
                case BagItem(enumParam1229):
                    var13 = enumParam1229;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam1230):
                    var13 = enumParam1230;
                case PreciousLoot(enumParam1231):
                    var13 = enumParam1231;
                case Meta(enumParam1232):
                    var13 = enumParam1232;
                case Perk(enumParam1233):
                    var13 = enumParam1233;
                case Skin(enumParam1234):
                    var13 = enumParam1234;
                case Head(enumParam1235):
                    var13 = enumParam1235;
                case Aspect(enumParam1236):
                    var13 = enumParam1236;
                case BossRushStatueUnlock(enumParam1237):
                    var13 = enumParam1237;
            }
            item3._itemData = dataItem.byId.get(var13);
        }
        var r: Float = cast(item3._itemData.props.distance, Float) * 24.0;
        this.playHitSfx(null, null, false, null, null);
        var fx2: Fx = this.owner._level.fx;
        var cx2: Float = b.cx;
        var var27: Float = b.xr;
        var var122: Float = cx2 + var27;
        var27 = 24.0;
        var var123: Float = var122 * var27;
        var27 = b.cy;
        var shootY: MiniGrenade = b;
        var27 += shootY.yr;
        var27 *= 24.0;
        var var130: Float = b.hei * 0.5;
        var27 -= var130;
        fx2.smallIceGrenade(var123, var27, r, 9944774, 0.4);
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var136: tool.Team = owner3._team;
            e = var136.opponentsIterator.reset(var136);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (e1.life > 0 && !e1.destroyed) {
                var var142: MiniGrenade = b;
                var e1CanBeHitBy: Bool = e1.canBeHitBy(var142);
                if (e1CanBeHitBy) {
                    if (e1 == null) {
                        var27 = 99999.0;
                        var144 = var27;
                    } else {
                        var145 = b;
                        cx3 = var145.cx;
                        var27 = var145.cx;
                        var147 = b;
                        xr2 = var147.xr;
                        var27 += var147.xr;
                        var27 *= 24.0;
                        var150 = b;
                        cy2 = var150.cy;
                        cy3 = var150.cy;
                        var153 = b;
                        yr2 = var153.yr;
                        var157 = (cy3 + var153.yr) * 24.0;
                        var158 = b;
                        hei2 = var158.hei;
                        var161 = var157 - var158.hei * 0.5;
                        e1Cx = e1.cx;
                        e1Cx2 = e1.cx;
                        e1Xr = e1.xr;
                        var167 = (e1Cx2 + e1.xr) * 24.0;
                        e1Cy = e1.cy;
                        e1Cy2 = e1.cy;
                        e1Yr = e1.yr;
                        var172 = (e1Cy2 + e1.yr) * 24.0;
                        e1Hei = e1.hei;
                        var175 = var172 - e1.hei * 0.5;
                        var176 = var27 - var167;
                        var144 = Math.sqrt(var176 * var176 + (var161 - var175) * (var161 - var175));
                    }
                    var41 = var144 <= r + e1.radius;
                } else {
                    var41 = false;
                }
            } else {
                var41 = false;
            }
            if (var41) {
                var var185: tool.weap.IceShards = this;
                var owner2: en.Hero = var185.owner;
                var map2: LevelMap = var185.owner._level.map;
                var e1Cx3: Int = e1.cx;
                var e1Cy3: Int = e1.cy;
                if (e1Cx3 >= 0 && e1Cx3 < map2.wid && e1Cy3 >= 0 && e1Cy3 < map2.hei) {
                    wid2 = map2.wid;
                    var200 = map2.collisions[e1Cx3 + e1Cy3 * map2.wid] & 1 != 0;
                } else {
                    var200 = true;
                }
                if (!var200) {
                    var202 = b;
                    var35 = var202;
                    is2 = Std.is(e1, en.inter.Door);
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var53 = false;
                    } else {
                        var204 = b;
                        if (var204._level == null) {
                            var45 = null;
                        } else {
                            var45 = b._level.map;
                        }
                        e1Cx4 = e1.cx;
                        e1Cy4 = e1.cy;
                        if (e1Cx4 >= 0 && e1Cx4 < var45.wid && e1Cy4 >= 0 && e1Cy4 < var45.hei) {
                            wid3 = var45.wid;
                            var53 = var45.collisions[e1Cx4 + e1Cy4 * var45.wid] & 1 != 0;
                        } else {
                            var53 = true;
                        }
                    }
                    if (var53) {
                        var224 = b;
                        e1Cx5 = e1.cx;
                        var227 = e1.cx - 1;
                        e1Cy5 = e1.cy;
                        sightCheckCase2 = var224.sightCheckCase(var227, e1.cy, false, null);
                        if (!sightCheckCase2) {
                            var230 = b;
                            e1Cx6 = e1.cx;
                            var233 = e1.cx + 1;
                            e1Cy6 = e1.cy;
                            var238 = var230.sightCheckCase(var233, e1.cy, false, null);
                        } else {
                            var238 = true;
                        }
                        var239 = var238;
                    } else {
                        var240 = b;
                        cx4 = var240.cx;
                        cx5 = var240.cx;
                        var243 = b;
                        var27 = var243.xr;
                        var244 = cx5 + var27;
                        var27 = 24.0;
                        var245 = var244 * var27;
                        var27 = 24.0;
                        var246 = var245 / var27;
                        var247 = Std.int(var246);
                        var248 = b;
                        cy4 = var248.cy;
                        var27 = var248.cy;
                        var250 = b;
                        yr3 = var250.yr;
                        var27 += var250.yr;
                        var27 *= 24.0;
                        var253 = b;
                        hei3 = var253.hei;
                        var27 -= var253.hei * 0.5;
                        var27 /= 24.0;
                        var258 = Std.int(var27);
                        e1Cx7 = e1.cx;
                        e1Cx8 = e1.cx;
                        e1Xr2 = e1.xr;
                        var267 = Std.int((e1Cx8 + e1.xr) * 24.0 / 24.0);
                        e1Cy7 = e1.cy;
                        e1Cy8 = e1.cy;
                        e1Yr2 = e1.yr;
                        var273 = (e1Cy8 + e1.yr) * 24.0;
                        e1Hei2 = e1.hei;
                        var280 = Std.int((var273 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var281 = var247;
                            var59 = var258;
                            var60 = var267;
                            var61 = var280;
                            if (var35._level == null) {
                                var283 = null;
                            } else {
                                var283 = var35._level.map;
                            }
                            if (var247 >= 0 && var247 < var283.wid && var258 >= 0 && var258 < var283.hei) {
                                if (var247 >= 0 && var247 < var283.wid && var258 >= 0 && var258 < var283.hei) {
                                    wid4 = var283.wid;
                                    var302 = var283.collisions[var247 + var258 * var283.wid] & 1 != 0;
                                } else {
                                    var302 = true;
                                }
                                if (var302) {
                                    wid6 = var283.wid;
                                    if (var283.collisions[var247 + var258 * var283.wid] & 4 == 0) {
                                        if (false) {
                                            if (var35._level == null) {
                                                var55 = null;
                                            } else {
                                                var55 = var35._level.map;
                                            }
                                            if (var247 >= 0 && var247 < var55.wid && var258 >= 0 && var258 < var55.hei) {
                                                var321 = var55.collisions;
                                                var322 = var55.wid;
                                                var324 = var247 + var258 * var322;
                                                var326 = var321[var324];
                                                if (var326 & 8 != 0) {
                                                    if (var247 < 0 || var247 >= var55.wid || var258 + 1 < 0 || var258 + 1 >= var55.hei || var55.collisions[var247 + (var258 + 1) * var55.wid] & 1 != 0) {
                                                        var67 = var247 >= 0 && var247 < var55.wid && var258 - 1 >= 0 && var258 - 1 < var55.hei && var55.collisions[var247 + (var258 - 1) * var55.wid] & 512 != 0;
                                                    } else {
                                                        var67 = true;
                                                    }
                                                } else {
                                                    var67 = false;
                                                }
                                            } else {
                                                var67 = false;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = true;
                                    }
                                } else {
                                    var67 = true;
                                }
                            } else {
                                if (false) {
                                    if (var35._level == null) {
                                        var55 = null;
                                    } else {
                                        var55 = var35._level.map;
                                    }
                                    if (var247 >= 0 && var247 < var55.wid && var258 >= 0 && var258 < var55.hei) {
                                        var321 = var55.collisions;
                                        var322 = var55.wid;
                                        var324 = var247 + var258 * var322;
                                        var326 = var321[var324];
                                        if (var326 & 8 != 0) {
                                            if (var247 < 0 || var247 >= var55.wid || var258 + 1 < 0 || var258 + 1 >= var55.hei || var55.collisions[var247 + (var258 + 1) * var55.wid] & 1 != 0) {
                                                var67 = var247 >= 0 && var247 < var55.wid && var258 - 1 >= 0 && var258 - 1 < var55.hei && var55.collisions[var247 + (var258 - 1) * var55.wid] & 512 != 0;
                                            } else {
                                                var67 = true;
                                            }
                                        } else {
                                            var67 = false;
                                        }
                                    } else {
                                        var67 = false;
                                    }
                                } else {
                                    var67 = false;
                                }
                            }
                            if (!var67) {
                                if (var35._level == null) {
                                    var369 = null;
                                } else {
                                    var369 = var35._level.map;
                                }
                                var371 = cast(null, Int);
                                wid7 = var369.wid;
                                var374 = var247 + var258 * var369.wid;
                                if (var374 >= var369.fastSpots.length) {
                                    props3 = false;
                                } else {
                                    fastSpots2 = var369.fastSpots;
                                    var71 = var369.fastSpots[var374];
                                    if (var71 != null) {
                                        if (var371 > 31) {
                                            var380 = var71.high;
                                        } else {
                                            var380 = var71.low;
                                        }
                                        props3 = var380 & 1 << var371 != 0;
                                    } else {
                                        props3 = false;
                                    }
                                }
                            } else {
                                props3 = true;
                            }
                            if (props3) {
                                if (var35._level == null) {
                                    var386 = null;
                                } else {
                                    var386 = var35._level.map;
                                }
                                if (var267 >= 0 && var267 < var386.wid && var280 >= 0 && var280 < var386.hei) {
                                    if (var267 >= 0 && var267 < var386.wid && var280 >= 0 && var280 < var386.hei) {
                                        wid8 = var386.wid;
                                        var408 = var386.collisions[var267 + var280 * var386.wid] & 1 != 0;
                                    } else {
                                        var408 = true;
                                    }
                                    if (var408) {
                                        wid9 = var386.wid;
                                        if (var386.collisions[var267 + var280 * var386.wid] & 4 == 0) {
                                            if (false) {
                                                if (var35._level == null) {
                                                    var65 = null;
                                                } else {
                                                    var65 = var35._level.map;
                                                }
                                                if (var267 >= 0 && var267 < var65.wid && var280 >= 0 && var280 < var65.hei) {
                                                    var427 = var65.collisions;
                                                    var428 = var65.wid;
                                                    var430 = var267 + var280 * var428;
                                                    var432 = var427[var430];
                                                    if (var432 & 8 != 0) {
                                                        if (var267 < 0 || var267 >= var65.wid || var280 + 1 < 0 || var280 + 1 >= var65.hei || var65.collisions[var267 + (var280 + 1) * var65.wid] & 1 != 0) {
                                                            var73 = var267 >= 0 && var267 < var65.wid && var280 - 1 >= 0 && var280 - 1 < var65.hei && var65.collisions[var267 + (var280 - 1) * var65.wid] & 512 != 0;
                                                        } else {
                                                            var73 = true;
                                                        }
                                                    } else {
                                                        var73 = false;
                                                    }
                                                } else {
                                                    var73 = false;
                                                }
                                            } else {
                                                var73 = false;
                                            }
                                        } else {
                                            var73 = true;
                                        }
                                    } else {
                                        var73 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (var35._level == null) {
                                            var65 = null;
                                        } else {
                                            var65 = var35._level.map;
                                        }
                                        if (var267 >= 0 && var267 < var65.wid && var280 >= 0 && var280 < var65.hei) {
                                            var427 = var65.collisions;
                                            var428 = var65.wid;
                                            var430 = var267 + var280 * var428;
                                            var432 = var427[var430];
                                            if (var432 & 8 != 0) {
                                                if (var267 < 0 || var267 >= var65.wid || var280 + 1 < 0 || var280 + 1 >= var65.hei || var65.collisions[var267 + (var280 + 1) * var65.wid] & 1 != 0) {
                                                    var73 = var267 >= 0 && var267 < var65.wid && var280 - 1 >= 0 && var280 - 1 < var65.hei && var65.collisions[var267 + (var280 - 1) * var65.wid] & 512 != 0;
                                                } else {
                                                    var73 = true;
                                                }
                                            } else {
                                                var73 = false;
                                            }
                                        } else {
                                            var73 = false;
                                        }
                                    } else {
                                        var73 = false;
                                    }
                                }
                                if (!var73) {
                                    if (var35._level == null) {
                                        var477 = null;
                                    } else {
                                        var477 = var35._level.map;
                                    }
                                    var479 = cast(null, Int);
                                    wid10 = var477.wid;
                                    var482 = var267 + var280 * var477.wid;
                                    if (var482 >= var477.fastSpots.length) {
                                        var74 = false;
                                    } else {
                                        fastSpots3 = var477.fastSpots;
                                        var487 = var477.fastSpots[var482];
                                        if (var487 != null) {
                                            if (var479 > 31) {
                                                var491 = var487.high;
                                            } else {
                                                var491 = var487.low;
                                            }
                                            var74 = var491 & 1 << var479 != 0;
                                        } else {
                                            var74 = false;
                                        }
                                    }
                                } else {
                                    var74 = true;
                                }
                                var496 = !var74;
                            } else {
                                var496 = true;
                            }
                            if (var496) {
                                var239 = false;
                            } else {
                                var499 = var280 - var258;
                                var500 = var267 - var247;
                                var502 = (var499 < 0 ? -var499 : var499);
                                var504 = (var500 < 0 ? -var500 : var500);
                                var505 = var502 > var504;
                                if (var502 > var504) {
                                    var281 = var258;
                                    var59 = var247;
                                    var60 = var280;
                                    var61 = var267;
                                }
                                if (var60 < var281) {
                                    var506 = var281;
                                    var281 = var60;
                                    var60 = var506;
                                    var507 = var59;
                                    var59 = var61;
                                    var61 = var507;
                                }
                                var508 = var60 - var281;
                                var509 = var61 - var59;
                                var511 = Math.floor((var61 - var59 < 0 ? -var509 : var509));
                                var515 = Math.floor(var508 / 2.0);
                                var78 = var59;
                                var79 = (var59 < var61 ? 1 : -1);
                                var516 = true;
                                if (var505) {
                                    var81 = var60 + 1;
                                    for (var517 in var281...var81) {
                                        if (var35._level == null) {
                                            var519 = null;
                                        } else {
                                            var519 = var35._level.map;
                                        }
                                        if (var78 >= 0 && var78 < var519.wid && var517 >= 0 && var517 < var519.hei) {
                                            if (var78 >= 0 && var78 < var519.wid && var517 >= 0 && var517 < var519.hei) {
                                                wid5 = var519.wid;
                                                var538 = var519.collisions[var78 + var517 * var519.wid] & 1 != 0;
                                            } else {
                                                var538 = true;
                                            }
                                            if (var538) {
                                                wid11 = var519.wid;
                                                if (var519.collisions[var78 + var517 * var519.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (var35._level == null) {
                                                            var552 = null;
                                                        } else {
                                                            var552 = var35._level.map;
                                                        }
                                                        if (var78 >= 0 && var78 < var552.wid && var517 >= 0 && var517 < var552.hei) {
                                                            var558 = var552.collisions;
                                                            var559 = var552.wid;
                                                            var561 = var78 + var517 * var559;
                                                            var563 = var558[var561];
                                                            if (var563 & 8 != 0) {
                                                                if (var78 < 0 || var78 >= var552.wid || var517 + 1 < 0 || var517 + 1 >= var552.hei || var552.collisions[var78 + (var517 + 1) * var552.wid] & 1 != 0) {
                                                                    var87 = var78 >= 0 && var78 < var552.wid && var517 - 1 >= 0 && var517 - 1 < var552.hei && var552.collisions[var78 + (var517 - 1) * var552.wid] & 512 != 0;
                                                                } else {
                                                                    var87 = true;
                                                                }
                                                            } else {
                                                                var87 = false;
                                                            }
                                                        } else {
                                                            var87 = false;
                                                        }
                                                    } else {
                                                        var87 = false;
                                                    }
                                                } else {
                                                    var87 = true;
                                                }
                                            } else {
                                                var87 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (var35._level == null) {
                                                    var552 = null;
                                                } else {
                                                    var552 = var35._level.map;
                                                }
                                                if (var78 >= 0 && var78 < var552.wid && var517 >= 0 && var517 < var552.hei) {
                                                    var558 = var552.collisions;
                                                    var559 = var552.wid;
                                                    var561 = var78 + var517 * var559;
                                                    var563 = var558[var561];
                                                    if (var563 & 8 != 0) {
                                                        if (var78 < 0 || var78 >= var552.wid || var517 + 1 < 0 || var517 + 1 >= var552.hei || var552.collisions[var78 + (var517 + 1) * var552.wid] & 1 != 0) {
                                                            var87 = var78 >= 0 && var78 < var552.wid && var517 - 1 >= 0 && var517 - 1 < var552.hei && var552.collisions[var78 + (var517 - 1) * var552.wid] & 512 != 0;
                                                        } else {
                                                            var87 = true;
                                                        }
                                                    } else {
                                                        var87 = false;
                                                    }
                                                } else {
                                                    var87 = false;
                                                }
                                            } else {
                                                var87 = false;
                                            }
                                        }
                                        if (!var87) {
                                            if (var35._level == null) {
                                                var606 = null;
                                            } else {
                                                var606 = var35._level.map;
                                            }
                                            var608 = cast(null, Int);
                                            wid12 = var606.wid;
                                            var611 = var78 + var517 * var606.wid;
                                            if (var611 >= var606.fastSpots.length) {
                                                var89 = false;
                                            } else {
                                                fastSpots4 = var606.fastSpots;
                                                var616 = var606.fastSpots[var611];
                                                if (var616 != null) {
                                                    if (var608 > 31) {
                                                        var620 = var616.high;
                                                    } else {
                                                        var620 = var616.low;
                                                    }
                                                    var89 = var620 & 1 << var608 != 0;
                                                } else {
                                                    var89 = false;
                                                }
                                            }
                                        } else {
                                            var89 = true;
                                        }
                                        if (!var89) {
                                            var516 = false;
                                            break;
                                        }
                                        var626 = var515 - var511;
                                        var515 = var626;
                                        if (var626 < 0) {
                                            var78 += var79;
                                            var515 += var508;
                                        }
                                    }
                                } else {
                                    var632 = var60 + 1;
                                    for (var633 in var281...var632) {
                                        if (var35._level == null) {
                                            var635 = null;
                                        } else {
                                            var635 = var35._level.map;
                                        }
                                        if (var633 >= 0 && var633 < var635.wid && var78 >= 0 && var78 < var635.hei) {
                                            if (var633 >= 0 && var633 < var635.wid && var78 >= 0 && var78 < var635.hei) {
                                                wid13 = var635.wid;
                                                var657 = var635.collisions[var633 + var78 * var635.wid] & 1 != 0;
                                            } else {
                                                var657 = true;
                                            }
                                            if (var657) {
                                                wid14 = var635.wid;
                                                if (var635.collisions[var633 + var78 * var635.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (var35._level == null) {
                                                            var671 = null;
                                                        } else {
                                                            var671 = var35._level.map;
                                                        }
                                                        if (var633 >= 0 && var633 < var671.wid && var78 >= 0 && var78 < var671.hei) {
                                                            var677 = var671.collisions;
                                                            var678 = var671.wid;
                                                            var680 = var633 + var78 * var678;
                                                            var682 = var677[var680];
                                                            if (var682 & 8 != 0) {
                                                                if (var633 < 0 || var633 >= var671.wid || var78 + 1 < 0 || var78 + 1 >= var671.hei || var671.collisions[var633 + (var78 + 1) * var671.wid] & 1 != 0) {
                                                                    var726 = var633 >= 0 && var633 < var671.wid && var78 - 1 >= 0 && var78 - 1 < var671.hei && var671.collisions[var633 + (var78 - 1) * var671.wid] & 512 != 0;
                                                                } else {
                                                                    var726 = true;
                                                                }
                                                            } else {
                                                                var726 = false;
                                                            }
                                                        } else {
                                                            var726 = false;
                                                        }
                                                    } else {
                                                        var726 = false;
                                                    }
                                                } else {
                                                    var726 = true;
                                                }
                                            } else {
                                                var726 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (var35._level == null) {
                                                    var671 = null;
                                                } else {
                                                    var671 = var35._level.map;
                                                }
                                                if (var633 >= 0 && var633 < var671.wid && var78 >= 0 && var78 < var671.hei) {
                                                    var677 = var671.collisions;
                                                    var678 = var671.wid;
                                                    var680 = var633 + var78 * var678;
                                                    var682 = var677[var680];
                                                    if (var682 & 8 != 0) {
                                                        if (var633 < 0 || var633 >= var671.wid || var78 + 1 < 0 || var78 + 1 >= var671.hei || var671.collisions[var633 + (var78 + 1) * var671.wid] & 1 != 0) {
                                                            var726 = var633 >= 0 && var633 < var671.wid && var78 - 1 >= 0 && var78 - 1 < var671.hei && var671.collisions[var633 + (var78 - 1) * var671.wid] & 512 != 0;
                                                        } else {
                                                            var726 = true;
                                                        }
                                                    } else {
                                                        var726 = false;
                                                    }
                                                } else {
                                                    var726 = false;
                                                }
                                            } else {
                                                var726 = false;
                                            }
                                        }
                                        if (!var726) {
                                            if (var35._level == null) {
                                                var728 = null;
                                            } else {
                                                var728 = var35._level.map;
                                            }
                                            var730 = cast(null, Int);
                                            wid15 = var728.wid;
                                            var733 = var633 + var78 * var728.wid;
                                            if (var733 >= var728.fastSpots.length) {
                                                var736 = false;
                                            } else {
                                                fastSpots5 = var728.fastSpots;
                                                var739 = var728.fastSpots[var733];
                                                if (var739 != null) {
                                                    if (var730 > 31) {
                                                        var743 = var739.high;
                                                    } else {
                                                        var743 = var739.low;
                                                    }
                                                    var736 = var743 & 1 << var730 != 0;
                                                } else {
                                                    var736 = false;
                                                }
                                            }
                                        } else {
                                            var736 = true;
                                        }
                                        if (!var736) {
                                            var516 = false;
                                            break;
                                        }
                                        var749 = var515 - var511;
                                        var515 = var749;
                                        if (var749 < 0) {
                                            var78 += var79;
                                            var515 += var508;
                                        }
                                    }
                                }
                                var239 = var516;
                            }
                        } else {
                            var753 = var247;
                            var754 = var258;
                            var755 = var267;
                            var756 = var280;
                            if (false) {
                                var90 = b.isPositionEmptyWithoutOneWay;
                            } else {
                                var90 = b.isPositionEmpty;
                            }
                            if (var90(var247, var258) && var90(var267, var280)) {
                                var762 = var280 - var258;
                                var763 = var267 - var247;
                                var765 = (var762 < 0 ? -var762 : var762);
                                var767 = (var763 < 0 ? -var763 : var763);
                                var768 = var765 > var767;
                                if (var765 > var767) {
                                    var753 = var258;
                                    var754 = var247;
                                    var755 = var280;
                                    var756 = var267;
                                }
                                if (var755 < var753) {
                                    var769 = var753;
                                    var753 = var755;
                                    var755 = var769;
                                    var770 = var754;
                                    var754 = var756;
                                    var756 = var770;
                                }
                                var771 = var755 - var753;
                                var772 = var756 - var754;
                                var776 = Math.floor((var756 - var754 < 0 ? -var772 : var772));
                                var780 = Math.floor(var771 / 2.0);
                                var781 = var754;
                                var782 = (var754 < var756 ? 1 : -1);
                                var783 = true;
                                if (var768) {
                                    var786 = var755 + 1;
                                    for (var787 in var753...var786) {
                                        var788 = var90(var781, var787);
                                        if (!var788) {
                                            var783 = false;
                                            break;
                                        }
                                        var790 = var780 - var776;
                                        var780 = var790;
                                        if (var790 < 0) {
                                            var781 += var782;
                                            var780 += var771;
                                        }
                                    }
                                } else {
                                    var796 = var755 + 1;
                                    for (var797 in var753...var796) {
                                        var798 = var90(var797, var781);
                                        if (!var798) {
                                            var783 = false;
                                            break;
                                        }
                                        var800 = var780 - var776;
                                        var780 = var800;
                                        if (var800 < 0) {
                                            var781 += var782;
                                            var780 += var771;
                                        }
                                    }
                                }
                                var239 = var783;
                            } else {
                                var239 = false;
                            }
                        }
                    }
                } else {
                    var239 = true;
                }
            } else {
                var239 = false;
            }
            if (var239) {
                var var806: tool.weap.IceShards = this;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(var806, null);
                var e1Affects: Array<Dynamic> = e1.affects;
                var var811: Array<Dynamic> = e1.affects[94];
                var length2: Int = var811.length;
                var var818: Bool = var811.length > 0 || e1.cd.fastCheck.exists(10485760);
                a.setTag(2, var818);
                tool.atk.AttackUtils.hit(a, e1);
                if (a.isSuccess()) {
                    e1Cd2 = e1.cd;
                    e1Cd = e1.cd;
                    var27 = e1.cd.baseFps;
                    var822 = 0.2 * var27;
                    var27 = var822 * 1000.0;
                    var27 = Math.ffloor(var27);
                    var27 /= 1000.0;
                    fastCheck2 = e1Cd2.fastCheck;
                    get2 = e1Cd2.fastCheck.get(1509949440);
                    var96 = get2;
                    if (var96 == null || !(var27 < var96.frames) || !false) {
                        if (var27 <= 0.0 && var96 != null) {
                            if (var96 != null) {
                                cdList2 = e1Cd2.cdList;
                                e1Cd2.cdList.remove(var96);
                                var27 = 0.0;
                                var96.frames = var27;
                                e1Cd2.fastCheck.remove(var96.k);
                            }
                        } else {
                            if (var96 != null) {
                                var96.frames = var27;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(1509949440, var27);
                                fastCheck3 = e1Cd2.fastCheck;
                                e1Cd2.fastCheck.set(1509949440, cdInst);
                                e1Cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var841 = this;
                    item4 = var841.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam1238):
                                var13 = enumParam1238;
                            case Active(enumParam1239):
                                var13 = enumParam1239;
                            case Talisman(enumParam1240):
                                var13 = enumParam1240;
                            case BagItem(enumParam1241):
                                var13 = enumParam1241;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam1242):
                                var13 = enumParam1242;
                            case PreciousLoot(enumParam1243):
                                var13 = enumParam1243;
                            case Meta(enumParam1244):
                                var13 = enumParam1244;
                            case Perk(enumParam1245):
                                var13 = enumParam1245;
                            case Skin(enumParam1246):
                                var13 = enumParam1246;
                            case Head(enumParam1247):
                                var13 = enumParam1247;
                            case Aspect(enumParam1248):
                                var13 = enumParam1248;
                            case BossRushStatueUnlock(enumParam1249):
                                var13 = enumParam1249;
                        }
                        byId2 = dataItem2.byId;
                        item4._itemData = dataItem2.byId.get(var13);
                    }
                    var863 = item4._itemData;
                    propsDuration = item4._itemData.props.duration;
                    var866 = this;
                    item5 = var866.item;
                    if (item5._itemData == null) {
                        dataItem3 = Data.item;
                        kind4 = item5.kind;
                        switch (kind4) {
                            case Weapon(enumParam1250):
                                var13 = enumParam1250;
                            case Active(enumParam1251):
                                var13 = enumParam1251;
                            case Talisman(enumParam1252):
                                var13 = enumParam1252;
                            case BagItem(enumParam1253):
                                var13 = enumParam1253;
                            case __D_Passive:
                                var13 = null;
                            case Consumable(enumParam1254):
                                var13 = enumParam1254;
                            case PreciousLoot(enumParam1255):
                                var13 = enumParam1255;
                            case Meta(enumParam1256):
                                var13 = enumParam1256;
                            case Perk(enumParam1257):
                                var13 = enumParam1257;
                            case Skin(enumParam1258):
                                var13 = enumParam1258;
                            case Head(enumParam1259):
                                var13 = enumParam1259;
                            case Aspect(enumParam1260):
                                var13 = enumParam1260;
                            case BossRushStatueUnlock(enumParam1261):
                                var13 = enumParam1261;
                        }
                        byId3 = dataItem3.byId;
                        item5._itemData = dataItem3.byId.get(var13);
                    }
                    var889 = cast(propsDuration, Float);
                    var890 = item5._itemData;
                    propsCount = item5._itemData.props.count;
                    if (propsCount == null) {
                        var99 = null;
                    } else {
                        var27 = cast(propsCount, Int);
                        var99 = new hl.Ref(var27);
                    }
                    e1.setAffectS(133, var889, propsCount, null);
                }
            }
        }
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -2, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + -1, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 1, b.cy + 2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + -2, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + -1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + 1, 92, 4.0, 0.0);
        this.owner._level.addTickAreaAffectS(b.cx + 2, b.cy + 2, 92, 4.0, 0.0);
        return;
    };
            if (this.item.hasAffix("Bouncy")) {
                b.maxBounces = cast((cast Data.affix.byId.get("Bouncy") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.count, Int);
            }
            var fx3: Fx;
            fx3 = this.owner._level.fx;
            var shootX: Float;
            shootX = super.get_shootX();
            shootY = this.get_shootY();
            var bBdy: Float;
            bBdy = b.bdy;
            var var129: Float;
            var129 = b.dy + b.bdy;
            var bBdx: Float;
            bBdx = b.bdx;
            fx3.shoot(shootX, shootY, Math.atan2(var129, b.dx + b.bdx), b.getTailColor());
        }
        FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), cast(c, Int), 48.0, 0.8, null, null);
        return false;
    }
}
