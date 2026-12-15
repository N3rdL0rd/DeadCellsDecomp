// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import light.PointLight;
import shader.PointLight as Pkg_shader_PointLight;
import tool.Cooldown.Weapon;
import en.Active;
class FlameThrower extends tool.Cooldown.Weapon {
    public var l: PointLight;
    public var firing: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.firing = false;
        super(o, i);
        this.l = new PointLight(null);
        this.owner._level.scroller.addChildAt(this.l, Const.DP_ROOM_MAIN_FX);
        this.owner._level.lDisp.applyLightConf(this.l, "GenericFlashLight");
        this.l.visibilityGroup = 2;
        this.l.shader.decayStart__ = 0.4;
        this.l.setColor(16463872);
        this.l.set_range(192.0);
        this.disableSounds = true;
        for (s in this.skills) {
            s.dynOnChargeStart = function(): Void { s.playChargeSfx(null, null, false, 0.0, null); };
            s.dynOnCharging = function(r: Float) {
        if (r < 1.0) {
            return;
        }
        this.executeAffixes();
        this.tick();
        if (!this.firing) {
            this.firing = true;
            this.playReleaseSfx(1.0, this.isFiring, true, 0.2, null);
            this.owner.weaponsManager.onWeaponExecute(this);
        }
    };
            s.dynOnInterrupt = (this_) -> {
        this.dynOnInterrupt(s, this_);
        this.firing = false;
        return;
    };
        }
    }

    public override function get_shootX(): Float {
        return this.owner.get_headX() + this.owner.dir * 3;
    }

    public override function get_shootY(): Float {
        return this.owner.get_headY();
    }

    public function isFiring(): Bool {
        if (this.firing) {
            return !this.destroyed;
        }
        return false;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.firing) {
            var l2: PointLight = this.l;
            var var16: Float = this.get_shootX() + this.owner.dir * 40;
            var shootY: Float = this.get_shootY();
            l2.posChanged = true;
            l2.x = var16;
            l2.posChanged = true;
            l2.y = shootY;
            var l3: PointLight = this.l;
            var shaderIntensity__: Float = l3.shader.intensity__;
            var var23: Float = 2.0 + Math.random();
            var shader2: Pkg_shader_PointLight = l3.shader;
            var var26: Float = (var23 - this.l.shader.intensity__) * 0.2;
            shader2.intensity__ = shaderIntensity__ + var26;
        } else {
            var lShader: Pkg_shader_PointLight = this.l.shader;
            lShader.intensity__ *= 0.9;
        }
    }

    public function tick(): Void {
        var var14: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var28: String;
        var fx2: Fx;
        var var34: tool.Area;
        var var151: tool.Area;
        var owner2: en.Hero;
        var ownerCx: Int;
        var owner3: en.Hero;
        var var161: Int;
        var owner4: en.Hero;
        var sightCheckCase2: Bool;
        var owner5: en.Hero;
        var var167: pr.Level;
        var owner6: en.Hero;
        var ownerCx2: Int;
        var owner7: en.Hero;
        var var173: Int;
        var owner8: en.Hero;
        var ownerCy: Int;
        var infProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsAoeDuration: Float;
        var infProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDuration: Float;
        var infProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
        var propsDps: Dynamic;
        var item4: tool.InventItem;
        var relevantTierFor: Int;
        var scaleHeroValueToTier2: Float;
        var item5: tool.InventItem;
        var damageBonus: Float;
        var item6: tool.InventItem;
        var e: tool.Team.TeamIterator;
        var var190: tool.Team;
        var e1: Entity;
        var owner10: en.Hero;
        var e1CanBeHitBy: Bool;
        var var200: tool.Area;
        var var209: Float;
        var relativeTo3: Entity;
        var cx2: Int;
        var cx3: Float;
        var xr2: Float;
        var var216: Float;
        var relativeTo2: Entity;
        var e1Cx: Int;
        var e1Cx2: Float;
        var e1Xr: Float;
        var var226: Float;
        var e1Radius: Float;
        var var228: Float;
        var widPx2: Float;
        var var240: Float;
        var relativeTo4: Entity;
        var cx4: Int;
        var cx5: Float;
        var xr3: Float;
        var var247: Float;
        var relativeTo5: Entity;
        var e1Cx3: Int;
        var e1Cx4: Float;
        var e1Xr2: Float;
        var var258: Float;
        var e1Radius2: Float;
        var var260: Float;
        var widPx3: Float;
        var var56: Bool;
        var var272: Float;
        var relativeTo6: Entity;
        var relativeTo7: Entity;
        var cy2: Int;
        var cy3: Float;
        var yr2: Float;
        var var288: Float;
        var relativeTo8: Entity;
        var relativeTo9: Entity;
        var cy4: Int;
        var cy5: Float;
        var yr3: Float;
        var var301: Float;
        var hei2: Float;
        var e1Cy: Int;
        var e1Cy2: Float;
        var e1Yr: Float;
        var var312: Float;
        var e1Hei: Float;
        var var316: Float;
        var e1Hei2: Float;
        var var320: Float;
        var widPx4: Float;
        var var57: Bool;
        var var332: Float;
        var relativeTo10: Entity;
        var relativeTo11: Entity;
        var cy6: Int;
        var cy7: Float;
        var yr4: Float;
        var var348: Float;
        var relativeTo12: Entity;
        var relativeTo13: Entity;
        var cy8: Int;
        var cy9: Float;
        var yr5: Float;
        var var361: Float;
        var hei3: Float;
        var e1Cy3: Int;
        var e1Cy4: Float;
        var e1Yr2: Float;
        var var372: Float;
        var e1Hei3: Float;
        var var376: Float;
        var e1Hei4: Float;
        var var380: Float;
        var widPx5: Float;
        var var206: Bool;
        var var394: Float;
        var relativeTo14: Entity;
        var cx6: Int;
        var cx7: Float;
        var xr4: Float;
        var var401: Float;
        var relativeTo15: Entity;
        var e1Cx5: Int;
        var e1Cx6: Float;
        var e1Xr3: Float;
        var var412: Float;
        var e1Radius3: Float;
        var var414: Float;
        var widPx6: Float;
        var var420: Float;
        var relativeTo16: Entity;
        var cx8: Int;
        var cx9: Float;
        var xr5: Float;
        var var427: Float;
        var relativeTo17: Entity;
        var e1Cx7: Int;
        var e1Cx8: Float;
        var e1Xr4: Float;
        var var438: Float;
        var e1Radius4: Float;
        var var440: Float;
        var widPx7: Float;
        var var445: Bool;
        var var447: Float;
        var relativeTo18: Entity;
        var relativeTo19: Entity;
        var cy10: Int;
        var cy11: Float;
        var yr6: Float;
        var var463: Float;
        var relativeTo20: Entity;
        var relativeTo21: Entity;
        var cy12: Int;
        var cy13: Float;
        var yr7: Float;
        var var476: Float;
        var hei4: Float;
        var e1Cy5: Int;
        var e1Cy6: Float;
        var e1Yr3: Float;
        var var487: Float;
        var e1Hei5: Float;
        var var491: Float;
        var e1Hei6: Float;
        var var495: Float;
        var heiPx2: Float;
        var var500: Bool;
        var var502: Float;
        var relativeTo22: Entity;
        var relativeTo23: Entity;
        var cy14: Int;
        var cy15: Float;
        var yr8: Float;
        var var518: Float;
        var relativeTo24: Entity;
        var relativeTo25: Entity;
        var cy16: Int;
        var cy17: Float;
        var yr9: Float;
        var var531: Float;
        var hei5: Float;
        var e1Cy7: Int;
        var e1Cy8: Float;
        var e1Yr4: Float;
        var var542: Float;
        var e1Hei7: Float;
        var var546: Float;
        var e1Hei8: Float;
        var var550: Float;
        var heiPx3: Float;
        var var560: Float;
        var relativeTo26: Entity;
        var cx10: Int;
        var cx11: Float;
        var xr6: Float;
        var var565: Float;
        var relativeTo27: Entity;
        var var576: Float;
        var relativeTo28: Entity;
        var relativeTo29: Entity;
        var cy18: Int;
        var cy19: Float;
        var yr10: Float;
        var var590: Float;
        var relativeTo30: Entity;
        var relativeTo31: Entity;
        var cy20: Int;
        var cy21: Float;
        var yr11: Float;
        var var604: Float;
        var hei6: Float;
        var e1Cx9: Int;
        var e1Cx10: Float;
        var e1Xr5: Float;
        var var618: Float;
        var e1Cy9: Int;
        var e1Cy10: Float;
        var e1Yr5: Float;
        var var624: Float;
        var e1Hei9: Float;
        var var628: Float;
        var widPx8: Float;
        var var641: Float;
        var e1Radius5: Float;
        var var643: Float;
        var widPx9: Float;
        var var645: Float;
        var e1Radius6: Float;
        var var656: Float;
        var relativeTo32: Entity;
        var cx12: Int;
        var cx13: Float;
        var xr7: Float;
        var var661: Float;
        var relativeTo33: Entity;
        var e1Cx11: Int;
        var e1Cx12: Float;
        var e1Xr6: Float;
        var var675: Float;
        var widPx10: Float;
        var var679: Float;
        var e1Radius7: Float;
        var var686: Float;
        var relativeTo34: Entity;
        var cx14: Int;
        var cx15: Float;
        var xr8: Float;
        var var691: Float;
        var relativeTo35: Entity;
        var e1Cx13: Int;
        var e1Cx14: Float;
        var e1Xr7: Float;
        var var703: Float;
        var widPx11: Float;
        var var709: Float;
        var e1Radius8: Float;
        var var714: Bool;
        var var717: Float;
        var relativeTo36: Entity;
        var relativeTo37: Entity;
        var cy22: Int;
        var cy23: Float;
        var yr12: Float;
        var var731: Float;
        var relativeTo38: Entity;
        var relativeTo39: Entity;
        var cy24: Int;
        var cy25: Float;
        var yr13: Float;
        var var745: Float;
        var hei7: Float;
        var e1Cy11: Int;
        var e1Cy12: Float;
        var e1Yr6: Float;
        var var759: Float;
        var e1Hei10: Float;
        var var763: Float;
        var heiPx4: Float;
        var var767: Float;
        var e1Radius9: Float;
        var var772: Bool;
        var var775: Float;
        var relativeTo40: Entity;
        var relativeTo41: Entity;
        var cy26: Int;
        var cy27: Float;
        var yr14: Float;
        var var789: Float;
        var relativeTo42: Entity;
        var relativeTo43: Entity;
        var cy28: Int;
        var cy29: Float;
        var yr15: Float;
        var var803: Float;
        var hei8: Float;
        var e1Cy13: Int;
        var e1Cy14: Float;
        var e1Yr7: Float;
        var var817: Float;
        var e1Hei11: Float;
        var var821: Float;
        var heiPx5: Float;
        var var825: Float;
        var e1Radius10: Float;
        var var833: Bool;
        var owner11: en.Hero;
        var is2: Bool;
        var var859: Bool;
        var var62: LevelMap;
        var e1Cx15: Int;
        var e1Cy15: Int;
        var wid4: Int;
        var e1Cx16: Int;
        var var862: Int;
        var e1Cy16: Int;
        var var873: Bool;
        var cx16: Int;
        var cx17: Float;
        var xr9: Float;
        var var882: Int;
        var cy30: Int;
        var cy31: Float;
        var yr16: Float;
        var var888: Float;
        var hei9: Float;
        var var895: Int;
        var e1Cx17: Int;
        var e1Cx18: Float;
        var e1Xr8: Float;
        var var904: Int;
        var e1Cy17: Int;
        var e1Cy18: Float;
        var e1Yr8: Float;
        var var910: Float;
        var e1Hei12: Float;
        var var917: Int;
        var var918: Int;
        var var919: Int;
        var var920: Int;
        var var68: Int;
        var var922: LevelMap;
        var wid2: Int;
        var var941: Bool;
        var wid5: Int;
        var var63: LevelMap;
        var var960: Array<Int>;
        var var961: Int;
        var var963: Int;
        var var965: Int;
        var var74: Bool;
        var var1008: LevelMap;
        var var1010: Int;
        var wid6: Int;
        var var1013: Int;
        var var76: Bool;
        var fastSpots2: Array<SpotFlags>;
        var var77: SpotFlags;
        var var1021: Int;
        var var1027: LevelMap;
        var wid7: Int;
        var var1049: Bool;
        var wid8: Int;
        var var72: LevelMap;
        var var1068: Array<Int>;
        var var1069: Int;
        var var1071: Int;
        var var1073: Int;
        var var78: Bool;
        var var1118: LevelMap;
        var var1120: Int;
        var wid9: Int;
        var var1123: Int;
        var var79: Bool;
        var fastSpots3: Array<SpotFlags>;
        var var1128: SpotFlags;
        var var1132: Int;
        var var1137: Bool;
        var var1140: Int;
        var var1141: Int;
        var var1143: Int;
        var var1145: Int;
        var var1146: Bool;
        var var1147: Int;
        var var1148: Int;
        var var1149: Int;
        var var1150: Int;
        var var1152: Int;
        var var1156: Int;
        var var83: Int;
        var var84: Int;
        var var1157: Bool;
        var var86: Int;
        var var1160: LevelMap;
        var wid3: Int;
        var var1179: Bool;
        var wid10: Int;
        var var1193: LevelMap;
        var var1199: Array<Int>;
        var var1200: Int;
        var var1202: Int;
        var var1204: Int;
        var var92: Bool;
        var var1247: LevelMap;
        var var1249: Int;
        var wid11: Int;
        var var1252: Int;
        var var94: Bool;
        var fastSpots4: Array<SpotFlags>;
        var var1257: SpotFlags;
        var var1261: Int;
        var var1267: Int;
        var var1273: Int;
        var var1276: LevelMap;
        var wid12: Int;
        var var1298: Bool;
        var wid13: Int;
        var var1312: LevelMap;
        var var1318: Array<Int>;
        var var1319: Int;
        var var1321: Int;
        var var1323: Int;
        var var1367: Bool;
        var var1369: LevelMap;
        var var1371: Int;
        var wid14: Int;
        var var1374: Int;
        var var1377: Bool;
        var fastSpots5: Array<SpotFlags>;
        var var1380: SpotFlags;
        var var1384: Int;
        var var1390: Int;
        var var1394: Int;
        var var1395: Int;
        var var1396: Int;
        var var1397: Int;
        var var95: ((Int, Int) -> Bool);
        var var1401: Int;
        var var1402: Int;
        var var1404: Int;
        var var1406: Int;
        var var1407: Bool;
        var var1408: Int;
        var var1409: Int;
        var var1410: Int;
        var var1411: Int;
        var var1415: Int;
        var var1419: Int;
        var var1420: Int;
        var var1421: Int;
        var var1422: Bool;
        var var1425: Int;
        var var1427: Bool;
        var var1429: Int;
        var var1435: Int;
        var var1437: Bool;
        var var1439: Int;
        var var1443: pr.Level;
        var map2: LevelMap;
        var e1Cx19: Int;
        var e1Cy19: Int;
        var wid15: Int;
        var var1463: Bool;
        var var1465: Bool;
        var var1476: Bool;
        var cdInst2: tool.Cooldown.CdInst;
        var var1509: Float;
        var var1514: tool.Area;
        var widPx12: Float;
        var owner12: en.Hero;
        var map3: LevelMap;
        var owner13: en.Hero;
        var ownerCx3: Int;
        var owner14: en.Hero;
        var var1528: Int;
        var owner15: en.Hero;
        var var1532: Int;
        var wid16: Int;
        var var1549: Bool;
        var var1550: Bool;
        var var1582: Bool;
        var cdInst3: tool.Cooldown.CdInst;
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var105: Float = cast(super.get_curSkillInf().props.tick, Float) * ownerCd2.baseFps;
        if (ownerCd.fastCheck.exists(1285554176)) {
            var14 = true;
        } else {
            var var108: Float = Math.ffloor(var105 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1285554176);
            if (get2 == null || !(var108 < get2.frames) || !false) {
                if (var108 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        ownerCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        ownerCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var108;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1285554176, var108);
                        ownerCd.fastCheck.set(1285554176, cdInst);
                        ownerCd.cdList.push(cdInst);
                    }
                }
            }
            var14 = false;
        }
        if (!var14) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                dataItem = Data.item;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam1655):
                        var28 = enumParam1655;
                    case Active(enumParam1656):
                        var28 = enumParam1656;
                    case Talisman(enumParam1657):
                        var28 = enumParam1657;
                    case BagItem(enumParam1658):
                        var28 = enumParam1658;
                    case __D_Passive:
                        var28 = null;
                    case Consumable(enumParam1659):
                        var28 = enumParam1659;
                    case PreciousLoot(enumParam1660):
                        var28 = enumParam1660;
                    case Meta(enumParam1661):
                        var28 = enumParam1661;
                    case Perk(enumParam1662):
                        var28 = enumParam1662;
                    case Skin(enumParam1663):
                        var28 = enumParam1663;
                    case Head(enumParam1664):
                        var28 = enumParam1664;
                    case Aspect(enumParam1665):
                        var28 = enumParam1665;
                    case BossRushStatueUnlock(enumParam1666):
                        var28 = enumParam1666;
                }
                item3._itemData = dataItem.byId.get(var28);
            }
            var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
            if (ui.Console.ME.flags.exists("area")) {
                fx2 = this.owner._level.fx;
                if (this.areas != null) {
                    var34 = this.areas[super.get_cycle()];
                } else {
                    var34 = null;
                }
                fx2.debugArea(var34, null);
            }
            if (this.areas != null) {
                var151 = this.areas[super.get_cycle()];
            } else {
                var151 = null;
            }
            var var157: Int = Std.int(var151.widPx / 24.0);
            for (d in 2...var157) {
                owner2 = this.owner;
                ownerCx = this.owner.cx;
                owner3 = this.owner;
                var161 = ownerCx + this.owner.dir * d;
                owner4 = this.owner;
                sightCheckCase2 = this.owner.sightCheckCase(var161, this.owner.cy, false, null);
                if (sightCheckCase2) {
                    owner5 = this.owner;
                    var167 = this.owner._level;
                    owner6 = this.owner;
                    ownerCx2 = this.owner.cx;
                    owner7 = this.owner;
                    var173 = ownerCx2 + this.owner.dir * d;
                    owner8 = this.owner;
                    ownerCy = this.owner.cy;
                    infProps = inf.props;
                    propsAoeDuration = cast(inf.props.aoeDuration, Float);
                    infProps2 = inf.props;
                    propsDuration = cast(inf.props.duration, Float);
                    infProps3 = inf.props;
                    propsDps = inf.props.dps;
                    item4 = this.item;
                    relevantTierFor = this.owner.getRelevantTierFor(this.item);
                    scaleHeroValueToTier2 = Const.scaleHeroValueToTier(propsDps, relevantTierFor);
                    item5 = this.item;
                    damageBonus = this.item.getDamageBonus();
                    item6 = this.item;
                    var167.addAreaAffectS(var173, ownerCy, propsAoeDuration, 88, propsDuration, scaleHeroValueToTier2 * (1.0 + damageBonus), cast this.item.affixes);
                }
            }
            var owner9: en.Hero = this.owner;
            if (owner9._team == null) {
                e = null;
            } else {
                var190 = owner9._team;
                e = var190.opponentsIterator.reset(var190);
            }
            while (e.hasNext()) {
                e1 = e.next();
                owner10 = this.owner;
                e1CanBeHitBy = e1.canBeHitBy(this.owner);
                if (e1CanBeHitBy) {
                    if (this.areas != null) {
                        var200 = this.areas[super.get_cycle()];
                    } else {
                        var200 = null;
                    }
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (var200.isCircle) {
                                if (var200.relativeTo == null) {
                                    var209 = var200.x;
                                } else {
                                    relativeTo3 = var200.relativeTo;
                                    cx2 = relativeTo3.cx;
                                    cx3 = relativeTo3.cx;
                                    xr2 = relativeTo3.xr;
                                    var216 = (cx3 + relativeTo3.xr) * 24.0;
                                    relativeTo2 = var200.relativeTo;
                                    var209 = var216 + var200.x * var200.relativeTo.dir;
                                }
                                e1Cx = e1.cx;
                                e1Cx2 = e1.cx;
                                e1Xr = e1.xr;
                                var226 = (e1Cx2 + e1.xr) * 24.0;
                                e1Radius = e1.radius;
                                var228 = var226 - e1.radius;
                                widPx2 = var200.widPx;
                                if (var209 >= var228 - var200.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    if (var200.relativeTo == null) {
                                        var240 = var200.x;
                                    } else {
                                        relativeTo4 = var200.relativeTo;
                                        cx4 = relativeTo4.cx;
                                        cx5 = relativeTo4.cx;
                                        xr3 = relativeTo4.xr;
                                        var247 = (cx5 + relativeTo4.xr) * 24.0;
                                        relativeTo5 = var200.relativeTo;
                                        var240 = var247 + var200.x * var200.relativeTo.dir;
                                    }
                                    e1Cx3 = e1.cx;
                                    e1Cx4 = e1.cx;
                                    e1Xr2 = e1.xr;
                                    var258 = (e1Cx4 + e1.xr) * 24.0;
                                    e1Radius2 = e1.radius;
                                    var260 = var258 + e1.radius;
                                    widPx3 = var200.widPx;
                                    var56 = var240 < var260 + var200.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var56 = false;
                                }
                                if (var56) {
                                    if (var200.relativeTo == null) {
                                        var272 = var200.y;
                                    } else {
                                        relativeTo6 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            relativeTo7 = var200.relativeTo;
                                            cy2 = relativeTo7.cy;
                                            cy3 = relativeTo7.cy;
                                            yr2 = relativeTo7.yr;
                                            var288 = (cy3 + relativeTo7.yr) * 24.0;
                                            relativeTo8 = var200.relativeTo;
                                            var272 = var288 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            relativeTo9 = var200.relativeTo;
                                            cy4 = relativeTo9.cy;
                                            cy5 = relativeTo9.cy;
                                            yr3 = relativeTo9.yr;
                                            var301 = (cy5 + relativeTo9.yr) * 24.0;
                                            hei2 = relativeTo9.hei;
                                            var272 = var301 - relativeTo9.hei * 0.5 + var200.y;
                                        }
                                    }
                                    e1Cy = e1.cy;
                                    e1Cy2 = e1.cy;
                                    e1Yr = e1.yr;
                                    var312 = (e1Cy2 + e1.yr) * 24.0;
                                    e1Hei = e1.hei;
                                    var316 = var312 - e1.hei * 0.5;
                                    e1Hei2 = e1.hei;
                                    var320 = var316 - e1.hei * 0.5;
                                    widPx4 = var200.widPx;
                                    var57 = var272 >= var320 - var200.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var57 = false;
                                }
                                if (var57) {
                                    if (var200.relativeTo == null) {
                                        var332 = var200.y;
                                    } else {
                                        relativeTo10 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            relativeTo11 = var200.relativeTo;
                                            cy6 = relativeTo11.cy;
                                            cy7 = relativeTo11.cy;
                                            yr4 = relativeTo11.yr;
                                            var348 = (cy7 + relativeTo11.yr) * 24.0;
                                            relativeTo12 = var200.relativeTo;
                                            var332 = var348 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            relativeTo13 = var200.relativeTo;
                                            cy8 = relativeTo13.cy;
                                            cy9 = relativeTo13.cy;
                                            yr5 = relativeTo13.yr;
                                            var361 = (cy9 + relativeTo13.yr) * 24.0;
                                            hei3 = relativeTo13.hei;
                                            var332 = var361 - relativeTo13.hei * 0.5 + var200.y;
                                        }
                                    }
                                    e1Cy3 = e1.cy;
                                    e1Cy4 = e1.cy;
                                    e1Yr2 = e1.yr;
                                    var372 = (e1Cy4 + e1.yr) * 24.0;
                                    e1Hei3 = e1.hei;
                                    var376 = var372 - e1.hei * 0.5;
                                    e1Hei4 = e1.hei;
                                    var380 = var376 + e1.hei * 0.5;
                                    widPx5 = var200.widPx;
                                    var206 = var332 < var380 + var200.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var206 = false;
                                }
                            } else {
                                if (var200.relativeTo == null) {
                                    var394 = var200.x;
                                } else {
                                    relativeTo14 = var200.relativeTo;
                                    cx6 = relativeTo14.cx;
                                    cx7 = relativeTo14.cx;
                                    xr4 = relativeTo14.xr;
                                    var401 = (cx7 + relativeTo14.xr) * 24.0;
                                    relativeTo15 = var200.relativeTo;
                                    var394 = var401 + var200.x * var200.relativeTo.dir;
                                }
                                e1Cx5 = e1.cx;
                                e1Cx6 = e1.cx;
                                e1Xr3 = e1.xr;
                                var412 = (e1Cx6 + e1.xr) * 24.0;
                                e1Radius3 = e1.radius;
                                var414 = var412 - e1.radius;
                                widPx6 = var200.widPx;
                                if (var394 >= var414 - var200.widPx * 0.5) {
                                    if (var200.relativeTo == null) {
                                        var420 = var200.x;
                                    } else {
                                        relativeTo16 = var200.relativeTo;
                                        cx8 = relativeTo16.cx;
                                        cx9 = relativeTo16.cx;
                                        xr5 = relativeTo16.xr;
                                        var427 = (cx9 + relativeTo16.xr) * 24.0;
                                        relativeTo17 = var200.relativeTo;
                                        var420 = var427 + var200.x * var200.relativeTo.dir;
                                    }
                                    e1Cx7 = e1.cx;
                                    e1Cx8 = e1.cx;
                                    e1Xr4 = e1.xr;
                                    var438 = (e1Cx8 + e1.xr) * 24.0;
                                    e1Radius4 = e1.radius;
                                    var440 = var438 + e1.radius;
                                    widPx7 = var200.widPx;
                                    var445 = var420 < var440 + var200.widPx * 0.5;
                                } else {
                                    var445 = false;
                                }
                                if (var445) {
                                    if (var200.relativeTo == null) {
                                        var447 = var200.y;
                                    } else {
                                        relativeTo18 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            relativeTo19 = var200.relativeTo;
                                            cy10 = relativeTo19.cy;
                                            cy11 = relativeTo19.cy;
                                            yr6 = relativeTo19.yr;
                                            var463 = (cy11 + relativeTo19.yr) * 24.0;
                                            relativeTo20 = var200.relativeTo;
                                            var447 = var463 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            relativeTo21 = var200.relativeTo;
                                            cy12 = relativeTo21.cy;
                                            cy13 = relativeTo21.cy;
                                            yr7 = relativeTo21.yr;
                                            var476 = (cy13 + relativeTo21.yr) * 24.0;
                                            hei4 = relativeTo21.hei;
                                            var447 = var476 - relativeTo21.hei * 0.5 + var200.y;
                                        }
                                    }
                                    e1Cy5 = e1.cy;
                                    e1Cy6 = e1.cy;
                                    e1Yr3 = e1.yr;
                                    var487 = (e1Cy6 + e1.yr) * 24.0;
                                    e1Hei5 = e1.hei;
                                    var491 = var487 - e1.hei * 0.5;
                                    e1Hei6 = e1.hei;
                                    var495 = var491 - e1.hei * 0.5;
                                    heiPx2 = var200.heiPx;
                                    var500 = var447 >= var495 - var200.heiPx * 0.5;
                                } else {
                                    var500 = false;
                                }
                                if (var500) {
                                    if (var200.relativeTo == null) {
                                        var502 = var200.y;
                                    } else {
                                        relativeTo22 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            relativeTo23 = var200.relativeTo;
                                            cy14 = relativeTo23.cy;
                                            cy15 = relativeTo23.cy;
                                            yr8 = relativeTo23.yr;
                                            var518 = (cy15 + relativeTo23.yr) * 24.0;
                                            relativeTo24 = var200.relativeTo;
                                            var502 = var518 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            relativeTo25 = var200.relativeTo;
                                            cy16 = relativeTo25.cy;
                                            cy17 = relativeTo25.cy;
                                            yr9 = relativeTo25.yr;
                                            var531 = (cy17 + relativeTo25.yr) * 24.0;
                                            hei5 = relativeTo25.hei;
                                            var502 = var531 - relativeTo25.hei * 0.5 + var200.y;
                                        }
                                    }
                                    e1Cy7 = e1.cy;
                                    e1Cy8 = e1.cy;
                                    e1Yr4 = e1.yr;
                                    var542 = (e1Cy8 + e1.yr) * 24.0;
                                    e1Hei7 = e1.hei;
                                    var546 = var542 - e1.hei * 0.5;
                                    e1Hei8 = e1.hei;
                                    var550 = var546 + e1.hei * 0.5;
                                    heiPx3 = var200.heiPx;
                                    var206 = var502 < var550 + var200.heiPx * 0.5;
                                } else {
                                    var206 = false;
                                }
                            }
                        } else {
                            if (var200.isCircle) {
                                if (var200.relativeTo == null) {
                                    var560 = var200.x;
                                } else {
                                    relativeTo26 = var200.relativeTo;
                                    cx10 = relativeTo26.cx;
                                    cx11 = relativeTo26.cx;
                                    xr6 = relativeTo26.xr;
                                    var565 = cx11 + relativeTo26.xr;
                                    relativeTo27 = var200.relativeTo;
                                    var560 = var565 * 24.0 + var200.x * var200.relativeTo.dir;
                                }
                                if (var200.relativeTo == null) {
                                    var576 = var200.y;
                                } else {
                                    relativeTo28 = var200.relativeTo;
                                    if (var200.relativeTo.affects[0].length > 0) {
                                        relativeTo29 = var200.relativeTo;
                                        cy18 = relativeTo29.cy;
                                        cy19 = relativeTo29.cy;
                                        yr10 = relativeTo29.yr;
                                        var590 = cy19 + relativeTo29.yr;
                                        relativeTo30 = var200.relativeTo;
                                        var576 = var590 * 24.0 - var200.relativeTo.hei * 0.5 + var200.y;
                                    } else {
                                        relativeTo31 = var200.relativeTo;
                                        cy20 = relativeTo31.cy;
                                        cy21 = relativeTo31.cy;
                                        yr11 = relativeTo31.yr;
                                        var604 = cy21 + relativeTo31.yr;
                                        hei6 = relativeTo31.hei;
                                        var576 = var604 * 24.0 - relativeTo31.hei * 0.5 + var200.y;
                                    }
                                }
                                e1Cx9 = e1.cx;
                                e1Cx10 = e1.cx;
                                e1Xr5 = e1.xr;
                                var618 = (e1Cx10 + e1.xr) * 24.0;
                                e1Cy9 = e1.cy;
                                e1Cy10 = e1.cy;
                                e1Yr5 = e1.yr;
                                var624 = (e1Cy10 + e1.yr) * 24.0;
                                e1Hei9 = e1.hei;
                                var628 = var624 - e1.hei * 0.5;
                                widPx8 = var200.widPx;
                                var641 = var200.widPx / 24.0 * 24.0 * 0.5;
                                e1Radius5 = e1.radius;
                                var643 = var641 + e1.radius;
                                widPx9 = var200.widPx;
                                var645 = var200.widPx / 24.0;
                                e1Radius6 = e1.radius;
                                var206 = (var560 - var618) * (var560 - var618) + (var576 - var628) * (var576 - var628) <= var643 * (var645 * 24.0 * 0.5 + e1.radius);
                            } else {
                                if (var200.relativeTo == null) {
                                    var656 = var200.x;
                                } else {
                                    relativeTo32 = var200.relativeTo;
                                    cx12 = relativeTo32.cx;
                                    cx13 = relativeTo32.cx;
                                    xr7 = relativeTo32.xr;
                                    var661 = cx13 + relativeTo32.xr;
                                    relativeTo33 = var200.relativeTo;
                                    var656 = var661 * 24.0 + var200.x * var200.relativeTo.dir;
                                }
                                e1Cx11 = e1.cx;
                                e1Cx12 = e1.cx;
                                e1Xr6 = e1.xr;
                                var675 = (e1Cx12 + e1.xr) * 24.0;
                                widPx10 = var200.widPx;
                                var679 = var656 - var200.widPx * 0.5;
                                e1Radius7 = e1.radius;
                                if (var675 >= var679 - e1.radius * 0.75) {
                                    if (var200.relativeTo == null) {
                                        var686 = var200.x;
                                    } else {
                                        relativeTo34 = var200.relativeTo;
                                        cx14 = relativeTo34.cx;
                                        cx15 = relativeTo34.cx;
                                        xr8 = relativeTo34.xr;
                                        var691 = cx15 + relativeTo34.xr;
                                        relativeTo35 = var200.relativeTo;
                                        var686 = var691 * 24.0 + var200.x * var200.relativeTo.dir;
                                    }
                                    e1Cx13 = e1.cx;
                                    e1Cx14 = e1.cx;
                                    e1Xr7 = e1.xr;
                                    var703 = e1Cx14 + e1.xr;
                                    widPx11 = var200.widPx;
                                    var709 = var686 + var200.widPx * 0.5;
                                    e1Radius8 = e1.radius;
                                    var714 = var703 * 24.0 < var709 + e1.radius * 0.75;
                                } else {
                                    var714 = false;
                                }
                                if (var714) {
                                    if (var200.relativeTo == null) {
                                        var717 = var200.y;
                                    } else {
                                        relativeTo36 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            relativeTo37 = var200.relativeTo;
                                            cy22 = relativeTo37.cy;
                                            cy23 = relativeTo37.cy;
                                            yr12 = relativeTo37.yr;
                                            var731 = cy23 + relativeTo37.yr;
                                            relativeTo38 = var200.relativeTo;
                                            var717 = var731 * 24.0 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            relativeTo39 = var200.relativeTo;
                                            cy24 = relativeTo39.cy;
                                            cy25 = relativeTo39.cy;
                                            yr13 = relativeTo39.yr;
                                            var745 = cy25 + relativeTo39.yr;
                                            hei7 = relativeTo39.hei;
                                            var717 = var745 * 24.0 - relativeTo39.hei * 0.5 + var200.y;
                                        }
                                    }
                                    e1Cy11 = e1.cy;
                                    e1Cy12 = e1.cy;
                                    e1Yr6 = e1.yr;
                                    var759 = (e1Cy12 + e1.yr) * 24.0;
                                    e1Hei10 = e1.hei;
                                    var763 = var759 - e1.hei * 0.5;
                                    heiPx4 = var200.heiPx;
                                    var767 = var717 - var200.heiPx * 0.5;
                                    e1Radius9 = e1.radius;
                                    var772 = var763 >= var767 - e1.radius * 0.75;
                                } else {
                                    var772 = false;
                                }
                                if (var772) {
                                    if (var200.relativeTo == null) {
                                        var775 = var200.y;
                                    } else {
                                        relativeTo40 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            relativeTo41 = var200.relativeTo;
                                            cy26 = relativeTo41.cy;
                                            cy27 = relativeTo41.cy;
                                            yr14 = relativeTo41.yr;
                                            var789 = cy27 + relativeTo41.yr;
                                            relativeTo42 = var200.relativeTo;
                                            var775 = var789 * 24.0 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            relativeTo43 = var200.relativeTo;
                                            cy28 = relativeTo43.cy;
                                            cy29 = relativeTo43.cy;
                                            yr15 = relativeTo43.yr;
                                            var803 = cy29 + relativeTo43.yr;
                                            hei8 = relativeTo43.hei;
                                            var775 = var803 * 24.0 - relativeTo43.hei * 0.5 + var200.y;
                                        }
                                    }
                                    e1Cy13 = e1.cy;
                                    e1Cy14 = e1.cy;
                                    e1Yr7 = e1.yr;
                                    var817 = (e1Cy14 + e1.yr) * 24.0;
                                    e1Hei11 = e1.hei;
                                    var821 = var817 - e1.hei * 0.5;
                                    heiPx5 = var200.heiPx;
                                    var825 = var775 + var200.heiPx * 0.5;
                                    e1Radius10 = e1.radius;
                                    var206 = var821 < var825 + e1.radius * 0.75;
                                } else {
                                    var206 = false;
                                }
                            }
                        }
                    } else {
                        var206 = false;
                    }
                    var833 = !var206;
                } else {
                    var833 = true;
                }
                if (!var833) {
                    owner11 = this.owner;
                    is2 = Std.is(e1, en.inter.Door);
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var859 = false;
                    } else {
                        if (owner11._level == null) {
                            var62 = null;
                        } else {
                            var62 = owner11._level.map;
                        }
                        e1Cx15 = e1.cx;
                        e1Cy15 = e1.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < var62.wid && e1Cy15 >= 0 && e1Cy15 < var62.hei) {
                            wid4 = var62.wid;
                            var859 = var62.collisions[e1Cx15 + e1Cy15 * var62.wid] & 1 != 0;
                        } else {
                            var859 = true;
                        }
                    }
                    if (var859) {
                        e1Cx16 = e1.cx;
                        var862 = e1.cx - 1;
                        e1Cy16 = e1.cy;
                        var873 = owner11.sightCheckCase(var862, e1.cy, false, null) || owner11.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        cx16 = owner11.cx;
                        cx17 = owner11.cx;
                        xr9 = owner11.xr;
                        var882 = Std.int((cx17 + owner11.xr) * 24.0 / 24.0);
                        cy30 = owner11.cy;
                        cy31 = owner11.cy;
                        yr16 = owner11.yr;
                        var888 = (cy31 + owner11.yr) * 24.0;
                        hei9 = owner11.hei;
                        var895 = Std.int((var888 - owner11.hei * 0.5) / 24.0);
                        e1Cx17 = e1.cx;
                        e1Cx18 = e1.cx;
                        e1Xr8 = e1.xr;
                        var904 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                        e1Cy17 = e1.cy;
                        e1Cy18 = e1.cy;
                        e1Yr8 = e1.yr;
                        var910 = (e1Cy18 + e1.yr) * 24.0;
                        e1Hei12 = e1.hei;
                        var917 = Std.int((var910 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var918 = var882;
                            var919 = var895;
                            var920 = var904;
                            var68 = var917;
                            if (owner11._level == null) {
                                var922 = null;
                            } else {
                                var922 = owner11._level.map;
                            }
                            if (var882 >= 0 && var882 < var922.wid && var895 >= 0 && var895 < var922.hei) {
                                if (var882 >= 0 && var882 < var922.wid && var895 >= 0 && var895 < var922.hei) {
                                    wid2 = var922.wid;
                                    var941 = var922.collisions[var882 + var895 * var922.wid] & 1 != 0;
                                } else {
                                    var941 = true;
                                }
                                if (var941) {
                                    wid5 = var922.wid;
                                    if (var922.collisions[var882 + var895 * var922.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner11._level == null) {
                                                var63 = null;
                                            } else {
                                                var63 = owner11._level.map;
                                            }
                                            if (var882 >= 0 && var882 < var63.wid && var895 >= 0 && var895 < var63.hei) {
                                                var960 = var63.collisions;
                                                var961 = var63.wid;
                                                var963 = var882 + var895 * var961;
                                                var965 = var960[var963];
                                                if (var965 & 8 != 0) {
                                                    if (var882 < 0 || var882 >= var63.wid || var895 + 1 < 0 || var895 + 1 >= var63.hei || var63.collisions[var882 + (var895 + 1) * var63.wid] & 1 != 0) {
                                                        var74 = var882 >= 0 && var882 < var63.wid && var895 - 1 >= 0 && var895 - 1 < var63.hei && var63.collisions[var882 + (var895 - 1) * var63.wid] & 512 != 0;
                                                    } else {
                                                        var74 = true;
                                                    }
                                                } else {
                                                    var74 = false;
                                                }
                                            } else {
                                                var74 = false;
                                            }
                                        } else {
                                            var74 = false;
                                        }
                                    } else {
                                        var74 = true;
                                    }
                                } else {
                                    var74 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner11._level == null) {
                                        var63 = null;
                                    } else {
                                        var63 = owner11._level.map;
                                    }
                                    if (var882 >= 0 && var882 < var63.wid && var895 >= 0 && var895 < var63.hei) {
                                        var960 = var63.collisions;
                                        var961 = var63.wid;
                                        var963 = var882 + var895 * var961;
                                        var965 = var960[var963];
                                        if (var965 & 8 != 0) {
                                            if (var882 < 0 || var882 >= var63.wid || var895 + 1 < 0 || var895 + 1 >= var63.hei || var63.collisions[var882 + (var895 + 1) * var63.wid] & 1 != 0) {
                                                var74 = var882 >= 0 && var882 < var63.wid && var895 - 1 >= 0 && var895 - 1 < var63.hei && var63.collisions[var882 + (var895 - 1) * var63.wid] & 512 != 0;
                                            } else {
                                                var74 = true;
                                            }
                                        } else {
                                            var74 = false;
                                        }
                                    } else {
                                        var74 = false;
                                    }
                                } else {
                                    var74 = false;
                                }
                            }
                            if (!var74) {
                                if (owner11._level == null) {
                                    var1008 = null;
                                } else {
                                    var1008 = owner11._level.map;
                                }
                                var1010 = cast(null, Int);
                                wid6 = var1008.wid;
                                var1013 = var882 + var895 * var1008.wid;
                                if (var1013 >= var1008.fastSpots.length) {
                                    var76 = false;
                                } else {
                                    fastSpots2 = cast var1008.fastSpots;
                                    var77 = var1008.fastSpots[var1013];
                                    if (var77 != null) {
                                        if (var1010 > 31) {
                                            var1021 = var77.high;
                                        } else {
                                            var1021 = var77.low;
                                        }
                                        var76 = var1021 & 1 << var1010 != 0;
                                    } else {
                                        var76 = false;
                                    }
                                }
                            } else {
                                var76 = true;
                            }
                            if (var76) {
                                if (owner11._level == null) {
                                    var1027 = null;
                                } else {
                                    var1027 = owner11._level.map;
                                }
                                if (var904 >= 0 && var904 < var1027.wid && var917 >= 0 && var917 < var1027.hei) {
                                    if (var904 >= 0 && var904 < var1027.wid && var917 >= 0 && var917 < var1027.hei) {
                                        wid7 = var1027.wid;
                                        var1049 = var1027.collisions[var904 + var917 * var1027.wid] & 1 != 0;
                                    } else {
                                        var1049 = true;
                                    }
                                    if (var1049) {
                                        wid8 = var1027.wid;
                                        if (var1027.collisions[var904 + var917 * var1027.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner11._level == null) {
                                                    var72 = null;
                                                } else {
                                                    var72 = owner11._level.map;
                                                }
                                                if (var904 >= 0 && var904 < var72.wid && var917 >= 0 && var917 < var72.hei) {
                                                    var1068 = var72.collisions;
                                                    var1069 = var72.wid;
                                                    var1071 = var904 + var917 * var1069;
                                                    var1073 = var1068[var1071];
                                                    if (var1073 & 8 != 0) {
                                                        if (var904 < 0 || var904 >= var72.wid || var917 + 1 < 0 || var917 + 1 >= var72.hei || var72.collisions[var904 + (var917 + 1) * var72.wid] & 1 != 0) {
                                                            var78 = var904 >= 0 && var904 < var72.wid && var917 - 1 >= 0 && var917 - 1 < var72.hei && var72.collisions[var904 + (var917 - 1) * var72.wid] & 512 != 0;
                                                        } else {
                                                            var78 = true;
                                                        }
                                                    } else {
                                                        var78 = false;
                                                    }
                                                } else {
                                                    var78 = false;
                                                }
                                            } else {
                                                var78 = false;
                                            }
                                        } else {
                                            var78 = true;
                                        }
                                    } else {
                                        var78 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner11._level == null) {
                                            var72 = null;
                                        } else {
                                            var72 = owner11._level.map;
                                        }
                                        if (var904 >= 0 && var904 < var72.wid && var917 >= 0 && var917 < var72.hei) {
                                            var1068 = var72.collisions;
                                            var1069 = var72.wid;
                                            var1071 = var904 + var917 * var1069;
                                            var1073 = var1068[var1071];
                                            if (var1073 & 8 != 0) {
                                                if (var904 < 0 || var904 >= var72.wid || var917 + 1 < 0 || var917 + 1 >= var72.hei || var72.collisions[var904 + (var917 + 1) * var72.wid] & 1 != 0) {
                                                    var78 = var904 >= 0 && var904 < var72.wid && var917 - 1 >= 0 && var917 - 1 < var72.hei && var72.collisions[var904 + (var917 - 1) * var72.wid] & 512 != 0;
                                                } else {
                                                    var78 = true;
                                                }
                                            } else {
                                                var78 = false;
                                            }
                                        } else {
                                            var78 = false;
                                        }
                                    } else {
                                        var78 = false;
                                    }
                                }
                                if (!var78) {
                                    if (owner11._level == null) {
                                        var1118 = null;
                                    } else {
                                        var1118 = owner11._level.map;
                                    }
                                    var1120 = cast(null, Int);
                                    wid9 = var1118.wid;
                                    var1123 = var904 + var917 * var1118.wid;
                                    if (var1123 >= var1118.fastSpots.length) {
                                        var79 = false;
                                    } else {
                                        fastSpots3 = cast var1118.fastSpots;
                                        var1128 = var1118.fastSpots[var1123];
                                        if (var1128 != null) {
                                            if (var1120 > 31) {
                                                var1132 = var1128.high;
                                            } else {
                                                var1132 = var1128.low;
                                            }
                                            var79 = var1132 & 1 << var1120 != 0;
                                        } else {
                                            var79 = false;
                                        }
                                    }
                                } else {
                                    var79 = true;
                                }
                                var1137 = !var79;
                            } else {
                                var1137 = true;
                            }
                            if (var1137) {
                                var873 = false;
                            } else {
                                var1140 = var917 - var895;
                                var1141 = var904 - var882;
                                var1143 = (var1140 < 0 ? -var1140 : var1140);
                                var1145 = (var1141 < 0 ? -var1141 : var1141);
                                var1146 = var1143 > var1145;
                                if (var1143 > var1145) {
                                    var918 = var895;
                                    var919 = var882;
                                    var920 = var917;
                                    var68 = var904;
                                }
                                if (var920 < var918) {
                                    var1147 = var918;
                                    var918 = var920;
                                    var920 = var1147;
                                    var1148 = var919;
                                    var919 = var68;
                                    var68 = var1148;
                                }
                                var1149 = var920 - var918;
                                var1150 = var68 - var919;
                                var1152 = Math.floor((var68 - var919 < 0 ? -var1150 : var1150));
                                var1156 = Math.floor(var1149 / 2.0);
                                var83 = var919;
                                var84 = (var919 < var68 ? 1 : -1);
                                var1157 = true;
                                if (var1146) {
                                    var86 = var920 + 1;
                                    for (var1158 in var918...var86) {
                                        if (owner11._level == null) {
                                            var1160 = null;
                                        } else {
                                            var1160 = owner11._level.map;
                                        }
                                        if (var83 >= 0 && var83 < var1160.wid && var1158 >= 0 && var1158 < var1160.hei) {
                                            if (var83 >= 0 && var83 < var1160.wid && var1158 >= 0 && var1158 < var1160.hei) {
                                                wid3 = var1160.wid;
                                                var1179 = var1160.collisions[var83 + var1158 * var1160.wid] & 1 != 0;
                                            } else {
                                                var1179 = true;
                                            }
                                            if (var1179) {
                                                wid10 = var1160.wid;
                                                if (var1160.collisions[var83 + var1158 * var1160.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner11._level == null) {
                                                            var1193 = null;
                                                        } else {
                                                            var1193 = owner11._level.map;
                                                        }
                                                        if (var83 >= 0 && var83 < var1193.wid && var1158 >= 0 && var1158 < var1193.hei) {
                                                            var1199 = var1193.collisions;
                                                            var1200 = var1193.wid;
                                                            var1202 = var83 + var1158 * var1200;
                                                            var1204 = var1199[var1202];
                                                            if (var1204 & 8 != 0) {
                                                                if (var83 < 0 || var83 >= var1193.wid || var1158 + 1 < 0 || var1158 + 1 >= var1193.hei || var1193.collisions[var83 + (var1158 + 1) * var1193.wid] & 1 != 0) {
                                                                    var92 = var83 >= 0 && var83 < var1193.wid && var1158 - 1 >= 0 && var1158 - 1 < var1193.hei && var1193.collisions[var83 + (var1158 - 1) * var1193.wid] & 512 != 0;
                                                                } else {
                                                                    var92 = true;
                                                                }
                                                            } else {
                                                                var92 = false;
                                                            }
                                                        } else {
                                                            var92 = false;
                                                        }
                                                    } else {
                                                        var92 = false;
                                                    }
                                                } else {
                                                    var92 = true;
                                                }
                                            } else {
                                                var92 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner11._level == null) {
                                                    var1193 = null;
                                                } else {
                                                    var1193 = owner11._level.map;
                                                }
                                                if (var83 >= 0 && var83 < var1193.wid && var1158 >= 0 && var1158 < var1193.hei) {
                                                    var1199 = var1193.collisions;
                                                    var1200 = var1193.wid;
                                                    var1202 = var83 + var1158 * var1200;
                                                    var1204 = var1199[var1202];
                                                    if (var1204 & 8 != 0) {
                                                        if (var83 < 0 || var83 >= var1193.wid || var1158 + 1 < 0 || var1158 + 1 >= var1193.hei || var1193.collisions[var83 + (var1158 + 1) * var1193.wid] & 1 != 0) {
                                                            var92 = var83 >= 0 && var83 < var1193.wid && var1158 - 1 >= 0 && var1158 - 1 < var1193.hei && var1193.collisions[var83 + (var1158 - 1) * var1193.wid] & 512 != 0;
                                                        } else {
                                                            var92 = true;
                                                        }
                                                    } else {
                                                        var92 = false;
                                                    }
                                                } else {
                                                    var92 = false;
                                                }
                                            } else {
                                                var92 = false;
                                            }
                                        }
                                        if (!var92) {
                                            if (owner11._level == null) {
                                                var1247 = null;
                                            } else {
                                                var1247 = owner11._level.map;
                                            }
                                            var1249 = cast(null, Int);
                                            wid11 = var1247.wid;
                                            var1252 = var83 + var1158 * var1247.wid;
                                            if (var1252 >= var1247.fastSpots.length) {
                                                var94 = false;
                                            } else {
                                                fastSpots4 = cast var1247.fastSpots;
                                                var1257 = var1247.fastSpots[var1252];
                                                if (var1257 != null) {
                                                    if (var1249 > 31) {
                                                        var1261 = var1257.high;
                                                    } else {
                                                        var1261 = var1257.low;
                                                    }
                                                    var94 = var1261 & 1 << var1249 != 0;
                                                } else {
                                                    var94 = false;
                                                }
                                            }
                                        } else {
                                            var94 = true;
                                        }
                                        if (!var94) {
                                            var1157 = false;
                                            break;
                                        }
                                        var1267 = var1156 - var1152;
                                        var1156 = var1267;
                                        if (var1267 < 0) {
                                            var83 += var84;
                                            var1156 += var1149;
                                        }
                                    }
                                } else {
                                    var1273 = var920 + 1;
                                    for (var1274 in var918...var1273) {
                                        if (owner11._level == null) {
                                            var1276 = null;
                                        } else {
                                            var1276 = owner11._level.map;
                                        }
                                        if (var1274 >= 0 && var1274 < var1276.wid && var83 >= 0 && var83 < var1276.hei) {
                                            if (var1274 >= 0 && var1274 < var1276.wid && var83 >= 0 && var83 < var1276.hei) {
                                                wid12 = var1276.wid;
                                                var1298 = var1276.collisions[var1274 + var83 * var1276.wid] & 1 != 0;
                                            } else {
                                                var1298 = true;
                                            }
                                            if (var1298) {
                                                wid13 = var1276.wid;
                                                if (var1276.collisions[var1274 + var83 * var1276.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner11._level == null) {
                                                            var1312 = null;
                                                        } else {
                                                            var1312 = owner11._level.map;
                                                        }
                                                        if (var1274 >= 0 && var1274 < var1312.wid && var83 >= 0 && var83 < var1312.hei) {
                                                            var1318 = var1312.collisions;
                                                            var1319 = var1312.wid;
                                                            var1321 = var1274 + var83 * var1319;
                                                            var1323 = var1318[var1321];
                                                            if (var1323 & 8 != 0) {
                                                                if (var1274 < 0 || var1274 >= var1312.wid || var83 + 1 < 0 || var83 + 1 >= var1312.hei || var1312.collisions[var1274 + (var83 + 1) * var1312.wid] & 1 != 0) {
                                                                    var1367 = var1274 >= 0 && var1274 < var1312.wid && var83 - 1 >= 0 && var83 - 1 < var1312.hei && var1312.collisions[var1274 + (var83 - 1) * var1312.wid] & 512 != 0;
                                                                } else {
                                                                    var1367 = true;
                                                                }
                                                            } else {
                                                                var1367 = false;
                                                            }
                                                        } else {
                                                            var1367 = false;
                                                        }
                                                    } else {
                                                        var1367 = false;
                                                    }
                                                } else {
                                                    var1367 = true;
                                                }
                                            } else {
                                                var1367 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner11._level == null) {
                                                    var1312 = null;
                                                } else {
                                                    var1312 = owner11._level.map;
                                                }
                                                if (var1274 >= 0 && var1274 < var1312.wid && var83 >= 0 && var83 < var1312.hei) {
                                                    var1318 = var1312.collisions;
                                                    var1319 = var1312.wid;
                                                    var1321 = var1274 + var83 * var1319;
                                                    var1323 = var1318[var1321];
                                                    if (var1323 & 8 != 0) {
                                                        if (var1274 < 0 || var1274 >= var1312.wid || var83 + 1 < 0 || var83 + 1 >= var1312.hei || var1312.collisions[var1274 + (var83 + 1) * var1312.wid] & 1 != 0) {
                                                            var1367 = var1274 >= 0 && var1274 < var1312.wid && var83 - 1 >= 0 && var83 - 1 < var1312.hei && var1312.collisions[var1274 + (var83 - 1) * var1312.wid] & 512 != 0;
                                                        } else {
                                                            var1367 = true;
                                                        }
                                                    } else {
                                                        var1367 = false;
                                                    }
                                                } else {
                                                    var1367 = false;
                                                }
                                            } else {
                                                var1367 = false;
                                            }
                                        }
                                        if (!var1367) {
                                            if (owner11._level == null) {
                                                var1369 = null;
                                            } else {
                                                var1369 = owner11._level.map;
                                            }
                                            var1371 = cast(null, Int);
                                            wid14 = var1369.wid;
                                            var1374 = var1274 + var83 * var1369.wid;
                                            if (var1374 >= var1369.fastSpots.length) {
                                                var1377 = false;
                                            } else {
                                                fastSpots5 = cast var1369.fastSpots;
                                                var1380 = var1369.fastSpots[var1374];
                                                if (var1380 != null) {
                                                    if (var1371 > 31) {
                                                        var1384 = var1380.high;
                                                    } else {
                                                        var1384 = var1380.low;
                                                    }
                                                    var1377 = var1384 & 1 << var1371 != 0;
                                                } else {
                                                    var1377 = false;
                                                }
                                            }
                                        } else {
                                            var1377 = true;
                                        }
                                        if (!var1377) {
                                            var1157 = false;
                                            break;
                                        }
                                        var1390 = var1156 - var1152;
                                        var1156 = var1390;
                                        if (var1390 < 0) {
                                            var83 += var84;
                                            var1156 += var1149;
                                        }
                                    }
                                }
                                var873 = var1157;
                            }
                        } else {
                            var1394 = var882;
                            var1395 = var895;
                            var1396 = var904;
                            var1397 = var917;
                            if (false) {
                                var95 = owner11.isPositionEmptyWithoutOneWay;
                            } else {
                                var95 = owner11.isPositionEmpty;
                            }
                            if (var95(var882, var895) && var95(var904, var917)) {
                                var1401 = var917 - var895;
                                var1402 = var904 - var882;
                                var1404 = (var1401 < 0 ? -var1401 : var1401);
                                var1406 = (var1402 < 0 ? -var1402 : var1402);
                                var1407 = var1404 > var1406;
                                if (var1404 > var1406) {
                                    var1394 = var895;
                                    var1395 = var882;
                                    var1396 = var917;
                                    var1397 = var904;
                                }
                                if (var1396 < var1394) {
                                    var1408 = var1394;
                                    var1394 = var1396;
                                    var1396 = var1408;
                                    var1409 = var1395;
                                    var1395 = var1397;
                                    var1397 = var1409;
                                }
                                var1410 = var1396 - var1394;
                                var1411 = var1397 - var1395;
                                var1415 = Math.floor((var1397 - var1395 < 0 ? -var1411 : var1411));
                                var1419 = Math.floor(var1410 / 2.0);
                                var1420 = var1395;
                                var1421 = (var1395 < var1397 ? 1 : -1);
                                var1422 = true;
                                if (var1407) {
                                    var1425 = var1396 + 1;
                                    for (var1426 in var1394...var1425) {
                                        var1427 = var95(var1420, var1426);
                                        if (!var1427) {
                                            var1422 = false;
                                            break;
                                        }
                                        var1429 = var1419 - var1415;
                                        var1419 = var1429;
                                        if (var1429 < 0) {
                                            var1420 += var1421;
                                            var1419 += var1410;
                                        }
                                    }
                                } else {
                                    var1435 = var1396 + 1;
                                    for (var1436 in var1394...var1435) {
                                        var1437 = var95(var1436, var1420);
                                        if (!var1437) {
                                            var1422 = false;
                                            break;
                                        }
                                        var1439 = var1419 - var1415;
                                        var1419 = var1439;
                                        if (var1439 < 0) {
                                            var1420 += var1421;
                                            var1419 += var1410;
                                        }
                                    }
                                }
                                var873 = var1422;
                            } else {
                                var873 = false;
                            }
                        }
                    }
                    if (!var873) {
                        var1443 = e1._level;
                        map2 = e1._level.map;
                        e1Cx19 = e1.cx;
                        e1Cy19 = e1.cy;
                        if (e1Cx19 >= 0 && e1Cx19 < map2.wid && e1Cy19 >= 0 && e1Cy19 < map2.hei) {
                            wid15 = map2.wid;
                            var1463 = map2.collisions[e1Cx19 + e1Cy19 * map2.wid] & 1 != 0;
                        } else {
                            var1463 = true;
                        }
                        var1465 = !var1463;
                    } else {
                        var1465 = false;
                    }
                } else {
                    var1465 = true;
                }
                if (var1465) {
                    continue;
                }
                this.hitFromWeapon(e1);
            }
        }
        var ownerCd3: tool.Cooldown = this.owner.cd;
        var var1472: Float = 0.03 * this.owner.cd.baseFps;
        if (ownerCd3.fastCheck.exists(1289748480)) {
            var1476 = true;
        } else {
            var var1481: Float = Math.ffloor(var1472 * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd3.fastCheck.get(1289748480);
            if (get3 == null || !(var1481 < get3.frames) || !false) {
                if (var1481 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var1481;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(1289748480, var1481);
                        ownerCd3.fastCheck.set(1289748480, cdInst2);
                        ownerCd3.cdList.push(cdInst2);
                    }
                }
            }
            var1476 = false;
        }
        if (!var1476) {
            this.owner._level.fx.burningHand(this.get_shootX(), this.get_shootY(), this.owner.dir);
            var dist: Int = 0;
            while (true) {
                var1509 = dist;
                if (this.areas != null) {
                    var1514 = this.areas[super.get_cycle()];
                } else {
                    var1514 = null;
                }
                widPx12 = var1514.widPx;
                if (var1509 < var1514.widPx / 24.0) {
                    owner12 = this.owner;
                    map3 = this.owner._level.map;
                    owner13 = this.owner;
                    ownerCx3 = this.owner.cx;
                    owner14 = this.owner;
                    var1528 = ownerCx3 + this.owner.dir * dist;
                    owner15 = this.owner;
                    var1532 = this.owner.cy - 1;
                    if (var1528 >= 0 && var1528 < map3.wid && var1532 >= 0 && var1532 < map3.hei) {
                        wid16 = map3.wid;
                        var1549 = map3.collisions[var1528 + var1532 * map3.wid] & 1 != 0;
                    } else {
                        var1549 = true;
                    }
                    var1550 = !var1549;
                } else {
                    var1550 = false;
                }
                if (!var1550) {
                    break;
                }
                dist++;
            }
            if (dist > 1) {
                this.owner._level.fx.fireThrow(this.get_shootX() - this.owner.dir * 8, this.get_shootY(), this.owner.dir, dist * 24, this.owner);
            }
        }
        var ownerCd5: tool.Cooldown = this.owner.cd;
        var ownerCd4: tool.Cooldown = this.owner.cd;
        var var1578: Float = (0.2 + Math.random() * 0.04999999999999999) * ownerCd4.baseFps;
        if (ownerCd5.fastCheck.exists(1291845632)) {
            var1582 = true;
        } else {
            var var1587: Float = Math.ffloor(var1578 * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = ownerCd5.fastCheck.get(1291845632);
            if (get4 == null || !(var1587 < get4.frames) || !false) {
                if (var1587 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        ownerCd5.cdList.remove(get4);
                        get4.frames = 0.0;
                        ownerCd5.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var1587;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(1291845632, var1587);
                        ownerCd5.fastCheck.set(1291845632, cdInst3);
                        ownerCd5.cdList.push(cdInst3);
                    }
                }
            }
            var1582 = false;
        }
        if (!var1582) {
            var var1608: pr.Level = this.owner._level;
            var shootX: Float = this.get_shootX();
            var ownerDir: Int = this.owner.dir;
            var var1616: Float = Math.random() * 100.0;
            var l: FlashLight = FlashLight.create(var1608, shootX + ownerDir * (20.0 + var1616), this.get_shootY() + Math.random() * 10.0 * (Std.random(2) * 2 - 1), 14225681, 24.0 * (4.0 + Math.random() * 2.0), 2.0 + Math.random(), 0.35 + Math.random() * 0.10000000000000003, null);
            l.light.shader.decayStart__ = 0.2;
        }
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var var14: String;
        var var33: Bool;
        var var34: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var84: Bool;
        super.hitFromWeapon(e, _cycle);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            switch (kind2) {
                case Weapon(enumParam95):
                    var14 = enumParam95;
                case Active(enumParam96):
                    var14 = enumParam96;
                case Talisman(enumParam97):
                    var14 = enumParam97;
                case BagItem(enumParam98):
                    var14 = enumParam98;
                case __D_Passive:
                    var14 = null;
                case Consumable(enumParam99):
                    var14 = enumParam99;
                case PreciousLoot(enumParam100):
                    var14 = enumParam100;
                case Meta(enumParam101):
                    var14 = enumParam101;
                case Perk(enumParam102):
                    var14 = enumParam102;
                case Skin(enumParam103):
                    var14 = enumParam103;
                case Head(enumParam104):
                    var14 = enumParam104;
                case Aspect(enumParam105):
                    var14 = enumParam105;
                case BossRushStatueUnlock(enumParam106):
                    var14 = enumParam106;
            }
            item3._itemData = dataItem.byId.get(var14);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        a.dmgType = DamageType.Fire;
        a.setTag(2, e.affects[94].length > 0);
        tool.atk.AttackUtils.hit(a, e);
        if (a.isSuccess()) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var65: Int = 1287651328 | (e.__uid & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var68: Float = cast(super.get_curSkillInf().props.limit, Float) * ownerCd2.baseFps;
            if (ownerCd.fastCheck.exists(var65)) {
                var33 = true;
            } else {
                var34 = Math.ffloor(var68 * 1000.0);
                var34 /= 1000.0;
                get2 = ownerCd.fastCheck.get(var65);
                if (get2 == null || !(var34 < get2.frames) || !false) {
                    if (var34 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            ownerCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            ownerCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var34;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var65, var34);
                            ownerCd.fastCheck.set(var65, cdInst);
                            ownerCd.cdList.push(cdInst);
                        }
                    }
                }
                var33 = false;
            }
            var84 = !var33;
        } else {
            var84 = false;
        }
        if (var84) {
            var dotDmg: Float = this.owner.getDoTValue(this.item, inf.props.dps, e, this);
            e.setAffectS(88, cast(inf.props.duration, Float), dotDmg, null);
        }
    }
}
