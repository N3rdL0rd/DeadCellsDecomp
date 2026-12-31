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
        var propsDistance: Float = cast(this.itemInf.props.distance, Float);
        var multiplier: Null<Float> = (this.item.hasAffix("SuperSlice") ? (cast Data.affix.byId.get("SuperSlice") : Rows.AffixRow).props.multiplier : cast 1);
        return propsDistance * cast(multiplier, Float);
    }

    public override function get_shootX(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cx + owner.xr) * 24.0 + this.owner.dir * 16;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        return (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5;
    }

    public function getStrikeAngle(c: Int): Float {
        var pi: Float = (this.owner.dir > 0 ? 0.0 : Math.PI);
        return pi + this.owner.dir * cast(this.wInfos.strikeChain[c].props.angle, Float);
    }

    public override function onExecute(): Bool {
        super.onExecute();
        this.owner._level.viewport.bumpDir(this.owner.dir, 0.5);
        if (super.isLastCycle()) {
            this.owner.cancelVelocities();
        } else {
            var owner2: en.Hero = this.owner;
            var value: Float = 0.1 * this.owner.dir;
            if (owner2.life > 0 && !owner2.destroyed) {
                var n: Int;
                n = (value > 0.0 ? 1 : -1);
                var value2: Float;
                value2 = 0.5 + (owner2.dx + owner2.bdx + (value < 0.0 ? -value : value)) * 5.0;
                var value3: Float;
                if (owner2.get_pf() == null) {
                    value3 = 0.0;
                } else {
                    var value4: Float;
                    value4 = owner2.cx + owner2.xr;
                    var left: Int;
                    if (n == -1) {
                        left = owner2.get_pf().left;
                    } else {
                        var pf: Platform;
                        pf = owner2.get_pf();
                        left = pf.left + pf.wid - 1 + 1;
                    }
                    var value5: Float;
                    value5 = value4 - left;
                    value3 = (value5 < 0.0 ? -value5 : value5);
                }
                if (value2 < value3) {
                    (cast owner2 : Entity).bump(value, 0.0, true);
                }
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
            var e1: Entity;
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
        var strike = this.queenStrike.bind(e, (e.cx + e.xr) * 24.0, (e.cy + e.yr) * 24.0 - e.hei * 0.5, angle);
        this.owner.delayer.addS(null, strike, cast(this.itemInf.props.duration, Float));
    }

    public override function onLevelChanged(lvl: pr.Level): Void {
        if (this.currentFxScroller != lvl.scroller) {
            this.currentFxScroller = lvl.scroller;
            var spriteBatch: { function hasNext(): Bool; function next(): HSpriteBatch; } = this.sbGroupQueenRapierFx.getObjects();
            while (spriteBatch.hasNext()) {
                var spriteBatch1: HSpriteBatch;
                spriteBatch1 = spriteBatch.next();
                this.currentFxScroller.addChildAt(spriteBatch1, Const.DP_FOREGROUND_FX);
            }
        }
    }

    public function queenStrike(target: Entity, x: Float, y: Float, angle: Float): Void {
        var flag: Bool;
        if (target != null && target.life > 0 && !target.destroyed) {
            var targetCd: tool.Cooldown = target.cd;
            var value: Float = 0.1 * target.cd.baseFps;
            if (targetCd.fastCheck.exists(1390411776)) {
                flag = true;
            } else {
                targetCd._setF(1390411776, value, false);
                flag = false;
            }
        } else {
            flag = true;
        }
        if (flag) {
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
            this.owner._level.lAudio.playEvent((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/enm_queen_split_release.wav", hxd.res.Sound); }) : hxd.res.Sound), cast 1, null, null);
            var wrap: ((Float, Float, Float) -> Float) = MLib.fwrap;
            var sqrt: ((Float) -> Float) = Math.sqrt;
            var sin: ((Float) -> Float) = Math.sin;
            var signMod: ((Float, Float) -> Float) = MLib.hMod;
            var sign: ((Float) -> Int) = MLib.sign;
            var round: ((Float) -> Int) = MLib.round;
            var rnd = Lib.rnd;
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
            var irnd = Lib.irnd;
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
            var tile: tool.FxTileCache.FxTile = fx.makeFxTile(fxWeapon.getTileRandom("fxQueenRapierCut", (null : Null<Float>), (null : Null<Float>), null, null), null);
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
        var owner5: en.Hero = this.owner;
        var value: Float = (owner5.cx + owner5.xr) * 24.0 + cast(super.get_curSkillInf().props.offsetX, Float) * this.owner.dir * 24.0;
        var owner6: en.Hero = this.owner;
        var value2: Float = (owner6.cy + owner6.yr) * 24.0 - owner6.hei * 0.5 + cast(super.get_curSkillInf().props.offsetY, Float) * 24.0;
        var angle: Float = this.getStrikeAngle(super.get_cycle());
        var x1: Float = value + Math.cos(angle) * this.get_sliceLength();
        var y1: Float = value2 + Math.sin(angle) * this.get_sliceLength();
        var x2: Float = value - Math.cos(angle) * this.get_sliceLength();
        var y2: Float = value2 - Math.sin(angle) * this.get_sliceLength();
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
        var fx: Fx = this.owner._level.fx;
        var fxTile: tool.FxTileCache = Assets.fxTile;
        var rpBatch: HSpriteBatch = null;
        var color: Int = 43775;
        var thickness: Float = 1.0;
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam450):
                    enumParam = enumParam450;
                case Active(enumParam451):
                    enumParam = enumParam451;
                case Talisman(enumParam452):
                    enumParam = enumParam452;
                case BagItem(enumParam453):
                    enumParam = enumParam453;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam454):
                    enumParam = enumParam454;
                case PreciousLoot(enumParam455):
                    enumParam = enumParam455;
                case Meta(enumParam456):
                    enumParam = enumParam456;
                case Perk(enumParam457):
                    enumParam = enumParam457;
                case Skin(enumParam458):
                    enumParam = enumParam458;
                case Head(enumParam459):
                    enumParam = enumParam459;
                case Aspect(enumParam460):
                    enumParam = enumParam460;
                case BossRushStatueUnlock(enumParam461):
                    enumParam = enumParam461;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var duration: Null<Float> = item._itemData.props.duration;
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
        var spriteBatch: HSpriteBatch = (rpBatch != null ? rpBatch : fx.topAddSb);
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
        var rtChannelWeight101: Float = 1.0;
        var value3: Float = (((16777215 : UInt) >>> 16) : UInt);
        var value4: Float = value3 + (((color >>> 16) : UInt) - value3) * rtChannelWeight101;
        p.r = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
        var value5: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value6: Float = value5 + (((color >>> 8 & 255) : UInt) - value5) * rtChannelWeight101;
        p.g = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
        var value7: Float = (((16777215 : UInt) & 255) : UInt);
        var value8: Float = value7 + (((color & 255) : UInt) - value7) * rtChannelWeight101;
        p.b = Std.int((value8 > 0.0 ? value8 + 0.5 : (value8 < 0.0 ? value8 - 0.5 : 0.0))) / 255.0;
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
        var rtChannelWeight125: Float = 1.0;
        var value9: Float = (((16777215 : UInt) >>> 16) : UInt);
        var value10: Float = value9 + (((color >>> 16) : UInt) - value9) * rtChannelWeight125;
        p.r = Std.int((value10 > 0.0 ? value10 + 0.5 : (value10 < 0.0 ? value10 - 0.5 : 0.0))) / 255.0;
        var value11: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value12: Float = value11 + (((color >>> 8 & 255) : UInt) - value11) * rtChannelWeight125;
        p.g = Std.int((value12 > 0.0 ? value12 + 0.5 : (value12 < 0.0 ? value12 - 0.5 : 0.0))) / 255.0;
        var value13: Float = (((16777215 : UInt) & 255) : UInt);
        var value14: Float = value13 + (((color & 255) : UInt) - value13) * rtChannelWeight125;
        p.b = Std.int((value14 > 0.0 ? value14 + 0.5 : (value14 < 0.0 ? value14 - 0.5 : 0.0))) / 255.0;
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
        var rtChannelWeight149: Float = 1.0;
        var value15: Float = (((16777215 : UInt) >>> 16) : UInt);
        var value16: Float = value15 + (((color >>> 16) : UInt) - value15) * rtChannelWeight149;
        p.r = Std.int((value16 > 0.0 ? value16 + 0.5 : (value16 < 0.0 ? value16 - 0.5 : 0.0))) / 255.0;
        var value17: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var value18: Float = value17 + (((color >>> 8 & 255) : UInt) - value17) * rtChannelWeight149;
        p.g = Std.int((value18 > 0.0 ? value18 + 0.5 : (value18 < 0.0 ? value18 - 0.5 : 0.0))) / 255.0;
        var value19: Float = (((16777215 : UInt) & 255) : UInt);
        var value20: Float = value19 + (((color & 255) : UInt) - value19) * rtChannelWeight149;
        p.b = Std.int((value20 > 0.0 ? value20 + 0.5 : (value20 < 0.0 ? value20 - 0.5 : 0.0))) / 255.0;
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
        var pt: { var x: Float; var y: Float; };
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            if (!e1.isOnScreen) {
                continue;
            }
            var value21: Float = (x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2);
            if (value21 == 0.0) {
                pt = { x: x1, y: y1 };
            } else {
                var value22: Float = (((e1.cx + e1.xr) * 24.0 - x1) * (x2 - x1) + ((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - y1) * (y2 - y1)) / value21;
                var value23: Float = (value22 < 0.0 ? 0.0 : (value22 > 1.0 ? 1.0 : value22));
                pt = { x: x1 + value23 * (x2 - x1), y: y1 + value23 * (y2 - y1) };
            }
            var value24: Float = (e1.cx + e1.xr) * 24.0 - pt.x;
            var value25: Float = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5 - pt.y;
            var value26: Float = Math.sqrt(value24 * value24 + value25 * value25);
            if (e1.radius + cast(this.itemInf.props.width, Float) * 24.0 >= value26) {
                var n: Int = Std.int(x2 / 24.0);
                var n2: Int = Std.int(y2 / 24.0);
                var n3: Int = Std.int((e1.cx + e1.xr) * 24.0 / 24.0);
                var n4: Int = Std.int(((e1.cy + e1.yr) * 24.0 - e1.hei * 0.5) / 24.0);
                var map2: LevelMap = this.owner._level.map;
                var levelMap: LevelMap;
                var flag: Bool;
                if (!(n >= 0 && n < map2.wid && n2 >= 0 && n2 < map2.hei) || map2.hasColl(n, n2) && map2.collisions[n + n2 * map2.wid] & 4 == 0) {
                        levelMap = this.owner._level.map;
                        if (n >= 0 && n < levelMap.wid && n2 >= 0 && n2 < levelMap.hei) {
                            if (levelMap.collisions[n + n2 * levelMap.wid] & 8 != 0) {
                                if (levelMap.hasColl(n, n2 + 1)) {
                                    var rpAbove = n2 - 1;
                                    flag = n >= 0 && n < levelMap.wid && rpAbove >= 0 && rpAbove < levelMap.hei && levelMap.collisions[n + rpAbove * levelMap.wid] & 512 != 0;
                                } else {
                                    flag = true;
                                }
                            } else {
                                flag = false;
                            }
                        } else {
                            flag = false;
                        }
                    } else {
                        flag = true;
                    }
                var flag4: Bool;
                if (flag) {
                    var map3: LevelMap = this.owner._level.map;
                    var levelMap2: LevelMap;
                    var flag2: Bool;
                    if (!(n3 >= 0 && n3 < map3.wid && n4 >= 0 && n4 < map3.hei) || map3.hasColl(n3, n4) && map3.collisions[n3 + n4 * map3.wid] & 4 == 0) {
                            levelMap2 = this.owner._level.map;
                            if (n3 >= 0 && n3 < levelMap2.wid && n4 >= 0 && n4 < levelMap2.hei) {
                                if (levelMap2.collisions[n3 + n4 * levelMap2.wid] & 8 != 0) {
                                    if (levelMap2.hasColl(n3, n4 + 1)) {
                                        var rpAbove3 = n4 - 1;
                                        flag2 = n3 >= 0 && n3 < levelMap2.wid && rpAbove3 >= 0 && rpAbove3 < levelMap2.hei && levelMap2.collisions[n3 + rpAbove3 * levelMap2.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = true;
                        }
                    flag4 = !flag2;
                } else {
                    flag4 = true;
                }
                var canHitEnnemy: Bool;
                if (flag4) {
                    canHitEnnemy = false;
                } else {
                    var n5: Int = n4 - n2;
                    var n6: Int = n3 - n;
                    var n7: Int = (n5 < 0 ? -n5 : n5);
                    var n8: Int = (n6 < 0 ? -n6 : n6);
                    var flag5: Bool = n7 > n8;
                    if (flag5) {
                        var n9: Int = n;
                        n = n2;
                        n2 = n9;
                        var n10: Int = n3;
                        n3 = n4;
                        n4 = n10;
                    }
                    if (n3 < n) {
                        var n11: Int = n;
                        n = n3;
                        n3 = n11;
                        var n12: Int = n2;
                        n2 = n4;
                        n4 = n12;
                    }
                    var value15 = n3 - n;
                    var n13: Int = n4 - n2;
                    var n14: Int = (n13 < 0 ? -n13 : n13);
                    var n15: Int = Math.floor(n14);
                    var n16: Int = Math.floor(value15 / 2.0);
                    var n17: Int = n2;
                    var n18: Int = (n2 < n4 ? 1 : -1);
                    var flag3: Bool = true;
                    if (flag5) {
                        for (i in n...(n3 + 1)) {
                            var map4: LevelMap = this.owner._level.map;
                            var levelMap3: LevelMap;
        var dataItem: Bool;
                            if (!(n17 >= 0 && n17 < map4.wid && i >= 0 && i < map4.hei) || map4.hasColl(n17, i) && map4.collisions[n17 + i * map4.wid] & 4 == 0) {
                                    levelMap3 = this.owner._level.map;
                                    if (n17 >= 0 && n17 < levelMap3.wid && i >= 0 && i < levelMap3.hei) {
                                        if (levelMap3.collisions[n17 + i * levelMap3.wid] & 8 != 0) {
                                            if (levelMap3.hasColl(n17, i + 1)) {
                                                var rpAbove5 = i - 1;
                                                dataItem = n17 >= 0 && n17 < levelMap3.wid && rpAbove5 >= 0 && rpAbove5 < levelMap3.hei && levelMap3.collisions[n17 + rpAbove5 * levelMap3.wid] & 512 != 0;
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
                            if (!dataItem) {
                                flag3 = false;
                                break;
                            }
                            var n19: Int = n16 - n15;
                            n16 = n19;
                            if (n19 < 0) {
                                n17 += n18;
                                n16 += value15;
                            }
                        }
                    } else {
                        for (i2 in n...(n3 + 1)) {
                            var map5: LevelMap = this.owner._level.map;
                            var levelMap4: LevelMap;
                            var flag6: Bool;
                            if (!(i2 >= 0 && i2 < map5.wid && n17 >= 0 && n17 < map5.hei) || map5.hasColl(i2, n17) && map5.collisions[i2 + n17 * map5.wid] & 4 == 0) {
                                    levelMap4 = this.owner._level.map;
                                    if (i2 >= 0 && i2 < levelMap4.wid && n17 >= 0 && n17 < levelMap4.hei) {
                                        if (levelMap4.collisions[i2 + n17 * levelMap4.wid] & 8 != 0) {
                                            if (levelMap4.hasColl(i2, n17 + 1)) {
                                                var rpAbove7 = n17 - 1;
                                                flag6 = i2 >= 0 && i2 < levelMap4.wid && rpAbove7 >= 0 && rpAbove7 < levelMap4.hei && levelMap4.collisions[i2 + rpAbove7 * levelMap4.wid] & 512 != 0;
                                            } else {
                                                flag6 = true;
                                            }
                                        } else {
                                            flag6 = false;
                                        }
                                    } else {
                                        flag6 = false;
                                    }
                                } else {
                                    flag6 = true;
                                }
                            if (!flag6) {
                                flag3 = false;
                                break;
                            }
                            var n20: Int = n16 - n15;
                            n16 = n20;
                            if (n20 < 0) {
                                n17 += n18;
                                n16 += value15;
                            }
                        }
                    }
                    canHitEnnemy = flag3;
                }
                if (canHitEnnemy) {
                    this.queenStrike(e1, pt.x, pt.y, angle);
                }
            }
        }
        return;
    }, cast(this.itemInf.props.duration, Float));
    }
}
