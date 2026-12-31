// This file has been completely decompiled.
package en;

import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.misc.Color;
import libs.misc.Lib;
import en.loot.HealDrop;
import en.loot.Ammo;

class NecromancySpot extends Entity implements en.interfaces.INecromancable {
    @:generated public static var __eclids: Array<Int> = [11059, 38538];

    @:s public var mobKind: String;
    @:s public var activator: en.mob.Necromant;
    public var flameBobSpeed: Float;
    public var bobDist: Float;
    public var smallSoul: en.SmallSoul;

    public function new(lvl: pr.Level, x: Int, y: Int, kind: String) {
        super(lvl, x, y);
        this.hei = 36.0;
        this.radius = this.hei / 2.0;
        super.set_targetable(false);
        super.disableAllPhysics();
        this.mobKind = kind;
        this.activator = null;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(683671552, 3.0 * this.cd.baseFps, false);
    }

    public function get_activated(): Bool {
        return this.activator != null;
    }

    public function canStartNecromancy(): Bool {
        if (!this.get_activated() && !this.cd.fastCheck.exists(683671552) && !this.cd.fastCheck.exists(685768704)) {
            return this.isOnScreen;
        }
        return false;
    }

    public override function init(): Void {
        super.init();
        this.flameBobSpeed = 0.8 + Math.random() * 0.3999999999999999;
        this.bobDist = 3.0 + Math.random() * 2.0;
        var smallSoul: en.SmallSoul = new en.SmallSoul(this._level, this.cx, this.cy, false);
        smallSoul.init();
        this.smallSoul = smallSoul;
    }

