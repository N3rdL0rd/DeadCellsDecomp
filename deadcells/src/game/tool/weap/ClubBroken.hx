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
        var value: Float;
        var frames: Float;
        var value2: Float;
        var n: Int;
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.has("customWoodClubAutoTransform" + this.item.permanentId) || this.owner == null || this.owner.cd == null) {
            value2 = 0.0;
            value = value2;
        } else {
            var toolCdInst: tool.Cooldown.ToolCdInst = this.owner.cd.fastCheck.get(this.owner.cd.key("customWoodClubAutoTransform" + this.item.permanentId));
            if (toolCdInst == null) {
                frames = 0.0;
            } else {
                frames = toolCdInst.frames;
            }
            value2 = frames / this.owner.cd.baseFps;
            value = value2;
        }
        if (value2 > 0.0) {
            var n2: Int = Std.int(value2 + 0.5);
            n = (n2 < value ? n2 + 1 : n2);
        } else {
            if (value2 < 0.0) {
                var value3 = Std.int(value2 - 0.5);
                n = (value3 < value ? value3 + 1 : value3);
            } else {
                n = 0;
            }
        }
        return { i: (n > 0 ? n : 0), max: null };
    };
        if (i.hasAffix("Legendary") && !i.hasAffix(this.itemInf.legendAffixes[0].affix)) {
            var rtBatchRecord: Rows.ItemRow2 = cast Data.item.byId.get("Club");
            var rtAffixes = (cast rtBatchRecord.legendAffixes : Array<{ var affix: String; }>);
            var rtBatchI = 0;
            while (rtBatchI < rtAffixes.length) {
                var affix = rtAffixes[rtBatchI++];
                i.removeOneAffix(affix.affix);
            }
            var rtBatchOther = this.itemInf.legendAffixes;
            var rtBatchI = 0;
            while (rtBatchI < rtBatchOther.length) {
                var affix = rtBatchOther[rtBatchI++];
                i.addAffix(affix.affix);
            }
        }
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.3);
        var owner2: en.Hero = this.owner;
        var value: Float = (super.isLastCycle() ? 0.25 : 0.1) * this.owner.dir;
        if (owner2.life > 0 && !owner2.destroyed) {
            var n: Int = (value > 0.0 ? 1 : -1);
            var value2: Float = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
            var absDiff: Float;
            if (owner2.get_pf() == null) {
                absDiff = 0.0;
            } else {
                var ownerCellX: Float;
                ownerCellX = owner2.cx + owner2.xr;
                var left: Int;
                if (n == -1) {
                    left = owner2.get_pf().left;
                } else {
                    var pf: Platform;
                    pf = owner2.get_pf();
                    left = pf.left + pf.wid - 1 + 1;
                }
                var diff: Float;
                diff = ownerCellX - left;
                absDiff = (diff < 0.0 ? -diff : diff);
            }
            if (value2 < absDiff) {
                (cast owner2 : Entity).bump(value, 0.0, true);
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner3._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner3._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (super.canHit(e2, null)) {
                this.hitFromWeapon(e2);
                anyHit = true;
            }
        }
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        if (atk.isSuccess()) {
            this.owner._level.fx.wood((e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, 10, this.owner.dir);
            var propsBump: Null<Float> = super.get_curSkillInf().props.bump;
            if (propsBump != (cast 0)) {
                var ownerDir: Int;
                ownerDir = this.owner.dir;
                var propsBump2: Float;
                propsBump2 = cast(super.get_curSkillInf().props.bump, Float);
                var value: Float;
                value = ownerDir * propsBump2;
                var value2: Float;
                value2 = (super.get_cycle() == 0 ? -0.15 : 0.0);
                e.bump(value, value2, null);
            }
            var props: Rows.StrikeRowProps = super.get_curSkillInf().props;
            if (props.duration != null) {
                var propsDuration: Float;
                propsDuration = cast(super.get_curSkillInf().props.duration, Float);
                e.setAffectS(8, propsDuration);
            }
        }
        if (this.item.hasAffix("RebuildOnKill") && e.life <= 0) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            var toolCdInst: tool.Cooldown.ToolCdInst = ownerCd.fastCheck.get(ownerCd.key("customWoodClubAutoTransform" + this.item.permanentId));
            if (toolCdInst != null) {
                ownerCd.cdList.remove(toolCdInst);
                toolCdInst.frames = 0.0;
                ownerCd.fastCheck.remove(toolCdInst.k);
            }
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.owner.cd.has("autoTransformItem" + this.item.permanentId)) {
            this.woodRechargeFXDone = false;
            var ownerCd2: tool.Cooldown = this.owner.cd;
            var n: Int = 1304428544 | (this.item.permanentId & 2097151);
            var ownerCd: tool.Cooldown = this.owner.cd;
            var toolCdInst: tool.Cooldown.ToolCdInst = this.owner.cd.fastCheck.get(this.owner.cd.key("autoTransformItem" + this.item.permanentId));
            var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
            ownerCd2._setF(n, frames / this.owner.cd.baseFps * ownerCd.baseFps, false);
            var ownerCd3: tool.Cooldown = this.owner.cd;
            var toolCdInst2: tool.Cooldown.ToolCdInst = ownerCd3.fastCheck.get(ownerCd3.key("autoTransformItem" + this.item.permanentId));
            if (toolCdInst2 != null) {
                ownerCd3.cdList.remove(toolCdInst2);
                toolCdInst2.frames = 0.0;
                ownerCd3.fastCheck.remove(toolCdInst2.k);
            }
        }
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.has("customWoodClubAutoTransform" + this.item.permanentId)) {
            this.anticipateNext = false;
            if (!super.isCharging()) {
                this.owner.transformInventoryItem(this.item, null);
                this.woodRechargeCompleteFX();
            }
        }
    }

    public override function onAnticipate(): Void {
        if (this.owner != null && this.owner.cd != null && !this.owner.cd.has("customWoodClubAutoTransform" + this.item.permanentId)) {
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
        var rnd: ((Float, Float, ?Bool) -> Float) = Lib.rnd;
        var randRange: ((Float, Float, (Void -> Float)) -> Float) = MLib.frandRange;
        var rand: ((Null<Int>, (Void -> Float)) -> Int) = MLib.rand;
        var rad: ((Float) -> Float) = MLib.toRad;
        var pow: ((Float, Float) -> Float) = Math.pow;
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
            var rnd2: Float = rnd(0.0, 0.4);
            var red: Float = 16777215 >>> 16;
            var value2: Float = ((0 >>> 16) - red) * rnd2;
            var value3: Float = red + value2;
            p.r = Std.int((red + value2 > 0.0 ? value3 + 0.5 : (value3 < 0.0 ? value3 - 0.5 : 0.0))) / 255.0;
            var green: Float = 16777215 >>> 8 & 255;
            var mixedGreen: Float = green + ((0 >>> 8 & 255) - green) * rnd2;
            p.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
            var blue: Float = 16777215 & 255;
            var value7: Float = ((0 & 255) - blue) * rnd2;
            var value8: Float = blue + value7;
            p.b = Std.int((blue + value7 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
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
        var pow = Math.pow;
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
        var p: HParticle;
        while (i < 55) {
            i++;
            p = fx.allocMid(fxTile._fxLongLine[Std.random(fxTile._fxLongLine.length)], (hero.cx + hero.xr) * 24.0 + rnd(0.0, 25.0, true), (hero.cy + hero.yr) * 24.0 - hero.hei * rnd(0.2, 0.8), (null : { var __alloc: Int; }));
            p.setFadeS(rnd(0.4, 0.8), 0.1, 0.2);
            p.colorize(6699527);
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
            p.colorize(c);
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
            var rnd2: Float = rnd(0.4, 0.6);
            p.maxAlpha = rnd2;
            p.colorize(c);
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
        super.postUpdate();
        var flag: Bool;
        if (!this.woodRechargeFXDone) {
            var value: Float;
            if (this.owner != null && this.owner.cd != null && !this.owner.cd.has("customWoodClubAutoTransform" + this.item.permanentId) || this.owner == null || this.owner.cd == null) {
                value = 0.0;
            } else {
                var toolCdInst: tool.Cooldown.ToolCdInst;
                toolCdInst = this.owner.cd.fastCheck.get(this.owner.cd.key("customWoodClubAutoTransform" + this.item.permanentId));
                var frames: Float = (toolCdInst == null ? 0.0 : toolCdInst.frames);
                value = frames / this.owner.cd.baseFps;
            }
            flag = value <= 1.0;
        } else {
            flag = false;
        }
        if (flag) {
            this.owner._level.lAudio.playEvent(hxd.Res.sfx.weapon.weapon_club_ready, null, null, null);
            this.woodRechargeFX();
        }
    }
}
