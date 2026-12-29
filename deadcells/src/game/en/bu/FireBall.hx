// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;
class FireBall extends en.Bullet {
    public static var __eclids: Array<Int> = [64847, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.FireBall);

    public var legAffixRadius: Int;
    public var legAffixMult: Float;
    public var legDmgMult: Float;
    public var useAreaFire: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, ang: Float, spd: Float) {
        this.useAreaFire = false;
        this.legDmgMult = 1.0;
        super(from, atk, ang, spd, null);
        this.radius = 14.399999999999999;
        var inf: { var allowStacking: Bool; @:optional var bonusItem: Array<{ var item: String; }>; var chance: Int; @:optional var color: Null<Int>; @:optional var commonProps: { @:optional var isBadAffix: Null<Bool>; @:optional var isDmgAffix: Null<Bool>; @:optional var notInScoring: Null<Bool>; @:optional var syncBetweenPairedItems: Null<Bool>; }; var costImpact: Float; @:optional var desc: String; @:optional var forbiddenAffixes: Array<{ var affix: String; }>; @:optional var forbiddenItem: Array<{ var item: String; }>; @:optional var forbiddenTags: Array<DynElem>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var itemRestriction: Null<Int>; var keepOnReroll: Bool; var pickForTwitch: Bool; @:optional var props: { @:optional var aoeDuration: Null<Float>; @:optional var coolDown: Null<Float>; @:optional var count: Null<Int>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var item: String; @:optional var multiplier: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var radius: Null<Float>; }; @:optional var requiredTags: Array<{ var tag: String; }>; var sortPriority: Int; @:optional var synergy: Array<{ var tag: String; var trigger: Bool; }>; } = Data.affix.byId.get("FireVacuum");
        this.legAffixRadius = Std.int(cast(inf.props.radius, Float));
        this.legAffixMult = cast(inf.props.prct, Float);
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "bodyPart", 0.5, 0.5, Const.DP_ROOM_MAIN, null, null, null);
        var sprColor: h3d.Vector = this.spr.color;
        var var26: Null<Float> = 1.0;
        if (var26 == null) {
            var26 = 1.0;
        }
        var var34: Int = Std.int(cast(var26, Float) * 255.0) << 24 | 4133906;
        sprColor.x = (var34 >> 16 & 255) / 255.0;
        sprColor.y = (var34 >> 8 & 255) / 255.0;
        sprColor.z = (var34 & 255) / 255.0;
        sprColor.w = (var34 >>> 24) / 255.0;
        var var60: Null<Float> = cast 4;
        if (var60 == null) {
            var60 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(14097169, 1.2 * cast(var60, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function dispose(): Void {
        super.dispose();
    }

    public override function vanish(): Void {
        this._level.fx.fireBallVanish((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        super.destroy();
    }

    public override function onStep(): Void {
        super.onStep();
        if (this.useAreaFire && !this.cd._hasSetF(1468006400, 0.1 * this.cd.baseFps, false) && !this.destroyed) {
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(this.legAffixRadius), function(x: Int, y: Int) {
        var get2: tool.Cooldown.CdInst;
        var get2: Bool;
        var var17: LevelMap;
        var var22: Bool;
        var var28: Bool;
        var var277: Bool;
        var var281: Bool;
        var var284: Bool;
        var effect: tool.LevelAreaAffect;
        var ignoreOneWay: Bool = false;
        var ignoreSpotType: Null<Int> = null;
        var self: Entity = this;
        var var7: Int = this.cx;
        var var8: Int = this.cy;
        var var9: Int = x;
        var var10: Int = y;
        var var11: LevelMap = (self._level == null ? null : self._level.map);
        var var13: Bool;
        if (var11 == null) {
            var13 = true;
        } else {
            var var48: LevelMap = (self._level == null ? null : self._level.map);
            var var17: LevelMap;
            var var22: Bool;
            var22 = (var7 >= 0 && var7 < var48.wid && var8 >= 0 && var8 < var48.hei) && (!(var48.hasColl(var7, var8) && var48.collisions[var7 + var8 * var48.wid] & 4 == 0)) || (ignoreOneWay && ({ var17 = (self._level == null ? null : self._level.map); var7 >= 0 && var7 < var17.wid && var8 >= 0 && var8 < var17.hei && (var17.collisions[var7 + var8 * var17.wid] & 8 != 0 && (!(var17.hasColl(var7, var8 + 1)) || ({ var probeY: Int = var8 - 1; var7 >= 0 && var7 < var17.wid && probeY >= 0 && probeY < var17.hei && var17.collisions[var7 + probeY * var17.wid] & 512 != 0; }))); }));
            if (!var22) {
                if (ignoreSpotType != null) {
                    var var132: LevelMap = (self._level == null ? null : self._level.map);
                    var var134: Int;
                    var134 = cast(ignoreSpotType, Int);
                    var var137: Int;
                    var137 = var7 + var8 * var132.wid;
                    if (var137 >= var132.fastSpots.length) {
                        var13 = false;
                    } else {
                        var var25: SpotFlags;
                        var25 = var132.fastSpots[var137];
                        var var148: Bool;
                        if (var25 != null && (var134 > 31 ? var25.high : var25.low) & 1 << var134 != 0) { var148 = true; } else { var148 = false; }
                        var13 = var148;
                    }
                } else {
                    var13 = false;
                }
            } else {
                var13 = true;
            }
        }
        var var273: Bool;
        if (var13) {
            var var152: LevelMap = (self._level == null ? null : self._level.map);
            var var155: Bool;
            if (var152 == null) {
                var155 = true;
            } else {
                var var157: LevelMap = (self._level == null ? null : self._level.map);
                var var193: LevelMap;
                var var28: Bool;
                var28 = (x >= 0 && x < var157.wid && y >= 0 && y < var157.hei) && (!(var157.hasColl(x, y) && var157.collisions[x + y * var157.wid] & 4 == 0)) || (ignoreOneWay && ({ var193 = (self._level == null ? null : self._level.map); x >= 0 && x < var193.wid && y >= 0 && y < var193.hei && (var193.collisions[x + y * var193.wid] & 8 != 0 && (!(var193.hasColl(x, y + 1)) || ({ var probeY: Int = y - 1; x >= 0 && x < var193.wid && probeY >= 0 && probeY < var193.hei && var193.collisions[x + probeY * var193.wid] & 512 != 0; }))); }));
                if (!var28) {
                    if (ignoreSpotType != null) {
                        var var249: LevelMap = (self._level == null ? null : self._level.map);
                        var var251: Int;
                        var251 = cast(ignoreSpotType, Int);
                        var var254: Int;
                        var254 = x + y * var249.wid;
                        if (var254 >= var249.fastSpots.length) {
                            var155 = false;
                        } else {
                            var var260: SpotFlags;
                            var260 = var249.fastSpots[var254];
                            var var269: Bool;
                            if (var260 != null && (var251 > 31 ? var260.high : var260.low) & 1 << var251 != 0) { var269 = true; } else { var269 = false; }
                            var155 = var269;
                        }
                    } else {
                        var155 = false;
                    }
                } else {
                    var155 = true;
                }
            }
            var273 = !var155;
        } else {
            var273 = true;
        }
var var284: Bool;
        if (var273) {
            var284 = false;
        } else {
        var var276: Int = y - var8;
        var var277: Int = x - var7;
        var var279: Int = (var276 < 0 ? -var276 : var276);
        var var281: Int = (var277 < 0 ? -var277 : var277);
        var var282: Bool = var279 > var281;
        if (var282) {
            var var283: Int = var7;
            var7 = var8;
            var8 = var283;
            var9 = y;
            var10 = x;
        }
        if (var9 < var7) {
            var var284: Int = var7;
            var7 = var9;
            var9 = var284;
            var var285: Int = var8;
            var8 = var10;
            var10 = var285;
        }
        var var286: Int = var9 - var7;
        var var287: Int = var10 - var8;
        var var288T: Int = (var287 < 0 ? -var287 : var287);
        var var288: Int = Math.floor(var288T);
        var var291: Int = Math.floor(var286 / 2.0);
        var var33: Int = var8;
        var var34: Int = (var8 < var10 ? 1 : -1);
        var var292: Bool = true;
        if (var282) {
            for (var293 in var7...var9 + 1) {
                var var295: LevelMap = (self._level == null ? null : self._level.map);
                var var36: Bool;
                if (var295 == null) {
                    var36 = true;
                } else {
                    var var298: LevelMap = (self._level == null ? null : self._level.map);
                    var var331: LevelMap;
                    var var44: Bool;
                    var44 = (var33 >= 0 && var33 < var298.wid && var293 >= 0 && var293 < var298.hei) && (!(var298.hasColl(var33, var293) && var298.collisions[var33 + var293 * var298.wid] & 4 == 0)) || (ignoreOneWay && ({ var331 = (self._level == null ? null : self._level.map); var33 >= 0 && var33 < var331.wid && var293 >= 0 && var293 < var331.hei && (var331.collisions[var33 + var293 * var331.wid] & 8 != 0 && (!(var331.hasColl(var33, var293 + 1)) || ({ var probeY: Int = var293 - 1; var33 >= 0 && var33 < var331.wid && probeY >= 0 && probeY < var331.hei && var331.collisions[var33 + probeY * var331.wid] & 512 != 0; }))); }));
                    if (!var44) {
                        if (ignoreSpotType != null) {
                            var var385: LevelMap = (self._level == null ? null : self._level.map);
                            var var387: Int;
                            var387 = cast(ignoreSpotType, Int);
                            var var390: Int;
                            var390 = var33 + var293 * var385.wid;
                            if (var390 >= var385.fastSpots.length) {
                                var36 = false;
                            } else {
                                var var396: SpotFlags;
                                var396 = var385.fastSpots[var390];
                                var var405: Bool;
                                if (var396 != null && (var387 > 31 ? var396.high : var396.low) & 1 << var387 != 0) { var405 = true; } else { var405 = false; }
                                var36 = var405;
                            }
                        } else {
                            var36 = false;
                        }
                    } else {
                        var36 = true;
                    }
                }
                if (!var36) {
                    var292 = false;
                    break;
                }
                var var409: Int;
                var409 = var291 - var288;
                var291 = var409;
                if (var409 < 0) {
                    var33 += var34;
                    var291 += var286;
                }
            }
        } else {
            for (var416 in var7...var9 + 1) {
                var var418: LevelMap = (self._level == null ? null : self._level.map);
                var var421: Bool;
                if (var418 == null) {
                    var421 = true;
                } else {
                    var var423: LevelMap = (self._level == null ? null : self._level.map);
                    var var459: LevelMap;
                    var var514: Bool;
                    var514 = (var416 >= 0 && var416 < var423.wid && var33 >= 0 && var33 < var423.hei) && (!(var423.hasColl(var416, var33) && var423.collisions[var416 + var33 * var423.wid] & 4 == 0)) || (ignoreOneWay && ({ var459 = (self._level == null ? null : self._level.map); var416 >= 0 && var416 < var459.wid && var33 >= 0 && var33 < var459.hei && (var459.collisions[var416 + var33 * var459.wid] & 8 != 0 && (!(var459.hasColl(var416, var33 + 1)) || ({ var probeY: Int = var33 - 1; var416 >= 0 && var416 < var459.wid && probeY >= 0 && probeY < var459.hei && var459.collisions[var416 + probeY * var459.wid] & 512 != 0; }))); }));
                    if (!var514) {
                        if (ignoreSpotType != null) {
                            var var516: LevelMap = (self._level == null ? null : self._level.map);
                            var var518: Int;
                            var518 = cast(ignoreSpotType, Int);
                            var var521: Int;
                            var521 = var416 + var33 * var516.wid;
                            if (var521 >= var516.fastSpots.length) {
                                var421 = false;
                            } else {
                                var var527: SpotFlags;
                                var527 = var516.fastSpots[var521];
                                var var536: Bool;
                                if (var527 != null && (var518 > 31 ? var527.high : var527.low) & 1 << var518 != 0) { var536 = true; } else { var536 = false; }
                                var421 = var536;
                            }
                        } else {
                            var421 = false;
                        }
                    } else {
                        var421 = true;
                    }
                }
                if (!var421) {
                    var292 = false;
                    break;
                }
                var var540: Int;
                var540 = var291 - var288;
                var291 = var540;
                if (var540 < 0) {
                    var33 += var34;
                    var291 += var286;
                }
            }
        }
            var284 = var292;
        }

        if (var284) {
            var var552: pr.Level = this._level;
            var owner20957 = var552.map;
            if (x >= 0 && x < owner20957.wid && y >= 0 && y < owner20957.hei) {
                effect = var552.fastAoeAccess[x + y * var552.map.wid];
            } else {
                effect = null;
            }
            if (effect != null && effect.a == 88 && effect.frames > 0.0) {
                effect.setDurationS(0.0);
                this._level.fx.fireVacuum(x * 24, y * 24, this.cx * 24, this.cy * 24, 16777215, 13369344);
                var atk: tool.atk.AttackData = this.atk;
                this.legDmgMult += this.legAffixMult;
                atk.dmgMultiplier += this.legAffixMult;
                atk.setTag(2, this.legDmgMult >= 2.0);
                atk.critMul = 0.75;
                this.maxDist += 12.0;
                var var607: Float = (this.sprScaleX + this.sprScaleY) * 0.5 + this.legAffixMult / 2.0;
                var var609: Float = (var607 < 0.0 ? 0.0 : (var607 > 3.0 ? 3.0 : var607));
                this.sprScaleY = var609;
                this.sprScaleX = var609;
                this._level.fx.fireBall(this, (this.sprScaleX + this.sprScaleY) * 0.5);
            }
        }
    });
        }
    }

    public override function playBlockSound(): Void {
        var lAudio2: LevelAudio = this._level.lAudio;
        lAudio2.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/hit_fire.wav", hxd.res.Sound); }) : hxd.res.Sound), (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0), (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0), null, null, null);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd._hasSetF(423624704, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.fireBall(this, (this.sprScaleX + this.sprScaleY) * 0.5);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.FireBall.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.FireBall.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.legDmgMult = 1.0;
        this.useAreaFire = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }
}