    public override function initGfx(): Void {
        super.initGfx();
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "resurrectDelay") {
            var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
            var sqrt: ((Float) -> Float) = Math.sqrt;
            var sin: ((Float) -> Float) = Math.sin;
            var signMod: ((Float, Float) -> Float) = MLib.hMod;
            var sign: ((Float) -> Int) = MLib.sign;
            var round: ((Float) -> Int) = MLib.round;
            var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
            var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
            var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
            var rad: ((Float) -> Float) = MLib.toRad;
            var rtParticlePow = Math.pow;
            var mod: ((Float, Float) -> Float) = MLib.sMod;
            var min: ((Float, Float) -> Float) = MLib.fmin;
            var max: ((Float, Float) -> Float) = MLib.fmax;
            var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
            var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
            var isNaN: ((Float) -> Bool) = Math.isNaN;
            var isEven: ((Int) -> Bool) = MLib.isEven;
            var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
            var int: ((Int) -> Int) = (v) -> v;
            var imin: ((Int, Int) -> Int) = MLib.min;
            var floor: ((Float) -> Int) = MLib.floor;
            var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
            var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
            var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
            var deg: ((Float) -> Float) = MLib.toDeg;
            var cos: ((Float) -> Float) = Math.cos;
            var fx2: Fx = this._level.fx;
            var headX: Float = super.get_headX();
            var headY: Float = this.get_headY();
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var fxDotWhite2: tool.FxTileCache.FxTile = assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)];
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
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
            var x: Float = headX;
            var y: Float = headY;
            var radius: Float = 7.199999999999999;
            var fxDotWhite: tool.FxTileCache.FxTile = fxDotWhite2;
            var fxLightning: tool.FxTileCache.FxTile = assetsFxTile2._fxLightning[Std.random(assetsFxTile2._fxLightning.length)];
            var colorDisc: Int = 6819281;
            var colorParticles1: Int = 12357623;
            var colorParticles2: Int = 6306536;
            var p: HParticle = fx.allocDisk(x, y, radius, colorDisc, null);
            p.a = 0.5;
            p.set_lifeS(0.15);
            var rtParticleValue58: HParticle = fx.allocRadius(x, y, radius - 10.0, colorDisc, null);
            rtParticleValue58.a = 0.5;
            rtParticleValue58.ds = 0.5;
            rtParticleValue58.dsFrict = 0.6;
            rtParticleValue58.set_lifeS(0.1);
            var n: Int = 30;
            for (i in 0...n) {
                var a: Float = 6.28 * i / n + rnd(0.0, 0.2, true);
                var radius1: Float = radius + rnd(0.0, 10.0, true);
                var px: Float = x + Math.cos(a) * radius1;
                var py: Float = y + Math.sin(a) * radius1;
                var rtParticleValue71: HParticle = fx.allocBg(fxDotWhite, px, py, (null : { var __alloc: Int; }));
                rtParticleValue71.colorize(((irnd(0, 1) == 0 ? colorParticles1 : colorParticles2)));
                rtParticleValue71.alphaFlicker = 0.5;
                rtParticleValue71.gx = rnd(0.0, 0.05, true);
                rtParticleValue71.gy = -rnd(0.0, 0.1);
                rtParticleValue71.frictX = rtParticleValue71.frictY = rnd(0.9, 0.96);
                rtParticleValue71.set_lifeS(rnd(1.5, 3.0));
                var rnd2: Float = rnd(0.1, 0.3);
                var pFps: Float = rtParticleValue71.fps;
                var value: Float = rnd2 * pFps;
                var value2: Float = (value < 0.0 ? 0.0 : value);
                rtParticleValue71.visible = !rtParticleValue71.killed && value2 <= 0.0;
                rtParticleValue71.delayF = value2;
            }
            var rtParticleValue85: Int = 45;
            for (i in 0...rtParticleValue85) {
                var rtParticleValue87: Float = 6.28 * i / rtParticleValue85 + rnd(0.0, 0.2, true);
                var radius2: Float = radius + rnd(0.0, 5.0, true);
                var rtParticleValue89: Float = x + Math.cos(rtParticleValue87) * radius2;
                var rtParticleValue90: Float = y + Math.sin(rtParticleValue87) * radius2;
                var rtParticleValue91: HParticle = fx.allocBg(fxLightning, rtParticleValue89, rtParticleValue90, (null : { var __alloc: Int; }));
                rtParticleValue91.colorize(((irnd(0, 1) == 0 ? colorParticles1 : colorParticles2)));
                rtParticleValue91.scaleX = rtParticleValue91.scaleY = rnd(0.75, 1.25);
                rtParticleValue91.alphaFlicker = 0.5;
                rtParticleValue91.scaleMul = rnd(0.93, 0.96);
                rtParticleValue91.rotation = rtParticleValue87 + 1.57 + rnd(0.0, 0.1, true);
                rtParticleValue91.set_lifeS(rnd(0.8, 1.2));
            }
            this.smallSoul.setActive(true);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(685768704, 1.5 * this.cd.baseFps, false);
        } else {
            if (k == "ressurectDelayAfterBurst") {
            }
        }
    }

    public function activateByNecromant(necromancerSource: en.mob.Necromant): Entity {
        if (!this.canStartNecromancy()) {
            return null;
        }
        this.activator = necromancerSource;
        var dmgTier: Int = this._level.map.mobDmgTier;
        var lifeTier: Int = this._level.map.mobLifeTier;
        var x: Float;
        var y: Float;
        var inf: Rows.MobRow = Data.mob.byId.get(this.mobKind);
        var cy: Int = (inf.genTags & 1 << 4 != 0 ? this._level.map.getCeilY(this.cx, this.cy, null, null) : this.cy);
        var e: en.Mob = en.Mob.create(this.mobKind, this._level, this.cx, cy, dmgTier, lifeTier);
        var v: Int;
        for (l in e.loots) {
            switch ((l : LootType)) {
                case MoneyGold(enumParam486):
                    v = enumParam486;
                    e.addMoneyToLoot(enumParam486, true);
                case MoneyGem(enumParam487):
                    v = enumParam487;
                    e.addMoneyToLoot(enumParam487, false);
                case GenericCell, GenericCellBonus:
                    e.addToLoot(l);
                case Blueprint(_):
                    e.addToLoot(l);
                case InvItem(_):
                    e.addToLoot(l);
                case Ammo(_, _):
                case LeechDrop:
                case HealDrop(_):
                case MoneyGoldCombo(_):
                case MoneyGemCombo(_):
                case Heart(_):
            }
        }
        var eCd: tool.Cooldown = e.cd;
        eCd._setF(505413632, 1.5 * e.cd.baseFps, false);
        var eCd2: tool.Cooldown = e.cd;
        eCd2._setF(262144000, e.cd.baseFps, false);
        this._level.fx.risingMob((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, 0.5, 14305573, 1501552);
        e.setAffectS(8, 0.5);
        e.setAffectS(79, 99999.0);
        e.parent = necromancerSource;
        var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
        var sqrt: ((Float) -> Float) = Math.sqrt;
        var sin: ((Float) -> Float) = Math.sin;
        var signMod: ((Float, Float) -> Float) = MLib.hMod;
        var sign: ((Float) -> Int) = MLib.sign;
        var round: ((Float) -> Int) = MLib.round;
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var rtParticlePow = Math.pow;
        var mod: ((Float, Float) -> Float) = MLib.sMod;
        var min: ((Float, Float) -> Float) = MLib.fmin;
        var max: ((Float, Float) -> Float) = MLib.fmax;
        var lerpColor: ((Int, Int, Float) -> Int) = Color.interpolateInt;
        var lerp: ((Float, Float, Float) -> Float) = MLib.lerp;
        var isNaN: ((Float) -> Bool) = Math.isNaN;
        var isEven: ((Int) -> Bool) = MLib.isEven;
        var irnd: ((Int, Int, ?Bool) -> Int) = Lib.irnd;
        var int: ((Int) -> Int) = (v) -> v;
        var imin: ((Int, Int) -> Int) = MLib.min;
        var floor: ((Float) -> Int) = MLib.floor;
        var distGx: ((Float, Float, Float, Float) -> Float) = MathEx.dist;
        var distBetween: ((Float, Float, Float, Float) -> Float) = Lib.distance;
        var dist: ((Float, Float) -> Float) = MLib.dist2Sq;
        var deg: ((Float) -> Float) = MLib.toDeg;
        var cos: ((Float) -> Float) = Math.cos;
        var fx2: Fx = this._level.fx;
        var assetsFxTile: tool.FxTileCache = Assets.fxTile;
        var activator2: en.mob.Necromant = this.activator;
        if (activator2._infos == null) {
            activator2._infos = Data.mob.byId.get(activator2.type);
        }
        var glowOuterColor: Null<Int> = activator2._infos.glowOuterColor;
        var activator3: en.mob.Necromant = this.activator;
        if (activator3._infos == null) {
            activator3._infos = Data.mob.byId.get(activator3.type);
        }
        var glowInnerColor: Null<Int> = activator3._infos.glowInnerColor;
        var necromant: en.mob.Necromant = this.activator;
        var soul: en.SmallSoul = this.smallSoul;
        var ftime: Float = pr.Game.ME.ftime;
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
        var _assetsTile: tool.FxTileCache = assetsFxTile;
        var colorStart: Null<Int> = glowOuterColor;
        var colorEnd: Null<Int> = glowInnerColor;
        var offset: Int = (necromant.dir > 0 ? 48 : -48);
        var fromX: Float = (necromant.cx + necromant.xr) * 24.0 + offset;
        var fromY: Float = (necromant.cy + necromant.yr) * 24.0 - necromant.hei * 0.5;
        var targetX: Float = (soul.cx + soul.xr) * 24.0;
        var targetY: Float = (soul.cy + soul.yr) * 24.0 - soul.hei * 0.5;
        var ConstGRID: Int = 24;
        var a: Float = atan2(targetY - fromY, targetX - fromX);
        fromX += cos(a) * 25.0;
        fromY += sin(a) * 25.0;
        var d: Float = sqrt(dist(targetX - fromX, targetY - fromY));
        var rnd2: Float = rnd(1.0, 3.0);
        var step: Float = ConstGRID * rnd2;
        var lx: Float = fromX;
        var ly: Float = fromY;
        var n: Int = ceil(d / step);
        for (i in 0...n) {
            var offX: Float = (i != 0 && i != n - 1 ? rnd(2.0, 4.0, true) : 0.0);
            var offY: Float = (i != 0 && i != n - 1 ? rnd(2.0, 4.0, true) : 0.0);
            x = fromX + cos(a) * d * ((1 + i) / n) + offX;
            y = fromY + sin(a) * d * ((1 + i) / n) + offY;
            for (j in 0...5) {
                var ang: Float = atan2(ly - y, lx - x);
                var p: HParticle = fx.allocTop(_assetsTile._fxLongLine[Std.random(_assetsTile._fxLongLine.length)], x + rnd(0.0, 1.0, true), y + rnd(0.0, 1.0, true), (null : { var __alloc: Int; }));
                var c: Int = lerpColor(cast(colorStart, Int), cast(colorEnd, Int), clamp(i / n + 0.5, 0.0, 1.0));
                p.colorize(c);
                p.setFadeS(rnd(0.6, 0.8) * (1.0 - i / n), 0.1 * j, 0.2 + 0.1 * j);
                var pT: h2d.Tile = p.t;
                pT.dx = -Std.int(0.08 * pT.width);
                pT.dy = -Std.int(0.5 * pT.height);
                p.animXr = 0.08;
                p.animYr = 0.5;
                var value: Float = sqrt(dist(x - lx, ly - y)) + step * 0.5 + rnd(0.0, 4.0);
                p.scaleX = value / p.t.width;
                p.scaleY = rnd(1.0, 1.5, true);
                p.rotation = ang + rnd(0.0, 0.02, true);
                p.set_lifeS(rnd(0.2, 0.3));
                var value2: Float = j * (0.2 * i / n);
                p.set_delayS(value2);
            }
            lx = x;
            ly = y;
        }
        this.smallSoul.destroy();
        super.destroy();
        return e;
    }

    public override function get_headY(): Float {
        if (this.cd != null) {
            if (this.cd.fastCheck.exists(683671552)) {
                return (this.cy + this.yr) * 24.0 - this.hei * (1.0 - this.cd._getRatio(683671552));
            }
            return (this.cy + this.yr) * 24.0 - this.hei + Math.cos(pr.Game.ME.ftime * 0.03 * Math.PI * this.flameBobSpeed) * this.bobDist;
        }
        return super.get_headY();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.cd.fastCheck.exists(683671552)) {
            if (!this.cd._hasSetF(687865856, 0.1 * this.cd.baseFps, false)) {
                var wrap: ((Float, Float, Float) -> Float);
                wrap = MLib.fwrap;
                var sqrt: ((Float) -> Float);
                sqrt = Math.sqrt;
                var sin: ((Float) -> Float);
                sin = Math.sin;
                var signMod: ((Float, Float) -> Float);
                signMod = MLib.hMod;
                var sign: ((Float) -> Int);
                sign = MLib.sign;
                var round: ((Float) -> Int);
                round = MLib.round;
                var rnd: ((Float, Float, ?Bool) -> Float);
                rnd = Lib.rnd;
                var randRange: ((Float, Float, (Void -> Float)) -> Float);
                randRange = MLib.frandRange;
                var rand: ((Null<Int>, (Void -> Float)) -> Int);
                rand = MLib.rand;
                var rad: ((Float) -> Float);
                rad = MLib.toRad;
                var pow: ((Float, Float) -> Float);
                pow = Math.pow;
                var mod: ((Float, Float) -> Float);
                mod = MLib.sMod;
                var min: ((Float, Float) -> Float);
                min = MLib.fmin;
                var max: ((Float, Float) -> Float);
                max = MLib.fmax;
                var lerpColor: ((Int, Int, Float) -> Int);
                lerpColor = Color.interpolateInt;
                var lerp: ((Float, Float, Float) -> Float);
                lerp = MLib.lerp;
                var isNaN: ((Float) -> Bool);
                isNaN = Math.isNaN;
                var isEven: ((Int) -> Bool);
                isEven = MLib.isEven;
                var irnd: ((Int, Int, ?Bool) -> Int);
                irnd = Lib.irnd;
                var int: ((Int) -> Int);
                int = (v) -> v;
                var imin: ((Int, Int) -> Int);
                imin = MLib.min;
                var floor: ((Float) -> Int);
                floor = MLib.floor;
                var distGx: ((Float, Float, Float, Float) -> Float);
                var dist: ((Float, Float) -> Float);
                distGx = MathEx.dist;
                var distBetween: ((Float, Float, Float, Float) -> Float);
                distBetween = Lib.distance;
                dist = MLib.dist2Sq;
                var deg: ((Float) -> Float);
                deg = MLib.toDeg;
                var cos: ((Float) -> Float);
                cos = Math.cos;
                var fx: Fx;
                fx = this._level.fx;
                var x: Float;
                x = super.get_headX();
                var y: Float;
                y = this.get_headY();
                var _assetsTile: tool.FxTileCache;
                _assetsTile = Assets.fxTile;
                var getRatio: Float;
                getRatio = this.cd._getRatio(683671552);
                var color: Int;
                color = 12993279;
                var clamp: ((Float, Float, Float) -> Float);
                clamp = MLib.fclamp;
                var ceil: ((Float) -> Int);
                ceil = MLib.ceil;
                var brightnessInt: ((Int, Float) -> Int);
                brightnessInt = Color.brightnessInt;
                var atan2: ((Float, Float) -> Float);
                atan2 = Math.atan2;
                var abs: ((Float) -> Float);
                abs = MLib.fabs;
                var PIHALF: Float;
                PIHALF = 1.5707963267948966;
                var PI2: Float;
                PI2 = 6.283185307179586;
                var PI: Float;
                PI = 3.141592653589793;
                var GRID: Int;
                GRID = 24;
                var ratio: Float;
                ratio = 1.0 - getRatio;
                var maxAlpha: Float;
                maxAlpha = 0.2 + 0.8 * ratio;
                var p: HParticle;
                p = fx.allocBg(_assetsTile._fxDirt[Std.random(_assetsTile._fxDirt.length)], x + rnd(0.0, 2.0, true), y + rnd(0.0, 2.0, true), (null : { var __alloc: Int; }));
                var colorRatio: Float = 1.0;
                var value: Float = (16777215 >>> 16 : UInt);
                var value2: Float = value + (((color >>> 16) : UInt) - value) * colorRatio;
                p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
                var value3: Float = (16777215 >>> 8 & 255 : UInt);
                var value4: Float = value3 + (((color >>> 8 & 255) : UInt) - value3) * colorRatio;
                p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
                var value5: Float = (16777215 & 255 : UInt);
                var value6: Float = value5 + (((color & 255) : UInt) - value5) * colorRatio;
                p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
                p.setFadeS(rnd(0.5, 0.9) * maxAlpha, 0.2, 0.2);
                p.dx = 0.0;
                p.dy = 0.0;
                var rnd2: Float;
                rnd2 = rnd(2.0, 3.0);
                p.scaleX = p.scaleY = rnd2 * ratio;
                p.rotation = rnd(0.0, 6.28);
                p.dr = rnd(0.02, 0.05, true);
                p.ds = 0.1;
                p.dsFrict = 0.8;
                p.frictX = p.frictY = 0.9;
                p.scaleMul = 0.97;
            }
        } else {
            this.smallSoul.setPosPixel(super.get_headX(), this.get_headY());
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.NecromancySpot.__eclids;
    }
}
