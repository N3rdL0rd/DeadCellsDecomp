// This file has been completely decompiled.
package tool.weap.bow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import tool.Cooldown.__ClosureCtx_23316;
import tool.Cooldown.Weapon;
import en.Active;
class AlchemicGun extends tool.weap.BaseBow {
    public var gunCycle: Int;

    public function new(o: en.Hero, i: tool.InventItem) {
        super(o, i);
        this.gunCycle = 0;
    }

    public override function initAnimIds(): Void {
        super.initAnimIds();
        this.chargeAnims = ["gunA", "gunB", "gunC", "gunCrouch"];
        this.shootAnims = ["gunShootA", "gunShootB", "gunShootC", "gunCrouchShoot"];
        this.overlapAnimSpeed = 0.8;
    }

    public override function getAnimId(): String {
        if (this.owner.affects[0].length > 0) {
            return this.chargeAnims[this.chargeAnims.length - 1];
        }
        return this.chargeAnims[(this.gunCycle : Int) % 3];
    }

    public override function getShootAnimId(): String {
        if (this.owner.affects[0].length > 0) {
            return this.shootAnims[this.shootAnims.length - 1];
        }
        return this.shootAnims[(this.gunCycle : Int) % 3];
    }

    public override function get_shootY(): Float {
        if (this.owner.affects[0].length > 0) {
            var owner2: en.Hero = this.owner;
            return (owner2.cy + owner2.yr) * 24.0 - 24.0;
        }
        var owner3: en.Hero = this.owner;
        var var24: Float = owner3.cy + owner3.yr;
        var var29: Int = (this.gunCycle : Int) % 3;
        var var30: Int = switch (var29) {
            case 0: 40;
            case 1: 42;
            default: 50;
        }
        return var24 * 24.0 - var30;
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        var var14: Int = (this.gunCycle : Int) % 3;
        switch (var14) {
            case 0:
                this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 30, this.get_shootY(), 20.0, r, super.get_curSkillInf().glowColor, null);
            case 1:
                this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 35, this.get_shootY(), 20.0, r, super.get_curSkillInf().glowColor, null);
            default:
                this.owner._level.fx.chargeCircleToDot(super.get_shootX() + this.owner.dir * 28, this.get_shootY(), 20.0, r, super.get_curSkillInf().glowColor, null);
        }
    }

    public function explode(b: en.Bullet, te: Entity): Void {
        if (this.destroyed || super.get_curSkill() == null) {
            return;
        }
        super.playHitSfx(null, null);
        this.owner._level.fx.brokenGlass((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5);
        this.owner._level.fx.deflagration((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, 24.0 * cast(super.get_curSkillInf().props.range, Float), 9749053, 5404333);
        this.owner._level.fx.slimeExplosion((b.lastStablePt.cx + 0.5) * 24.0, (b.lastStablePt.cy + 0.5) * 24.0, 24.0, -b.dir, 5353062, 9520745);
        this.owner._level.viewport.shakeS(0.6, 0.2, 0.5);
        Bresenham.iterateDisc(b.cx, b.cy, Std.int(cast(super.get_curSkillInf().props.range, Float)), (this_, x) -> {
        var var15: Bool;
        var var74: LevelMap;
        var var19: LevelMap;
        var var24: Bool;
        var var158: LevelMap;
        var var169: Int;
        var var174: Bool;
        var var178: LevelMap;
        var var181: Bool;
        var var183: LevelMap;
        var var219: LevelMap;
        var var30: Bool;
        var var275: LevelMap;
        var var290: Int;
        var var295: Bool;
        var var299: Bool;
        var var302: Bool;
        var var321: LevelMap;
        var var39: Bool;
        var var324: LevelMap;
        var var343: Bool;
        var var357: LevelMap;
        var var47: Bool;
        var var411: LevelMap;
        var var426: Int;
        var var431: Bool;
        var var444: LevelMap;
        var var447: Bool;
        var var449: LevelMap;
        var var471: Bool;
        var var485: LevelMap;
        var var540: Bool;
        var var542: LevelMap;
        var var557: Int;
        var var562: Bool;
        var var60: String;
        var sightOneWay: Bool = false;
        var sightSpot: Null<Int> = null;
        var var7: Entity = b;
        var var8: Int = b.lastStablePt.cx;
        var var10: Int = b.lastStablePt.cy;
        var var11: Int = this_;
        var var12: Int = x;
        var sightA: Bool;
        var sightAMap: LevelMap = (var7._level == null ? null : var7._level.map);
        if (sightAMap == null) {
            sightA = true;
        } else {
            var sightAM: LevelMap = (var7._level == null ? null : var7._level.map);
            var sightAOpen: Bool;
            if (!(var8 >= 0 && var8 < sightAM.wid && var10 >= 0 && var10 < sightAM.hei) || sightAM.hasColl(var8, var10) && sightAM.collisions[var8 + var10 * sightAM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightAW: LevelMap = (var7._level == null ? null : var7._level.map);
                    sightAOpen = var8 >= 0 && var8 < sightAW.wid && var10 >= 0 && var10 < sightAW.hei && (sightAW.collisions[var8 + var10 * sightAW.wid] & 8 != 0 && (!(sightAW.hasColl(var8, var10 + 1)) || ({ var rtIndex = var10 - 1; var8 >= 0 && var8 < sightAW.wid && rtIndex >= 0 && rtIndex < sightAW.hei && sightAW.collisions[var8 + (rtIndex) * sightAW.wid] & 512 != 0; })));
                } else {
                    sightAOpen = false;
                }
            } else {
                sightAOpen = true;
            }
            if (!sightAOpen) {
                if (sightSpot != null) {
                    var sightAS: LevelMap = (var7._level == null ? null : var7._level.map);
                    var sightABit: Int = cast(sightSpot, Int);
                    var sightAI: Int = var8 + var10 * sightAS.wid;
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
        var sightBMap: LevelMap = (var7._level == null ? null : var7._level.map);
        if (sightBMap == null) {
            sightB = true;
        } else {
            var sightBM: LevelMap = (var7._level == null ? null : var7._level.map);
            var sightBOpen: Bool;
            if (!(var11 >= 0 && var11 < sightBM.wid && var12 >= 0 && var12 < sightBM.hei) || sightBM.hasColl(var11, var12) && sightBM.collisions[var11 + var12 * sightBM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightBW: LevelMap = (var7._level == null ? null : var7._level.map);
                    sightBOpen = var11 >= 0 && var11 < sightBW.wid && var12 >= 0 && var12 < sightBW.hei && (sightBW.collisions[var11 + var12 * sightBW.wid] & 8 != 0 && (!(sightBW.hasColl(var11, var12 + 1)) || ({ var rtIndex = var12 - 1; var11 >= 0 && var11 < sightBW.wid && rtIndex >= 0 && rtIndex < sightBW.hei && sightBW.collisions[var11 + (rtIndex) * sightBW.wid] & 512 != 0; })));
                } else {
                    sightBOpen = false;
                }
            } else {
                sightBOpen = true;
            }
            if (!sightBOpen) {
                if (sightSpot != null) {
                    var sightBS: LevelMap = (var7._level == null ? null : var7._level.map);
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
        var var302: Bool;
        if (sightBad) {
            var302 = false;
        } else {
            var riseY: Int = var12 - var10;
            var runX: Int = var11 - var8;
            var absY: Int = (riseY < 0 ? -riseY : riseY);
            var absX: Int = (runX < 0 ? -runX : runX);
            var steep: Bool = absY > absX;
            if (steep) {
                var swapA: Int = var8;
                var8 = var10;
                var10 = swapA;
                var swapB: Int = var11;
                var11 = var12;
                var12 = swapB;
            }
            if (var11 < var8) {
                var swapC: Int = var8;
                var8 = var11;
                var11 = swapC;
                var swapD: Int = var10;
                var10 = var12;
                var12 = swapD;
            }
            var dx: Int = var11 - var8;
            var dy: Int = var12 - var10;
            var ady: Int = Math.floor(((dy < 0 ? -dy : dy) : Int));
            var err: Int = Math.floor(dx / 2.0);
            var walk: Int = var10;
            var stepY: Int = (var10 < var12 ? 1 : -1);
            var clear: Bool = true;
            if (steep) {
                for (i in var8...var11 + 1) {
        var sightP: Bool;
        var sightPMap: LevelMap = (var7._level == null ? null : var7._level.map);
        if (sightPMap == null) {
            sightP = true;
        } else {
            var sightPM: LevelMap = (var7._level == null ? null : var7._level.map);
            var sightPOpen: Bool;
            if (!(walk >= 0 && walk < sightPM.wid && i >= 0 && i < sightPM.hei) || sightPM.hasColl(walk, i) && sightPM.collisions[walk + i * sightPM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightPW: LevelMap = (var7._level == null ? null : var7._level.map);
                    sightPOpen = walk >= 0 && walk < sightPW.wid && i >= 0 && i < sightPW.hei && (sightPW.collisions[walk + i * sightPW.wid] & 8 != 0 && (!(sightPW.hasColl(walk, i + 1)) || ({ var rtIndex = i - 1; walk >= 0 && walk < sightPW.wid && rtIndex >= 0 && rtIndex < sightPW.hei && sightPW.collisions[walk + (rtIndex) * sightPW.wid] & 512 != 0; })));
                } else {
                    sightPOpen = false;
                }
            } else {
                sightPOpen = true;
            }
            if (!sightPOpen) {
                if (sightSpot != null) {
                    var sightPS: LevelMap = (var7._level == null ? null : var7._level.map);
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
                for (i in var8...var11 + 1) {
        var sightQ: Bool;
        var sightQMap: LevelMap = (var7._level == null ? null : var7._level.map);
        if (sightQMap == null) {
            sightQ = true;
        } else {
            var sightQM: LevelMap = (var7._level == null ? null : var7._level.map);
            var sightQOpen: Bool;
            if (!(i >= 0 && i < sightQM.wid && walk >= 0 && walk < sightQM.hei) || sightQM.hasColl(i, walk) && sightQM.collisions[i + walk * sightQM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightQW: LevelMap = (var7._level == null ? null : var7._level.map);
                    sightQOpen = i >= 0 && i < sightQW.wid && walk >= 0 && walk < sightQW.hei && (sightQW.collisions[i + walk * sightQW.wid] & 8 != 0 && (!(sightQW.hasColl(i, walk + 1)) || ({ var rtIndex = walk - 1; i >= 0 && i < sightQW.wid && rtIndex >= 0 && rtIndex < sightQW.hei && sightQW.collisions[i + (rtIndex) * sightQW.wid] & 512 != 0; })));
                } else {
                    sightQOpen = false;
                }
            } else {
                sightQOpen = true;
            }
            if (!sightQOpen) {
                if (sightSpot != null) {
                    var sightQS: LevelMap = (var7._level == null ? null : var7._level.map);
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
            var302 = clear;
        }
        if (var302) {
            var var571: pr.Level = b._level;
            var propsAoeDuration: Null<Float> = this.get_curSkillInf().props.aoeDuration;
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam628):
                        var60 = enumParam628;
                    case Active(enumParam629):
                        var60 = enumParam629;
                    case Talisman(enumParam630):
                        var60 = enumParam630;
                    case BagItem(enumParam631):
                        var60 = enumParam631;
                    case __D_Passive:
                        var60 = null;
                    case Consumable(enumParam632):
                        var60 = enumParam632;
                    case PreciousLoot(enumParam633):
                        var60 = enumParam633;
                    case Meta(enumParam634):
                        var60 = enumParam634;
                    case Perk(enumParam635):
                        var60 = enumParam635;
                    case Skin(enumParam636):
                        var60 = enumParam636;
                    case Head(enumParam637):
                        var60 = enumParam637;
                    case Aspect(enumParam638):
                        var60 = enumParam638;
                    case BossRushStatueUnlock(enumParam639):
                        var60 = enumParam639;
                }
                item2._itemData = dataItem.byId.get(var60);
            }
            var propsDuration: Null<Float> = item2._itemData.props.duration;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item3.kind;
                switch (kind3) {
                    case Weapon(enumParam640):
                        var60 = enumParam640;
                    case Active(enumParam641):
                        var60 = enumParam641;
                    case Talisman(enumParam642):
                        var60 = enumParam642;
                    case BagItem(enumParam643):
                        var60 = enumParam643;
                    case __D_Passive:
                        var60 = null;
                    case Consumable(enumParam644):
                        var60 = enumParam644;
                    case PreciousLoot(enumParam645):
                        var60 = enumParam645;
                    case Meta(enumParam646):
                        var60 = enumParam646;
                    case Perk(enumParam647):
                        var60 = enumParam647;
                    case Skin(enumParam648):
                        var60 = enumParam648;
                    case Head(enumParam649):
                        var60 = enumParam649;
                    case Aspect(enumParam650):
                        var60 = enumParam650;
                    case BossRushStatueUnlock(enumParam651):
                        var60 = enumParam651;
                }
                item3._itemData = dataItem2.byId.get(var60);
            }
            var571.addAreaAffectS(this_, x, cast(propsAoeDuration, Float), 90, cast(propsDuration, Float), Const.scaleHeroValueToTier(item3._itemData.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
        }
        return;
    });
        if (te != null) {
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
            a.carrier = b;
            tool.atk.AttackUtils.hit(a, te);
            if (a.isSuccess()) {
                var dotDmg = this.owner.getDoTValue(this.item, this.itemInf.props.dps, te, this);
                te.setAffectS(90, cast(this.itemInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public override function shoot(bulletsOut: Array<en.Bullet>): Void {
		super.shoot(bulletsOut);
		var ang: Float = super.getBowTargetAng(cast 11, null, false);
		var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
		atk.overrideBaseDamage(0);
		var var60: Null<Float> = cast 1;
		if (var60 == null) {
			var60 = 1.0;
		}
		var b: en.Bullet = new en.Bullet(this.owner, atk, ang, var60, "smallArrow");
		b.init();
		b.enableHeroFalling(null);
		b.shootFromWeapon(this);
		b.maxDist = (cast 11) * 24.0;
		b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
		var bSpr: HSprite = b.spr;
		bSpr.set(null, "alchemyBullet");
		b.ammoSkin = "brokenExplosiveArrow";
		var glowColor2: Int = cast(super.get_curSkillInf().glowColor, Int);
		var var137: Null<Float> = cast 2;
		if (var137 == null) {
			var137 = 1.0;
		}
		b.removeAllLights(true);
		var var143: Float = 0.9 + Math.random() * 0.20000000000000007;
		b.createLight(glowColor2, 1.2 * cast(var137, Float), 5.0 * var143, 0.35);
		b.onBulletHit = (e, a) -> {
			if (!e.dontStopBullets) this.explode(b, e);
		};
		var idx: Int = 0;
		b.onFixedUpdate = () -> {
			b.bulletRotation += 0.2 * b.dir;
			if (!b.cd._hasSetF(1526726656, 0.06 * b.cd.baseFps, false)) {
				this.owner._level.fx.slimeTrail((b.cx + b.xr) * 24.0, (b.cy + b.yr) * 24.0 - b.hei * 0.5, b.dir, 6600567, 11491458);
			}
			for (off in 0...2) {
				var level: pr.Level = b._level;
				var cx: Int = b.cx;
				var cy: Int = b.cy + off;
				var curSkillInf = this.get_curSkillInf();
				var props2 = curSkillInf.props;
				var aoe: Float = cast(props2.aoeDuration, Float) * (0.15 + Math.random() * 0.1);
				var item3: tool.InventItem = this.item;
				if (item3._itemData == null) {
					var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
					var kind2: tool.InventItemKind = item3.kind;
					var var38: String;
					switch (kind2) {
						case tool.InventItemKind.Weapon(enumParam): var38 = enumParam;
						case tool.InventItemKind.Active(enumParam): var38 = enumParam;
						case tool.InventItemKind.Talisman(enumParam): var38 = enumParam;
						case tool.InventItemKind.BagItem(enumParam): var38 = enumParam;
						case tool.InventItemKind.__D_Passive: var38 = null;
						case tool.InventItemKind.Consumable(enumParam): var38 = enumParam;
						case tool.InventItemKind.PreciousLoot(enumParam): var38 = enumParam;
						case tool.InventItemKind.Meta(enumParam): var38 = enumParam;
						case tool.InventItemKind.Perk(enumParam): var38 = enumParam;
						case tool.InventItemKind.Skin(enumParam): var38 = enumParam;
						case tool.InventItemKind.Head(enumParam): var38 = enumParam;
						case tool.InventItemKind.Aspect(enumParam): var38 = enumParam;
						case tool.InventItemKind.BossRushStatueUnlock(enumParam): var38 = enumParam;
					}
					item3._itemData = dataItem.byId.get(var38);
				}
				var props3 = item3._itemData.props;
				var duration5: Float = cast(props3.duration, Float);
				var item4: tool.InventItem = this.item;
				if (item4._itemData == null) {
					var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
					var kind3: tool.InventItemKind = item4.kind;
					var var38b: String;
					switch (kind3) {
						case tool.InventItemKind.Weapon(enumParam): var38b = enumParam;
						case tool.InventItemKind.Active(enumParam): var38b = enumParam;
						case tool.InventItemKind.Talisman(enumParam): var38b = enumParam;
						case tool.InventItemKind.BagItem(enumParam): var38b = enumParam;
						case tool.InventItemKind.__D_Passive: var38b = null;
						case tool.InventItemKind.Consumable(enumParam): var38b = enumParam;
						case tool.InventItemKind.PreciousLoot(enumParam): var38b = enumParam;
						case tool.InventItemKind.Meta(enumParam): var38b = enumParam;
						case tool.InventItemKind.Perk(enumParam): var38b = enumParam;
						case tool.InventItemKind.Skin(enumParam): var38b = enumParam;
						case tool.InventItemKind.Head(enumParam): var38b = enumParam;
						case tool.InventItemKind.Aspect(enumParam): var38b = enumParam;
						case tool.InventItemKind.BossRushStatueUnlock(enumParam): var38b = enumParam;
					}
					item4._itemData = dataItem2.byId.get(var38b);
				}
				var propsDps: Dynamic = item4._itemData.props.dps;
				level.addAreaAffectS(cx, cy, aoe, 90, duration5 * 0.33, Const.scaleHeroValueToTier(propsDps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
			}
		};
		b.onBlock = (__lam0: Bool) -> this.explode(b, null);
		if (bulletsOut != null) bulletsOut.push(b);
		this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
		FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
		this.gunCycle++;
	}

    public static function __anon_36311(byEnt: __ClosureCtx_23316, b: Bool): Void {
        (switch (byEnt) { case __ClosureCtx_23316.Ctx(_, __param): __param; }).explode((switch (byEnt) { case __ClosureCtx_23316.Ctx(__param, _): __param; }), null);
    }
}
