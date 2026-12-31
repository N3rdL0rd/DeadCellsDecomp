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
        var owner: en.Hero = this.owner;
        return (owner.cx + owner.xr) * 24.0 + this.owner.dir * 15;
    }

    public override function get_shootY(): Float {
        var owner: en.Hero = this.owner;
        var value: Float = owner.cy + owner.yr;
        var cycle: Int = super.get_cycle();
        var n: Int = switch (cycle) {
            case 0: 9;
            case 1: 7;
            case 2: 0;
            default: 0;
        }
        return value * 24.0 - 36.0 + n;
    }

    public override function onExecute(): Bool {
        super.onExecute();
        super.consumeAmmo();
        this.owner._level.viewport.bumpDir(this.owner.dir, null);
        var rx: Int = 96;
        var ry: Int = 72;
        var ang: Float = super.getBowTargetAng(cast 11, 0.2, null);
        var item: tool.InventItem = this.item;
        if (item._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind: tool.InventItemKind = item.kind;
            var enumParam: String;
            switch (kind) {
                case Weapon(enumParam144):
                    enumParam = enumParam144;
                case Active(enumParam145):
                    enumParam = enumParam145;
                case Talisman(enumParam146):
                    enumParam = enumParam146;
                case BagItem(enumParam147):
                    enumParam = enumParam147;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam148):
                    enumParam = enumParam148;
                case PreciousLoot(enumParam149):
                    enumParam = enumParam149;
                case Meta(enumParam150):
                    enumParam = enumParam150;
                case Perk(enumParam151):
                    enumParam = enumParam151;
                case Skin(enumParam152):
                    enumParam = enumParam152;
                case Head(enumParam153):
                    enumParam = enumParam153;
                case Aspect(enumParam154):
                    enumParam = enumParam154;
                case BossRushStatueUnlock(enumParam155):
                    enumParam = enumParam155;
            }
            item._itemData = dataItem.byId.get(enumParam);
        }
        var inf: Rows.ItemRow2 = item._itemData;
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
        var b: en.bu.FireBall = new en.bu.FireBall(this.owner, atk, ang, 0.8 + Math.random() * 0.09999999999999998);
        b.init();
        b.shootFromWeapon(this);
        b.maxDist = (cast 11) * 1.25 * 24.0;
        b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
        var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        b.removeAllLights(true);
        var value2: Float = 0.9 + Math.random() * 0.20000000000000007;
        b.createLight(glowColor, 1.2 * cast(value, Float), 5.0 * value2, 0.35);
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
            var value3: Null<Float> = 0.1;
            var value4: Null<Float> = 0.1;
            if (value4 == null) {
                value4 = 0.1;
            }
            if (value3 == null) {
                value3 = 0.35;
            }
            this.owner._level.fx.customMask(15974156, cast(value3, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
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
            var value: Null<Float> = 0.2;
            var value2: Null<Float> = 0.2;
            if (value2 == null) {
                value2 = 0.1;
            }
            if (value == null) {
                value = 0.35;
            }
            this.owner._level.fx.customMask(16754176, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
        }
        if (!(overrideRadius == null && !(cast(cycleInf.props.range, Float) > 0.0))) {
            var cx: Int = Std.int(x / 24.0);
            var cy: Int = Std.int(y / 24.0);
            var overrideRadius2: Int = (overrideRadius != null ? cast(overrideRadius, Int) : Std.int(cast(cycleInf.props.range, Float)));
            Bresenham.iterateDisc(cx, cy, overrideRadius2, function(n: Int, __lam1: Int): Void {
                var sightOneWay: Bool = false;
                var sightSpot: Null<Int> = null;
                var owner: en.Hero = this.owner;
                var sightSrc: Entity = owner;
                var cx2: Int = cx;
                var cy2: Int = cy;
                var n2: Int = n;
                var lam: Int = __lam1;
        var sightA: Bool;
        var sightAMap: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
        if (sightAMap == null) {
            sightA = true;
        } else {
            var sightAM: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
            var sightAOpen: Bool;
            if (!(cx2 >= 0 && cx2 < sightAM.wid && cy2 >= 0 && cy2 < sightAM.hei) || sightAM.hasColl(cx2, cy2) && sightAM.collisions[cx2 + cy2 * sightAM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightAW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightAOpen = cx2 >= 0 && cx2 < sightAW.wid && cy2 >= 0 && cy2 < sightAW.hei && (sightAW.collisions[cx2 + cy2 * sightAW.wid] & 8 != 0 && (!(sightAW.hasColl(cx2, cy2 + 1)) || ({ var rtIndex = cy2 - 1; cx2 >= 0 && cx2 < sightAW.wid && rtIndex >= 0 && rtIndex < sightAW.hei && sightAW.collisions[cx2 + (rtIndex) * sightAW.wid] & 512 != 0; })));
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
                    var sightAI: Int = cx2 + cy2 * sightAS.wid;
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
            if (!(n2 >= 0 && n2 < sightBM.wid && lam >= 0 && lam < sightBM.hei) || sightBM.hasColl(n2, lam) && sightBM.collisions[n2 + lam * sightBM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightBW: LevelMap = (sightSrc._level == null ? null : sightSrc._level.map);
                    sightBOpen = n2 >= 0 && n2 < sightBW.wid && lam >= 0 && lam < sightBW.hei && (sightBW.collisions[n2 + lam * sightBW.wid] & 8 != 0 && (!(sightBW.hasColl(n2, lam + 1)) || ({ var rtIndex = lam - 1; n2 >= 0 && n2 < sightBW.wid && rtIndex >= 0 && rtIndex < sightBW.hei && sightBW.collisions[n2 + (rtIndex) * sightBW.wid] & 512 != 0; })));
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
                    var sightBI: Int = n2 + lam * sightBS.wid;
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
        var clear2: Bool;
        if (sightBad) {
            clear2 = false;
        } else {
            var riseY: Int = lam - cy2;
            var runX: Int = n2 - cx2;
            var absY: Int = (riseY < 0 ? -riseY : riseY);
            var absX: Int = (runX < 0 ? -runX : runX);
            var steep: Bool = absY > absX;
            if (steep) {
                var swapA: Int = cx2;
                cx2 = cy2;
                cy2 = swapA;
                var swapB: Int = n2;
                n2 = lam;
                lam = swapB;
            }
            if (n2 < cx2) {
                var swapC: Int = cx2;
                cx2 = n2;
                n2 = swapC;
                var swapD: Int = cy2;
                cy2 = lam;
                lam = swapD;
            }
            var dx: Int = n2 - cx2;
            var dy: Int = lam - cy2;
            var ady: Int = Math.floor(((dy < 0 ? -dy : dy) : Int));
            var err: Int = Math.floor(dx / 2.0);
            var walk: Int = cy2;
            var stepY: Int = (cy2 < lam ? 1 : -1);
            var clear: Bool = true;
            if (steep) {
                for (i in cx2...n2 + 1) {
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
                for (i in cx2...n2 + 1) {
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
            clear2 = clear;
        }
                if (clear2) {
                    this.owner._level.addAreaAffectS(n, __lam1, (0.8 + Math.random() * 0.19999999999999996) * cast(cycleInf.props.aoeDuration, Float), 88, cast(cycleInf.props.duration, Float), Const.scaleHeroValueToTier(cycleInf.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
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
