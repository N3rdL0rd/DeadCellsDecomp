// This file has been completely decompiled.
package tool.weap;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.misc.Bresenham;

class FireBall extends tool.Cooldown.Weapon {
    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
    }

    public override function get_shootX(): Float {
        var owner2: en.Hero = this.owner;
        return (owner2.cx + owner2.xr) * 24.0 + this.owner.dir * 15;
    }

    public override function get_shootY(): Float {
        var owner2: en.Hero = this.owner;
        var var7: Float = owner2.cy + owner2.yr;
        var cycle: Int = super.get_cycle();
        var var5: Int = switch (cycle) {
            case 0: 9;
            case 1: 7;
            case 2: 0;
            default: 0;
        }
        return var7 * 24.0 - 36.0 + var5;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        var rx: Int = 96;
        var ry: Int = 72;
        var ang: Float = super.getBowTargetAng(cast 11, 0.2, null);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var20: String;
            switch (kind2) {
                case Weapon(enumParam144):
                    var20 = enumParam144;
                case Active(enumParam145):
                    var20 = enumParam145;
                case Talisman(enumParam146):
                    var20 = enumParam146;
                case BagItem(enumParam147):
                    var20 = enumParam147;
                case __D_Passive:
                    var20 = null;
                case Consumable(enumParam148):
                    var20 = enumParam148;
                case PreciousLoot(enumParam149):
                    var20 = enumParam149;
                case Meta(enumParam150):
                    var20 = enumParam150;
                case Perk(enumParam151):
                    var20 = enumParam151;
                case Skin(enumParam152):
                    var20 = enumParam152;
                case Head(enumParam153):
                    var20 = enumParam153;
                case Aspect(enumParam154):
                    var20 = enumParam154;
                case BossRushStatueUnlock(enumParam155):
                    var20 = enumParam155;
            }
            item3._itemData = dataItem.byId.get(var20);
        }
        var inf: Rows.ItemRow2 = item3._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.bu.FireBall = new en.bu.FireBall(this.owner, atk, ang, 0.8 + Math.random() * 0.09999999999999998);
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 1.25 * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
        var var82: Null<Float> = cast 2;
        if (var82 == null) {
            var82 = 1.0;
        }
        b.removeAllLights(true);
        var var89: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor2, 1.2 * cast(var82, Float), 5.0 * var89, 0.35);
        var c: Int = super.get_cycle();
        b.beforeHit = (e, a) -> {
            if (e != null) {
                if (e.affects[94].length > 0) {
                    a.addTag(2);
                }
            }
        };
        b.onBulletHit = (this_, e) -> {
        if (e.isSuccess()) {
            if (c >= 3 && this_.life > 0 && !this_.destroyed && this.item.hasAffix("FireVacuum")) {
                this.owner._level.fx.fireballChargeNova(this_, 24.0);
                this.owner.delayer.addS(null, () -> this.explode(c, (this_.cx + this_.xr) * 24.0, (this_.cy + this_.yr) * 24.0 - this_.hei * 0.5, this_, 10), 1.0);
            } else {
                this.explode(c, (this_.cx + this_.xr) * 24.0, (this_.cy + this_.yr) * 24.0 - this_.hei * 0.5, this_, null);
            }
        }
        return;
    };
        b.onBlock = (__lam0: Bool) -> {
            this.explode(c, (b.lastStablePt.cx + 0.5) * 24.0, (b.lastStablePt.cy + 0.5) * 24.0, null, null);
        };
        var propsScale: Null<Float> = super.get_curSkillInf().props.scale;
        b.sprScaleX = b.sprScaleY = cast(propsScale, Float);
        this.owner._level.fx.shoot(this.get_shootX(), this.get_shootY(), ang, 15297046);
        if (super.get_cycle() >= 3) {
            if (this.item.hasAffix("FireVacuum")) {
                b.useAreaFire = true;
            }
            var var111: Null<Float> = 0.1;
            var var113: Null<Float> = 0.1;
            if (var113 == null) {
                var113 = 0.1;
            }
            if (var111 == null) {
                var111 = 0.35;
            }
            this.owner._level.fx.customMask(15974156, cast(var111, Float), 0.04, cast(var113, Float), cast(var113, Float) * 1.5, null);
        }
        FlashLight.create(this.owner._level, this.get_shootX(), this.get_shootY(), 15297046, 48.0, 0.8, null, null);
        return false;
    }

    public function explode(cycle: Int, x: Float, y: Float, victim: Entity, overrideRadius: Null<Int>): Void {
        var cycleInf: Rows.StrikeRow = this.wInfos.strikeChain[cycle];
        if (cycle >= 3 || overrideRadius != null) {
            this.owner._level.lAudio.playEventAt((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/active/active_grenade_fire.wav", hxd.res.Sound); }) : hxd.res.Sound), x, y, null, null, null);
            var fx2: Fx = this.owner._level.fx;
            fx2.fireNova(x, y, ((overrideRadius != null ? cast(overrideRadius, Int) * 24 : 24.0)));
            var var46: Null<Float> = 0.2;
            var var48: Null<Float> = 0.2;
            if (var48 == null) {
                var48 = 0.1;
            }
            if (var46 == null) {
                var46 = 0.35;
            }
            this.owner._level.fx.customMask(16754176, cast(var46, Float), 0.04, cast(var48, Float), cast(var48, Float) * 1.5, null);
        }
        if (!(overrideRadius == null && !(cast(cycleInf.props.range, Float) > 0.0))) {
            var cx: Int = Std.int(x / 24.0);
            var cy: Int = Std.int(y / 24.0);
            var var34: Int = (overrideRadius != null ? cast(overrideRadius, Int) : Std.int(cast(cycleInf.props.range, Float)));
            Bresenham.iterateDisc(cx, cy, var34, function(__lam0: Int, __lam1: Int): Void {
                var sightOneWay: Bool = false;
                var sightSpot: Null<Int> = null;
                var owner2: en.Hero = this.owner;
                var sightSrc: Entity = owner2;
                var var9: Int = cx;
                var var10: Int = cy;
                var var11: Int = __lam0;
                var var12: Int = __lam1;
        var sightA: Bool;
        var sightAMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightAMap == null) {
            sightA = true;
        } else {
            var sightAM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightAOpen: Bool;
            if (!(var9 >= 0 && var9 < sightAM.wid && var10 >= 0 && var10 < sightAM.hei) || sightAM.hasColl(var9, var10) && sightAM.collisions[var9 + var10 * sightAM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightAW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightAOpen = var9 >= 0 && var9 < sightAW.wid && var10 >= 0 && var10 < sightAW.hei && (sightAW.collisions[var9 + var10 * sightAW.wid] & 8 != 0 && (!(sightAW.hasColl(var9, var10 + 1)) || ({ var rtIndex = var10 - 1; var9 >= 0 && var9 < sightAW.wid && rtIndex >= 0 && rtIndex < sightAW.hei && sightAW.collisions[var9 + (rtIndex) * sightAW.wid] & 512 != 0; })));
                } else {
                    sightAOpen = false;
                }
            } else {
                sightAOpen = true;
            }
            if (!sightAOpen) {
                if (sightSpot != null) {
                    var sightAS: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    var sightABit: Int = cast(sightSpot, Int);
                    var sightAI: Int = var9 + var10 * sightAS.wid;
                    if (sightAI >= sightAS.fastSpots.length) {
                        sightA = false;
                    } else {
                        var sightAF: SpotFlags = sightAS.fastSpots[sightAI];
                        if (sightAF != null && (sightABit > 31 ? sightAF.high : sightAF.low) & 1 << sightABit != 0) {
                            sightA = true;
                        } else {
                            sightA = false;
                        }
                    }
                } else {
                    sightA = false;
                }
            } else {
                sightA = true;
            }
        }
        var sightBad: Bool;
        if (sightA) {
        var sightB: Bool;
        var sightBMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightBMap == null) {
            sightB = true;
        } else {
            var sightBM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightBOpen: Bool;
            if (!(var11 >= 0 && var11 < sightBM.wid && var12 >= 0 && var12 < sightBM.hei) || sightBM.hasColl(var11, var12) && sightBM.collisions[var11 + var12 * sightBM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightBW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightBOpen = var11 >= 0 && var11 < sightBW.wid && var12 >= 0 && var12 < sightBW.hei && (sightBW.collisions[var11 + var12 * sightBW.wid] & 8 != 0 && (!(sightBW.hasColl(var11, var12 + 1)) || ({ var rtIndex = var12 - 1; var11 >= 0 && var11 < sightBW.wid && rtIndex >= 0 && rtIndex < sightBW.hei && sightBW.collisions[var11 + (rtIndex) * sightBW.wid] & 512 != 0; })));
                } else {
                    sightBOpen = false;
                }
            } else {
                sightBOpen = true;
            }
            if (!sightBOpen) {
                if (sightSpot != null) {
                    var sightBS: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    var sightBBit: Int = cast(sightSpot, Int);
                    var sightBI: Int = var11 + var12 * sightBS.wid;
                    if (sightBI >= sightBS.fastSpots.length) {
                        sightB = false;
                    } else {
                        var sightBF: SpotFlags = sightBS.fastSpots[sightBI];
                        if (sightBF != null && (sightBBit > 31 ? sightBF.high : sightBF.low) & 1 << sightBBit != 0) {
                            sightB = true;
                        } else {
                            sightB = false;
                        }
                    }
                } else {
                    sightB = false;
                }
            } else {
                sightB = true;
            }
        }
            sightBad = !sightB;
        } else {
            sightBad = true;
        }
        var var286x: Bool;
        if (sightBad) {
            var286x = false;
        } else {
            var riseY: Int = var12 - var10;
            var runX: Int = var11 - var9;
            var absY: Int = (riseY < 0 ? -riseY : riseY);
            var absX: Int = (runX < 0 ? -runX : runX);
            var steep: Bool = absY > absX;
            if (steep) {
                var swapA: Int = var9;
                var9 = var10;
                var10 = swapA;
                var swapB: Int = var11;
                var11 = var12;
                var12 = swapB;
            }
            if (var11 < var9) {
                var swapC: Int = var9;
                var9 = var11;
                var11 = swapC;
                var swapD: Int = var10;
                var10 = var12;
                var12 = swapD;
            }
            var dx: Int = var11 - var9;
            var dy: Int = var12 - var10;
            var ady: Int = Math.floor(((dy < 0 ? -dy : dy) : Int));
            var err: Int = Math.floor(dx / 2.0);
            var walk: Int = var10;
            var stepY: Int = (var10 < var12 ? 1 : -1);
            var clear: Bool = true;
            if (steep) {
                for (i in var9...var11 + 1) {
        var sightP: Bool;
        var sightPMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightPMap == null) {
            sightP = true;
        } else {
            var sightPM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightPOpen: Bool;
            if (!(walk >= 0 && walk < sightPM.wid && i >= 0 && i < sightPM.hei) || sightPM.hasColl(walk, i) && sightPM.collisions[walk + i * sightPM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightPW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightPOpen = walk >= 0 && walk < sightPW.wid && i >= 0 && i < sightPW.hei && (sightPW.collisions[walk + i * sightPW.wid] & 8 != 0 && (!(sightPW.hasColl(walk, i + 1)) || ({ var rtIndex = i - 1; walk >= 0 && walk < sightPW.wid && rtIndex >= 0 && rtIndex < sightPW.hei && sightPW.collisions[walk + (rtIndex) * sightPW.wid] & 512 != 0; })));
                } else {
                    sightPOpen = false;
                }
            } else {
                sightPOpen = true;
            }
            if (!sightPOpen) {
                if (sightSpot != null) {
                    var sightPS: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    var sightPBit: Int = cast(sightSpot, Int);
                    var sightPI: Int = walk + i * sightPS.wid;
                    if (sightPI >= sightPS.fastSpots.length) {
                        sightP = false;
                    } else {
                        var sightPF: SpotFlags = sightPS.fastSpots[sightPI];
                        if (sightPF != null && (sightPBit > 31 ? sightPF.high : sightPF.low) & 1 << sightPBit != 0) {
                            sightP = true;
                        } else {
                            sightP = false;
                        }
                    }
                } else {
                    sightP = false;
                }
            } else {
                sightP = true;
            }
        }
                    if (!sightP) {
                        clear = false;
                        break;
                    }
                    err = err - ady;
                    if (err < 0) {
                        walk += stepY;
                        err += dx;
                    }
                }
            } else {
                for (i in var9...var11 + 1) {
        var sightQ: Bool;
        var sightQMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightQMap == null) {
            sightQ = true;
        } else {
            var sightQM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightQOpen: Bool;
            if (!(i >= 0 && i < sightQM.wid && walk >= 0 && walk < sightQM.hei) || sightQM.hasColl(i, walk) && sightQM.collisions[i + walk * sightQM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightQW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightQOpen = i >= 0 && i < sightQW.wid && walk >= 0 && walk < sightQW.hei && (sightQW.collisions[i + walk * sightQW.wid] & 8 != 0 && (!(sightQW.hasColl(i, walk + 1)) || ({ var rtIndex = walk - 1; i >= 0 && i < sightQW.wid && rtIndex >= 0 && rtIndex < sightQW.hei && sightQW.collisions[i + (rtIndex) * sightQW.wid] & 512 != 0; })));
                } else {
                    sightQOpen = false;
                }
            } else {
                sightQOpen = true;
            }
            if (!sightQOpen) {
                if (sightSpot != null) {
                    var sightQS: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    var sightQBit: Int = cast(sightSpot, Int);
                    var sightQI: Int = i + walk * sightQS.wid;
                    if (sightQI >= sightQS.fastSpots.length) {
                        sightQ = false;
                    } else {
                        var sightQF: SpotFlags = sightQS.fastSpots[sightQI];
                        if (sightQF != null && (sightQBit > 31 ? sightQF.high : sightQF.low) & 1 << sightQBit != 0) {
                            sightQ = true;
                        } else {
                            sightQ = false;
                        }
                    }
                } else {
                    sightQ = false;
                }
            } else {
                sightQ = true;
            }
        }
                    if (!sightQ) {
                        clear = false;
                        break;
                    }
                    err = err - ady;
                    if (err < 0) {
                        walk += stepY;
                        err += dx;
                    }
                }
            }
            var286x = clear;
        }
                if (var286x) {
                    this.owner._level.addAreaAffectS(__lam0, __lam1, (0.8 + Math.random() * 0.19999999999999996) * cast(cycleInf.props.aoeDuration, Float), 88, cast(cycleInf.props.duration, Float), Const.scaleHeroValueToTier(cycleInf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
                }
            });
        } else {
            if (victim != null) {
                var dotDmg: Float;
                dotDmg = this.owner.getDoTValue(this.item, cycleInf.props.dps, victim, this);
                victim.setAffectS(88, cast(cycleInf.props.duration, Float), dotDmg, null);
            }
        }
    }



}
