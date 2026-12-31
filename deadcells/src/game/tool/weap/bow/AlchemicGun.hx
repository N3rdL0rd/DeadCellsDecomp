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
        var value: Float = owner3.cy + owner3.yr;
        var n: Int = (this.gunCycle : Int) % 3;
        var n2: Int = switch (n) {
            case 0: 40;
            case 1: 42;
            default: 50;
        }
        return value * 24.0 - n2;
    }

    public override function onBowCharging(r: Float): Void {
        super.onBowCharging(r);
        var n: Int = (this.gunCycle : Int) % 3;
        switch (n) {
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
        var flag: Bool;
        var levelMap: LevelMap;
        var levelMap2: LevelMap;
        var flag2: Bool;
        var levelMap3: LevelMap;
        var n: Int;
        var flag3: Bool;
        var levelMap4: LevelMap;
        var flag4: Bool;
        var levelMap5: LevelMap;
        var levelMap6: LevelMap;
        var flag5: Bool;
        var levelMap7: LevelMap;
        var n2: Int;
        var flag6: Bool;
        var flag7: Bool;
        var clear2: Bool;
        var levelMap8: LevelMap;
        var flag8: Bool;
        var levelMap9: LevelMap;
        var flag9: Bool;
        var levelMap10: LevelMap;
        var flag10: Bool;
        var levelMap11: LevelMap;
        var n3: Int;
        var flag11: Bool;
        var levelMap12: LevelMap;
        var flag12: Bool;
        var levelMap13: LevelMap;
        var flag13: Bool;
        var levelMap14: LevelMap;
        var flag14: Bool;
        var levelMap15: LevelMap;
        var n4: Int;
        var flag15: Bool;
        var enumParam: String;
        var sightOneWay: Bool = false;
        var sightSpot: Null<Int> = null;
        var entity: Entity = b;
        var cx: Int = b.lastStablePt.cx;
        var cy: Int = b.lastStablePt.cy;
        var this2: Int = this_;
        var n5: Int = x;
        var sightA: Bool;
        var sightAMap: LevelMap = (entity._level == null ? null : entity._level.map);
        if (sightAMap == null) {
            sightA = true;
        } else {
            var sightAM: LevelMap = (entity._level == null ? null : entity._level.map);
            var sightAOpen: Bool;
            if (!(cx >= 0 && cx < sightAM.wid && cy >= 0 && cy < sightAM.hei) || sightAM.hasColl(cx, cy) && sightAM.collisions[cx + cy * sightAM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightAW: LevelMap = (entity._level == null ? null : entity._level.map);
                    sightAOpen = cx >= 0 && cx < sightAW.wid && cy >= 0 && cy < sightAW.hei && (sightAW.collisions[cx + cy * sightAW.wid] & 8 != 0 && (!(sightAW.hasColl(cx, cy + 1)) || ({ var rtIndex = cy - 1; cx >= 0 && cx < sightAW.wid && rtIndex >= 0 && rtIndex < sightAW.hei && sightAW.collisions[cx + (rtIndex) * sightAW.wid] & 512 != 0; })));
                } else {
                    sightAOpen = false;
                }
            } else {
                sightAOpen = true;
            }
            if (!sightAOpen) {
                if (sightSpot != null) {
                    var sightAS: LevelMap = (entity._level == null ? null : entity._level.map);
                    var sightABit: Int = cast(sightSpot, Int);
                    var sightAI: Int = cx + cy * sightAS.wid;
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
        var sightBMap: LevelMap = (entity._level == null ? null : entity._level.map);
        if (sightBMap == null) {
            sightB = true;
        } else {
            var sightBM: LevelMap = (entity._level == null ? null : entity._level.map);
            var sightBOpen: Bool;
            if (!(this2 >= 0 && this2 < sightBM.wid && n5 >= 0 && n5 < sightBM.hei) || sightBM.hasColl(this2, n5) && sightBM.collisions[this2 + n5 * sightBM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightBW: LevelMap = (entity._level == null ? null : entity._level.map);
                    sightBOpen = this2 >= 0 && this2 < sightBW.wid && n5 >= 0 && n5 < sightBW.hei && (sightBW.collisions[this2 + n5 * sightBW.wid] & 8 != 0 && (!(sightBW.hasColl(this2, n5 + 1)) || ({ var rtIndex = n5 - 1; this2 >= 0 && this2 < sightBW.wid && rtIndex >= 0 && rtIndex < sightBW.hei && sightBW.collisions[this2 + (rtIndex) * sightBW.wid] & 512 != 0; })));
                } else {
                    sightBOpen = false;
                }
            } else {
                sightBOpen = true;
            }
            if (!sightBOpen) {
                if (sightSpot != null) {
                    var sightBS: LevelMap = (entity._level == null ? null : entity._level.map);
                    var sightBBit: Int = cast(sightSpot, Int);
                    var sightBI: Int = this2 + n5 * sightBS.wid;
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
            var riseY: Int = n5 - cy;
            var runX: Int = this2 - cx;
            var absY: Int = (riseY < 0 ? -riseY : riseY);
            var absX: Int = (runX < 0 ? -runX : runX);
            var steep: Bool = absY > absX;
            if (steep) {
                var swapA: Int = cx;
                cx = cy;
                cy = swapA;
                var swapB: Int = this2;
                this2 = n5;
                n5 = swapB;
            }
            if (this2 < cx) {
                var swapC: Int = cx;
                cx = this2;
                this2 = swapC;
                var swapD: Int = cy;
                cy = n5;
                n5 = swapD;
            }
            var dx: Int = this2 - cx;
            var dy: Int = n5 - cy;
            var ady: Int = Math.floor(((dy < 0 ? -dy : dy) : Int));
            var err: Int = Math.floor(dx / 2.0);
            var walk: Int = cy;
            var stepY: Int = (cy < n5 ? 1 : -1);
            var clear: Bool = true;
            if (steep) {
                for (i in cx...this2 + 1) {
        var sightP: Bool;
        var sightPMap: LevelMap = (entity._level == null ? null : entity._level.map);
        if (sightPMap == null) {
            sightP = true;
        } else {
            var sightPM: LevelMap = (entity._level == null ? null : entity._level.map);
            var sightPOpen: Bool;
            if (!(walk >= 0 && walk < sightPM.wid && i >= 0 && i < sightPM.hei) || sightPM.hasColl(walk, i) && sightPM.collisions[walk + i * sightPM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightPW: LevelMap = (entity._level == null ? null : entity._level.map);
                    sightPOpen = walk >= 0 && walk < sightPW.wid && i >= 0 && i < sightPW.hei && (sightPW.collisions[walk + i * sightPW.wid] & 8 != 0 && (!(sightPW.hasColl(walk, i + 1)) || ({ var rtIndex = i - 1; walk >= 0 && walk < sightPW.wid && rtIndex >= 0 && rtIndex < sightPW.hei && sightPW.collisions[walk + (rtIndex) * sightPW.wid] & 512 != 0; })));
                } else {
                    sightPOpen = false;
                }
            } else {
                sightPOpen = true;
            }
            if (!sightPOpen) {
                if (sightSpot != null) {
                    var sightPS: LevelMap = (entity._level == null ? null : entity._level.map);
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
                for (i in cx...this2 + 1) {
        var sightQ: Bool;
        var sightQMap: LevelMap = (entity._level == null ? null : entity._level.map);
        if (sightQMap == null) {
            sightQ = true;
        } else {
            var sightQM: LevelMap = (entity._level == null ? null : entity._level.map);
            var sightQOpen: Bool;
            if (!(i >= 0 && i < sightQM.wid && walk >= 0 && walk < sightQM.hei) || sightQM.hasColl(i, walk) && sightQM.collisions[i + walk * sightQM.wid] & 4 == 0) {
                if (sightOneWay) {
                    var sightQW: LevelMap = (entity._level == null ? null : entity._level.map);
                    sightQOpen = i >= 0 && i < sightQW.wid && walk >= 0 && walk < sightQW.hei && (sightQW.collisions[i + walk * sightQW.wid] & 8 != 0 && (!(sightQW.hasColl(i, walk + 1)) || ({ var rtIndex = walk - 1; i >= 0 && i < sightQW.wid && rtIndex >= 0 && rtIndex < sightQW.hei && sightQW.collisions[i + (rtIndex) * sightQW.wid] & 512 != 0; })));
                } else {
                    sightQOpen = false;
                }
            } else {
                sightQOpen = true;
            }
            if (!sightQOpen) {
                if (sightSpot != null) {
                    var sightQS: LevelMap = (entity._level == null ? null : entity._level.map);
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
            var level2: pr.Level = b._level;
            var propsAoeDuration: Null<Float> = this.get_curSkillInf().props.aoeDuration;
            var item2: tool.InventItem = this.item;
            if (item2._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind2: tool.InventItemKind = item2.kind;
                switch (kind2) {
                    case Weapon(enumParam628):
                        enumParam = enumParam628;
                    case Active(enumParam629):
                        enumParam = enumParam629;
                    case Talisman(enumParam630):
                        enumParam = enumParam630;
                    case BagItem(enumParam631):
                        enumParam = enumParam631;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam632):
                        enumParam = enumParam632;
                    case PreciousLoot(enumParam633):
                        enumParam = enumParam633;
                    case Meta(enumParam634):
                        enumParam = enumParam634;
                    case Perk(enumParam635):
                        enumParam = enumParam635;
                    case Skin(enumParam636):
                        enumParam = enumParam636;
                    case Head(enumParam637):
                        enumParam = enumParam637;
                    case Aspect(enumParam638):
                        enumParam = enumParam638;
                    case BossRushStatueUnlock(enumParam639):
                        enumParam = enumParam639;
                }
                item2._itemData = dataItem.byId.get(enumParam);
            }
            var propsDuration: Null<Float> = item2._itemData.props.duration;
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind3: tool.InventItemKind = item3.kind;
                switch (kind3) {
                    case Weapon(enumParam640):
                        enumParam = enumParam640;
                    case Active(enumParam641):
                        enumParam = enumParam641;
                    case Talisman(enumParam642):
                        enumParam = enumParam642;
                    case BagItem(enumParam643):
                        enumParam = enumParam643;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam644):
                        enumParam = enumParam644;
                    case PreciousLoot(enumParam645):
                        enumParam = enumParam645;
                    case Meta(enumParam646):
                        enumParam = enumParam646;
                    case Perk(enumParam647):
                        enumParam = enumParam647;
                    case Skin(enumParam648):
                        enumParam = enumParam648;
                    case Head(enumParam649):
                        enumParam = enumParam649;
                    case Aspect(enumParam650):
                        enumParam = enumParam650;
                    case BossRushStatueUnlock(enumParam651):
                        enumParam = enumParam651;
                }
                item3._itemData = dataItem2.byId.get(enumParam);
            }
            level2.addAreaAffectS(this_, x, cast(propsAoeDuration, Float), 90, cast(propsDuration, Float), Const.scaleHeroValueToTier(item3._itemData.props.dps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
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
		var value: Null<Float> = cast 1;
		if (value == null) {
			value = 1.0;
		}
		var b: en.Bullet = new en.Bullet(this.owner, atk, ang, value, "smallArrow");
		b.init();
		b.enableHeroFalling(null);
		b.shootFromWeapon(this);
		b.maxDist = (cast 11) * 24.0;
		b.tail = en.BulletTail.Line(cast(super.get_curSkillInf().glowColor, Int), 0.7, null);
		var bSpr: HSprite = b.spr;
		bSpr.set(null, "alchemyBullet");
		b.ammoSkin = "brokenExplosiveArrow";
		var glowColor: Int = cast(super.get_curSkillInf().glowColor, Int);
		var value2: Null<Float> = cast 2;
		if (value2 == null) {
			value2 = 1.0;
		}
		b.removeAllLights(true);
		var value3: Float = 0.9 + Math.random() * 0.20000000000000007;
		b.createLight(glowColor, 1.2 * cast(value2, Float), 5.0 * value3, 0.35);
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
					var enumParam2: String;
					switch (kind2) {
						case tool.InventItemKind.Weapon(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.Active(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.Talisman(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.BagItem(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.__D_Passive: enumParam2 = null;
						case tool.InventItemKind.Consumable(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.PreciousLoot(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.Meta(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.Perk(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.Skin(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.Head(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.Aspect(enumParam): enumParam2 = enumParam;
						case tool.InventItemKind.BossRushStatueUnlock(enumParam): enumParam2 = enumParam;
					}
					item3._itemData = dataItem.byId.get(enumParam2);
				}
				var props3 = item3._itemData.props;
				var duration: Float = cast(props3.duration, Float);
				var item4: tool.InventItem = this.item;
				if (item4._itemData == null) {
					var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
					var kind3: tool.InventItemKind = item4.kind;
					var enumParam3: String;
					switch (kind3) {
						case tool.InventItemKind.Weapon(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.Active(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.Talisman(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.BagItem(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.__D_Passive: enumParam3 = null;
						case tool.InventItemKind.Consumable(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.PreciousLoot(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.Meta(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.Perk(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.Skin(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.Head(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.Aspect(enumParam): enumParam3 = enumParam;
						case tool.InventItemKind.BossRushStatueUnlock(enumParam): enumParam3 = enumParam;
					}
					item4._itemData = dataItem2.byId.get(enumParam3);
				}
				var propsDps: Dynamic = item4._itemData.props.dps;
				level.addAreaAffectS(cx, cy, aoe, 90, duration * 0.33, Const.scaleHeroValueToTier(propsDps, this.owner.getRelevantTierFor(this.item)) * (1.0 + this.item.getDamageBonus()), cast this.item.affixes);
			}
		};
		b.onBlock = (__lam0: Bool) -> this.explode(b, null);
		if (bulletsOut != null) bulletsOut.push(b);
		this.owner._level.fx.shoot(super.get_shootX(), this.get_shootY(), ang, b.getTailColor());
		FlashLight.create(this.owner._level, super.get_shootX(), this.get_shootY(), 33023, 48.0, 0.8, null, null);
		this.gunCycle++;
	}
}
