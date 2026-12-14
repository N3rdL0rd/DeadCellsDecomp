// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.SpriteBatchGroup;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Color;
import libs.misc.Lib;
import light.LightedLayers;
import tool.Cooldown.__ClosureCtx_23041;
import tool.Cooldown.Weapon;
import en.Active;
class QueenRapier extends tool.Cooldown.Weapon {
    public var sbGroupQueenRapierFx: SpriteBatchGroup;
    public var currentFxScroller: LightedLayers;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        if (this.sbGroupQueenRapierFx != null) {
            this.sbGroupQueenRapierFx.remove();
        }
        this.sbGroupQueenRapierFx = new SpriteBatchGroup([Assets.fxWeapon], null);
        this.sbGroupQueenRapierFx.setBlendMode(h2d.BlendMode.Add);
        this.sbGroupQueenRapierFx.setHasRotationScale(true);
        this.currentFxScroller = this.owner._level.scroller;
        var spriteBatch: { function hasNext(): Bool; function next(): HSpriteBatch; } = this.sbGroupQueenRapierFx.getObjects();
        while (spriteBatch.hasNext()) {
            var spriteBatch1: HSpriteBatch = spriteBatch.next();
            this.owner._level.scroller.addChildAt(spriteBatch1, Const.DP_FOREGROUND_FX);
        }
    }

    public function get_sliceLength(): Float {
        var var17: Null<Float>;
        var propsDistance: Float = cast(this.itemInf.props.distance, Float);
        if (this.item.hasAffix("SuperSlice")) {
            var17 = (cast Data.affix.byId.get("SuperSlice") : { var allowStacking: Bool; @:optional var bonusItem: Array<Dynamic>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<Dynamic>; @:optional var forbiddenItem: Array<Dynamic>; @:optional var forbiddenTags: Array<Dynamic>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<Dynamic>; var sortPriority: Int; @:optional var synergy: Array<Dynamic>; }).props.multiplier;
        } else {
            var17 = cast 1;
        }
        return propsDistance * cast(var17, Float);
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 16;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5;
    }

    public function getStrikeAngle(c: Int): Float {
        var var2: Float;
        if (this.owner.dir > 0) {
            var2 = 0.0;
        } else {
            var2 = Math.PI;
        }
        return var2 + this.owner.dir * cast(this.wInfos.strikeChain[c].props.angle, Float);
    }

    public override function onExecute(): Bool {
        var var37: Int;
        var var45: Float;
        var var47: Float;
        var var51: Float;
        var var53: Int;
        var pf: Platform;
        var var60: Float;
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.isLastCycle()) {
            this.owner.cancelVelocities();
        } else {
            var owner2: en.Hero = this.owner;
            var var34: Float = 0.1 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var37 = (var34 > 0.0 ? 1 : -1);
                var45 = 0.5 + (owner2.dx + owner2.bdx + (var34 < 0.0 ? -var34 : var34)) * 5.0;
                if (owner2.get_pf() == null) {
                    var47 = 0.0;
                } else {
                    var51 = owner2.cx + owner2.xr;
                    if (var37 == -1) {
                        var53 = owner2.get_pf().left;
                    } else {
                        pf = owner2.get_pf();
                        var53 = pf.left + pf.wid - 1 + 1;
                    }
                    var60 = var51 - var53;
                    var47 = (var60 < 0.0 ? -var60 : var60);
                }
                if (var45 < var47) {
                    owner2.bump(var34, 0.0, true);
                }
            }
        }
        var anyHit: Bool = false;
        var owner3: en.Hero = this.owner;
        if (owner3._team == null) {
            e = null;
        } else {
            var var65: tool.Team = owner3._team;
            e = var65.opponentsIterator.reset(var65);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (super.canHit(e1, null)) {
                this.hitFromWeapon(e1);
                anyHit = true;
            }
        }
        this.queenStrikeTrigger();
        return anyHit;
    }

    public override function hitFromWeapon(e: Entity, _cycle: Int = -1): Void {
        super.hitFromWeapon(e, _cycle);
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        tool.atk.AttackUtils.hit(atk, e);
        var angle: Float = this.getStrikeAngle(super.get_cycle());
        var var15: (Void -> Void) = (__anon_36242).bind(__ClosureCtx_23041.Ctx(this.queenStrike, e, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, angle));
        this.owner.delayer.addS(null, var15, cast(this.itemInf.props.duration, Float));
    }

    public override function onLevelChanged(lvl: pr.Level): Void {
        var spriteBatch1: HSpriteBatch;
        if (this.currentFxScroller != lvl.scroller) {
            this.currentFxScroller = lvl.scroller;
            var spriteBatch: { function hasNext(): Bool; function next(): HSpriteBatch; } = this.sbGroupQueenRapierFx.getObjects();
            while (spriteBatch.hasNext()) {
                spriteBatch1 = spriteBatch.next();
                this.currentFxScroller.addChildAt(spriteBatch1, Const.DP_FOREGROUND_FX);
            }
        }
    }

    public function queenStrike(target: Entity, x: Float, y: Float, angle: Float): Void {
        var var14: Bool;
        var var108: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (target != null && target.life > 0 && !target.destroyed) {
            var targetCd: tool.Cooldown = target.cd;
            var var103: Float = 0.1 * target.cd.baseFps;
            if (targetCd.fastCheck.exists(1390411776)) {
                var14 = true;
            } else {
                var108 = Math.ffloor(var103 * 1000.0) / 1000.0;
                get2 = targetCd.fastCheck.get(1390411776);
                if (get2 == null || var108 >= get2.frames || !false) {
                    if (var108 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            targetCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            targetCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var108;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1390411776, var108);
                            targetCd.fastCheck.set(1390411776, cdInst);
                            targetCd.cdList.push(cdInst);
                        }
                    }
                }
                var14 = false;
            }
        } else {
            var14 = true;
        }
        if (var14) {
            return;
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        atk.addTag(14);
        atk.addTag(7);
        atk.addTag(2);
        atk.overrideBaseDamage(super.get_curSkillInf().props.power2);
        atk.dmgType = DamageType.ExtraDamage;
        tool.atk.AttackUtils.hit(atk, target);
        if (atk.isSuccess()) {
            this.owner._level.viewport.shakeS(0.6, 0.1, 0.25);
            this.owner._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_queen_split_release.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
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
            var fx: Fx = this.owner._level.fx;
            var fxTile: tool.FxTileCache = Assets.fxTile;
            var fxWeapon: SpriteLib = Assets.fxWeapon;
            var sb: SpriteBatchGroup = this.sbGroupQueenRapierFx;
            var thickness: Float = 1.0;
            var length: Float = this.get_sliceLength();
            var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
            var ceil: ((Float) -> Int) = MLib.ceil;
            var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
            var atan2: ((Float, Float) -> Float) = Math.atan2;
            var abs: ((Float) -> Float) = MLib.fabs;
            var PIHALF: Float = 1.5707963267948966;
            var PI2: Float = 6.283185307179586;
            var PI: Float = 3.141592653589793;
            var GRID: Int = 24;
            GRID = 24;
            var colorLine: Int = 16753413;
            var alpha: Int = 1;
            var duration: Float = 0.5;
            var tile: tool.FxTileCache.FxTile = fx.makeFxTile(fxWeapon.getTileRandom("fxQueenRapierCut", 0.0, 0.0, null, null), null);
            var p: HParticle = fx.allocMultiBatch(sb, tile, x, y, true, null);
            var pT: h2d.Tile = p.t;
            pT.dx = -Std.int(0.5 * pT.width);
            pT.dy = -Std.int(0.5 * pT.height);
            p.animXr = 0.5;
            p.animYr = 0.5;
            p.rotation = angle;
            p.scaleX = 3.0 * (length / p.t.width);
            p.scaleY = 0.5;
            p.setFadeS(alpha, 0.05, duration - 0.15);
            p.playAnimAndKill(fxWeapon, "fxQueenRapierCut", 1.5);
            p.set_lifeS(duration);
            var redValue: Float = cos(angle) * 0.5 + 0.5;
            var greenValue: Float = sin(angle) * 0.5 + 0.5;
            p = fx.allocExternal(fx.topDisplaceSb, fx.getDisplaceTile("whitePixel"), x, y, true, null);
            var pT2: h2d.Tile = p.t;
            pT2.dx = -Std.int(pT2.width);
            pT2.dy = -Std.int(0.5 * pT2.height);
            p.animXr = 1.0;
            p.animYr = 0.5;
            p.rotation = angle + 1.5708;
            p.scaleX = length * 0.2;
            p.scaleY = length * 0.2;
            p.setFadeS(alpha, 0.05, duration - 0.15);
            p.r = redValue;
            p.g = greenValue;
            p.b = 0.5;
            p.set_lifeS(duration);
            p = fx.allocExternal(fx.topDisplaceSb, fx.getDisplaceTile("whitePixel"), x, y, true, null);
            var pT3: h2d.Tile = p.t;
            pT3.dx = -Std.int(0.0 * pT3.width);
            pT3.dy = -Std.int(0.5 * pT3.height);
            p.animXr = 0.0;
            p.animYr = 0.5;
            p.rotation = angle + 1.5708;
            p.scaleX = length * 0.2;
            p.scaleY = length * 0.2;
            p.setFadeS(alpha, 0.05, duration - 0.15);
            p.r = 1.0 - redValue;
            p.g = 1.0 - greenValue;
            p.b = 0.5;
            p.set_lifeS(duration);
        }
    }

    public function queenStrikeTrigger(): Void {
        var var58: String = "";
        var owner5: en.Hero = this.owner;
        var var113: Float = (owner5.cx + owner5.xr) * 24.0 + cast(super.get_curSkillInf().props.offsetX, Float) * this.owner.dir * 24.0;
        var owner6: en.Hero = this.owner;
        var var130: Float = (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5 + cast(super.get_curSkillInf().props.offsetY, Float) * 24.0;
        var angle: Float = this.getStrikeAngle(super.get_cycle());
        var x1: Float = var113 + Math.cos(angle) * this.get_sliceLength();
        var y1: Float = var130 + Math.sin(angle) * this.get_sliceLength();
        var x2: Float = var113 - Math.cos(angle) * this.get_sliceLength();
        var y2: Float = var130 - Math.sin(angle) * this.get_sliceLength();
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
        var fx: Fx = this.owner._level.fx;
        var fxTile: tool.FxTileCache = Assets.fxTile;
        var color: Int = 43775;
        var thickness: Float = 1.0;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam450):
                    var58 = enumParam450;
                case Active(enumParam451):
                    var58 = enumParam451;
                case Talisman(enumParam452):
                    var58 = enumParam452;
                case BagItem(enumParam453):
                    var58 = enumParam453;
                case __D_Passive:
                    var58 = null;
                case Consumable(enumParam454):
                    var58 = enumParam454;
                case PreciousLoot(enumParam455):
                    var58 = enumParam455;
                case Meta(enumParam456):
                    var58 = enumParam456;
                case Perk(enumParam457):
                    var58 = enumParam457;
                case Skin(enumParam458):
                    var58 = enumParam458;
                case Head(enumParam459):
                    var58 = enumParam459;
                case Aspect(enumParam460):
                    var58 = enumParam460;
                case BossRushStatueUnlock(enumParam461):
                    var58 = enumParam461;
            }
            item2._itemData = dataItem.byId.get(var58);
        }
        var duration: Null<Float> = item2._itemData.props.duration;
        var noFade: Bool = true;
        var alpha: Float = 0.3;
        var clamp: ((Float, Float, Float) -> Float) = MLib.fclamp;
        var ceil: ((Float) -> Int) = MLib.ceil;
        var brightnessInt: ((Int, Float) -> Int) = Color.brightnessInt;
        var atan2: ((Float, Float) -> Float) = Math.atan2;
        var abs: ((Float) -> Float) = MLib.fabs;
        var PIHALF: Float = 1.5707963267948966;
        var PI2: Float = 6.283185307179586;
        var PI: Float = 3.141592653589793;
        var GRID: Int = 24;
        var spriteBatch: HSpriteBatch = fx.topAddSb;
        var dist1: Float = sqrt(dist(x2 - x1, y2 - y1));
        var ang: Float = atan2(y1 - y2, x1 - x2);
        var cx: Float = (x2 + x1) / 2.0;
        var cy: Float = (y2 + y1) / 2.0;
        var buff: Int = 10;
        var centerDist: Float = dist1 - buff;
        var p: HParticle = fx.allocExternal(spriteBatch, fxTile._fxLineWhiteConst[Std.random(fxTile._fxLineWhiteConst.length)], cx, cy, true, null);
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.5 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.5;
        var var175: Float = 16777215 >>> 16;
        var var180: Float = var175 + ((color >>> 16) - var175) * 1.0;
        p.r = Std.int((var180 > 0.0 ? var180 + 0.5 : (var180 < 0.0 ? var180 - 0.5 : 0.0))) / 255.0;
        var var194: Float = 16777215 >>> 8 & 255;
        var var201: Float = var194 + ((color >>> 8 & 255) - var194) * 1.0;
        p.g = Std.int((var201 > 0.0 ? var201 + 0.5 : (var201 < 0.0 ? var201 - 0.5 : 0.0))) / 255.0;
        var var213: Float = 16777215 & 255;
        var var218: Float = var213 + ((color & 255) - var213) * 1.0;
        p.b = Std.int((var218 > 0.0 ? var218 + 0.5 : (var218 < 0.0 ? var218 - 0.5 : 0.0))) / 255.0;
        p.rotation = ang;
        if (noFade) {
            p.a = alpha;
        } else {
            p.setFadeS(alpha, 0.1, 0.5);
        }
        p.scaleX = centerDist / p.t.width;
        p.scaleY = thickness;
        p.set_lifeS(cast(duration, Float));
        p = fx.allocExternal(spriteBatch, fxTile._fxLineWhite[Std.random(fxTile._fxLineWhite.length)], x1, y1, true, null);
        var pT2: h2d.Tile = p.t;
        pT2.dx = -Std.int(1.0 * pT2.width);
        pT2.dy = -Std.int(0.5 * pT2.height);
        p.animXr = 1.0;
        p.animYr = 0.5;
        var var265: Float = 16777215 >>> 16;
        var var271: Float = var265 + ((color >>> 16) - var265) * 1.0;
        p.r = Std.int((var271 > 0.0 ? var271 + 0.5 : (var271 < 0.0 ? var271 - 0.5 : 0.0))) / 255.0;
        var var286: Float = 16777215 >>> 8 & 255;
        var var294: Float = var286 + ((color >>> 8 & 255) - var286) * 1.0;
        p.g = Std.int((var294 > 0.0 ? var294 + 0.5 : (var294 < 0.0 ? var294 - 0.5 : 0.0))) / 255.0;
        var var307: Float = 16777215 & 255;
        var var313: Float = var307 + ((color & 255) - var307) * 1.0;
        p.b = Std.int((var313 > 0.0 ? var313 + 0.5 : (var313 < 0.0 ? var313 - 0.5 : 0.0))) / 255.0;
        p.rotation = ang;
        if (noFade) {
            p.a = alpha;
        } else {
            p.setFadeS(alpha, 0.1, 0.5);
        }
        p.scaleX = buff / p.t.width;
        p.scaleY = thickness;
        p.set_lifeS(cast(duration, Float));
        p = fx.allocExternal(spriteBatch, fxTile._fxLineWhite[Std.random(fxTile._fxLineWhite.length)], x2, y2, true, null);
        var pT3: h2d.Tile = p.t;
        pT3.dx = -Std.int(0.0 * pT3.width);
        pT3.dy = -Std.int(0.5 * pT3.height);
        p.animXr = 0.0;
        p.animYr = 0.5;
        var var362: Float = 16777215 >>> 16;
        var var368: Float = var362 + ((color >>> 16) - var362) * 1.0;
        p.r = Std.int((var368 > 0.0 ? var368 + 0.5 : (var368 < 0.0 ? var368 - 0.5 : 0.0))) / 255.0;
        var var383: Float = 16777215 >>> 8 & 255;
        var var391: Float = var383 + ((color >>> 8 & 255) - var383) * 1.0;
        p.g = Std.int((var391 > 0.0 ? var391 + 0.5 : (var391 < 0.0 ? var391 - 0.5 : 0.0))) / 255.0;
        var var404: Float = 16777215 & 255;
        var var410: Float = var404 + ((color & 255) - var404) * 1.0;
        p.b = Std.int((var410 > 0.0 ? var410 + 0.5 : (var410 < 0.0 ? var410 - 0.5 : 0.0))) / 255.0;
        p.rotation = ang;
        if (noFade) {
            p.a = alpha;
        } else {
            p.setFadeS(alpha, 0.1, 0.5);
        }
        p.scaleX = buff / p.t.width;
        p.scaleY = thickness;
        p.set_lifeS(cast(duration, Float));
        var currentCycle: Int = super.get_cycle();
        this.owner.delayer.addS(null, () -> {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var pt: { var x: Float; var y: Float; };
        var var138: Float;
        var var30: LevelMap;
        var var36: Bool;
        var map3: LevelMap;
        var var34: LevelMap;
        var var38: Bool;
        var var348: Bool;
        var canHitEnnemy: Bool;
        var var351: Int;
        var var352: Int;
        var var354: Int;
        var var356: Int;
        var var357: Bool;
        var var358: Int;
        var var359: Int;
        var var360: Int;
        var var361: Int;
        var var362: Int;
        var var363: Int;
        var var365: Int;
        var var369: Int;
        var var43: Int;
        var var44: Int;
        var var40: Bool;
        var var47: Int;
        var var371: tool.weap.QueenRapier;
        var owner3: en.Hero;
        var map4: LevelMap;
        var var407: LevelMap;
        var dataItem: Bool;
        var var460: Int;
        var var466: Int;
        var var468: tool.weap.QueenRapier;
        var owner4: en.Hero;
        var map5: LevelMap;
        var var508: LevelMap;
        var var562: Bool;
        var var564: Int;
        var owner2: en.Hero = this.owner;
        if (owner2._team == null) {
            e = null;
        } else {
            var var56: tool.Team = owner2._team;
            e = var56.opponentsIterator.reset(var56);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (!e1.isOnScreen) {
                continue;
            }
            var var70: Float = (x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2);
            if (var70 == 0.0) {
                pt = { x: x1, y: y1 };
            } else {
                var var101: Float = (((e1.cx + e1.xr) * 24.0 - x1) * (x2 - x1) + ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - y1) * (y2 - y1)) / var70;
                var var103: Float = (var101 < 0.0 ? 0.0 : (var101 > 1.0 ? 1.0 : var101));
                pt = { x: x1 + var103 * (x2 - x1), y: y1 + var103 * (y2 - y1) };
            }
            var var122: Float = (e1.cx + e1.xr) * 24.0 - pt.x;
            var var134: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - pt.y;
            var138 = Math.sqrt(var122 * var122 + var134 * var134);
            if (e1.radius + cast(this.itemInf.props.width, Float) * 24.0 >= var138) {
                var var148: Int = Std.int(x2 / 24.0);
                var var23: Int = Std.int(y2 / 24.0);
                var var159: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                var var171: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                var map2: LevelMap = this.owner._level.map;
                if (var148 >= 0 && var148 < map2.wid && var23 >= 0 && var23 < map2.hei) {
                    if (var148 < 0 || var148 >= map2.wid || var23 < 0 || var23 >= map2.hei || map2.collisions[var148 + var23 * map2.wid] & 1 != 0 && map2.collisions[var148 + var23 * map2.wid] & 4 == 0) {
                        var30 = this.owner._level.map;
                        if (var148 >= 0 && var148 < var30.wid && var23 >= 0 && var23 < var30.hei) {
                            if (var30.collisions[var148 + var23 * var30.wid] & 8 != 0) {
                                if (var148 < 0 || var148 >= var30.wid || var23 + 1 < 0 || var23 + 1 >= var30.hei || var30.collisions[var148 + (var23 + 1) * var30.wid] & 1 != 0) {
                                    var36 = var148 >= 0 && var148 < var30.wid && var23 - 1 >= 0 && var23 - 1 < var30.hei && var30.collisions[var148 + (var23 - 1) * var30.wid] & 512 != 0;
                                } else {
                                    var36 = true;
                                }
                            } else {
                                var36 = false;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = true;
                    }
                } else {
                    var30 = this.owner._level.map;
                    if (var148 >= 0 && var148 < var30.wid && var23 >= 0 && var23 < var30.hei) {
                        if (var30.collisions[var148 + var23 * var30.wid] & 8 != 0) {
                            if (var148 < 0 || var148 >= var30.wid || var23 + 1 < 0 || var23 + 1 >= var30.hei || var30.collisions[var148 + (var23 + 1) * var30.wid] & 1 != 0) {
                                var36 = var148 >= 0 && var148 < var30.wid && var23 - 1 >= 0 && var23 - 1 < var30.hei && var30.collisions[var148 + (var23 - 1) * var30.wid] & 512 != 0;
                            } else {
                                var36 = true;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = false;
                    }
                }
                if (var36) {
                    map3 = this.owner._level.map;
                    if (var159 >= 0 && var159 < map3.wid && var171 >= 0 && var171 < map3.hei) {
                        if (var159 < 0 || var159 >= map3.wid || var171 < 0 || var171 >= map3.hei || map3.collisions[var159 + var171 * map3.wid] & 1 != 0 && map3.collisions[var159 + var171 * map3.wid] & 4 == 0) {
                            var34 = this.owner._level.map;
                            if (var159 >= 0 && var159 < var34.wid && var171 >= 0 && var171 < var34.hei) {
                                if (var34.collisions[var159 + var171 * var34.wid] & 8 != 0) {
                                    if (var159 < 0 || var159 >= var34.wid || var171 + 1 < 0 || var171 + 1 >= var34.hei || var34.collisions[var159 + (var171 + 1) * var34.wid] & 1 != 0) {
                                        var38 = var159 >= 0 && var159 < var34.wid && var171 - 1 >= 0 && var171 - 1 < var34.hei && var34.collisions[var159 + (var171 - 1) * var34.wid] & 512 != 0;
                                    } else {
                                        var38 = true;
                                    }
                                } else {
                                    var38 = false;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = true;
                        }
                    } else {
                        var34 = this.owner._level.map;
                        if (var159 >= 0 && var159 < var34.wid && var171 >= 0 && var171 < var34.hei) {
                            if (var34.collisions[var159 + var171 * var34.wid] & 8 != 0) {
                                if (var159 < 0 || var159 >= var34.wid || var171 + 1 < 0 || var171 + 1 >= var34.hei || var34.collisions[var159 + (var171 + 1) * var34.wid] & 1 != 0) {
                                    var38 = var159 >= 0 && var159 < var34.wid && var171 - 1 >= 0 && var171 - 1 < var34.hei && var34.collisions[var159 + (var171 - 1) * var34.wid] & 512 != 0;
                                } else {
                                    var38 = true;
                                }
                            } else {
                                var38 = false;
                            }
                        } else {
                            var38 = false;
                        }
                    }
                    var348 = !var38;
                } else {
                    var348 = true;
                }
                if (var348) {
                    canHitEnnemy = false;
                } else {
                    var351 = var171 - var23;
                    var352 = var159 - var148;
                    var354 = (var351 < 0 ? -var351 : var351);
                    var356 = (var352 < 0 ? -var352 : var352);
                    var357 = var354 > var356;
                    if (var354 > var356) {
                        var358 = var148;
                        var148 = var23;
                        var23 = var358;
                        var359 = var159;
                        var159 = var171;
                        var171 = var359;
                    }
                    if (var159 < var148) {
                        var360 = var148;
                        var148 = var159;
                        var159 = var360;
                        var361 = var23;
                        var23 = var171;
                        var171 = var361;
                    }
                    var362 = var159 - var148;
                    var363 = var171 - var23;
                    var365 = Math.floor((var171 - var23 < 0 ? -var363 : var363));
                    var369 = Math.floor(var362 / 2.0);
                    var43 = var23;
                    var44 = (var23 < var171 ? 1 : -1);
                    var40 = true;
                    if (var357) {
                        var47 = var159 + 1;
                        for (var370 in var148...var47) {
                            var371 = this;
                            owner3 = var371.owner;
                            map4 = var371.owner._level.map;
                            if (var43 >= 0 && var43 < map4.wid && var370 >= 0 && var370 < map4.hei) {
                                if (var43 < 0 || var43 >= map4.wid || var370 < 0 || var370 >= map4.hei || map4.collisions[var43 + var370 * map4.wid] & 1 != 0 && map4.collisions[var43 + var370 * map4.wid] & 4 == 0) {
                                    var407 = this.owner._level.map;
                                    if (var43 >= 0 && var43 < var407.wid && var370 >= 0 && var370 < var407.hei) {
                                        if (var407.collisions[var43 + var370 * var407.wid] & 8 != 0) {
                                            if (var43 < 0 || var43 >= var407.wid || var370 + 1 < 0 || var370 + 1 >= var407.hei || var407.collisions[var43 + (var370 + 1) * var407.wid] & 1 != 0) {
                                                dataItem = var43 >= 0 && var43 < var407.wid && var370 - 1 >= 0 && var370 - 1 < var407.hei && var407.collisions[var43 + (var370 - 1) * var407.wid] & 512 != 0;
                                            } else {
                                                dataItem = true;
                                            }
                                        } else {
                                            dataItem = false;
                                        }
                                    } else {
                                        dataItem = false;
                                    }
                                } else {
                                    dataItem = true;
                                }
                            } else {
                                var407 = this.owner._level.map;
                                if (var43 >= 0 && var43 < var407.wid && var370 >= 0 && var370 < var407.hei) {
                                    if (var407.collisions[var43 + var370 * var407.wid] & 8 != 0) {
                                        if (var43 < 0 || var43 >= var407.wid || var370 + 1 < 0 || var370 + 1 >= var407.hei || var407.collisions[var43 + (var370 + 1) * var407.wid] & 1 != 0) {
                                            dataItem = var43 >= 0 && var43 < var407.wid && var370 - 1 >= 0 && var370 - 1 < var407.hei && var407.collisions[var43 + (var370 - 1) * var407.wid] & 512 != 0;
                                        } else {
                                            dataItem = true;
                                        }
                                    } else {
                                        dataItem = false;
                                    }
                                } else {
                                    dataItem = false;
                                }
                            }
                            if (!dataItem) {
                                var40 = false;
                                break;
                            }
                            var460 = var369 - var365;
                            var369 = var460;
                            if (var460 < 0) {
                                var43 += var44;
                                var369 += var362;
                            }
                        }
                    } else {
                        var466 = var159 + 1;
                        for (var467 in var148...var466) {
                            var468 = this;
                            owner4 = var468.owner;
                            map5 = var468.owner._level.map;
                            if (var467 >= 0 && var467 < map5.wid && var43 >= 0 && var43 < map5.hei) {
                                if (var467 < 0 || var467 >= map5.wid || var43 < 0 || var43 >= map5.hei || map5.collisions[var467 + var43 * map5.wid] & 1 != 0 && map5.collisions[var467 + var43 * map5.wid] & 4 == 0) {
                                    var508 = this.owner._level.map;
                                    if (var467 >= 0 && var467 < var508.wid && var43 >= 0 && var43 < var508.hei) {
                                        if (var508.collisions[var467 + var43 * var508.wid] & 8 != 0) {
                                            if (var467 < 0 || var467 >= var508.wid || var43 + 1 < 0 || var43 + 1 >= var508.hei || var508.collisions[var467 + (var43 + 1) * var508.wid] & 1 != 0) {
                                                var562 = var467 >= 0 && var467 < var508.wid && var43 - 1 >= 0 && var43 - 1 < var508.hei && var508.collisions[var467 + (var43 - 1) * var508.wid] & 512 != 0;
                                            } else {
                                                var562 = true;
                                            }
                                        } else {
                                            var562 = false;
                                        }
                                    } else {
                                        var562 = false;
                                    }
                                } else {
                                    var562 = true;
                                }
                            } else {
                                var508 = this.owner._level.map;
                                if (var467 >= 0 && var467 < var508.wid && var43 >= 0 && var43 < var508.hei) {
                                    if (var508.collisions[var467 + var43 * var508.wid] & 8 != 0) {
                                        if (var467 < 0 || var467 >= var508.wid || var43 + 1 < 0 || var43 + 1 >= var508.hei || var508.collisions[var467 + (var43 + 1) * var508.wid] & 1 != 0) {
                                            var562 = var467 >= 0 && var467 < var508.wid && var43 - 1 >= 0 && var43 - 1 < var508.hei && var508.collisions[var467 + (var43 - 1) * var508.wid] & 512 != 0;
                                        } else {
                                            var562 = true;
                                        }
                                    } else {
                                        var562 = false;
                                    }
                                } else {
                                    var562 = false;
                                }
                            }
                            if (!var562) {
                                var40 = false;
                                break;
                            }
                            var564 = var369 - var365;
                            var369 = var564;
                            if (var564 < 0) {
                                var43 += var44;
                                var369 += var362;
                            }
                        }
                    }
                    canHitEnnemy = var40;
                }
                if (canHitEnnemy) {
                    this.queenStrike(e1, pt.x, pt.y, angle);
                }
            }
        }
        return;
    }, cast(this.itemInf.props.duration, Float));
    }

    public static function __anon_36242(f: __ClosureCtx_23041): Void {
        (switch (f) { case __ClosureCtx_23041.Ctx(__param, _, _, _, _): __param; })((switch (f) { case __ClosureCtx_23041.Ctx(_, __param, _, _, _): __param; }), (switch (f) { case __ClosureCtx_23041.Ctx(_, _, __param, _, _): __param; }), (switch (f) { case __ClosureCtx_23041.Ctx(_, _, _, __param, _): __param; }), (switch (f) { case __ClosureCtx_23041.Ctx(_, _, _, _, __param): __param; }));
    }
}
