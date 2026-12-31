// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.Platform;
import libs.MLib;
import libs.gx.MathEx;
import libs.heaps.HParticle;
import libs.heaps.SpriteBatchGroup;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSpriteBatch;
import libs.misc.Color;
import libs.misc.Lib;
import light.LightedLayers;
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
            var spriteBatch: HSpriteBatch = spriteBatch.next();
            this.owner._level.scroller.addChildAt(spriteBatch, Const.DP_FOREGROUND_FX);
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
                var spriteBatch2: HSpriteBatch;
                spriteBatch2 = spriteBatch.next();
                this.currentFxScroller.addChildAt(spriteBatch2, Const.DP_FOREGROUND_FX);
            }
        }
    }

    public function queenStrike(target: Entity, x: Float, y: Float, angle: Float): Void {
        var notTargetAlive: Bool;
        if (target != null && target.life > 0 && !target.destroyed) {
            var targetCd: tool.Cooldown = target.cd;
            var frames: Float = 0.1 * target.cd.baseFps;
            if (targetCd.has("queenRapierStrike")) {
                notTargetAlive = true;
            } else {
                targetCd.setF("queenRapierStrike", frames, false);
                notTargetAlive = false;
            }
        } else {
            notTargetAlive = true;
        }
        if (notTargetAlive) {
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
            this.owner._level.lAudio.playEvent(hxd.Res.sfx.enm.enm_queen_split_release, cast 1, null, null);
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
        var duration: Null<Float> = item.getItemData().props.duration;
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
        var dist2: Float = sqrt(dist(x2 - x1, y2 - y1));
        var ang: Float = atan2(y1 - y2, x1 - x2);
        var cx: Float = (x2 + x1) / 2.0;
        var cy: Float = (y2 + y1) / 2.0;
        var buff: Int = 10;
        var centerDist: Float = dist2 - buff;
        var p: HParticle = fx.allocExternal(spriteBatch, fxTile._fxLineWhiteConst[Std.random(fxTile._fxLineWhiteConst.length)], cx, cy, true, null);
        var pT: h2d.Tile = p.t;
        pT.dx = -Std.int(0.5 * pT.width);
        pT.dy = -Std.int(0.5 * pT.height);
        p.animXr = 0.5;
        p.animYr = 0.5;
        var rtChannelWeight101: Float = 1.0;
        var red: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed: Float = red + (((color >>> 16) : UInt) - red) * rtChannelWeight101;
        p.r = Std.int((mixedRed > 0.0 ? mixedRed + 0.5 : (mixedRed < 0.0 ? mixedRed - 0.5 : 0.0))) / 255.0;
        var green: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen: Float = green + (((color >>> 8 & 255) : UInt) - green) * rtChannelWeight101;
        p.g = Std.int((mixedGreen > 0.0 ? mixedGreen + 0.5 : (mixedGreen < 0.0 ? mixedGreen - 0.5 : 0.0))) / 255.0;
        var blue: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue: Float = blue + (((color & 255) : UInt) - blue) * rtChannelWeight101;
        p.b = Std.int((mixedBlue > 0.0 ? mixedBlue + 0.5 : (mixedBlue < 0.0 ? mixedBlue - 0.5 : 0.0))) / 255.0;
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
        var red2: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed2: Float = red2 + (((color >>> 16) : UInt) - red2) * rtChannelWeight125;
        p.r = Std.int((mixedRed2 > 0.0 ? mixedRed2 + 0.5 : (mixedRed2 < 0.0 ? mixedRed2 - 0.5 : 0.0))) / 255.0;
        var green2: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen2: Float = green2 + (((color >>> 8 & 255) : UInt) - green2) * rtChannelWeight125;
        p.g = Std.int((mixedGreen2 > 0.0 ? mixedGreen2 + 0.5 : (mixedGreen2 < 0.0 ? mixedGreen2 - 0.5 : 0.0))) / 255.0;
        var blue2: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue2: Float = blue2 + (((color & 255) : UInt) - blue2) * rtChannelWeight125;
        p.b = Std.int((mixedBlue2 > 0.0 ? mixedBlue2 + 0.5 : (mixedBlue2 < 0.0 ? mixedBlue2 - 0.5 : 0.0))) / 255.0;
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
        var red3: Float = (((16777215 : UInt) >>> 16) : UInt);
        var mixedRed3: Float = red3 + (((color >>> 16) : UInt) - red3) * rtChannelWeight149;
        p.r = Std.int((mixedRed3 > 0.0 ? mixedRed3 + 0.5 : (mixedRed3 < 0.0 ? mixedRed3 - 0.5 : 0.0))) / 255.0;
        var green3: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
        var mixedGreen3: Float = green3 + (((color >>> 8 & 255) : UInt) - green3) * rtChannelWeight149;
        p.g = Std.int((mixedGreen3 > 0.0 ? mixedGreen3 + 0.5 : (mixedGreen3 < 0.0 ? mixedGreen3 - 0.5 : 0.0))) / 255.0;
        var blue3: Float = (((16777215 : UInt) & 255) : UInt);
        var mixedBlue3: Float = blue3 + (((color & 255) : UInt) - blue3) * rtChannelWeight149;
        p.b = Std.int((mixedBlue3 > 0.0 ? mixedBlue3 + 0.5 : (mixedBlue3 < 0.0 ? mixedBlue3 - 0.5 : 0.0))) / 255.0;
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
            var e: Entity = e.next();
            if (!e.isOnScreen) {
                continue;
            }
            var distSq: Float = (x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2);
            if (distSq == 0.0) {
                pt = { x: x1, y: y1 };
            } else {
                var value22: Float = (((e.cx + e.xr) * 24.0 - x1) * (x2 - x1) + ((e.cy + e.yr) * 24.0 - e.hei * 0.5 - y1) * (y2 - y1)) / distSq;
                var value23: Float = (value22 < 0.0 ? 0.0 : (value22 > 1.0 ? 1.0 : value22));
                pt = { x: x1 + value23 * (x2 - x1), y: y1 + value23 * (y2 - y1) };
            }
            var dx: Float = (e.cx + e.xr) * 24.0 - pt.x;
            var dy: Float = (e.cy + e.yr) * 24.0 - e.hei * 0.5 - pt.y;
            var dist: Float = Math.sqrt(dx * dx + dy * dy);
            if (e.radius + cast(this.itemInf.props.width, Float) * 24.0 >= dist) {
                var n: Int = Std.int(x2 / 24.0);
                var n2: Int = Std.int(y2 / 24.0);
                var n3: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n4: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                var levelMap2: LevelMap = this.owner._level.map;
                var levelMap: LevelMap;
                var flag: Bool;
                if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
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
                    var levelMap: LevelMap = this.owner._level.map;
                    var levelMap2: LevelMap;
                    var flag2: Bool;
                    if (!(n3 >= 0 && n3 < levelMap.wid && n4 >= 0 && n4 < levelMap.hei) || levelMap.hasColl(n3, n4) && levelMap.collisions[n3 + n4 * levelMap.wid] & 4 == 0) {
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
                    var diff: Int = n4 - n2;
                    var diff2: Int = n3 - n;
                    var absDiff: Int = (diff < 0 ? -diff : diff);
                    var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                    var flag5: Bool = absDiff > absDiff2;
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
                    var diff3 = n3 - n;
                    var diff4: Int = n4 - n2;
                    var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                    var absDiff4: Int = Math.floor(absDiff3);
                    var n16: Int = Math.floor(diff3 / 2.0);
                    var n17: Int = n2;
                    var n18: Int = (n2 < n4 ? 1 : -1);
                    var canHitEnnemy2: Bool = true;
                    if (flag5) {
                        for (i in n...(n3 + 1)) {
                            var levelMap: LevelMap = this.owner._level.map;
                            var levelMap3: LevelMap;
        var dataItem: Bool;
                            if (!(n17 >= 0 && n17 < levelMap.wid && i >= 0 && i < levelMap.hei) || levelMap.hasColl(n17, i) && levelMap.collisions[n17 + i * levelMap.wid] & 4 == 0) {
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
                                canHitEnnemy2 = false;
                                break;
                            }
                            var diff: Int = n16 - absDiff4;
                            n16 = diff;
                            if (diff < 0) {
                                n17 += n18;
                                n16 += diff3;
                            }
                        }
                    } else {
                        for (i2 in n...(n3 + 1)) {
                            var levelMap: LevelMap = this.owner._level.map;
                            var levelMap4: LevelMap;
                            var flag6: Bool;
                            if (!(i2 >= 0 && i2 < levelMap.wid && n17 >= 0 && n17 < levelMap.hei) || levelMap.hasColl(i2, n17) && levelMap.collisions[i2 + n17 * levelMap.wid] & 4 == 0) {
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
                                canHitEnnemy2 = false;
                                break;
                            }
                            var diff: Int = n16 - absDiff4;
                            n16 = diff;
                            if (diff < 0) {
                                n17 += n18;
                                n16 += diff3;
                            }
                        }
                    }
                    canHitEnnemy = canHitEnnemy2;
                }
                if (canHitEnnemy) {
                    this.queenStrike(e, pt.x, pt.y, angle);
                }
            }
        }
        return;
    }, cast(this.itemInf.props.duration, Float));
    }
}
