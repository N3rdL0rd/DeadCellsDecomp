// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.data.GetAudio;
import libs.data.SoundType;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
class AnathemaProjectile extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.AnathemaProjectile);
    public static var __eclids: Array<Int> = [25512, 38538];

    public var weapon: tool.Cooldown.Weapon;
    public var infos: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
    public var attackData: tool.atk.AttackData;
    public var originCx: Int;
    public var originCy: Int;
    public var lastCx: Int;
    public var lastCy: Int;
    public var isGoingDown: Bool;
    public var appliedCurse: Bool;
    public var canTouch: Bool;

    public function new(from: en.Hero, w: tool.Cooldown.Weapon, angle: Float) {
        var var17: String;
        this.appliedCurse = false;
        super(from._level, from.cx, from.cy);
        this.parent = from;
        this.weapon = w;
        super.set_team(from._team);
        this.onScreenPadding = 400;
        var weaponItem: tool.InventItem = this.weapon.item;
        if (weaponItem._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = weaponItem.kind;
            switch (kind2) {
                case Weapon(enumParam111):
                    var17 = enumParam111;
                case Active(enumParam112):
                    var17 = enumParam112;
                case Talisman(enumParam113):
                    var17 = enumParam113;
                case BagItem(enumParam114):
                    var17 = enumParam114;
                case __D_Passive:
                    var17 = null;
                case Consumable(enumParam115):
                    var17 = enumParam115;
                case PreciousLoot(enumParam116):
                    var17 = enumParam116;
                case Meta(enumParam117):
                    var17 = enumParam117;
                case Perk(enumParam118):
                    var17 = enumParam118;
                case Skin(enumParam119):
                    var17 = enumParam119;
                case Head(enumParam120):
                    var17 = enumParam120;
                case Aspect(enumParam121):
                    var17 = enumParam121;
                case BossRushStatueUnlock(enumParam122):
                    var17 = enumParam122;
            }
            weaponItem._itemData = dataItem.byId.get(var17);
        }
        this.infos = (cast weaponItem._itemData);
        this.radius = 0.5 * cast(this.infos.props.range, Float) * 24.0;
        this.hei = cast(this.infos.props.range, Float) * 24.0;
        super.setPosPixel(w.get_shootX(), w.get_shootY());
        this.lastCx = this.originCx = this.cx;
        this.lastCy = this.originCy = this.cy;
        this.updateStatus();
        var var63: Int = (from.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var63) {
            this.onDirChange(var63);
        }
        this.dir = var63;
        this.set_canTouch(true);
        var speed: Null<Float> = this.infos.props.speed;
        this.dx = Math.cos(angle) * 0.9 * cast(speed, Float) * this.dir;
        this.dy = Math.sin(angle) * 0.9 * cast(speed, Float);
        this.isGoingDown = false;
        this.frict = 1.0;
        this.hasGravity = true;
        this.gravity = cast(this.infos.props.power, Float);
        this.collisionMode = CollisionMode.None;
        this.attackData = tool.atk.AttackUtils.createFromHeroWeapon(this.weapon, null);
        this.attackData.carrier = this;
        this.attackData.addTag(7);
        if (this.parent.affects[48].length > 0) {
            if (this.parent.affects[123].length > 0) {
                super.setAffectS(123, 99999.0, this.parent.getHighestAffectValue(123), null);
            }
        }
        this.ignoreSlopes = true;
    }

    public function get_parentHero(): en.Hero {
        return (cast this.parent : en.Hero);
    }

    public function set_canTouch(v: Bool): Bool {
        if (v != this.canTouch && this.spr != null) {
            super.set_sprAlpha((v ? 1.0 : 0.3));
        }
        this.canTouch = v;
        return v;
    }

    public function updateStatus(): Void {
        var spot:Null<Int> = null;
        var caster:Entity = this;
        var var184 = this.lastCx;
        var var187 = this.lastCy;
        var var188 = this.cx;
        var var191 = this.cy;
        var var193: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
        var var196: Bool;
        if (var193 == null) {
            var196 = true;
        } else {
            var var198: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
            var var232: LevelMap;
            var var44: Bool;
            if (!(var184 >= 0 && var184 < var198.wid && var187 >= 0 && var187 < var198.hei && (!var198.hasColl(var184, var187) || var198.collisions[var184 + var187 * var198.wid] & 4 != 0))) {
                if ((this : en.AnathemaProjectile)._level == null) {
                    var232 = null;
                } else {
                    var232 = (this : en.AnathemaProjectile)._level.map;
                }
                if (var184 >= 0 && var184 < var232.wid && var187 >= 0 && var187 < var232.hei) {
                    if (var232.collisions[var184 + var187 * var232.wid] & 8 != 0) {
                        if (var232.hasColl(var184, var187 + 1)) {
                            var rpAbove = var187 - 1;
                            var44 = var184 >= 0 && var184 < var232.wid && rpAbove >= 0 && rpAbove < var232.hei && var232.collisions[var184 + rpAbove * var232.wid] & 512 != 0;
                        } else {
                            var44 = true;
                        }
                    } else {
                        var44 = false;
                    }
                } else {
                    var44 = false;
                }
            } else var44 = true;
            if (!var44) {
                if (spot != null) {
                    var var286: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                    var var288: Int = cast(spot, Int);
                    var var291: Int = var184 + var187 * var286.wid;
                    if (var291 >= var286.fastSpots.length) {
                        var196 = false;
                    } else {
                        var var46: SpotFlags = var286.fastSpots[var291];
                        var var305: Bool;
                        if (var46 != null && (31 < var288 ? var46.high : var46.low) & 1 << var288 != 0) { var305 = true; } else { var305 = false; }
                        var196 = var305;
                    }
                } else {
                    var196 = false;
                }
            } else {
                var196 = true;
            }
        }
        var var430: Bool;
        if (var196) {
            var var309: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
            var var312: Bool;
            if (var309 == null) {
                var312 = true;
            } else {
                var var314: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                var var350: LevelMap;
                var var47: Bool;
                if (!(var188 >= 0 && var188 < var314.wid && var191 >= 0 && var191 < var314.hei && (!var314.hasColl(var188, var191) || var314.collisions[var188 + var191 * var314.wid] & 4 != 0))) {
                    if ((this : en.AnathemaProjectile)._level == null) {
                        var350 = null;
                    } else {
                        var350 = (this : en.AnathemaProjectile)._level.map;
                    }
                    if (var188 >= 0 && var188 < var350.wid && var191 >= 0 && var191 < var350.hei) {
                        if (var350.collisions[var188 + var191 * var350.wid] & 8 != 0) {
                            if (var350.hasColl(var188, var191 + 1)) {
                                var rpAbove3 = var191 - 1;
                                var47 = var188 >= 0 && var188 < var350.wid && rpAbove3 >= 0 && rpAbove3 < var350.hei && var350.collisions[var188 + rpAbove3 * var350.wid] & 512 != 0;
                            } else {
                                var47 = true;
                            }
                        } else {
                            var47 = false;
                        }
                    } else {
                        var47 = false;
                    }
                } else var47 = true;
                if (!var47) {
                    if (spot != null) {
                        var var406: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                        var var408: Int = cast(spot, Int);
                        var var411: Int = var188 + var191 * var406.wid;
                        if (var411 >= var406.fastSpots.length) {
                            var312 = false;
                        } else {
                            var var417: SpotFlags = var406.fastSpots[var411];
                            var var426: Bool;
                            if (var417 != null && (31 < var408 ? var417.high : var417.low) & 1 << var408 != 0) { var426 = true; } else { var426 = false; }
                            var312 = var426;
                        }
                    } else {
                        var312 = false;
                    }
                } else {
                    var312 = true;
                }
            }
            var430 = !var312;
        } else {
            var430 = true;
        }
        var var433: Bool;
        if (var430) {
            var433 = false;
        } else {
            var var434: Int = var191 - var187;
            var var435: Int = var188 - var184;
            var var437: Int = (var434 < 0 ? -var434 : var434);
            var var439: Int = (var435 < 0 ? -var435 : var435);
            var var440: Bool = var437 > var439;
            if (var440) {
                var var441: Int = var184;
                var184 = var187;
                var187 = var441;
                var var442: Int = var188;
                var188 = var191;
                var191 = var442;
            }
            if (var188 < var184) {
                var var443: Int = var184;
                var184 = var188;
                var188 = var443;
                var var444: Int = var187;
                var187 = var191;
                var191 = var444;
            }
            var var445: Int = var188 - var184;
            var var446: Int = var191 - var187;
            var var447T: Int = (var446 < 0 ? -var446 : var446);
            var var447: Int = Math.floor(var447T);
            var var450: Int = Math.floor(var445 / 2.0);
            var var52: Int = var187;
            var var53: Int = (var187 < var191 ? 1 : -1);
            var var48: Bool = true;
            if (var440) {
                for (var451 in var184...(var188 + 1)) {
                    var var453: LevelMap = (caster._level == null ? null : caster._level.map);
                    var var55: Bool;
                    if (var453 == null) {
                        var55 = true;
                    } else {
                        var var456: LevelMap = (caster._level == null ? null : caster._level.map);
                        var var489: LevelMap;
                        var var63: Bool;
                        if (!(var52 >= 0 && var52 < var456.wid && var451 >= 0 && var451 < var456.hei && (!var456.hasColl(var52, var451) || var456.collisions[var52 + var451 * var456.wid] & 4 != 0))) {
                            if (caster._level == null) {
                                var489 = null;
                            } else {
                                var489 = caster._level.map;
                            }
                            if (var52 >= 0 && var52 < var489.wid && var451 >= 0 && var451 < var489.hei) {
                                if (var489.collisions[var52 + var451 * var489.wid] & 8 != 0) {
                                    if (var489.hasColl(var52, var451 + 1)) {
                                        var rpAbove5 = var451 - 1;
                                        var63 = var52 >= 0 && var52 < var489.wid && rpAbove5 >= 0 && rpAbove5 < var489.hei && var489.collisions[var52 + rpAbove5 * var489.wid] & 512 != 0;
                                    } else {
                                        var63 = true;
                                    }
                                } else {
                                    var63 = false;
                                }
                            } else {
                                var63 = false;
                            }
                        } else var63 = true;
                        if (!var63) {
                            if (spot != null) {
                                var var543: LevelMap = (caster._level == null ? null : caster._level.map);
                                var var545: Int = cast(spot, Int);
                                var var548: Int = var52 + var451 * var543.wid;
                                if (var548 >= var543.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    var var554: SpotFlags = var543.fastSpots[var548];
                                    var var563: Bool;
                                    if (var554 != null && (31 < var545 ? var554.high : var554.low) & 1 << var545 != 0) { var563 = true; } else { var563 = false; }
                                    var55 = var563;
                                }
                            } else {
                                var55 = false;
                            }
                        } else {
                            var55 = true;
                        }
                    }
                    if (!var55) {
                        var48 = false;
                        break;
                    }
                    var var567: Int = var450 - var447;
                    var450 = var567;
                    if (var567 < 0) {
                        var52 += var53;
                        var450 += var445;
                    }
                }
            } else {
                for (var574 in var184...(var188 + 1)) {
                    var var576: LevelMap = (caster._level == null ? null : caster._level.map);
                    var var579: Bool;
                    if (var576 == null) {
                        var579 = true;
                    } else {
                        var var581: LevelMap = (caster._level == null ? null : caster._level.map);
                        var var617: LevelMap;
                        var var672: Bool;
                        if (!(var574 >= 0 && var574 < var581.wid && var52 >= 0 && var52 < var581.hei && (!var581.hasColl(var574, var52) || var581.collisions[var574 + var52 * var581.wid] & 4 != 0))) {
                            if (caster._level == null) {
                                var617 = null;
                            } else {
                                var617 = caster._level.map;
                            }
                            if (var574 >= 0 && var574 < var617.wid && var52 >= 0 && var52 < var617.hei) {
                                if (var617.collisions[var574 + var52 * var617.wid] & 8 != 0) {
                                    if (var617.hasColl(var574, var52 + 1)) {
                                        var rpAbove7 = var52 - 1;
                                        var672 = var574 >= 0 && var574 < var617.wid && rpAbove7 >= 0 && rpAbove7 < var617.hei && var617.collisions[var574 + rpAbove7 * var617.wid] & 512 != 0;
                                    } else {
                                        var672 = true;
                                    }
                                } else {
                                    var672 = false;
                                }
                            } else {
                                var672 = false;
                            }
                        } else var672 = true;
                        if (!var672) {
                            if (spot != null) {
                                var var674: LevelMap = (caster._level == null ? null : caster._level.map);
                                var var676: Int = cast(spot, Int);
                                var var679: Int = var574 + var52 * var674.wid;
                                if (var679 >= var674.fastSpots.length) {
                                    var579 = false;
                                } else {
                                    var var685: SpotFlags = var674.fastSpots[var679];
                                    var var694: Bool;
                                    if (var685 != null && (31 < var676 ? var685.high : var685.low) & 1 << var676 != 0) { var694 = true; } else { var694 = false; }
                                    var579 = var694;
                                }
                            } else {
                                var579 = false;
                            }
                        } else {
                            var579 = true;
                        }
                    }
                    if (!var579) {
                        var48 = false;
                        break;
                    }
                    var var698: Int = var450 - var447;
                    var450 = var698;
                    if (var698 < 0) {
                        var52 += var53;
                        var450 += var445;
                    }
                }
            }
            var433 = var48;
        }
        var hardColl: Bool = !var433;
        this.lastCx = this.cx;
        this.lastCy = this.cy;
        if (this.canTouch && hardColl) {
            this.set_canTouch(false);
        } else {
            if (!this.canTouch && !hardColl) {
                var spot:Null<Int> = null;
                var caster:Entity = this;
                var var184 = this.originCx;
                var var187 = this.originCy;
                var var188 = this.cx;
                var var191 = this.cy;
                var var193: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                var var196: Bool;
                if (var193 == null) {
                    var196 = true;
                } else {
                    var var198: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                    var var232: LevelMap;
                    var var44: Bool;
                    if (!(var184 >= 0 && var184 < var198.wid && var187 >= 0 && var187 < var198.hei && (!var198.hasColl(var184, var187) || var198.collisions[var184 + var187 * var198.wid] & 4 != 0))) {
                        if ((this : en.AnathemaProjectile)._level == null) {
                            var232 = null;
                        } else {
                            var232 = (this : en.AnathemaProjectile)._level.map;
                        }
                        if (var184 >= 0 && var184 < var232.wid && var187 >= 0 && var187 < var232.hei) {
                            if (var232.collisions[var184 + var187 * var232.wid] & 8 != 0) {
                                if (var232.hasColl(var184, var187 + 1)) {
                                    var rpAbove = var187 - 1;
                                    var44 = var184 >= 0 && var184 < var232.wid && rpAbove >= 0 && rpAbove < var232.hei && var232.collisions[var184 + rpAbove * var232.wid] & 512 != 0;
                                } else {
                                    var44 = true;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = false;
                        }
                    } else var44 = true;
                    if (!var44) {
                        if (spot != null) {
                            var var286: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                            var var288: Int = cast(spot, Int);
                            var var291: Int = var184 + var187 * var286.wid;
                            if (var291 >= var286.fastSpots.length) {
                                var196 = false;
                            } else {
                                var var46: SpotFlags = var286.fastSpots[var291];
                                var var305: Bool;
                                if (var46 != null && (31 < var288 ? var46.high : var46.low) & 1 << var288 != 0) { var305 = true; } else { var305 = false; }
                                var196 = var305;
                            }
                        } else {
                            var196 = false;
                        }
                    } else {
                        var196 = true;
                    }
                }
                var var430: Bool;
                if (var196) {
                    var var309: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                    var var312: Bool;
                    if (var309 == null) {
                        var312 = true;
                    } else {
                        var var314: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                        var var350: LevelMap;
                        var var47: Bool;
                        if (!(var188 >= 0 && var188 < var314.wid && var191 >= 0 && var191 < var314.hei && (!var314.hasColl(var188, var191) || var314.collisions[var188 + var191 * var314.wid] & 4 != 0))) {
                            if ((this : en.AnathemaProjectile)._level == null) {
                                var350 = null;
                            } else {
                                var350 = (this : en.AnathemaProjectile)._level.map;
                            }
                            if (var188 >= 0 && var188 < var350.wid && var191 >= 0 && var191 < var350.hei) {
                                if (var350.collisions[var188 + var191 * var350.wid] & 8 != 0) {
                                    if (var350.hasColl(var188, var191 + 1)) {
                                        var rpAbove3 = var191 - 1;
                                        var47 = var188 >= 0 && var188 < var350.wid && rpAbove3 >= 0 && rpAbove3 < var350.hei && var350.collisions[var188 + rpAbove3 * var350.wid] & 512 != 0;
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        } else var47 = true;
                        if (!var47) {
                            if (spot != null) {
                                var var406: LevelMap = ((this : en.AnathemaProjectile)._level == null ? null : (this : en.AnathemaProjectile)._level.map);
                                var var408: Int = cast(spot, Int);
                                var var411: Int = var188 + var191 * var406.wid;
                                if (var411 >= var406.fastSpots.length) {
                                    var312 = false;
                                } else {
                                    var var417: SpotFlags = var406.fastSpots[var411];
                                    var var426: Bool;
                                    if (var417 != null && (31 < var408 ? var417.high : var417.low) & 1 << var408 != 0) { var426 = true; } else { var426 = false; }
                                    var312 = var426;
                                }
                            } else {
                                var312 = false;
                            }
                        } else {
                            var312 = true;
                        }
                    }
                    var430 = !var312;
                } else {
                    var430 = true;
                }
                var var433: Bool;
                if (var430) {
                    var433 = false;
                } else {
                    var var434: Int = var191 - var187;
                    var var435: Int = var188 - var184;
                    var var437: Int = (var434 < 0 ? -var434 : var434);
                    var var439: Int = (var435 < 0 ? -var435 : var435);
                    var var440: Bool = var437 > var439;
                    if (var440) {
                        var var441: Int = var184;
                        var184 = var187;
                        var187 = var441;
                        var var442: Int = var188;
                        var188 = var191;
                        var191 = var442;
                    }
                    if (var188 < var184) {
                        var var443: Int = var184;
                        var184 = var188;
                        var188 = var443;
                        var var444: Int = var187;
                        var187 = var191;
                        var191 = var444;
                    }
                    var var445: Int = var188 - var184;
                    var var446: Int = var191 - var187;
                    var var447T: Int = (var446 < 0 ? -var446 : var446);
                    var var447: Int = Math.floor(var447T);
                    var var450: Int = Math.floor(var445 / 2.0);
                    var var52: Int = var187;
                    var var53: Int = (var187 < var191 ? 1 : -1);
                    var var48: Bool = true;
                    if (var440) {
                        for (var451 in var184...(var188 + 1)) {
                            var var453: LevelMap = (caster._level == null ? null : caster._level.map);
                            var var55: Bool;
                            if (var453 == null) {
                                var55 = true;
                            } else {
                                var var456: LevelMap = (caster._level == null ? null : caster._level.map);
                                var var489: LevelMap;
                                var var63: Bool;
                                if (!(var52 >= 0 && var52 < var456.wid && var451 >= 0 && var451 < var456.hei && (!var456.hasColl(var52, var451) || var456.collisions[var52 + var451 * var456.wid] & 4 != 0))) {
                                    if (caster._level == null) {
                                        var489 = null;
                                    } else {
                                        var489 = caster._level.map;
                                    }
                                    if (var52 >= 0 && var52 < var489.wid && var451 >= 0 && var451 < var489.hei) {
                                        if (var489.collisions[var52 + var451 * var489.wid] & 8 != 0) {
                                            if (var489.hasColl(var52, var451 + 1)) {
                                                var rpAbove5 = var451 - 1;
                                                var63 = var52 >= 0 && var52 < var489.wid && rpAbove5 >= 0 && rpAbove5 < var489.hei && var489.collisions[var52 + rpAbove5 * var489.wid] & 512 != 0;
                                            } else {
                                                var63 = true;
                                            }
                                        } else {
                                            var63 = false;
                                        }
                                    } else {
                                        var63 = false;
                                    }
                                } else var63 = true;
                                if (!var63) {
                                    if (spot != null) {
                                        var var543: LevelMap = (caster._level == null ? null : caster._level.map);
                                        var var545: Int = cast(spot, Int);
                                        var var548: Int = var52 + var451 * var543.wid;
                                        if (var548 >= var543.fastSpots.length) {
                                            var55 = false;
                                        } else {
                                            var var554: SpotFlags = var543.fastSpots[var548];
                                            var var563: Bool;
                                            if (var554 != null && (31 < var545 ? var554.high : var554.low) & 1 << var545 != 0) { var563 = true; } else { var563 = false; }
                                            var55 = var563;
                                        }
                                    } else {
                                        var55 = false;
                                    }
                                } else {
                                    var55 = true;
                                }
                            }
                            if (!var55) {
                                var48 = false;
                                break;
                            }
                            var var567: Int = var450 - var447;
                            var450 = var567;
                            if (var567 < 0) {
                                var52 += var53;
                                var450 += var445;
                            }
                        }
                    } else {
                        for (var574 in var184...(var188 + 1)) {
                            var var576: LevelMap = (caster._level == null ? null : caster._level.map);
                            var var579: Bool;
                            if (var576 == null) {
                                var579 = true;
                            } else {
                                var var581: LevelMap = (caster._level == null ? null : caster._level.map);
                                var var617: LevelMap;
                                var var672: Bool;
                                if (!(var574 >= 0 && var574 < var581.wid && var52 >= 0 && var52 < var581.hei && (!var581.hasColl(var574, var52) || var581.collisions[var574 + var52 * var581.wid] & 4 != 0))) {
                                    if (caster._level == null) {
                                        var617 = null;
                                    } else {
                                        var617 = caster._level.map;
                                    }
                                    if (var574 >= 0 && var574 < var617.wid && var52 >= 0 && var52 < var617.hei) {
                                        if (var617.collisions[var574 + var52 * var617.wid] & 8 != 0) {
                                            if (var617.hasColl(var574, var52 + 1)) {
                                                var rpAbove7 = var52 - 1;
                                                var672 = var574 >= 0 && var574 < var617.wid && rpAbove7 >= 0 && rpAbove7 < var617.hei && var617.collisions[var574 + rpAbove7 * var617.wid] & 512 != 0;
                                            } else {
                                                var672 = true;
                                            }
                                        } else {
                                            var672 = false;
                                        }
                                    } else {
                                        var672 = false;
                                    }
                                } else var672 = true;
                                if (!var672) {
                                    if (spot != null) {
                                        var var674: LevelMap = (caster._level == null ? null : caster._level.map);
                                        var var676: Int = cast(spot, Int);
                                        var var679: Int = var574 + var52 * var674.wid;
                                        if (var679 >= var674.fastSpots.length) {
                                            var579 = false;
                                        } else {
                                            var var685: SpotFlags = var674.fastSpots[var679];
                                            var var694: Bool;
                                            if (var685 != null && (31 < var676 ? var685.high : var685.low) & 1 << var676 != 0) { var694 = true; } else { var694 = false; }
                                            var579 = var694;
                                        }
                                    } else {
                                        var579 = false;
                                    }
                                } else {
                                    var579 = true;
                                }
                            }
                            if (!var579) {
                                var48 = false;
                                break;
                            }
                            var var698: Int = var450 - var447;
                            var450 = var698;
                            if (var698 < 0) {
                                var52 += var53;
                                var450 += var445;
                            }
                        }
                    }
                    var433 = var48;
                }
                if (var433) {
                    this.set_canTouch(true);
                }
            }
        }
        var var54: CollisionMode;
        if (this.isGoingDown && this.canTouch) {
            var54 = CollisionMode.Normal;
        } else {
            var54 = CollisionMode.None;
        }
        this.collisionMode = var54;
    }

    public override function get_targetSprPosY(): Float {
        return (this.cy + this.yr) * 24.0 - this.hei * 0.5;
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "skullArrow", 0.5, 0.5, Const.DP_FOREGROUND, null, null, null);
        this.spr.blendMode = h2d.BlendMode.Add;
        var propsColor: Int = cast(this.infos.props.color, Int);
        var sprColor: h3d.Vector = this.spr.color;
        var var32: Null<Float> = 1.0;
        if (var32 == null) {
            var32 = 1.0;
        }
        var var38: Int = Std.int(cast(var32, Float) * 255.0) << 24 | propsColor;
        sprColor.x = (var38 >> 16 & 255) / 255.0;
        sprColor.y = (var38 >> 8 & 255) / 255.0;
        sprColor.z = (var38 & 255) / 255.0;
        sprColor.w = (var38 >>> 24) / 255.0;
        super.removeAllLights(true);
        super.createLight(cast(this.infos.props.color, Int), 2.5, 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        this.explode();
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        this.explode();
    }

    public override function onTouch(e: Entity): Void {
        var var9: LevelMap;
        var var88: Bool;
        var var129: LevelMap;
        var var16: LevelMap;
        var var215: LevelMap;
        var var41: SpotFlags;
        var var225: Int;
        var var231: LevelMap;
        var var35: LevelMap;
        var var322: LevelMap;
        var var332: SpotFlags;
        var var336: Int;
        var var354: Int;
        var var52: Int;
        var var364: LevelMap;
        var wid2: Int;
        var var383: Bool;
        var wid3: Int;
        var var397: LevelMap;
        var var451: LevelMap;
        var wid4: Int;
        var var461: SpotFlags;
        var var465: Int;
        var var477: Int;
        var var480: LevelMap;
        var wid5: Int;
        var var502: Bool;
        var wid6: Int;
        var var516: LevelMap;
        var var573: LevelMap;
        var wid7: Int;
        var var584: SpotFlags;
        var var588: Int;
        var var615: Int;
        var var629: Int;
        var var639: Int;
        super.onTouch(e);
        if (this.canTouch) {
            var rtFlag0:Bool = false;
            var rtLimit0:Null<Int> = null;
            var rtOwner0:Entity = this;
            var var13: Bool;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                if (this._level == null) {
                    var9 = null;
                } else {
                    var9 = this._level.map;
                }
                var eCx: Int = e.cx;
                var eCy: Int = e.cy;
                var13 = var9.hasColl(eCx, eCy);
            } else {
                var13 = false;
            }
            if (var13) {
                var88 = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var var95: Int = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var var106: Int = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var var115: Int = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var var126: Int = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit0 != null) {
                    var var127: Int = var95;
                    var var29: Int = var106;
                    var var30: Int = var115;
                    var var31: Int = var126;
                    if ((this : Entity)._level == null) {
                        var129 = null;
                    } else {
                        var129 = (this : Entity)._level.map;
                    }
                    var var37: Bool;
                    if (!(var95 >= 0 && var95 < var129.wid && var106 >= 0 && var106 < var129.hei) || var129.hasColl(var95, var106) && var129.collisions[var95 + var106 * var129.wid] & 4 == 0) {
                        if (rtFlag0) {
                            if ((this : Entity)._level == null) {
                                var16 = null;
                            } else {
                                var16 = (this : Entity)._level.map;
                            }
                            if (var95 >= 0 && var95 < var16.wid && var106 >= 0 && var106 < var16.hei) {
                                if (var16.collisions[var95 + var106 * var16.wid] & 8 != 0) {
                                    if (var16.hasColl(var95, var106 + 1)) {
                                        var rtIndex = var106 - 1;
                                        var37 = var95 >= 0 && var95 < var16.wid && rtIndex >= 0 && rtIndex < var16.hei && var16.collisions[var95 + (rtIndex) * var16.wid] & 512 != 0;
                                    } else {
                                        var37 = true;
                                    }
                                } else {
                                    var37 = false;
                                }
                            } else {
                                var37 = false;
                            }
                        } else {
                            var37 = false;
                        }
                    } else {
                        var37 = true;
                    }
                    var var40: Bool;
                    if (!var37) {
                        if ((this : Entity)._level == null) {
                            var215 = null;
                        } else {
                            var215 = (this : Entity)._level.map;
                        }
                        var var217: Int = cast(rtLimit0, Int);
                        var var220: Int = var95 + var106 * var215.wid;
                        if (var220 >= var215.fastSpots.length) {
                            var40 = false;
                        } else {
                            var41 = var215.fastSpots[var220];
                            if (var41 != null && (var217 > 31 ? var41.high : var41.low) & 1 << var217 != 0) { var40 = true; } else { var40 = false; }
                        }
                    } else {
                        var40 = true;
                    }
                    var var341: Bool;
                    if (var40) {
                        if ((this : Entity)._level == null) {
                            var231 = null;
                        } else {
                            var231 = (this : Entity)._level.map;
                        }
                        var var44: Bool;
                        if (!(var115 >= 0 && var115 < var231.wid && var126 >= 0 && var126 < var231.hei) || var231.hasColl(var115, var126) && var231.collisions[var115 + var126 * var231.wid] & 4 == 0) {
                            if (rtFlag0) {
                                if ((this : Entity)._level == null) {
                                    var35 = null;
                                } else {
                                    var35 = (this : Entity)._level.map;
                                }
                                if (var115 >= 0 && var115 < var35.wid && var126 >= 0 && var126 < var35.hei) {
                                    if (var35.collisions[var115 + var126 * var35.wid] & 8 != 0) {
                                        if (var35.hasColl(var115, var126 + 1)) {
                                            var rtIndex = var126 - 1;
                                            var44 = var115 >= 0 && var115 < var35.wid && rtIndex >= 0 && rtIndex < var35.hei && var35.collisions[var115 + (rtIndex) * var35.wid] & 512 != 0;
                                        } else {
                                            var44 = true;
                                        }
                                    } else {
                                        var44 = false;
                                    }
                                } else {
                                    var44 = false;
                                }
                            } else {
                                var44 = false;
                            }
                        } else {
                            var44 = true;
                        }
                        var var45: Bool;
                        if (!var44) {
                            if ((this : Entity)._level == null) {
                                var322 = null;
                            } else {
                                var322 = (this : Entity)._level.map;
                            }
                            var var324: Int = cast(rtLimit0, Int);
                            var var327: Int = var115 + var126 * var322.wid;
                            if (var327 >= var322.fastSpots.length) {
                                var45 = false;
                            } else {
                                var332 = var322.fastSpots[var327];
                                if (var332 != null && (var324 > 31 ? var332.high : var332.low) & 1 << var324 != 0) { var45 = true; } else { var45 = false; }
                            }
                        } else {
                            var45 = true;
                        }
                        var341 = !var45;
                    } else {
                        var341 = true;
                    }
                    if (var341) {
                        var88 = false;
                    } else {
                        var var344: Int = var126 - var106;
                        var var345: Int = var115 - var95;
                        var var347: Int = (var344 < 0 ? -var344 : var344);
                        var var349: Int = (var345 < 0 ? -var345 : var345);
                        var var350: Bool = var347 > var349;
                        if (var350) {
                            var127 = var106;
                            var29 = var95;
                            var30 = var126;
                            var31 = var115;
                        }
                        if (var30 < var127) {
                            var var351: Int = var127;
                            var127 = var30;
                            var30 = var351;
                            var var352: Int = var29;
                            var29 = var31;
                            var31 = var352;
                        }
                        var var353: Int = var30 - var127;
                        var var354: Int = var31 - var29;
                        var var356T: Int = (var354 < 0 ? -var354 : var354);
                        var var356: Int = Math.floor(var356T);
                        var var360: Int = Math.floor(var353 / 2.0);
                        var var49: Int = var29;
                        var var50: Int = (var29 < var31 ? 1 : -1);
                        var var361: Bool = true;
                        if (var350) {
                            for (var362 in var127...(var30 + 1)) {
                                if (rtOwner0._level == null) {
                                    var364 = null;
                                } else {
                                    var364 = rtOwner0._level.map;
                                }
                                var var58: Bool;
                                if (!(var49 >= 0 && var49 < var364.wid && var362 >= 0 && var362 < var364.hei) || (var49 >= 0 && var49 < var364.wid && var362 >= 0 && var362 < var364.hei ? var364.collisions[var49 + var362 * var364.wid] & 1 != 0 : true) && var364.collisions[var49 + var362 * var364.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            var397 = null;
                                        } else {
                                            var397 = rtOwner0._level.map;
                                        }
                                        if (var49 >= 0 && var49 < var397.wid && var362 >= 0 && var362 < var397.hei) {
                                            if (var397.collisions[var49 + var362 * var397.wid] & 8 != 0) {
                                                if (var397.hasColl(var49, var362 + 1)) {
                                                    var rtIndex = var362 - 1;
                                                    var58 = var49 >= 0 && var49 < var397.wid && rtIndex >= 0 && rtIndex < var397.hei && var397.collisions[var49 + (rtIndex) * var397.wid] & 512 != 0;
                                                } else {
                                                    var58 = true;
                                                }
                                            } else {
                                                var58 = false;
                                            }
                                        } else {
                                            var58 = false;
                                        }
                                    } else {
                                        var58 = false;
                                    }
                                } else {
                                    var58 = true;
                                }
                                var var60: Bool;
                                if (!var58) {
                                    if (rtOwner0._level == null) {
                                        var451 = null;
                                    } else {
                                        var451 = rtOwner0._level.map;
                                    }
                                    var var453: Int = cast(rtLimit0, Int);
                                    var var456: Int = var49 + var362 * var451.wid;
                                    if (var456 >= var451.fastSpots.length) {
                                        var60 = false;
                                    } else {
                                        var461 = var451.fastSpots[var456];
                                        if (var461 != null && (var453 > 31 ? var461.high : var461.low) & 1 << var453 != 0) { var60 = true; } else { var60 = false; }
                                    }
                                } else {
                                    var60 = true;
                                }
                                if (!var60) {
                                    var361 = false;
                                    break;
                                }
                                var var471: Int = var360 - var356;
                                var360 = var471;
                                if (var471 < 0) {
                                    var49 += var50;
                                    var360 += var353;
                                }
                            }
                        } else {
                            for (var478 in var127...(var30 + 1)) {
                                if (rtOwner0._level == null) {
                                    var480 = null;
                                } else {
                                    var480 = rtOwner0._level.map;
                                }
                                var var571: Bool;
                                if (!(var478 >= 0 && var478 < var480.wid && var49 >= 0 && var49 < var480.hei) || (var478 >= 0 && var478 < var480.wid && var49 >= 0 && var49 < var480.hei ? var480.collisions[var478 + var49 * var480.wid] & 1 != 0 : true) && var480.collisions[var478 + var49 * var480.wid] & 4 == 0) {
                                    if (rtFlag0) {
                                        if (rtOwner0._level == null) {
                                            var516 = null;
                                        } else {
                                            var516 = rtOwner0._level.map;
                                        }
                                        if (var478 >= 0 && var478 < var516.wid && var49 >= 0 && var49 < var516.hei) {
                                            if (var516.collisions[var478 + var49 * var516.wid] & 8 != 0) {
                                                if (var516.hasColl(var478, var49 + 1)) {
                                                    var rtIndex = var49 - 1;
                                                    var571 = var478 >= 0 && var478 < var516.wid && rtIndex >= 0 && rtIndex < var516.hei && var516.collisions[var478 + (rtIndex) * var516.wid] & 512 != 0;
                                                } else {
                                                    var571 = true;
                                                }
                                            } else {
                                                var571 = false;
                                            }
                                        } else {
                                            var571 = false;
                                        }
                                    } else {
                                        var571 = false;
                                    }
                                } else {
                                    var571 = true;
                                }
                                var var581: Bool;
                                if (!var571) {
                                    if (rtOwner0._level == null) {
                                        var573 = null;
                                    } else {
                                        var573 = rtOwner0._level.map;
                                    }
                                    var var575: Int = cast(rtLimit0, Int);
                                    var var578: Int = var478 + var49 * var573.wid;
                                    if (var578 >= var573.fastSpots.length) {
                                        var581 = false;
                                    } else {
                                        var584 = var573.fastSpots[var578];
                                        if (var584 != null && (var575 > 31 ? var584.high : var584.low) & 1 << var575 != 0) { var581 = true; } else { var581 = false; }
                                    }
                                } else {
                                    var581 = true;
                                }
                                if (!var581) {
                                    var361 = false;
                                    break;
                                }
                                var var594: Int = var360 - var356;
                                var360 = var594;
                                if (var594 < 0) {
                                    var49 += var50;
                                    var360 += var353;
                                }
                            }
                        }
                        var88 = var361;
                    }
                } else {
                    var var598: Int = var95;
                    var var599: Int = var106;
                    var var600: Int = var115;
                    var var601: Int = var126;
                    var var61: ((Int, Int) -> Bool) = (rtFlag0 ? this.isPositionEmptyWithoutOneWay : this.isPositionEmpty);
                    if (!(var61(var95, var106) && var61(var115, var126))) {
                        var88 = false;
                    } else {
                        var var605: Int = var126 - var106;
                        var var606: Int = var115 - var95;
                        var var608: Int = (var605 < 0 ? -var605 : var605);
                        var var610: Int = (var606 < 0 ? -var606 : var606);
                        var var611: Bool = var608 > var610;
                        if (var611) {
                            var598 = var106;
                            var599 = var95;
                            var600 = var126;
                            var601 = var115;
                        }
                        if (var600 < var598) {
                            var var612: Int = var598;
                            var598 = var600;
                            var600 = var612;
                            var var613: Int = var599;
                            var599 = var601;
                            var601 = var613;
                        }
                        var var614: Int = var600 - var598;
                        var var615: Int = var601 - var599;
                        var var619T: Int = (var615 < 0 ? -var615 : var615);
                        var var619: Int = Math.floor(var619T);
                        var var623: Int = Math.floor(var614 / 2.0);
                        var var624: Int = var599;
                        var var625: Int = (var599 < var601 ? 1 : -1);
                        var var626: Bool = true;
                        if (var611) {
                            for (var630 in var598...(var600 + 1)) {
                                if (!var61(var624, var630)) {
                                    var626 = false;
                                    break;
                                }
                                var var633: Int = var623 - var619;
                                var623 = var633;
                                if (var633 < 0) {
                                    var624 += var625;
                                    var623 += var614;
                                }
                            }
                        } else {
                            for (var640 in var598...(var600 + 1)) {
                                if (!var61(var640, var624)) {
                                    var626 = false;
                                    break;
                                }
                                var var643: Int = var623 - var619;
                                var623 = var643;
                                if (var643 < 0) {
                                    var624 += var625;
                                    var623 += var614;
                                }
                            }
                        }
                        var88 = var626;
                    }
                }
            }
        } else {
            var88 = false;
        }
        if (var88) {
            this.onTouchValidEntity(e);
        }
    }

    public function onTouchValidEntity(e: Entity): Void {
        if (e != null && e.isOpponent(this.parent) && e.life > 0 && !e.destroyed && e._targetable) {
            tool.atk.AttackUtils.hit(this.attackData, e);
            if (this.attackData.isSuccess() && Std.is(e, en.Mob) && !(cast e : en.Mob).isTrashMob()) {
                if (this.weapon.item.hasAffix("FakeBlood") && e.life <= 0) {
                    this.appliedCurse = true;
                }
                this.tryApplyCurse();
            }
            this._level.viewport.shakeS(0.2, 0.2, 0.2);
            this.explode();
        }
    }

    public function explode(): Void {
        if (this.destroyed) {
            return;
        }
        var r: Null<Float> = this.infos.props.distance;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0 * cast(r, Float), cast(this.infos.props.color, Int), cast(this.infos.props.color2, Int));
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, cast(this.infos.props.color, Int), 24.0 * cast(r, Float) * 2.0, cast 2, null, null);
        var var98: Null<Float> = 0.1;
        if (var98 == null) {
            var98 = 0.35;
        }
        this._level.fx.customMask(cast(this.infos.props.color, Int), cast(var98, Float), 0.04, 0.1, 0.15000000000000002, null);
        var th: tool.TargetHelper = this._team.get_targetHelper().init(this);
        th.filterUntargetables();
        th.filterBySight(null, (null : Null<Int>));
        th.filterByGrenadeDistance(cast(r, Float), null);
        var var26: Array<Entity> = ([] : Array<Entity>);
        for (var32 in th.currents) {
            if (!var32.out) {
                var26.push(var32.e);
            }
        }
        var targets: Array<Entity> = var26;
        var attacks: Array<{ var a: tool.atk.AttackData; var target: Entity; }> = ([] : Array<{ var a: tool.atk.AttackData; var target: Entity; }>);
        var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this.weapon, null);
        a.overrideBaseDamage(this.infos.props.dps);
        for (target in targets) {
            tool.atk.AttackUtils.hit(a, target);
            attacks.push({ a: a, target: target });
            target.bump((target == null ? this.dir : ((this.cx + this.xr) * 24.0 > (target.cx + target.xr) * 24.0 ? -1 : 1)) * (if (a.isSuccess()) 0.3 else 0.1), 0.0, null);
        }
        if (!this.appliedCurse && attacks.length > 0) {
            var oneDied: Bool = false;
            for (attack in attacks) {
                if (attack.a.isSuccess() && Std.is(attack.target, en.Mob) && !(cast attack.target : en.Mob).isTrashMob()) {
                    if (attack.target.life <= 0) {
                        oneDied = true;
                    }
                    if (!this.weapon.item.hasAffix("FakeBlood")) {
                        this.tryApplyCurse();
                        break;
                    }
                }
            }
            if (!oneDied && this.weapon.item.hasAffix("FakeBlood")) {
                this.tryApplyCurse();
            }
        }
        this._level.lAudio.playEventAt(GetAudio.inlineL62(Audio.a, "anathema_explosion", SoundType.Weapon), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        super.destroy();
    }

    public function tryApplyCurse(): Void {
        if (!this.appliedCurse) {
            this.appliedCurse = true;
            this.get_parentHero().curse(cast(this.infos.props.count, Int), null, true, true);
        }
    }

    public override function onOutOfGameChange(): Void {
        super.destroy();
    }

    public override function onLeaveMap(): Void {
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.dy > 0.0 && !this.isGoingDown) {
            this.isGoingDown = true;
        }
        if (this.cx != this.lastCx || this.cy != this.lastCy) {
            this.updateStatus();
        }
        if (!this.isOnScreen) {
            super.destroy();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.dx != 0.0 || this.dy != 0.0) {
            var spr2: HSprite = this.spr;
            var var27: Float = Math.atan2(this.dy, this.dx);
            spr2.posChanged = true;
            spr2.rotation = var27;
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.scaleX = 1.0;
            if (this.dir > 0) {
                var spr4: HSprite;
                spr4 = this.spr;
                spr4.posChanged = true;
                spr4.scaleY = -1.0;
            }
        }
        var cd2: tool.Cooldown = this.cd;
        var var36: Float = 0.03 * this.cd.baseFps;
        var var11: Bool;
        if (cd2.fastCheck.exists(377487360)) {
            var11 = true;
        } else {
            cd2._setF(377487360, var36, false);
            var11 = false;
        }
        if (!var11 && this.canTouch) {
            this._level.fx.tailAnathema(this, cast(this.infos.props.color, Int), cast(this.infos.props.color2, Int));
        }
    }

    public override function getCLID(): Int {
        return en.AnathemaProjectile.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.appliedCurse = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.AnathemaProjectile.__eclids;
    }
}
