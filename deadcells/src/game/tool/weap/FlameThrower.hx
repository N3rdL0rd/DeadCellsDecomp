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
    public var firing: Bool = false;

    public function new(o: en.Hero, i: tool.InventItem) {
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
            this.l.shader.intensity__ += (2.0 + Math.random() - this.l.shader.intensity__) * 0.2;
        } else {
            var lShader: Pkg_shader_PointLight = this.l.shader;
            lShader.intensity__ *= 0.9;
        }
    }

    public function tick(): Void {
        var ownerCd: tool.Cooldown = this.owner.cd;
        var ownerCd2: tool.Cooldown = this.owner.cd;
        var var105: Float = cast(super.get_curSkillInf().props.tick, Float) * ownerCd2.baseFps;
        var var14: Bool;
        if (ownerCd.fastCheck.exists(1285554176)) {
            var14 = true;
        } else {
            ownerCd._setF(1285554176, var105, false);
            var14 = false;
        }
        if (!var14) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                var var28: String;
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
                var fx2: Fx;
                fx2 = this.owner._level.fx;
                var var34: tool.Area;
                if (this.areas != null) {
                    var34 = this.areas[super.get_cycle()];
                } else {
                    var34 = null;
                }
                fx2.debugArea(var34, null);
            }
            var var151: tool.Area;
            if (this.areas != null) {
                var151 = this.areas[super.get_cycle()];
            } else {
                var151 = null;
            }
            var var157: Int = Std.int(var151.widPx / 24.0);
            for (d in 2...var157) {
                var owner2: en.Hero;
                owner2 = this.owner;
                var ownerCx: Int;
                ownerCx = this.owner.cx;
                var owner3: en.Hero;
                owner3 = this.owner;
                var var161: Int;
                var161 = ownerCx + this.owner.dir * d;
                var owner4: en.Hero;
                owner4 = this.owner;
                var sightCheckCase2: Bool;
                sightCheckCase2 = this.owner.sightCheckCase(var161, this.owner.cy, false, null);
                if (sightCheckCase2) {
                    var owner5: en.Hero;
                    owner5 = this.owner;
                    var var167: pr.Level;
                    var167 = this.owner._level;
                    var owner6: en.Hero;
                    owner6 = this.owner;
                    var ownerCx2: Int;
                    ownerCx2 = this.owner.cx;
                    var owner7: en.Hero;
                    owner7 = this.owner;
                    var var173: Int;
                    var173 = ownerCx2 + this.owner.dir * d;
                    var owner8: en.Hero;
                    owner8 = this.owner;
                    var ownerCy: Int;
                    ownerCy = this.owner.cy;
                    var infProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    infProps = inf.props;
                    var propsAoeDuration: Float;
                    propsAoeDuration = cast(inf.props.aoeDuration, Float);
                    var infProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    infProps2 = inf.props;
                    var propsDuration: Float;
                    propsDuration = cast(inf.props.duration, Float);
                    var infProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    infProps3 = inf.props;
                    var propsDps: Dynamic;
                    propsDps = inf.props.dps;
                    var item4: tool.InventItem;
                    item4 = this.item;
                    var relevantTierFor: Int;
                    relevantTierFor = this.owner.getRelevantTierFor(this.item);
                    var scaleHeroValueToTier2: Float;
                    scaleHeroValueToTier2 = Const.scaleHeroValueToTier(propsDps, relevantTierFor);
                    var item5: tool.InventItem;
                    item5 = this.item;
                    var damageBonus: Float;
                    damageBonus = this.item.getDamageBonus();
                    var item6: tool.InventItem;
                    item6 = this.item;
                    var167.addAreaAffectS(var173, ownerCy, propsAoeDuration, 88, propsDuration, scaleHeroValueToTier2 * (1.0 + damageBonus), cast this.item.affixes);
                }
            }
            var owner9: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner9._team == null) {
                e = null;
            } else {
                var var190: tool.Team;
                var190 = owner9._team;
                e = var190.opponentsIterator.reset(var190);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var owner10: en.Hero;
                owner10 = this.owner;
                var e1CanBeHitBy: Bool;
                e1CanBeHitBy = e1.canBeHitBy(this.owner);
                var var833: Bool;
                if (e1CanBeHitBy) {
                    var var200: tool.Area;
                    if (this.areas != null) {
                        var200 = this.areas[super.get_cycle()];
                    } else {
                        var200 = null;
                    }
                    var var206: Bool;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (var200.isCircle) {
                                var var209: Float;
                                if (var200.relativeTo == null) {
                                    var209 = var200.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = var200.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var var216: Float;
                                    var216 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = var200.relativeTo;
                                    var209 = var216 + var200.x * var200.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var var226: Float;
                                var226 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var var228: Float;
                                var228 = var226 - e1.radius;
                                var widPx2: Float;
                                widPx2 = var200.widPx;
                                var var56: Bool;
                                if (var209 >= var228 - var200.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var240: Float;
                                    if (var200.relativeTo == null) {
                                        var240 = var200.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = var200.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var var247: Float;
                                        var247 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = var200.relativeTo;
                                        var240 = var247 + var200.x * var200.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var var258: Float;
                                    var258 = (e1Cx4 + e1.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var var260: Float;
                                    var260 = var258 + e1.radius;
                                    var widPx3: Float;
                                    widPx3 = var200.widPx;
                                    var56 = var240 < var260 + var200.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var56 = false;
                                }
                                var var57: Bool;
                                if (var56) {
                                    var var272: Float;
                                    if (var200.relativeTo == null) {
                                        var272 = var200.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = var200.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var var288: Float;
                                            var288 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = var200.relativeTo;
                                            var272 = var288 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = var200.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var var301: Float;
                                            var301 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            var272 = var301 - relativeTo9.hei * 0.5 + var200.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var var312: Float;
                                    var312 = (e1Cy2 + e1.yr) * 24.0;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var var316: Float;
                                    var316 = var312 - e1.hei * 0.5;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var var320: Float;
                                    var320 = var316 - e1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = var200.widPx;
                                    var57 = var272 >= var320 - var200.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var57 = false;
                                }
                                if (var57) {
                                    var var332: Float;
                                    if (var200.relativeTo == null) {
                                        var332 = var200.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = var200.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var var348: Float;
                                            var348 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = var200.relativeTo;
                                            var332 = var348 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = var200.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var var361: Float;
                                            var361 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            var332 = var361 - relativeTo13.hei * 0.5 + var200.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var var372: Float;
                                    var372 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var var376: Float;
                                    var376 = var372 - e1.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var var380: Float;
                                    var380 = var376 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = var200.widPx;
                                    var206 = var332 < var380 + var200.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var206 = false;
                                }
                            } else {
                                var var394: Float;
                                if (var200.relativeTo == null) {
                                    var394 = var200.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = var200.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var var401: Float;
                                    var401 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = var200.relativeTo;
                                    var394 = var401 + var200.x * var200.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var var412: Float;
                                var412 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var var414: Float;
                                var414 = var412 - e1.radius;
                                var widPx6: Float;
                                widPx6 = var200.widPx;
                                var var445: Bool;
                                if (var394 >= var414 - var200.widPx * 0.5) {
                                    var var420: Float;
                                    if (var200.relativeTo == null) {
                                        var420 = var200.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = var200.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var var427: Float;
                                        var427 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = var200.relativeTo;
                                        var420 = var427 + var200.x * var200.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var var438: Float;
                                    var438 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var var440: Float;
                                    var440 = var438 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = var200.widPx;
                                    var445 = var420 < var440 + var200.widPx * 0.5;
                                } else {
                                    var445 = false;
                                }
                                var var500: Bool;
                                if (var445) {
                                    var var447: Float;
                                    if (var200.relativeTo == null) {
                                        var447 = var200.y;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = var200.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var var463: Float;
                                            var463 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = var200.relativeTo;
                                            var447 = var463 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = var200.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var var476: Float;
                                            var476 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            var447 = var476 - relativeTo21.hei * 0.5 + var200.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var var487: Float;
                                    var487 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var var491: Float;
                                    var491 = var487 - e1.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var var495: Float;
                                    var495 = var491 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = var200.heiPx;
                                    var500 = var447 >= var495 - var200.heiPx * 0.5;
                                } else {
                                    var500 = false;
                                }
                                if (var500) {
                                    var var502: Float;
                                    if (var200.relativeTo == null) {
                                        var502 = var200.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = var200.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var var518: Float;
                                            var518 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = var200.relativeTo;
                                            var502 = var518 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = var200.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var var531: Float;
                                            var531 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            var502 = var531 - relativeTo25.hei * 0.5 + var200.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var var542: Float;
                                    var542 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var var546: Float;
                                    var546 = var542 - e1.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var var550: Float;
                                    var550 = var546 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = var200.heiPx;
                                    var206 = var502 < var550 + var200.heiPx * 0.5;
                                } else {
                                    var206 = false;
                                }
                            }
                        } else {
                            if (var200.isCircle) {
                                var var560: Float;
                                if (var200.relativeTo == null) {
                                    var560 = var200.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = var200.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var var565: Float;
                                    var565 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = var200.relativeTo;
                                    var560 = var565 * 24.0 + var200.x * var200.relativeTo.dir;
                                }
                                var var576: Float;
                                if (var200.relativeTo == null) {
                                    var576 = var200.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = var200.relativeTo;
                                    if (var200.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = var200.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var var590: Float;
                                        var590 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = var200.relativeTo;
                                        var576 = var590 * 24.0 - var200.relativeTo.hei * 0.5 + var200.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = var200.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var var604: Float;
                                        var604 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        var576 = var604 * 24.0 - relativeTo31.hei * 0.5 + var200.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var var618: Float;
                                var618 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var var624: Float;
                                var624 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var var628: Float;
                                var628 = var624 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = var200.widPx;
                                var var641: Float;
                                var641 = var200.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var var643: Float;
                                var643 = var641 + e1.radius;
                                var widPx9: Float;
                                widPx9 = var200.widPx;
                                var var645: Float;
                                var645 = var200.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                var206 = (var560 - var618) * (var560 - var618) + (var576 - var628) * (var576 - var628) <= var643 * (var645 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var656: Float;
                                if (var200.relativeTo == null) {
                                    var656 = var200.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = var200.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var var661: Float;
                                    var661 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = var200.relativeTo;
                                    var656 = var661 * 24.0 + var200.x * var200.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var var675: Float;
                                var675 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = var200.widPx;
                                var var679: Float;
                                var679 = var656 - var200.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var var714: Bool;
                                if (var675 >= var679 - e1.radius * 0.75) {
                                    var var686: Float;
                                    if (var200.relativeTo == null) {
                                        var686 = var200.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = var200.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var var691: Float;
                                        var691 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = var200.relativeTo;
                                        var686 = var691 * 24.0 + var200.x * var200.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var var703: Float;
                                    var703 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = var200.widPx;
                                    var var709: Float;
                                    var709 = var686 + var200.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    var714 = var703 * 24.0 < var709 + e1.radius * 0.75;
                                } else {
                                    var714 = false;
                                }
                                var var772: Bool;
                                if (var714) {
                                    var var717: Float;
                                    if (var200.relativeTo == null) {
                                        var717 = var200.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = var200.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var var731: Float;
                                            var731 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = var200.relativeTo;
                                            var717 = var731 * 24.0 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = var200.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var var745: Float;
                                            var745 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            var717 = var745 * 24.0 - relativeTo39.hei * 0.5 + var200.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var var759: Float;
                                    var759 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e1.hei;
                                    var var763: Float;
                                    var763 = var759 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = var200.heiPx;
                                    var var767: Float;
                                    var767 = var717 - var200.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    var772 = var763 >= var767 - e1.radius * 0.75;
                                } else {
                                    var772 = false;
                                }
                                if (var772) {
                                    var var775: Float;
                                    if (var200.relativeTo == null) {
                                        var775 = var200.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = var200.relativeTo;
                                        if (var200.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = var200.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var var789: Float;
                                            var789 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = var200.relativeTo;
                                            var775 = var789 * 24.0 - var200.relativeTo.hei * 0.5 + var200.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = var200.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var var803: Float;
                                            var803 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            var775 = var803 * 24.0 - relativeTo43.hei * 0.5 + var200.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var var817: Float;
                                    var817 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var var821: Float;
                                    var821 = var817 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = var200.heiPx;
                                    var var825: Float;
                                    var825 = var775 + var200.heiPx * 0.5;
                                    var e1Radius10: Float;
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
                var var1465: Bool;
                if (!var833) {
                    var owner11: en.Hero;
                    owner11 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var var859: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var859 = false;
                    } else {
                        var var62: LevelMap;
                        if (owner11._level == null) {
                            var62 = null;
                        } else {
                            var62 = owner11._level.map;
                        }
                        var e1Cx15: Int;
                        e1Cx15 = e1.cx;
                        var e1Cy15: Int;
                        e1Cy15 = e1.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < var62.wid && e1Cy15 >= 0 && e1Cy15 < var62.hei) {
                            var wid4: Int;
                            wid4 = var62.wid;
                            var859 = var62.collisions[e1Cx15 + e1Cy15 * var62.wid] & 1 != 0;
                        } else {
                            var859 = true;
                        }
                    }
                    var var873: Bool;
                    if (var859) {
                        var e1Cx16: Int;
                        e1Cx16 = e1.cx;
                        var var862: Int;
                        var862 = e1.cx - 1;
                        var e1Cy16: Int;
                        e1Cy16 = e1.cy;
                        var873 = owner11.sightCheckCase(var862, e1.cy, false, null) || owner11.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        var cx16: Int;
                        cx16 = owner11.cx;
                        var cx17: Float;
                        cx17 = owner11.cx;
                        var xr9: Float;
                        xr9 = owner11.xr;
                        var var882: Int;
                        var882 = Std.int((cx17 + owner11.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner11.cy;
                        var cy31: Float;
                        cy31 = owner11.cy;
                        var yr16: Float;
                        yr16 = owner11.yr;
                        var var888: Float;
                        var888 = (cy31 + owner11.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner11.hei;
                        var var895: Int;
                        var895 = Std.int((var888 - owner11.hei * 0.5) / 24.0);
                        var e1Cx17: Int;
                        e1Cx17 = e1.cx;
                        var e1Cx18: Float;
                        e1Cx18 = e1.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e1.xr;
                        var var904: Int;
                        var904 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                        var e1Cy17: Int;
                        e1Cy17 = e1.cy;
                        var e1Cy18: Float;
                        e1Cy18 = e1.cy;
                        var e1Yr8: Float;
                        e1Yr8 = e1.yr;
                        var var910: Float;
                        var910 = (e1Cy18 + e1.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e1.hei;
                        var var917: Int;
                        var917 = Std.int((var910 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var918: Int;
                            var918 = var882;
                            var var919: Int;
                            var919 = var895;
                            var var920: Int;
                            var920 = var904;
                            var var68: Int;
                            var68 = var917;
                            var var922: LevelMap;
                            if (owner11._level == null) {
                                var922 = null;
                            } else {
                                var922 = owner11._level.map;
                            }
                            var var63: LevelMap;
                            var var960: Array<Int>;
                            var var961: Int;
                            var var963: Int;
                            var var965: Int;
                            var var74: Bool;
                            if (var882 >= 0 && var882 < var922.wid && var895 >= 0 && var895 < var922.hei) {
                                var var941: Bool;
                                if (var882 >= 0 && var882 < var922.wid && var895 >= 0 && var895 < var922.hei) {
                                    var wid2: Int;
                                    wid2 = var922.wid;
                                    var941 = var922.collisions[var882 + var895 * var922.wid] & 1 != 0;
                                } else {
                                    var941 = true;
                                }
                                if (var941) {
                                    var wid5: Int;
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
                            var var76: Bool;
                            if (!var74) {
                                var var1008: LevelMap;
                                if (owner11._level == null) {
                                    var1008 = null;
                                } else {
                                    var1008 = owner11._level.map;
                                }
                                var var1010: Int;
                                var1010 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var1008.wid;
                                var var1013: Int;
                                var1013 = var882 + var895 * var1008.wid;
                                if (var1013 >= var1008.fastSpots.length) {
                                    var76 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var1008.fastSpots;
                                    var var77: SpotFlags;
                                    var77 = var1008.fastSpots[var1013];
                                    if (var77 != null) {
                                        var var1021: Int;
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
                            var var1137: Bool;
                            if (var76) {
                                var var1027: LevelMap;
                                if (owner11._level == null) {
                                    var1027 = null;
                                } else {
                                    var1027 = owner11._level.map;
                                }
                                var var72: LevelMap;
                                var var1068: Array<Int>;
                                var var1069: Int;
                                var var1071: Int;
                                var var1073: Int;
                                var var78: Bool;
                                if (var904 >= 0 && var904 < var1027.wid && var917 >= 0 && var917 < var1027.hei) {
                                    var var1049: Bool;
                                    if (var904 >= 0 && var904 < var1027.wid && var917 >= 0 && var917 < var1027.hei) {
                                        var wid7: Int;
                                        wid7 = var1027.wid;
                                        var1049 = var1027.collisions[var904 + var917 * var1027.wid] & 1 != 0;
                                    } else {
                                        var1049 = true;
                                    }
                                    if (var1049) {
                                        var wid8: Int;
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
                                var var79: Bool;
                                if (!var78) {
                                    var var1118: LevelMap;
                                    if (owner11._level == null) {
                                        var1118 = null;
                                    } else {
                                        var1118 = owner11._level.map;
                                    }
                                    var var1120: Int;
                                    var1120 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var1118.wid;
                                    var var1123: Int;
                                    var1123 = var904 + var917 * var1118.wid;
                                    if (var1123 >= var1118.fastSpots.length) {
                                        var79 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var1118.fastSpots;
                                        var var1128: SpotFlags;
                                        var1128 = var1118.fastSpots[var1123];
                                        if (var1128 != null) {
                                            var var1132: Int;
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
                                var var1140: Int;
                                var1140 = var917 - var895;
                                var var1141: Int;
                                var1141 = var904 - var882;
                                var var1143: Int;
                                var1143 = (var1140 < 0 ? -var1140 : var1140);
                                var var1145: Int;
                                var1145 = (var1141 < 0 ? -var1141 : var1141);
                                var var1146: Bool;
                                var1146 = var1143 > var1145;
                                if (var1143 > var1145) {
                                    var918 = var895;
                                    var919 = var882;
                                    var920 = var917;
                                    var68 = var904;
                                }
                                if (var920 < var918) {
                                    var var1147: Int;
                                    var1147 = var918;
                                    var918 = var920;
                                    var920 = var1147;
                                    var var1148: Int;
                                    var1148 = var919;
                                    var919 = var68;
                                    var68 = var1148;
                                }
                                var var1149: Int;
                                var1149 = var920 - var918;
                                var var1150: Int;
                                var1150 = var68 - var919;
                                var var1152: Int;
                                var1152 = Math.floor((var68 - var919 < 0 ? -var1150 : var1150));
                                var var1156: Int;
                                var1156 = Math.floor(var1149 / 2.0);
                                var var83: Int;
                                var83 = var919;
                                var var84: Int;
                                var84 = (var919 < var68 ? 1 : -1);
                                var var1157: Bool;
                                var1157 = true;
                                if (var1146) {
                                    var var86: Int;
                                    var86 = var920 + 1;
                                    for (var1158 in var918...var86) {
                                        var var1160: LevelMap;
                                        if (owner11._level == null) {
                                            var1160 = null;
                                        } else {
                                            var1160 = owner11._level.map;
                                        }
                                        var var1193: LevelMap;
                                        var var1199: Array<Int>;
                                        var var1200: Int;
                                        var var1202: Int;
                                        var var1204: Int;
                                        var var92: Bool;
                                        if (var83 >= 0 && var83 < var1160.wid && var1158 >= 0 && var1158 < var1160.hei) {
                                            var var1179: Bool;
                                            if (var83 >= 0 && var83 < var1160.wid && var1158 >= 0 && var1158 < var1160.hei) {
                                                var wid3: Int;
                                                wid3 = var1160.wid;
                                                var1179 = var1160.collisions[var83 + var1158 * var1160.wid] & 1 != 0;
                                            } else {
                                                var1179 = true;
                                            }
                                            if (var1179) {
                                                var wid10: Int;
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
                                        var var94: Bool;
                                        if (!var92) {
                                            var var1247: LevelMap;
                                            if (owner11._level == null) {
                                                var1247 = null;
                                            } else {
                                                var1247 = owner11._level.map;
                                            }
                                            var var1249: Int;
                                            var1249 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var1247.wid;
                                            var var1252: Int;
                                            var1252 = var83 + var1158 * var1247.wid;
                                            if (var1252 >= var1247.fastSpots.length) {
                                                var94 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var1247.fastSpots;
                                                var var1257: SpotFlags;
                                                var1257 = var1247.fastSpots[var1252];
                                                if (var1257 != null) {
                                                    var var1261: Int;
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
                                        var var1267: Int;
                                        var1267 = var1156 - var1152;
                                        var1156 = var1267;
                                        if (var1267 < 0) {
                                            var83 += var84;
                                            var1156 += var1149;
                                        }
                                    }
                                } else {
                                    var var1273: Int;
                                    var1273 = var920 + 1;
                                    for (var1274 in var918...var1273) {
                                        var var1276: LevelMap;
                                        if (owner11._level == null) {
                                            var1276 = null;
                                        } else {
                                            var1276 = owner11._level.map;
                                        }
                                        var var1312: LevelMap;
                                        var var1318: Array<Int>;
                                        var var1319: Int;
                                        var var1321: Int;
                                        var var1323: Int;
                                        var var1367: Bool;
                                        if (var1274 >= 0 && var1274 < var1276.wid && var83 >= 0 && var83 < var1276.hei) {
                                            var var1298: Bool;
                                            if (var1274 >= 0 && var1274 < var1276.wid && var83 >= 0 && var83 < var1276.hei) {
                                                var wid12: Int;
                                                wid12 = var1276.wid;
                                                var1298 = var1276.collisions[var1274 + var83 * var1276.wid] & 1 != 0;
                                            } else {
                                                var1298 = true;
                                            }
                                            if (var1298) {
                                                var wid13: Int;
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
                                        var var1377: Bool;
                                        if (!var1367) {
                                            var var1369: LevelMap;
                                            if (owner11._level == null) {
                                                var1369 = null;
                                            } else {
                                                var1369 = owner11._level.map;
                                            }
                                            var var1371: Int;
                                            var1371 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var1369.wid;
                                            var var1374: Int;
                                            var1374 = var1274 + var83 * var1369.wid;
                                            if (var1374 >= var1369.fastSpots.length) {
                                                var1377 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1369.fastSpots;
                                                var var1380: SpotFlags;
                                                var1380 = var1369.fastSpots[var1374];
                                                if (var1380 != null) {
                                                    var var1384: Int;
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
                                        var var1390: Int;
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
                            var var1394: Int;
                            var1394 = var882;
                            var var1395: Int;
                            var1395 = var895;
                            var var1396: Int;
                            var1396 = var904;
                            var var1397: Int;
                            var1397 = var917;
                            var var95: ((Int, Int) -> Bool);
                            if (false) {
                                var95 = owner11.isPositionEmptyWithoutOneWay;
                            } else {
                                var95 = owner11.isPositionEmpty;
                            }
                            if (var95(var882, var895) && var95(var904, var917)) {
                                var var1401: Int;
                                var1401 = var917 - var895;
                                var var1402: Int;
                                var1402 = var904 - var882;
                                var var1404: Int;
                                var1404 = (var1401 < 0 ? -var1401 : var1401);
                                var var1406: Int;
                                var1406 = (var1402 < 0 ? -var1402 : var1402);
                                var var1407: Bool;
                                var1407 = var1404 > var1406;
                                if (var1404 > var1406) {
                                    var1394 = var895;
                                    var1395 = var882;
                                    var1396 = var917;
                                    var1397 = var904;
                                }
                                if (var1396 < var1394) {
                                    var var1408: Int;
                                    var1408 = var1394;
                                    var1394 = var1396;
                                    var1396 = var1408;
                                    var var1409: Int;
                                    var1409 = var1395;
                                    var1395 = var1397;
                                    var1397 = var1409;
                                }
                                var var1410: Int;
                                var1410 = var1396 - var1394;
                                var var1411: Int;
                                var1411 = var1397 - var1395;
                                var var1415: Int;
                                var1415 = Math.floor((var1397 - var1395 < 0 ? -var1411 : var1411));
                                var var1419: Int;
                                var1419 = Math.floor(var1410 / 2.0);
                                var var1420: Int;
                                var1420 = var1395;
                                var var1421: Int;
                                var1421 = (var1395 < var1397 ? 1 : -1);
                                var var1422: Bool;
                                var1422 = true;
                                if (var1407) {
                                    var var1425: Int;
                                    var1425 = var1396 + 1;
                                    for (var1426 in var1394...var1425) {
                                        var var1427: Bool;
                                        var1427 = var95(var1420, var1426);
                                        if (!var1427) {
                                            var1422 = false;
                                            break;
                                        }
                                        var var1429: Int;
                                        var1429 = var1419 - var1415;
                                        var1419 = var1429;
                                        if (var1429 < 0) {
                                            var1420 += var1421;
                                            var1419 += var1410;
                                        }
                                    }
                                } else {
                                    var var1435: Int;
                                    var1435 = var1396 + 1;
                                    for (var1436 in var1394...var1435) {
                                        var var1437: Bool;
                                        var1437 = var95(var1436, var1420);
                                        if (!var1437) {
                                            var1422 = false;
                                            break;
                                        }
                                        var var1439: Int;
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
                        var var1443: pr.Level;
                        var1443 = e1._level;
                        var map2: LevelMap;
                        map2 = e1._level.map;
                        var e1Cx19: Int;
                        e1Cx19 = e1.cx;
                        var e1Cy19: Int;
                        e1Cy19 = e1.cy;
                        var var1463: Bool;
                        if (e1Cx19 >= 0 && e1Cx19 < map2.wid && e1Cy19 >= 0 && e1Cy19 < map2.hei) {
                            var wid15: Int;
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
        if (!this.owner.cd._hasSetF(1289748480, 0.03 * this.owner.cd.baseFps, false)) {
            this.owner._level.fx.burningHand(this.get_shootX(), this.get_shootY(), this.owner.dir);
            var dist: Int = 0;
            while (true) {
                var var1509: Float;
                var1509 = dist;
                var var1514: tool.Area;
                if (this.areas != null) {
                    var1514 = this.areas[super.get_cycle()];
                } else {
                    var1514 = null;
                }
                var widPx12: Float;
                widPx12 = var1514.widPx;
                var var1550: Bool;
                if (var1509 < var1514.widPx / 24.0) {
                    var owner12: en.Hero;
                    owner12 = this.owner;
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var owner13: en.Hero;
                    owner13 = this.owner;
                    var ownerCx3: Int;
                    ownerCx3 = this.owner.cx;
                    var owner14: en.Hero;
                    owner14 = this.owner;
                    var var1528: Int;
                    var1528 = ownerCx3 + this.owner.dir * dist;
                    var owner15: en.Hero;
                    owner15 = this.owner;
                    var var1532: Int;
                    var1532 = this.owner.cy - 1;
                    var var1549: Bool;
                    if (var1528 >= 0 && var1528 < map3.wid && var1532 >= 0 && var1532 < map3.hei) {
                        var wid16: Int;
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
        var var1582: Bool;
        if (ownerCd5.fastCheck.exists(1291845632)) {
            var1582 = true;
        } else {
            ownerCd5._setF(1291845632, var1578, false);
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
        super.hitFromWeapon(e, _cycle);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var14: String;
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
        var var84: Bool;
        if (a.isSuccess()) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var var65: Int = 1287651328 | (e.__uid & 2097151);
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var68: Float = cast(super.get_curSkillInf().props.limit, Float) * ownerCd2.baseFps;
            var var33: Bool;
            if (ownerCd.fastCheck.exists(var65)) {
                var33 = true;
            } else {
                ownerCd._setF(var65, var68, false);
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
