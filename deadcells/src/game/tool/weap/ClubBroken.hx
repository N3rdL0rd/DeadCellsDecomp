// This file has been completely decompiled.
package tool.weap;

import level.Platform;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.misc.Color;
import libs.misc.Lib;
class ClubBroken extends tool.Cooldown.Weapon {
    public var woodRechargeFXDone: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.woodRechargeFXDone = true;
        super(o, i);
        i.getCountdown = function(): { var i: Int; @:optional var max: Null<Int>; } {
        var var9: Float;
        var var34: Float;
        var var10: Float = 0.0;
        var var43: Int;
        var var47: Int;
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.fastCheck.exists(1304428544 | (this.item.permanentId & 2097151)) || this.owner == null || this.owner.cd == null) {
            var9 = 0.0;
        } else {
            var get2: tool.Cooldown.CdInst = this.owner.cd.fastCheck.get(1304428544 | (this.item.permanentId & 2097151));
            if (get2 == null) {
                var34 = 0.0;
            } else {
                var34 = get2.frames;
            }
            var10 = var34 / this.owner.cd.baseFps;
            var9 = var10;
        }
        if (var10 > 0.0) {
            var var40: Int = Std.int(var10 + 0.5);
            var43 = (var40 < var9 ? var40 + 1 : var40);
        } else {
            if (var10 < 0.0) {
                var47 = Std.int(var10 - 0.5);
                var43 = (var47 < var9 ? var47 + 1 : var47);
            } else {
                var43 = 0;
            }
        }
        var var53: Int = (var43 > 0 ? var43 : 0);
        return { i: var53, max: null };
    };
        if (i.hasAffix("Legendary") && !i.hasAffix(this.itemInf.legendAffixes[0].affix)) {
            var affix: { var affix: String; } = null;
            for (affix_it in (cast (cast Data.item.byId.get("Club") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; }).legendAffixes : Array<{ var affix: String; }>)) {
                affix = affix_it;
                i.removeOneAffix(affix.affix);
            }
            for (affix in this.itemInf.legendAffixes) {
                i.addAffix(affix.affix);
            }
        }
    }

    public override function onExecute(): Bool {
        var var46: Float;
        var var50: Float;
        var var52: Int;
        var pf: Platform;
        var var59: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var var33: Float = (super.isLastCycle() ? 0.25 : 0.1) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var var36: Int = (var33 > 0.0 ? 1 : -1);
            var var44: Float = 0.5 + (owner2.dx + owner2.bdx + (var33 < 0.0 ? -var33 : var33)) * 5.0;
            if (owner2.get_pf() == null) {
                var46 = 0.0;
            } else {
                var50 = owner2.cx + owner2.xr;
                if (var36 == -1) {
                    var52 = owner2.get_pf().left;
                } else {
                    pf = owner2.get_pf();
                    var52 = pf.left + pf.wid - 1 + 1;
                }
                var59 = var50 - var52;
                var46 = (var59 < 0.0 ? -var59 : var59);
            }
            if (var44 < var46) {
                owner2.bump(var33, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var64: tool.Team = owner3._team;
            e = var64.opponentsIterator.reset(var64);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        var ownerDir: Int;
        var propsBump2: Float;
        var var55: Float;
        var var58: Float;
        var propsDuration: Float;
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.owner._level.fx.wood((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 10, this.owner.dir);
            var propsBump: Null<Float> = super.get_curSkillInf().props.bump;
            if (propsBump != (cast 0)) {
                ownerDir = this.owner.dir;
                propsBump2 = cast(super.get_curSkillInf().props.bump, Float);
                var55 = ownerDir * propsBump2;
                var58 = (super.get_cycle() == 0 ? -0.15 : 0.0);
                e.bump(var55, var58, null);
            }
            var props2: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; } = super.get_curSkillInf().props;
            if (props2.duration != null) {
                propsDuration = cast(super.get_curSkillInf().props.duration, Float);
                e.setAffectS(8, propsDuration);
            }
        }
        if (this.item.hasAffix("RebuildOnKill") && e.life <= 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var get2: tool.Cooldown.CdInst = ownerCd.fastCheck.get(1304428544 | (this.item.permanentId & 2097151));
            if (get2 != null) {
                ownerCd.cdList.remove(get2);
                get2.frames = 0.0;
                ownerCd.fastCheck.remove(get2.k);
            }
        }
    }

    public override function fixedUpdate(): Void {
        var var15: Float;
        var cdInst: tool.Cooldown.CdInst;
        super.fixedUpdate();
        if (this.owner.cd.fastCheck.exists(251658240 | (this.item.permanentId & 2097151))) {
            this.woodRechargeFXDone = false;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var var32: Int = 1304428544 | (this.item.permanentId & 2097151);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var get2: tool.Cooldown.CdInst = this.owner.cd.fastCheck.get(251658240 | (this.item.permanentId & 2097151));
            if (get2 == null) {
                var15 = 0.0;
            } else {
                var15 = get2.frames;
            }
            var var49: Float = Math.ffloor(var15 / this.owner.cd.baseFps * ownerCd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = ownerCd2.fastCheck.get(var32);
            if (get3 == null || !(var49 < get3.frames) || !false) {
                if (var49 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        ownerCd2.cdList.remove(get3);
                        get3.frames = 0.0;
                        ownerCd2.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var49;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(var32, var49);
                        ownerCd2.fastCheck.set(var32, cdInst);
                        ownerCd2.cdList.push(cdInst);
                    }
                }
            }
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var get4: tool.Cooldown.CdInst = ownerCd3.fastCheck.get(251658240 | (this.item.permanentId & 2097151));
            if (get4 != null) {
                ownerCd3.cdList.remove(get4);
                get4.frames = 0.0;
                ownerCd3.fastCheck.remove(get4.k);
            }
        }
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.fastCheck.exists(1304428544 | (this.item.permanentId & 2097151))) {
            this.anticipateNext = false;
            if (!super.isCharging()) {
                this.owner.transformInventoryItem(this.item, null);
                this.woodRechargeCompleteFX();
            }
        }
    }

    public override function onAnticipate(): Void {
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.fastCheck.exists(1304428544 | (this.item.permanentId & 2097151))) {
            this.anticipateNext = false;
        }
    }

    public function woodRechargeFX(): Void {
        this.woodRechargeFXDone = true;
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this.owner._level.fx;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var fx: Fx = fx2;
        var fxTile: tool.FxTileCache = assetsFxTile;
        var hero: en.Hero = this.owner;
        GRID = 24;
        var n: Int = 50;
        var i: Int = 0;
        while (i < n) {
            i++;
            var p: HParticle = fx.allocBgNormal(fxTile._fxGibWood[Std.random(fxTile._fxGibWood.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 300.0, true), (hero.cy + hero.yr) * 24.0 - hero.hei * 0.5 + rnd(0.0, 150.0, true), (null : { var __alloc: Int; }));
            var var101: Float = rnd(0.0, 0.4);
            var var105: Float = 16777215 >>> 16;
            var var111: Float = ((0 >>> 16) - var105) * var101;
            var var112: Float = var105 + var111;
            p.r = Std.int((var105 + var111 > 0.0 ? var112 + 0.5 : (var112 < 0.0 ? var112 - 0.5 : 0.0))) / 255.0;
            var var126: Float = 16777215 >>> 8 & 255;
            var var134: Float = var126 + ((0 >>> 8 & 255) - var126) * var101;
            p.g = Std.int((var134 > 0.0 ? var134 + 0.5 : (var134 < 0.0 ? var134 - 0.5 : 0.0))) / 255.0;
            var var146: Float = 16777215 & 255;
            var var151: Float = ((0 & 255) - var146) * var101;
            var var152: Float = var146 + var151;
            p.b = Std.int((var146 + var151 > 0.0 ? var152 + 0.5 : (var152 < 0.0 ? var152 - 0.5 : 0.0))) / 255.0;
            p.scaleX = p.scaleY = rnd(0.5, 1.5);
            p.setFadeS(1.0, 0.3, 1.5);
            p.rotation = rnd(0.0, 6.28);
            p.dr = rnd(0.1, 0.3, true);
            p.set_lifeS(rnd(1.0, 2.0));
            p.userData = hero;
            p.onUpdate = fx._attractByEntity;
        }
    }

    public function woodRechargeCompleteFX(): Void {
        var p: HParticle;
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Null<Bool>) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Null<Bool>) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this.owner._level.fx;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var fx: Fx = fx2;
        var fxTile: tool.FxTileCache = assetsFxTile;
        var hero: en.Hero = this.owner;
        GRID = 24;
        var c: Int = 6699527;
        var i: Int = 0;
        while (i < 55) {
            i++;
            p = fx.allocMid(fxTile._fxLongLine[Std.random(fxTile._fxLongLine.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 25.0, true), (hero.cy + hero.yr) * 24.0 - hero.hei * rnd(0.2, 0.8), (null : { var __alloc: Int; }));
            p.setFadeS(rnd(0.4, 0.8), 0.1, 0.2);
            var var113: Float = 16777215 >>> 16;
            var var119: Float = ((6699527 >>> 16) - var113) * 1.0;
            var var120: Float = var113 + var119;
            p.r = Std.int((var113 + var119 > 0.0 ? var120 + 0.5 : (var120 < 0.0 ? var120 - 0.5 : 0.0))) / 255.0;
            var var135: Float = 16777215 >>> 8 & 255;
            var var143: Float = var135 + ((6699527 >>> 8 & 255) - var135) * 1.0;
            p.g = Std.int((var143 > 0.0 ? var143 + 0.5 : (var143 < 0.0 ? var143 - 0.5 : 0.0))) / 255.0;
            var var155: Float = 16777215 & 255;
            var var160: Float = ((6699527 & 255) - var155) * 1.0;
            var var161: Float = var155 + var160;
            p.b = Std.int((var155 + var160 > 0.0 ? var161 + 0.5 : (var161 < 0.0 ? var161 - 0.5 : 0.0))) / 255.0;
            p.dy = rnd(2.0, 4.0, true);
            p.dsX = rnd(0.2, 0.3);
            p.dsFrict = 0.9;
            p.rotation = 1.57;
            p.frictX = p.frictY = rnd(0.92, 0.96);
            p.set_lifeS(rnd(0.2, 0.3));
            p.userData = hero;
            p.onUpdate = fx._trackEntity;
        }
        i = 0;
        while (i < 20) {
            i++;
            p = fx.allocMid(fxTile._fxGibWood[Std.random(fxTile._fxGibWood.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 30.0, true), (hero.cy + hero.yr) * 24.0 - rnd(6.0, 8.0), (null : { var __alloc: Int; }));
            p.setFadeS(rnd(0.4, 0.8), 0.1, 0.2);
            var var233: Float = 16777215 >>> 16;
            var var238: Float = ((c >>> 16) - var233) * 1.0;
            var var239: Float = var233 + var238;
            p.r = Std.int((var233 + var238 > 0.0 ? var239 + 0.5 : (var239 < 0.0 ? var239 - 0.5 : 0.0))) / 255.0;
            var var254: Float = 16777215 >>> 8 & 255;
            var var262: Float = var254 + ((c >>> 8 & 255) - var254) * 1.0;
            p.g = Std.int((var262 > 0.0 ? var262 + 0.5 : (var262 < 0.0 ? var262 - 0.5 : 0.0))) / 255.0;
            var var275: Float = 16777215 & 255;
            var var280: Float = ((c & 255) - var275) * 1.0;
            var var281: Float = var275 + var280;
            p.b = Std.int((var275 + var280 > 0.0 ? var281 + 0.5 : (var281 < 0.0 ? var281 - 0.5 : 0.0))) / 255.0;
            p.dx = rnd(0.0, 2.0) * (p.x < (hero.cx + hero.xr) * 24.0 ? 1 : -1);
            p.gy = -rnd(0.15, 0.32);
            p.rotation = rnd(0.0, 0.05, true);
            p.frictX = p.frictY = rnd(0.85, 0.95);
            var pScaleX: Float = p.scaleX;
            p.scaleX *= rnd(0.5, 0.7, true);
            var pScaleY: Float = p.scaleY;
            p.scaleY *= rnd(0.9, 1.8, true);
            p.scaleMul = rnd(0.9, 0.95);
            p.alphaFlicker = 0.5;
            p.set_lifeS(rnd(0.3, 0.7));
            p.userData = hero;
            p.onUpdate = fx._trackEntity;
        }
        i = 0;
        while (i < 30) {
            i++;
            p = fx.allocMid(fxTile._fxGibWood[Std.random(fxTile._fxGibWood.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 15.0, true), (hero.cy + hero.yr) * 24.0 - rnd(1.0, 3.0), (null : { var __alloc: Int; }));
            var var378: Float = rnd(0.4, 0.6);
            if (var378 < p.a) {
                p.a = var378;
            }
            p.maxAlpha = var378;
            var var384: Float = 16777215 >>> 16;
            var var389: Float = ((c >>> 16) - var384) * 1.0;
            var var390: Float = var384 + var389;
            p.r = Std.int((var384 + var389 > 0.0 ? var390 + 0.5 : (var390 < 0.0 ? var390 - 0.5 : 0.0))) / 255.0;
            var var405: Float = 16777215 >>> 8 & 255;
            var var413: Float = var405 + ((c >>> 8 & 255) - var405) * 1.0;
            p.g = Std.int((var413 > 0.0 ? var413 + 0.5 : (var413 < 0.0 ? var413 - 0.5 : 0.0))) / 255.0;
            var var426: Float = 16777215 & 255;
            var var431: Float = ((c & 255) - var426) * 1.0;
            var var432: Float = var426 + var431;
            p.b = Std.int((var426 + var431 > 0.0 ? var432 + 0.5 : (var432 < 0.0 ? var432 - 0.5 : 0.0))) / 255.0;
            p.dx = rnd(0.0, 2.0, true);
            p.rotation = rnd(0.0, 0.05, true);
            p.frictX = p.frictY = rnd(0.85, 0.95);
            var pScaleX2: Float = p.scaleX;
            p.scaleX *= rnd(0.7, 1.0, true);
            var pScaleY2: Float = p.scaleY;
            p.scaleY *= rnd(0.6, 1.0, true);
            p.scaleMul = rnd(0.9, 0.95);
            p.alphaFlicker = 0.5;
            p.set_lifeS(rnd(0.3, 0.7));
        }
    }

    public override function postUpdate(): Void {
        var var10: Float;
        var get2: tool.Cooldown.CdInst;
        var var43: Float;
        var var14: Bool;
        super.postUpdate();
        if (!this.woodRechargeFXDone) {
            if (this.owner != null && this.owner.cd != null && !this.owner.cd.fastCheck.exists(1304428544 | (this.item.permanentId & 2097151)) || this.owner == null || this.owner.cd == null) {
                var10 = 0.0;
            } else {
                get2 = this.owner.cd.fastCheck.get(1304428544 | (this.item.permanentId & 2097151));
                if (get2 == null) {
                    var43 = 0.0;
                } else {
                    var43 = get2.frames;
                }
                var10 = var43 / this.owner.cd.baseFps;
            }
            var14 = var10 <= 1.0;
        } else {
            var14 = false;
        }
        if (var14) {
            this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_club_ready.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
            this.woodRechargeFX();
        }
    }
}
