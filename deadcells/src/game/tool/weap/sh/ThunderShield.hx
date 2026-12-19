// This file has been completely decompiled.
package tool.weap.sh;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import tool.Cooldown.Weapon;
import en.Active;
class ThunderShield extends tool.weap.BaseShield {
    public var hitArea: tool.Area;
    public var hitIdx: Int;
    public var isHoldingAndLightning: Bool;

    public function new(o: en.Hero, i: tool.InventItem) {
        this.hitIdx = 0;
        super(o, i);
        this.holdAnimId = "blockLightningShield";
        this.parryAnimId = "blockEndLightningShield";
        this.isHoldingAndLightning = false;
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var13: String;
            switch (kind2) {
                case Weapon(enumParam49):
                    var13 = enumParam49;
                case Active(enumParam50):
                    var13 = enumParam50;
                case Talisman(enumParam51):
                    var13 = enumParam51;
                case BagItem(enumParam52):
                    var13 = enumParam52;
                case __D_Passive:
                    var13 = null;
                case Consumable(enumParam53):
                    var13 = enumParam53;
                case PreciousLoot(enumParam54):
                    var13 = enumParam54;
                case Meta(enumParam55):
                    var13 = enumParam55;
                case Perk(enumParam56):
                    var13 = enumParam56;
                case Skin(enumParam57):
                    var13 = enumParam57;
                case Head(enumParam58):
                    var13 = enumParam58;
                case Aspect(enumParam59):
                    var13 = enumParam59;
                case BossRushStatueUnlock(enumParam60):
                    var13 = enumParam60;
            }
            item3._itemData = dataItem.byId.get(var13);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        this.hitArea = new tool.Area(cast(inf.props.width, Float) * 24.0, cast 48);
        this.hitArea.setRelativePos(this.owner, this.hitArea.widPx * 0.5, 0.0);
    }

    public override function onShieldChargeStart(): Void {
        var var15: Bool;
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            var15 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var15 = false;
        }
        if (var15 && this.owner.cd.fastCheck.exists(1470103552)) {
            this.damageNearby(true);
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._unsetK(1470103552);
            super.stopCritFeedback();
        }
    }

    public override function onShieldBlock(sourceAtk: tool.atk.AttackData, fullParry: Bool): Void {
        super.onShieldBlock(sourceAtk, fullParry);
        if (fullParry) {
            var ownerCd: tool.Cooldown = this.owner.cd;
            ownerCd._setF(1470103552, cast(this.itemInf.props.duration, Float) * this.owner.cd.baseFps, false);
            super.setCritFeedback(this.itemInf.props.duration);
            pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_electricshield_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null).holdWhile(this.isBuffed, true, 0.15, null);
            if (sourceAtk != null && sourceAtk.source != null) {
                var dotDmg: Float;
                dotDmg = this.owner.getDoTValue(this.item, this.itemInf.props.dps, sourceAtk.source, this);
                sourceAtk.source.setAffectS(91, cast(this.itemInf.props.duration, Float), dotDmg, null);
            }
        }
    }

    public function damageNearby(discharge: Bool = false): Void {
        var range: Float = cast(this.itemInf.props.range, Float) * (discharge ? 1.5 : 1.0);
        var owner2: en.Hero = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var var101: tool.Team = owner2._team;
            e = var101.opponentsIterator.reset(var101);
        }
        while (e.hasNext()) {
            var e1: Entity = e.next();
            var var134: Bool;
            var var36: Float;
            if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                var owner4: en.Hero = this.owner;
                var is2: Bool = Std.is(e1, en.inter.Door);
                var var25: Bool;
                if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                    var25 = false;
                } else {
                    var var23: LevelMap;
                    if (owner4._level == null) {
                        var23 = null;
                    } else {
                        var23 = owner4._level.map;
                    }
                    var e1Cx: Int;
                    e1Cx = e1.cx;
                    var e1Cy: Int;
                    e1Cy = e1.cy;
                    if (e1Cx >= 0 && e1Cx < var23.wid && e1Cy >= 0 && e1Cy < var23.hei) {
                        var wid2: Int;
                        wid2 = var23.wid;
                        var25 = var23.collisions[e1Cx + e1Cy * var23.wid] & 1 != 0;
                    } else {
                        var25 = true;
                    }
                }
                if (var25) {
                    var e1Cx2: Int;
                    e1Cx2 = e1.cx;
                    var var125: Int;
                    var125 = e1.cx - 1;
                    var e1Cy2: Int;
                    e1Cy2 = e1.cy;
                    var134 = owner4.sightCheckCase(var125, e1.cy, false, null) || owner4.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                } else {
                    var cx2: Int;
                    cx2 = owner4.cx;
                    var cx3: Float;
                    cx3 = owner4.cx;
                    var xr2: Float;
                    xr2 = owner4.xr;
                    var var142: Int;
                    var142 = Std.int((cx3 + owner4.xr) * 24.0 / 24.0);
                    var cy2: Int;
                    cy2 = owner4.cy;
                    var cy3: Float;
                    cy3 = owner4.cy;
                    var yr2: Float;
                    yr2 = owner4.yr;
                    var var153: Int;
                    var153 = Std.int(((cy3 + owner4.yr) * 24.0 - owner4.hei * 0.5) / 24.0);
                    var e1Cx3: Int;
                    e1Cx3 = e1.cx;
                    var e1Cx4: Float;
                    e1Cx4 = e1.cx;
                    var36 = e1.xr;
                    var var159: Int;
                    var159 = Std.int((e1Cx4 + var36) * 24.0 / 24.0);
                    var e1Cy3: Int;
                    e1Cy3 = e1.cy;
                    var36 = e1.cy;
                    var e1Yr: Float;
                    e1Yr = e1.yr;
                    var36 += e1.yr;
                    var36 *= 24.0;
                    var e1Hei2: Float;
                    e1Hei2 = e1.hei;
                    var36 -= e1.hei * 0.5;
                    var36 /= 24.0;
                    var var165: Int;
                    var165 = Std.int(var36);
                    if (null != null) {
                        var var166: Int;
                        var166 = var142;
                        var var39: Int;
                        var39 = var153;
                        var var40: Int;
                        var40 = var159;
                        var var41: Int;
                        var41 = var165;
                        var var168: LevelMap;
                        if (owner4._level == null) {
                            var168 = null;
                        } else {
                            var168 = owner4._level.map;
                        }
                        var var28: LevelMap;
                        var var206: Array<Int>;
                        var var207: Int;
                        var var209: Int;
                        var var211: Int;
                        var var47: Bool;
                        if (var142 >= 0 && var142 < var168.wid && var153 >= 0 && var153 < var168.hei) {
                            var var187: Bool;
                            if (var142 >= 0 && var142 < var168.wid && var153 >= 0 && var153 < var168.hei) {
                                var wid3: Int;
                                wid3 = var168.wid;
                                var187 = var168.collisions[var142 + var153 * var168.wid] & 1 != 0;
                            } else {
                                var187 = true;
                            }
                            if (var187) {
                                var wid5: Int;
                                wid5 = var168.wid;
                                if (var168.collisions[var142 + var153 * var168.wid] & 4 == 0) {
                                    if (owner4._level == null) {
                                        var28 = null;
                                    } else {
                                        var28 = owner4._level.map;
                                    }
                                    if (var142 >= 0 && var142 < var28.wid && var153 >= 0 && var153 < var28.hei) {
                                        var206 = var28.collisions;
                                        var207 = var28.wid;
                                        var209 = var142 + var153 * var207;
                                        var211 = var206[var209];
                                        if (var211 & 8 != 0) {
                                            if (var142 < 0 || var142 >= var28.wid || var153 + 1 < 0 || var153 + 1 >= var28.hei || var28.collisions[var142 + (var153 + 1) * var28.wid] & 1 != 0) {
                                                var47 = var142 >= 0 && var142 < var28.wid && var153 - 1 >= 0 && var153 - 1 < var28.hei && var28.collisions[var142 + (var153 - 1) * var28.wid] & 512 != 0;
                                            } else {
                                                var47 = true;
                                            }
                                        } else {
                                            var47 = false;
                                        }
                                    } else {
                                        var47 = false;
                                    }
                                } else {
                                    var47 = true;
                                }
                            } else {
                                var47 = true;
                            }
                        } else {
                            if (owner4._level == null) {
                                var28 = null;
                            } else {
                                var28 = owner4._level.map;
                            }
                            if (var142 >= 0 && var142 < var28.wid && var153 >= 0 && var153 < var28.hei) {
                                var206 = var28.collisions;
                                var207 = var28.wid;
                                var209 = var142 + var153 * var207;
                                var211 = var206[var209];
                                if (var211 & 8 != 0) {
                                    if (var142 < 0 || var142 >= var28.wid || var153 + 1 < 0 || var153 + 1 >= var28.hei || var28.collisions[var142 + (var153 + 1) * var28.wid] & 1 != 0) {
                                        var47 = var142 >= 0 && var142 < var28.wid && var153 - 1 >= 0 && var153 - 1 < var28.hei && var28.collisions[var142 + (var153 - 1) * var28.wid] & 512 != 0;
                                    } else {
                                        var47 = true;
                                    }
                                } else {
                                    var47 = false;
                                }
                            } else {
                                var47 = false;
                            }
                        }
                        var var50: Bool;
                        if (!var47) {
                            var var254: LevelMap;
                            if (owner4._level == null) {
                                var254 = null;
                            } else {
                                var254 = owner4._level.map;
                            }
                            var var256: Int;
                            var256 = cast(null, Int);
                            var wid6: Int;
                            wid6 = var254.wid;
                            var var259: Int;
                            var259 = var142 + var153 * var254.wid;
                            if (var259 >= var254.fastSpots.length) {
                                var50 = false;
                            } else {
                                var fastSpots2: Array<SpotFlags>;
                                fastSpots2 = cast var254.fastSpots;
                                var var51: SpotFlags;
                                var51 = var254.fastSpots[var259];
                                if (var51 != null) {
                                    var var264: Int;
                                    if (var256 > 31) {
                                        var264 = var51.high;
                                    } else {
                                        var264 = var51.low;
                                    }
                                    var50 = var264 & 1 << var256 != 0;
                                } else {
                                    var50 = false;
                                }
                            }
                        } else {
                            var50 = true;
                        }
                        var var380: Bool;
                        if (var50) {
                            var var270: LevelMap;
                            if (owner4._level == null) {
                                var270 = null;
                            } else {
                                var270 = owner4._level.map;
                            }
                            var var45: LevelMap;
                            var var311: Array<Int>;
                            var var312: Int;
                            var var314: Int;
                            var var316: Int;
                            var var54: Bool;
                            if (var159 >= 0 && var159 < var270.wid && var165 >= 0 && var165 < var270.hei) {
                                var var292: Bool;
                                if (var159 >= 0 && var159 < var270.wid && var165 >= 0 && var165 < var270.hei) {
                                    var wid7: Int;
                                    wid7 = var270.wid;
                                    var292 = var270.collisions[var159 + var165 * var270.wid] & 1 != 0;
                                } else {
                                    var292 = true;
                                }
                                if (var292) {
                                    var wid8: Int;
                                    wid8 = var270.wid;
                                    if (var270.collisions[var159 + var165 * var270.wid] & 4 == 0) {
                                        if (owner4._level == null) {
                                            var45 = null;
                                        } else {
                                            var45 = owner4._level.map;
                                        }
                                        if (var159 >= 0 && var159 < var45.wid && var165 >= 0 && var165 < var45.hei) {
                                            var311 = var45.collisions;
                                            var312 = var45.wid;
                                            var314 = var159 + var165 * var312;
                                            var316 = var311[var314];
                                            if (var316 & 8 != 0) {
                                                if (var159 < 0 || var159 >= var45.wid || var165 + 1 < 0 || var165 + 1 >= var45.hei || var45.collisions[var159 + (var165 + 1) * var45.wid] & 1 != 0) {
                                                    var54 = var159 >= 0 && var159 < var45.wid && var165 - 1 >= 0 && var165 - 1 < var45.hei && var45.collisions[var159 + (var165 - 1) * var45.wid] & 512 != 0;
                                                } else {
                                                    var54 = true;
                                                }
                                            } else {
                                                var54 = false;
                                            }
                                        } else {
                                            var54 = false;
                                        }
                                    } else {
                                        var54 = true;
                                    }
                                } else {
                                    var54 = true;
                                }
                            } else {
                                if (owner4._level == null) {
                                    var45 = null;
                                } else {
                                    var45 = owner4._level.map;
                                }
                                if (var159 >= 0 && var159 < var45.wid && var165 >= 0 && var165 < var45.hei) {
                                    var311 = var45.collisions;
                                    var312 = var45.wid;
                                    var314 = var159 + var165 * var312;
                                    var316 = var311[var314];
                                    if (var316 & 8 != 0) {
                                        if (var159 < 0 || var159 >= var45.wid || var165 + 1 < 0 || var165 + 1 >= var45.hei || var45.collisions[var159 + (var165 + 1) * var45.wid] & 1 != 0) {
                                            var54 = var159 >= 0 && var159 < var45.wid && var165 - 1 >= 0 && var165 - 1 < var45.hei && var45.collisions[var159 + (var165 - 1) * var45.wid] & 512 != 0;
                                        } else {
                                            var54 = true;
                                        }
                                    } else {
                                        var54 = false;
                                    }
                                } else {
                                    var54 = false;
                                }
                            }
                            var var55: Bool;
                            if (!var54) {
                                var var361: LevelMap;
                                if (owner4._level == null) {
                                    var361 = null;
                                } else {
                                    var361 = owner4._level.map;
                                }
                                var var363: Int;
                                var363 = cast(null, Int);
                                var wid9: Int;
                                wid9 = var361.wid;
                                var var366: Int;
                                var366 = var159 + var165 * var361.wid;
                                if (var366 >= var361.fastSpots.length) {
                                    var55 = false;
                                } else {
                                    var fastSpots3: Array<SpotFlags>;
                                    fastSpots3 = cast var361.fastSpots;
                                    var var371: SpotFlags;
                                    var371 = var361.fastSpots[var366];
                                    if (var371 != null) {
                                        var var375: Int;
                                        if (var363 > 31) {
                                            var375 = var371.high;
                                        } else {
                                            var375 = var371.low;
                                        }
                                        var55 = var375 & 1 << var363 != 0;
                                    } else {
                                        var55 = false;
                                    }
                                }
                            } else {
                                var55 = true;
                            }
                            var380 = !var55;
                        } else {
                            var380 = true;
                        }
                        if (var380) {
                            var134 = false;
                        } else {
                            var var383: Int;
                            var383 = var165 - var153;
                            var var384: Int;
                            var384 = var159 - var142;
                            var var386: Int;
                            var386 = (var383 < 0 ? -var383 : var383);
                            var var388: Int;
                            var388 = (var384 < 0 ? -var384 : var384);
                            var var389: Bool;
                            var389 = var386 > var388;
                            if (var386 > var388) {
                                var166 = var153;
                                var39 = var142;
                                var40 = var165;
                                var41 = var159;
                            }
                            if (var40 < var166) {
                                var var390: Int;
                                var390 = var166;
                                var166 = var40;
                                var40 = var390;
                                var var391: Int;
                                var391 = var39;
                                var39 = var41;
                                var41 = var391;
                            }
                            var var392: Int;
                            var392 = var40 - var166;
                            var var393: Int;
                            var393 = var41 - var39;
                            var var395: Int;
                            var395 = Math.floor((var41 - var39 < 0 ? -var393 : var393));
                            var var399: Int;
                            var399 = Math.floor(var392 / 2.0);
                            var var59: Int;
                            var59 = var39;
                            var var60: Int;
                            var60 = (var39 < var41 ? 1 : -1);
                            var var400: Bool;
                            var400 = true;
                            if (var389) {
                                var var62: Int;
                                var62 = var40 + 1;
                                for (var401 in var166...var62) {
                                    var var403: LevelMap;
                                    if (owner4._level == null) {
                                        var403 = null;
                                    } else {
                                        var403 = owner4._level.map;
                                    }
                                    var var436: LevelMap;
                                    var var442: Array<Int>;
                                    var var443: Int;
                                    var var445: Int;
                                    var var447: Int;
                                    var var68: Bool;
                                    if (var59 >= 0 && var59 < var403.wid && var401 >= 0 && var401 < var403.hei) {
                                        var var422: Bool;
                                        if (var59 >= 0 && var59 < var403.wid && var401 >= 0 && var401 < var403.hei) {
                                            var wid4: Int;
                                            wid4 = var403.wid;
                                            var422 = var403.collisions[var59 + var401 * var403.wid] & 1 != 0;
                                        } else {
                                            var422 = true;
                                        }
                                        if (var422) {
                                            var wid10: Int;
                                            wid10 = var403.wid;
                                            if (var403.collisions[var59 + var401 * var403.wid] & 4 == 0) {
                                                if (owner4._level == null) {
                                                    var436 = null;
                                                } else {
                                                    var436 = owner4._level.map;
                                                }
                                                if (var59 >= 0 && var59 < var436.wid && var401 >= 0 && var401 < var436.hei) {
                                                    var442 = var436.collisions;
                                                    var443 = var436.wid;
                                                    var445 = var59 + var401 * var443;
                                                    var447 = var442[var445];
                                                    if (var447 & 8 != 0) {
                                                        if (var59 < 0 || var59 >= var436.wid || var401 + 1 < 0 || var401 + 1 >= var436.hei || var436.collisions[var59 + (var401 + 1) * var436.wid] & 1 != 0) {
                                                            var68 = var59 >= 0 && var59 < var436.wid && var401 - 1 >= 0 && var401 - 1 < var436.hei && var436.collisions[var59 + (var401 - 1) * var436.wid] & 512 != 0;
                                                        } else {
                                                            var68 = true;
                                                        }
                                                    } else {
                                                        var68 = false;
                                                    }
                                                } else {
                                                    var68 = false;
                                                }
                                            } else {
                                                var68 = true;
                                            }
                                        } else {
                                            var68 = true;
                                        }
                                    } else {
                                        if (owner4._level == null) {
                                            var436 = null;
                                        } else {
                                            var436 = owner4._level.map;
                                        }
                                        if (var59 >= 0 && var59 < var436.wid && var401 >= 0 && var401 < var436.hei) {
                                            var442 = var436.collisions;
                                            var443 = var436.wid;
                                            var445 = var59 + var401 * var443;
                                            var447 = var442[var445];
                                            if (var447 & 8 != 0) {
                                                if (var59 < 0 || var59 >= var436.wid || var401 + 1 < 0 || var401 + 1 >= var436.hei || var436.collisions[var59 + (var401 + 1) * var436.wid] & 1 != 0) {
                                                    var68 = var59 >= 0 && var59 < var436.wid && var401 - 1 >= 0 && var401 - 1 < var436.hei && var436.collisions[var59 + (var401 - 1) * var436.wid] & 512 != 0;
                                                } else {
                                                    var68 = true;
                                                }
                                            } else {
                                                var68 = false;
                                            }
                                        } else {
                                            var68 = false;
                                        }
                                    }
                                    var var70: Bool;
                                    if (!var68) {
                                        var var490: LevelMap;
                                        if (owner4._level == null) {
                                            var490 = null;
                                        } else {
                                            var490 = owner4._level.map;
                                        }
                                        var var492: Int;
                                        var492 = cast(null, Int);
                                        var wid11: Int;
                                        wid11 = var490.wid;
                                        var var495: Int;
                                        var495 = var59 + var401 * var490.wid;
                                        if (var495 >= var490.fastSpots.length) {
                                            var70 = false;
                                        } else {
                                            var fastSpots4: Array<SpotFlags>;
                                            fastSpots4 = cast var490.fastSpots;
                                            var var500: SpotFlags;
                                            var500 = var490.fastSpots[var495];
                                            if (var500 != null) {
                                                var var504: Int;
                                                if (var492 > 31) {
                                                    var504 = var500.high;
                                                } else {
                                                    var504 = var500.low;
                                                }
                                                var70 = var504 & 1 << var492 != 0;
                                            } else {
                                                var70 = false;
                                            }
                                        }
                                    } else {
                                        var70 = true;
                                    }
                                    if (!var70) {
                                        var400 = false;
                                        break;
                                    }
                                    var var510: Int;
                                    var510 = var399 - var395;
                                    var399 = var510;
                                    if (var510 < 0) {
                                        var59 += var60;
                                        var399 += var392;
                                    }
                                }
                            } else {
                                var var516: Int;
                                var516 = var40 + 1;
                                for (var517 in var166...var516) {
                                    var var519: LevelMap;
                                    if (owner4._level == null) {
                                        var519 = null;
                                    } else {
                                        var519 = owner4._level.map;
                                    }
                                    var var555: LevelMap;
                                    var var561: Array<Int>;
                                    var var562: Int;
                                    var var564: Int;
                                    var var566: Int;
                                    var var610: Bool;
                                    if (var517 >= 0 && var517 < var519.wid && var59 >= 0 && var59 < var519.hei) {
                                        var var541: Bool;
                                        if (var517 >= 0 && var517 < var519.wid && var59 >= 0 && var59 < var519.hei) {
                                            var wid12: Int;
                                            wid12 = var519.wid;
                                            var541 = var519.collisions[var517 + var59 * var519.wid] & 1 != 0;
                                        } else {
                                            var541 = true;
                                        }
                                        if (var541) {
                                            var wid13: Int;
                                            wid13 = var519.wid;
                                            if (var519.collisions[var517 + var59 * var519.wid] & 4 == 0) {
                                                if (owner4._level == null) {
                                                    var555 = null;
                                                } else {
                                                    var555 = owner4._level.map;
                                                }
                                                if (var517 >= 0 && var517 < var555.wid && var59 >= 0 && var59 < var555.hei) {
                                                    var561 = var555.collisions;
                                                    var562 = var555.wid;
                                                    var564 = var517 + var59 * var562;
                                                    var566 = var561[var564];
                                                    if (var566 & 8 != 0) {
                                                        if (var517 < 0 || var517 >= var555.wid || var59 + 1 < 0 || var59 + 1 >= var555.hei || var555.collisions[var517 + (var59 + 1) * var555.wid] & 1 != 0) {
                                                            var610 = var517 >= 0 && var517 < var555.wid && var59 - 1 >= 0 && var59 - 1 < var555.hei && var555.collisions[var517 + (var59 - 1) * var555.wid] & 512 != 0;
                                                        } else {
                                                            var610 = true;
                                                        }
                                                    } else {
                                                        var610 = false;
                                                    }
                                                } else {
                                                    var610 = false;
                                                }
                                            } else {
                                                var610 = true;
                                            }
                                        } else {
                                            var610 = true;
                                        }
                                    } else {
                                        if (owner4._level == null) {
                                            var555 = null;
                                        } else {
                                            var555 = owner4._level.map;
                                        }
                                        if (var517 >= 0 && var517 < var555.wid && var59 >= 0 && var59 < var555.hei) {
                                            var561 = var555.collisions;
                                            var562 = var555.wid;
                                            var564 = var517 + var59 * var562;
                                            var566 = var561[var564];
                                            if (var566 & 8 != 0) {
                                                if (var517 < 0 || var517 >= var555.wid || var59 + 1 < 0 || var59 + 1 >= var555.hei || var555.collisions[var517 + (var59 + 1) * var555.wid] & 1 != 0) {
                                                    var610 = var517 >= 0 && var517 < var555.wid && var59 - 1 >= 0 && var59 - 1 < var555.hei && var555.collisions[var517 + (var59 - 1) * var555.wid] & 512 != 0;
                                                } else {
                                                    var610 = true;
                                                }
                                            } else {
                                                var610 = false;
                                            }
                                        } else {
                                            var610 = false;
                                        }
                                    }
                                    var var620: Bool;
                                    if (!var610) {
                                        var var612: LevelMap;
                                        if (owner4._level == null) {
                                            var612 = null;
                                        } else {
                                            var612 = owner4._level.map;
                                        }
                                        var var614: Int;
                                        var614 = cast(null, Int);
                                        var wid14: Int;
                                        wid14 = var612.wid;
                                        var var617: Int;
                                        var617 = var517 + var59 * var612.wid;
                                        if (var617 >= var612.fastSpots.length) {
                                            var620 = false;
                                        } else {
                                            var fastSpots5: Array<SpotFlags>;
                                            fastSpots5 = cast var612.fastSpots;
                                            var var623: SpotFlags;
                                            var623 = var612.fastSpots[var617];
                                            if (var623 != null) {
                                                var var627: Int;
                                                if (var614 > 31) {
                                                    var627 = var623.high;
                                                } else {
                                                    var627 = var623.low;
                                                }
                                                var620 = var627 & 1 << var614 != 0;
                                            } else {
                                                var620 = false;
                                            }
                                        }
                                    } else {
                                        var620 = true;
                                    }
                                    if (!var620) {
                                        var400 = false;
                                        break;
                                    }
                                    var var633: Int;
                                    var633 = var399 - var395;
                                    var399 = var633;
                                    if (var633 < 0) {
                                        var59 += var60;
                                        var399 += var392;
                                    }
                                }
                            }
                            var134 = var400;
                        }
                    } else {
                        var var637: Int;
                        var637 = var142;
                        var var638: Int;
                        var638 = var153;
                        var var639: Int;
                        var639 = var159;
                        var var640: Int;
                        var640 = var165;
                        var isPositionEmptyWithoutOneWay2: ((Int, Int) -> Bool);
                        isPositionEmptyWithoutOneWay2 = owner4.isPositionEmptyWithoutOneWay;
                        if (isPositionEmptyWithoutOneWay2(var142, var153) && isPositionEmptyWithoutOneWay2(var159, var165)) {
                            var var644: Int;
                            var644 = var165 - var153;
                            var var645: Int;
                            var645 = var159 - var142;
                            var var647: Int;
                            var647 = (var644 < 0 ? -var644 : var644);
                            var var649: Int;
                            var649 = (var645 < 0 ? -var645 : var645);
                            var var650: Bool;
                            var650 = var647 > var649;
                            if (var647 > var649) {
                                var637 = var153;
                                var638 = var142;
                                var639 = var165;
                                var640 = var159;
                            }
                            if (var639 < var637) {
                                var var651: Int;
                                var651 = var637;
                                var637 = var639;
                                var639 = var651;
                                var var652: Int;
                                var652 = var638;
                                var638 = var640;
                                var640 = var652;
                            }
                            var var653: Int;
                            var653 = var639 - var637;
                            var var654: Int;
                            var654 = var640 - var638;
                            var var658: Int;
                            var658 = Math.floor((var640 - var638 < 0 ? -var654 : var654));
                            var var662: Int;
                            var662 = Math.floor(var653 / 2.0);
                            var var663: Int;
                            var663 = var638;
                            var var664: Int;
                            var664 = (var638 < var640 ? 1 : -1);
                            var var665: Bool;
                            var665 = true;
                            if (var650) {
                                var var668: Int;
                                var668 = var639 + 1;
                                for (var669 in var637...var668) {
                                    var var670: Bool;
                                    var670 = isPositionEmptyWithoutOneWay2(var663, var669);
                                    if (!var670) {
                                        var665 = false;
                                        break;
                                    }
                                    var var672: Int;
                                    var672 = var662 - var658;
                                    var662 = var672;
                                    if (var672 < 0) {
                                        var663 += var664;
                                        var662 += var653;
                                    }
                                }
                            } else {
                                var var678: Int;
                                var678 = var639 + 1;
                                for (var679 in var637...var678) {
                                    var var680: Bool;
                                    var680 = isPositionEmptyWithoutOneWay2(var679, var663);
                                    if (!var680) {
                                        var665 = false;
                                        break;
                                    }
                                    var var682: Int;
                                    var682 = var662 - var658;
                                    var662 = var682;
                                    if (var682 < 0) {
                                        var663 += var664;
                                        var662 += var653;
                                    }
                                }
                            }
                            var134 = var665;
                        } else {
                            var134 = false;
                        }
                    }
                }
            } else {
                var134 = false;
            }
            var var717: Bool;
            if (var134 && Std.is(e1, en.Mob)) {
                var owner5: en.Hero = this.owner;
                var var690: Float;
                if (e1 == null) {
                    var690 = 99999.0;
                } else {
                    var var692: Float;
                    if (e1 == null) {
                        var692 = 99999.0;
                    } else {
                        var cx4: Int;
                        cx4 = owner5.cx;
                        var36 = owner5.cx;
                        var xr3: Float;
                        xr3 = owner5.xr;
                        var36 += owner5.xr;
                        var e1Cx5: Int;
                        e1Cx5 = e1.cx;
                        var e1Cx6: Float;
                        e1Cx6 = e1.cx;
                        var e1Xr: Float;
                        e1Xr = e1.xr;
                        var36 -= e1Cx6 + e1.xr;
                        var cy4: Int;
                        cy4 = owner5.cy;
                        var cy5: Float;
                        cy5 = owner5.cy;
                        var yr3: Float;
                        yr3 = owner5.yr;
                        var var703: Float;
                        var703 = cy5 + owner5.yr;
                        var hei2: Float;
                        hei2 = owner5.hei;
                        var var705: Float;
                        var705 = var703 - 0.020833333333333332 * owner5.hei;
                        var e1Cy4: Int;
                        e1Cy4 = e1.cy;
                        var e1Cy5: Float;
                        e1Cy5 = e1.cy;
                        var e1Yr2: Float;
                        e1Yr2 = e1.yr;
                        var var709: Float;
                        var709 = e1Cy5 + e1.yr;
                        var e1Hei: Float;
                        e1Hei = e1.hei;
                        var var711: Float;
                        var711 = var709 - 0.020833333333333332 * e1.hei;
                        var692 = var36 * var36 + (var705 - var711) * (var705 - var711);
                    }
                    var690 = Math.sqrt(var692);
                }
                var717 = var690 <= range;
            } else {
                var717 = false;
            }
            var var746: Bool;
            if (var717) {
                if (!discharge) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e1.cd;
                    var itemInf2: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    itemInf2 = this.itemInf;
                    var itemInfProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    itemInfProps = this.itemInf.props;
                    var tick2: Null<Float>;
                    tick2 = itemInfProps.tick;
                    var tick3: Float;
                    tick3 = cast(itemInfProps.tick, Float);
                    var e1Cd2: tool.Cooldown;
                    e1Cd2 = e1.cd;
                    var var723: Float;
                    var723 = tick3 * e1.cd.baseFps;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                    fastCheck2 = e1Cd.fastCheck;
                    var exists2: Bool;
                    exists2 = e1Cd.fastCheck.exists(1472200704);
                    var var726: Bool;
                    if (exists2) {
                        var726 = true;
                    } else {
                        var var728: Float;
                        var728 = Math.ffloor(var723 * 1000.0);
                        var var729: Float;
                        var729 = var728 / 1000.0;
                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                        fastCheck3 = e1Cd.fastCheck;
                        var get2: Dynamic;
                        get2 = e1Cd.fastCheck.get(1472200704);
                        var var78: tool.Cooldown.CdInst;
                        var78 = get2;
                        if (var78 == null || !(var729 < var78.frames) || !false) {
                            if (var729 <= 0.0 && var78 != null) {
                                if (var78 != null) {
                                    var cdList2: Array<tool.Cooldown.CdInst>;
                                    cdList2 = cast e1Cd.cdList;
                                    e1Cd.cdList.remove(var78);
                                    var78.frames = 0.0;
                                    e1Cd.fastCheck.remove(var78.k);
                                }
                            } else {
                                if (var78 != null) {
                                    var78.frames = var729;
                                } else {
                                    var cdInst: tool.Cooldown.CdInst;
                                    cdInst = new tool.Cooldown.CdInst(1472200704, var729);
                                    var fastCheck4: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                                    fastCheck4 = e1Cd.fastCheck;
                                    e1Cd.fastCheck.set(1472200704, cdInst);
                                    e1Cd.cdList.push(cdInst);
                                }
                            }
                        }
                        var726 = false;
                    }
                    var746 = !var726;
                } else {
                    var746 = true;
                }
            } else {
                var746 = false;
            }
            if (var746) {
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                var itemInf3: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = this.itemInf;
                var propsDps: Dynamic = this.itemInf.props.dps;
                var var754: Float;
                if (propsDps == null) {
                    var754 = 0.0;
                } else {
                    var typeof2: Type.ValueType;
                    typeof2 = Type.typeof(propsDps);
                    switch (typeof2) {
                        case TInt, TFloat:
                            var754 = cast(propsDps, Float);
                        case TBool:
                            var754 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(var86):
                            if (var86 != hl.types.ArrayBase) {
                                if (var86 != String) {
                                    var754 = 0.0;
                                } else {
                                    var var93: String;
                                    if (propsDps == null) {
                                        var93 = null;
                                    } else {
                                        var93 = Std.string(propsDps);
                                    }
                                    var754 = cast(Std.parseInt("0x" + var93.substr(1, 999)), Int);
                                }
                            } else {
                                var var89: Array<Float>;
                                var89 = propsDps;
                                if (var89.length == 1) {
                                    if (!false && !Cdb.NO_RANDOM) {
                                        var var773: Float;
                                        var773 = var89[0];
                                        var var780: Float;
                                        if (null == null) {
                                            var780 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var36 = null.seed;
                                            var36 = null.seed * 16807.0;
                                            var36 %= 2147483647.0;
                                            null.seed = var36;
                                            var780 = 0.9 + ((Std.int(var36) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var36 = var773 * var780;
                                        var typeof3: Type.ValueType;
                                        typeof3 = Type.typeof(var89[0]);
                                        var var91: Type.ValueType;
                                        var91 = Type.ValueType.TInt;
                                        var var807: Float;
                                        if (typeof3 == var91) {
                                            var807 = Std.int((var36 > 0.0 ? var36 + 0.5 : (var36 < 0.0 ? var36 - 0.5 : 0.0)));
                                        } else {
                                            var807 = var36;
                                        }
                                        var754 = var807;
                                    } else {
                                        var754 = var89[0];
                                    }
                                } else {
                                    if (false) {
                                        var754 = (var89[0] + var89[1]) * 0.5;
                                    } else {
                                        if (null == null) {
                                            var var825: Float;
                                            var825 = var89[0];
                                            var754 = var825 + Math.random() * (var89[1] - var825);
                                        } else {
                                            var var840: Float;
                                            var840 = var89[0];
                                            var var846: Float;
                                            var846 = (null.seed * 16807.0) % 2147483647.0;
                                            null.seed = var846;
                                            var754 = var840 + ((Std.int(var846) & 1073741823) : Int) % 10007 / 10007.0 * (var89[1] - var840);
                                        }
                                    }
                                }
                            }
                        default:
                            var754 = 0.0;
                    }
                }
                var var873: Null<Float>;
                if (discharge) {
                    var itemInf4: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    itemInf4 = this.itemInf;
                    var873 = this.itemInf.props.prct;
                } else {
                    var itemInf5: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    itemInf5 = this.itemInf;
                    var873 = this.itemInf.props.tick;
                }
                var damage: Float = var754 * cast(var873, Float);
                a.overrideBaseDamage(damage);
                a.setTag(2, discharge);
                a.critMul = 1.0;
                a.removeTag(1);
                a.addTag(14);
                a.addTag(12);
                var var94: DamageType = DamageType.Electricity;
                a.dmgType = var94;
                var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; } = super.get_curSkillInf();
                var breachBonus2: Float = curSkillInf.breachBonus;
                a.breachBonus = curSkillInf.breachBonus;
                tool.atk.AttackUtils.hit(a, e1);
                var isSuccess2: Bool = a.isSuccess();
                if (isSuccess2 && discharge) {
                    var itemInf6: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    itemInf6 = this.itemInf;
                    var itemInfProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    itemInfProps2 = this.itemInf.props;
                    var duration22: Null<Float>;
                    duration22 = itemInfProps2.duration2;
                    e1.setAffectS(8, cast(itemInfProps2.duration2, Float));
                    var var893: Float;
                    var893 = cast 3;
                    var itemInf7: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; };
                    itemInf7 = this.itemInf;
                    var propsDps2: Dynamic;
                    propsDps2 = this.itemInf.props.dps;
                    var item3: tool.InventItem;
                    item3 = this.item;
                    var relevantTierFor: Int;
                    relevantTierFor = this.owner.getRelevantTierFor(this.item);
                    var36 = Const.scaleHeroValueToTier(propsDps2, relevantTierFor);
                    var item4: tool.InventItem;
                    item4 = this.item;
                    var damageBonus: Float;
                    damageBonus = this.item.getDamageBonus();
                    var36 *= 1.0 + damageBonus;
                    e1.setAffectS(91, var893, var36, null);
                }
                var i: Int = 0;
                var var905: Int = (discharge ? 3 : 1);
                while (i < var905) {
                    i++;
                    var owner6: en.Hero;
                    owner6 = this.owner;
                    var fx2: Fx;
                    fx2 = this.owner._level.fx;
                    var owner7: en.Hero;
                    owner7 = this.owner;
                    var cx5: Int;
                    cx5 = owner7.cx;
                    var cx6: Float;
                    cx6 = owner7.cx;
                    var xr4: Float;
                    xr4 = owner7.xr;
                    var var914: Float;
                    var914 = (cx6 + owner7.xr) * 24.0;
                    var random2: Float;
                    random2 = Math.random();
                    var random3: Int;
                    random3 = Std.random(2);
                    var var926: Float;
                    var926 = var914 + random2 * 10.0 * (random3 * 2 - 1);
                    var owner3: en.Hero;
                    owner3 = this.owner;
                    var cy6: Int;
                    cy6 = owner3.cy;
                    var cy7: Float;
                    cy7 = owner3.cy;
                    var yr4: Float;
                    yr4 = owner3.yr;
                    var var932: Float;
                    var932 = (cy7 + owner3.yr) * 24.0;
                    var hei3: Float;
                    hei3 = owner3.hei;
                    var var936: Float;
                    var936 = var932 - owner3.hei * 0.5;
                    var random4: Float;
                    random4 = Math.random();
                    var random5: Int;
                    random5 = Std.random(2);
                    var var948: Float;
                    var948 = var936 + random4 * 20.0 * (random5 * 2 - 1);
                    var e1Cx7: Int;
                    e1Cx7 = e1.cx;
                    var e1Cx8: Float;
                    e1Cx8 = e1.cx;
                    var e1Xr2: Float;
                    e1Xr2 = e1.xr;
                    var var954: Float;
                    var954 = (e1Cx8 + e1.xr) * 24.0;
                    var random6: Float;
                    random6 = Math.random();
                    var random7: Int;
                    random7 = Std.random(2);
                    var var965: Float;
                    var965 = var954 + random6 * 10.0 * (random7 * 2 - 1);
                    var e1Cy6: Int;
                    e1Cy6 = e1.cy;
                    var e1Cy7: Float;
                    e1Cy7 = e1.cy;
                    var e1Yr3: Float;
                    e1Yr3 = e1.yr;
                    var var971: Float;
                    var971 = (e1Cy7 + e1.yr) * 24.0;
                    var e1Hei3: Float;
                    e1Hei3 = e1.hei;
                    var var974: Float;
                    var974 = var971 - e1.hei * 0.5;
                    var random8: Float;
                    random8 = Math.random();
                    var random9: Int;
                    random9 = Std.random(2);
                    fx2.shieldLightningBolt(var926, var948, var965, var974 + random8 * 20.0 * (random9 * 2 - 1), 0.0, (discharge ? 15613457 : 7569860), (discharge ? 16760576 : 4478114), true);
                }
            }
        }
        if (discharge) {
            this.owner._level.fx.electricArea(this.owner, range * 24.0, 15613457, 16760576);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var var10: Bool;
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            var10 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var10 = false;
        }
        if (var10 && this.owner.cd.fastCheck.exists(1470103552)) {
            this.damageNearby();
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var33: Bool;
        if (this.owner != null) {
            var owner5: en.Hero = this.owner;
            var33 = owner5.life > 0 && !owner5.destroyed;
        } else {
            var33 = false;
        }
        if (var33 && this.owner.cd.fastCheck.exists(1470103552)) {
            if (!this.owner.cd._hasSetF(1474297856, 0.02 * this.owner.cd.baseFps, false)) {
                var p: Float;
                p = Math.random() * 2.0 * Math.PI;
                var x: Float;
                x = 28.799999999999997 * Math.cos(p);
                var y: Float;
                y = 28.799999999999997 * Math.sin(p);
                var fx2: Fx;
                fx2 = this.owner._level.fx;
                var owner6: en.Hero;
                owner6 = this.owner;
                var var73: Float;
                var73 = owner6.cx + owner6.xr;
                var owner2: en.Hero;
                owner2 = this.owner;
                var var95: Float;
                var95 = (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5 + Math.random() * 24.0 * (Std.random(2) * 2 - 1);
                var owner3: en.Hero;
                owner3 = this.owner;
                var var113: Float;
                var113 = (owner3.cx + owner3.xr) * 24.0 + x + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var owner4: en.Hero;
                owner4 = this.owner;
                fx2.shieldLightningBolt(var73 * 24.0, var95, var113, (owner4.cy + owner4.yr) * 24.0 - owner4.hei * 0.5 + y + Math.random() * 5.0 * (Std.random(2) * 2 - 1), 0.0, 7569860, 4478114, false);
            }
        }
    }

    public function isBuffed(): Bool {
        var var8: Bool;
        if (this.owner != null) {
            var owner2: en.Hero = this.owner;
            var8 = owner2.life > 0 && !owner2.destroyed;
        } else {
            var8 = false;
        }
        if (var8) {
            return this.owner.cd.fastCheck.exists(1470103552);
        }
        return false;
    }

    public override function onShieldHolding(ratio: Float): Void {
        super.onShieldHolding(ratio);
        if (ratio <= 0.66) {
            return;
        }
        if (!this.isHoldingAndLightning) {
            this.isHoldingAndLightning = true;
            pr.Game.ME.curLevel.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_electricshield_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null).holdWhile(() -> this.isHoldingAndLightning, true, 0.15, null);
        }
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item3.kind;
            var var29: String;
            switch (kind2) {
                case Weapon(enumParam2069):
                    var29 = enumParam2069;
                case Active(enumParam2070):
                    var29 = enumParam2070;
                case Talisman(enumParam2071):
                    var29 = enumParam2071;
                case BagItem(enumParam2072):
                    var29 = enumParam2072;
                case __D_Passive:
                    var29 = null;
                case Consumable(enumParam2073):
                    var29 = enumParam2073;
                case PreciousLoot(enumParam2074):
                    var29 = enumParam2074;
                case Meta(enumParam2075):
                    var29 = enumParam2075;
                case Perk(enumParam2076):
                    var29 = enumParam2076;
                case Skin(enumParam2077):
                    var29 = enumParam2077;
                case Head(enumParam2078):
                    var29 = enumParam2078;
                case Aspect(enumParam2079):
                    var29 = enumParam2079;
                case BossRushStatueUnlock(enumParam2080):
                    var29 = enumParam2080;
            }
            item3._itemData = dataItem.byId.get(var29);
        }
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } = item3._itemData;
        if (!this.owner.cd._hasSetS(1476395008, cast(inf.props.tick, Float), false)) {
            var lastHit: Entity = null;
            var owner4: en.Hero = this.owner;
            var e: tool.Team.TeamIterator;
            if (owner4._team == null) {
                e = null;
            } else {
                var var176: tool.Team;
                var176 = owner4._team;
                e = var176.opponentsIterator.reset(var176);
            }
            while (e.hasNext()) {
                var e1: Entity;
                e1 = e.next();
                var var186: Bool;
                if (e1.life > 0 && !e1.destroyed && e1.canBeHitBy(this.owner)) {
                    var hitArea2: tool.Area;
                    hitArea2 = this.hitArea;
                    if (e1.life > 0 && !e1.destroyed) {
                        if (e1.useRectHitbox) {
                            if (hitArea2.isCircle) {
                                var var189: Float;
                                if (hitArea2.relativeTo == null) {
                                    var189 = hitArea2.x;
                                } else {
                                    var relativeTo3: Entity;
                                    relativeTo3 = hitArea2.relativeTo;
                                    var cx2: Int;
                                    cx2 = relativeTo3.cx;
                                    var cx3: Float;
                                    cx3 = relativeTo3.cx;
                                    var xr2: Float;
                                    xr2 = relativeTo3.xr;
                                    var var196: Float;
                                    var196 = (cx3 + relativeTo3.xr) * 24.0;
                                    var relativeTo2: Entity;
                                    relativeTo2 = hitArea2.relativeTo;
                                    var189 = var196 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var e1Cx: Int;
                                e1Cx = e1.cx;
                                var e1Cx2: Float;
                                e1Cx2 = e1.cx;
                                var e1Xr: Float;
                                e1Xr = e1.xr;
                                var var205: Float;
                                var205 = (e1Cx2 + e1.xr) * 24.0;
                                var e1Radius: Float;
                                e1Radius = e1.radius;
                                var var207: Float;
                                var207 = var205 - e1.radius;
                                var widPx2: Float;
                                widPx2 = hitArea2.widPx;
                                var var57: Bool;
                                if (var189 >= var207 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75) {
                                    var var218: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var218 = hitArea2.x;
                                    } else {
                                        var relativeTo4: Entity;
                                        relativeTo4 = hitArea2.relativeTo;
                                        var cx4: Int;
                                        cx4 = relativeTo4.cx;
                                        var cx5: Float;
                                        cx5 = relativeTo4.cx;
                                        var xr3: Float;
                                        xr3 = relativeTo4.xr;
                                        var var225: Float;
                                        var225 = (cx5 + relativeTo4.xr) * 24.0;
                                        var relativeTo5: Entity;
                                        relativeTo5 = hitArea2.relativeTo;
                                        var218 = var225 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var e1Cx3: Int;
                                    e1Cx3 = e1.cx;
                                    var e1Cx4: Float;
                                    e1Cx4 = e1.cx;
                                    var e1Xr2: Float;
                                    e1Xr2 = e1.xr;
                                    var var236: Float;
                                    var236 = (e1Cx4 + e1.xr) * 24.0;
                                    var e1Radius2: Float;
                                    e1Radius2 = e1.radius;
                                    var var238: Float;
                                    var238 = var236 + e1.radius;
                                    var widPx3: Float;
                                    widPx3 = hitArea2.widPx;
                                    var57 = var218 < var238 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var57 = false;
                                }
                                var var60: Bool;
                                if (var57) {
                                    var var249: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var249 = hitArea2.y;
                                    } else {
                                        var relativeTo6: Entity;
                                        relativeTo6 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo7: Entity;
                                            relativeTo7 = hitArea2.relativeTo;
                                            var cy2: Int;
                                            cy2 = relativeTo7.cy;
                                            var cy3: Float;
                                            cy3 = relativeTo7.cy;
                                            var yr2: Float;
                                            yr2 = relativeTo7.yr;
                                            var var264: Float;
                                            var264 = (cy3 + relativeTo7.yr) * 24.0;
                                            var relativeTo8: Entity;
                                            relativeTo8 = hitArea2.relativeTo;
                                            var249 = var264 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo9: Entity;
                                            relativeTo9 = hitArea2.relativeTo;
                                            var cy4: Int;
                                            cy4 = relativeTo9.cy;
                                            var cy5: Float;
                                            cy5 = relativeTo9.cy;
                                            var yr3: Float;
                                            yr3 = relativeTo9.yr;
                                            var var277: Float;
                                            var277 = (cy5 + relativeTo9.yr) * 24.0;
                                            var hei2: Float;
                                            hei2 = relativeTo9.hei;
                                            var249 = var277 - relativeTo9.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy: Int;
                                    e1Cy = e1.cy;
                                    var e1Cy2: Float;
                                    e1Cy2 = e1.cy;
                                    var e1Yr: Float;
                                    e1Yr = e1.yr;
                                    var var288: Float;
                                    var288 = (e1Cy2 + e1.yr) * 24.0;
                                    var e1Hei: Float;
                                    e1Hei = e1.hei;
                                    var var292: Float;
                                    var292 = var288 - e1.hei * 0.5;
                                    var e1Hei2: Float;
                                    e1Hei2 = e1.hei;
                                    var var296: Float;
                                    var296 = var292 - e1.hei * 0.5;
                                    var widPx4: Float;
                                    widPx4 = hitArea2.widPx;
                                    var60 = var249 >= var296 - hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var60 = false;
                                }
                                if (var60) {
                                    var var308: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var308 = hitArea2.y;
                                    } else {
                                        var relativeTo10: Entity;
                                        relativeTo10 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo11: Entity;
                                            relativeTo11 = hitArea2.relativeTo;
                                            var cy6: Int;
                                            cy6 = relativeTo11.cy;
                                            var cy7: Float;
                                            cy7 = relativeTo11.cy;
                                            var yr4: Float;
                                            yr4 = relativeTo11.yr;
                                            var var324: Float;
                                            var324 = (cy7 + relativeTo11.yr) * 24.0;
                                            var relativeTo12: Entity;
                                            relativeTo12 = hitArea2.relativeTo;
                                            var308 = var324 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo13: Entity;
                                            relativeTo13 = hitArea2.relativeTo;
                                            var cy8: Int;
                                            cy8 = relativeTo13.cy;
                                            var cy9: Float;
                                            cy9 = relativeTo13.cy;
                                            var yr5: Float;
                                            yr5 = relativeTo13.yr;
                                            var var337: Float;
                                            var337 = (cy9 + relativeTo13.yr) * 24.0;
                                            var hei3: Float;
                                            hei3 = relativeTo13.hei;
                                            var308 = var337 - relativeTo13.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy3: Int;
                                    e1Cy3 = e1.cy;
                                    var e1Cy4: Float;
                                    e1Cy4 = e1.cy;
                                    var e1Yr2: Float;
                                    e1Yr2 = e1.yr;
                                    var var348: Float;
                                    var348 = (e1Cy4 + e1.yr) * 24.0;
                                    var e1Hei3: Float;
                                    e1Hei3 = e1.hei;
                                    var var352: Float;
                                    var352 = var348 - e1.hei * 0.5;
                                    var e1Hei4: Float;
                                    e1Hei4 = e1.hei;
                                    var var356: Float;
                                    var356 = var352 + e1.hei * 0.5;
                                    var widPx5: Float;
                                    widPx5 = hitArea2.widPx;
                                    var186 = var308 < var356 + hitArea2.widPx / 24.0 * 24.0 * 0.5 * 0.75;
                                } else {
                                    var186 = false;
                                }
                            } else {
                                var var370: Float;
                                if (hitArea2.relativeTo == null) {
                                    var370 = hitArea2.x;
                                } else {
                                    var relativeTo14: Entity;
                                    relativeTo14 = hitArea2.relativeTo;
                                    var cx6: Int;
                                    cx6 = relativeTo14.cx;
                                    var cx7: Float;
                                    cx7 = relativeTo14.cx;
                                    var xr4: Float;
                                    xr4 = relativeTo14.xr;
                                    var var377: Float;
                                    var377 = (cx7 + relativeTo14.xr) * 24.0;
                                    var relativeTo15: Entity;
                                    relativeTo15 = hitArea2.relativeTo;
                                    var370 = var377 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var e1Cx5: Int;
                                e1Cx5 = e1.cx;
                                var e1Cx6: Float;
                                e1Cx6 = e1.cx;
                                var e1Xr3: Float;
                                e1Xr3 = e1.xr;
                                var var388: Float;
                                var388 = (e1Cx6 + e1.xr) * 24.0;
                                var e1Radius3: Float;
                                e1Radius3 = e1.radius;
                                var var390: Float;
                                var390 = var388 - e1.radius;
                                var widPx6: Float;
                                widPx6 = hitArea2.widPx;
                                var var421: Bool;
                                if (var370 >= var390 - hitArea2.widPx * 0.5) {
                                    var var396: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var396 = hitArea2.x;
                                    } else {
                                        var relativeTo16: Entity;
                                        relativeTo16 = hitArea2.relativeTo;
                                        var cx8: Int;
                                        cx8 = relativeTo16.cx;
                                        var cx9: Float;
                                        cx9 = relativeTo16.cx;
                                        var xr5: Float;
                                        xr5 = relativeTo16.xr;
                                        var var403: Float;
                                        var403 = (cx9 + relativeTo16.xr) * 24.0;
                                        var relativeTo17: Entity;
                                        relativeTo17 = hitArea2.relativeTo;
                                        var396 = var403 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var e1Cx7: Int;
                                    e1Cx7 = e1.cx;
                                    var e1Cx8: Float;
                                    e1Cx8 = e1.cx;
                                    var e1Xr4: Float;
                                    e1Xr4 = e1.xr;
                                    var var414: Float;
                                    var414 = (e1Cx8 + e1.xr) * 24.0;
                                    var e1Radius4: Float;
                                    e1Radius4 = e1.radius;
                                    var var416: Float;
                                    var416 = var414 + e1.radius;
                                    var widPx7: Float;
                                    widPx7 = hitArea2.widPx;
                                    var421 = var396 < var416 + hitArea2.widPx * 0.5;
                                } else {
                                    var421 = false;
                                }
                                var var476: Bool;
                                if (var421) {
                                    var var423: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var423 = hitArea2.y;
                                    } else {
                                        var relativeTo18: Entity;
                                        relativeTo18 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo19: Entity;
                                            relativeTo19 = hitArea2.relativeTo;
                                            var cy10: Int;
                                            cy10 = relativeTo19.cy;
                                            var cy11: Float;
                                            cy11 = relativeTo19.cy;
                                            var yr6: Float;
                                            yr6 = relativeTo19.yr;
                                            var var439: Float;
                                            var439 = (cy11 + relativeTo19.yr) * 24.0;
                                            var relativeTo20: Entity;
                                            relativeTo20 = hitArea2.relativeTo;
                                            var423 = var439 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo21: Entity;
                                            relativeTo21 = hitArea2.relativeTo;
                                            var cy12: Int;
                                            cy12 = relativeTo21.cy;
                                            var cy13: Float;
                                            cy13 = relativeTo21.cy;
                                            var yr7: Float;
                                            yr7 = relativeTo21.yr;
                                            var var452: Float;
                                            var452 = (cy13 + relativeTo21.yr) * 24.0;
                                            var hei4: Float;
                                            hei4 = relativeTo21.hei;
                                            var423 = var452 - relativeTo21.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy5: Int;
                                    e1Cy5 = e1.cy;
                                    var e1Cy6: Float;
                                    e1Cy6 = e1.cy;
                                    var e1Yr3: Float;
                                    e1Yr3 = e1.yr;
                                    var var463: Float;
                                    var463 = (e1Cy6 + e1.yr) * 24.0;
                                    var e1Hei5: Float;
                                    e1Hei5 = e1.hei;
                                    var var467: Float;
                                    var467 = var463 - e1.hei * 0.5;
                                    var e1Hei6: Float;
                                    e1Hei6 = e1.hei;
                                    var var471: Float;
                                    var471 = var467 - e1.hei * 0.5;
                                    var heiPx2: Float;
                                    heiPx2 = hitArea2.heiPx;
                                    var476 = var423 >= var471 - hitArea2.heiPx * 0.5;
                                } else {
                                    var476 = false;
                                }
                                if (var476) {
                                    var var478: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var478 = hitArea2.y;
                                    } else {
                                        var relativeTo22: Entity;
                                        relativeTo22 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo23: Entity;
                                            relativeTo23 = hitArea2.relativeTo;
                                            var cy14: Int;
                                            cy14 = relativeTo23.cy;
                                            var cy15: Float;
                                            cy15 = relativeTo23.cy;
                                            var yr8: Float;
                                            yr8 = relativeTo23.yr;
                                            var var494: Float;
                                            var494 = (cy15 + relativeTo23.yr) * 24.0;
                                            var relativeTo24: Entity;
                                            relativeTo24 = hitArea2.relativeTo;
                                            var478 = var494 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo25: Entity;
                                            relativeTo25 = hitArea2.relativeTo;
                                            var cy16: Int;
                                            cy16 = relativeTo25.cy;
                                            var cy17: Float;
                                            cy17 = relativeTo25.cy;
                                            var yr9: Float;
                                            yr9 = relativeTo25.yr;
                                            var var507: Float;
                                            var507 = (cy17 + relativeTo25.yr) * 24.0;
                                            var hei5: Float;
                                            hei5 = relativeTo25.hei;
                                            var478 = var507 - relativeTo25.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy7: Int;
                                    e1Cy7 = e1.cy;
                                    var e1Cy8: Float;
                                    e1Cy8 = e1.cy;
                                    var e1Yr4: Float;
                                    e1Yr4 = e1.yr;
                                    var var518: Float;
                                    var518 = (e1Cy8 + e1.yr) * 24.0;
                                    var e1Hei7: Float;
                                    e1Hei7 = e1.hei;
                                    var var522: Float;
                                    var522 = var518 - e1.hei * 0.5;
                                    var e1Hei8: Float;
                                    e1Hei8 = e1.hei;
                                    var var526: Float;
                                    var526 = var522 + e1.hei * 0.5;
                                    var heiPx3: Float;
                                    heiPx3 = hitArea2.heiPx;
                                    var186 = var478 < var526 + hitArea2.heiPx * 0.5;
                                } else {
                                    var186 = false;
                                }
                            }
                        } else {
                            if (hitArea2.isCircle) {
                                var var536: Float;
                                if (hitArea2.relativeTo == null) {
                                    var536 = hitArea2.x;
                                } else {
                                    var relativeTo26: Entity;
                                    relativeTo26 = hitArea2.relativeTo;
                                    var cx10: Int;
                                    cx10 = relativeTo26.cx;
                                    var cx11: Float;
                                    cx11 = relativeTo26.cx;
                                    var xr6: Float;
                                    xr6 = relativeTo26.xr;
                                    var var541: Float;
                                    var541 = cx11 + relativeTo26.xr;
                                    var relativeTo27: Entity;
                                    relativeTo27 = hitArea2.relativeTo;
                                    var536 = var541 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var var552: Float;
                                if (hitArea2.relativeTo == null) {
                                    var552 = hitArea2.y;
                                } else {
                                    var relativeTo28: Entity;
                                    relativeTo28 = hitArea2.relativeTo;
                                    if (hitArea2.relativeTo.affects[0].length > 0) {
                                        var relativeTo29: Entity;
                                        relativeTo29 = hitArea2.relativeTo;
                                        var cy18: Int;
                                        cy18 = relativeTo29.cy;
                                        var cy19: Float;
                                        cy19 = relativeTo29.cy;
                                        var yr10: Float;
                                        yr10 = relativeTo29.yr;
                                        var var566: Float;
                                        var566 = cy19 + relativeTo29.yr;
                                        var relativeTo30: Entity;
                                        relativeTo30 = hitArea2.relativeTo;
                                        var552 = var566 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                    } else {
                                        var relativeTo31: Entity;
                                        relativeTo31 = hitArea2.relativeTo;
                                        var cy20: Int;
                                        cy20 = relativeTo31.cy;
                                        var cy21: Float;
                                        cy21 = relativeTo31.cy;
                                        var yr11: Float;
                                        yr11 = relativeTo31.yr;
                                        var var580: Float;
                                        var580 = cy21 + relativeTo31.yr;
                                        var hei6: Float;
                                        hei6 = relativeTo31.hei;
                                        var552 = var580 * 24.0 - relativeTo31.hei * 0.5 + hitArea2.y;
                                    }
                                }
                                var e1Cx9: Int;
                                e1Cx9 = e1.cx;
                                var e1Cx10: Float;
                                e1Cx10 = e1.cx;
                                var e1Xr5: Float;
                                e1Xr5 = e1.xr;
                                var var594: Float;
                                var594 = (e1Cx10 + e1.xr) * 24.0;
                                var e1Cy9: Int;
                                e1Cy9 = e1.cy;
                                var e1Cy10: Float;
                                e1Cy10 = e1.cy;
                                var e1Yr5: Float;
                                e1Yr5 = e1.yr;
                                var var600: Float;
                                var600 = (e1Cy10 + e1.yr) * 24.0;
                                var e1Hei9: Float;
                                e1Hei9 = e1.hei;
                                var var604: Float;
                                var604 = var600 - e1.hei * 0.5;
                                var widPx8: Float;
                                widPx8 = hitArea2.widPx;
                                var var617: Float;
                                var617 = hitArea2.widPx / 24.0 * 24.0 * 0.5;
                                var e1Radius5: Float;
                                e1Radius5 = e1.radius;
                                var var619: Float;
                                var619 = var617 + e1.radius;
                                var widPx9: Float;
                                widPx9 = hitArea2.widPx;
                                var var621: Float;
                                var621 = hitArea2.widPx / 24.0;
                                var e1Radius6: Float;
                                e1Radius6 = e1.radius;
                                var186 = (var536 - var594) * (var536 - var594) + (var552 - var604) * (var552 - var604) <= var619 * (var621 * 24.0 * 0.5 + e1.radius);
                            } else {
                                var var632: Float;
                                if (hitArea2.relativeTo == null) {
                                    var632 = hitArea2.x;
                                } else {
                                    var relativeTo32: Entity;
                                    relativeTo32 = hitArea2.relativeTo;
                                    var cx12: Int;
                                    cx12 = relativeTo32.cx;
                                    var cx13: Float;
                                    cx13 = relativeTo32.cx;
                                    var xr7: Float;
                                    xr7 = relativeTo32.xr;
                                    var var637: Float;
                                    var637 = cx13 + relativeTo32.xr;
                                    var relativeTo33: Entity;
                                    relativeTo33 = hitArea2.relativeTo;
                                    var632 = var637 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                }
                                var e1Cx11: Int;
                                e1Cx11 = e1.cx;
                                var e1Cx12: Float;
                                e1Cx12 = e1.cx;
                                var e1Xr6: Float;
                                e1Xr6 = e1.xr;
                                var var651: Float;
                                var651 = (e1Cx12 + e1.xr) * 24.0;
                                var widPx10: Float;
                                widPx10 = hitArea2.widPx;
                                var var655: Float;
                                var655 = var632 - hitArea2.widPx * 0.5;
                                var e1Radius7: Float;
                                e1Radius7 = e1.radius;
                                var var690: Bool;
                                if (var651 >= var655 - e1.radius * 0.75) {
                                    var var662: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var662 = hitArea2.x;
                                    } else {
                                        var relativeTo34: Entity;
                                        relativeTo34 = hitArea2.relativeTo;
                                        var cx14: Int;
                                        cx14 = relativeTo34.cx;
                                        var cx15: Float;
                                        cx15 = relativeTo34.cx;
                                        var xr8: Float;
                                        xr8 = relativeTo34.xr;
                                        var var667: Float;
                                        var667 = cx15 + relativeTo34.xr;
                                        var relativeTo35: Entity;
                                        relativeTo35 = hitArea2.relativeTo;
                                        var662 = var667 * 24.0 + hitArea2.x * hitArea2.relativeTo.dir;
                                    }
                                    var e1Cx13: Int;
                                    e1Cx13 = e1.cx;
                                    var e1Cx14: Float;
                                    e1Cx14 = e1.cx;
                                    var e1Xr7: Float;
                                    e1Xr7 = e1.xr;
                                    var var679: Float;
                                    var679 = e1Cx14 + e1.xr;
                                    var widPx11: Float;
                                    widPx11 = hitArea2.widPx;
                                    var var685: Float;
                                    var685 = var662 + hitArea2.widPx * 0.5;
                                    var e1Radius8: Float;
                                    e1Radius8 = e1.radius;
                                    var690 = var679 * 24.0 < var685 + e1.radius * 0.75;
                                } else {
                                    var690 = false;
                                }
                                var var748: Bool;
                                if (var690) {
                                    var var693: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var693 = hitArea2.y;
                                    } else {
                                        var relativeTo36: Entity;
                                        relativeTo36 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo37: Entity;
                                            relativeTo37 = hitArea2.relativeTo;
                                            var cy22: Int;
                                            cy22 = relativeTo37.cy;
                                            var cy23: Float;
                                            cy23 = relativeTo37.cy;
                                            var yr12: Float;
                                            yr12 = relativeTo37.yr;
                                            var var707: Float;
                                            var707 = cy23 + relativeTo37.yr;
                                            var relativeTo38: Entity;
                                            relativeTo38 = hitArea2.relativeTo;
                                            var693 = var707 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo39: Entity;
                                            relativeTo39 = hitArea2.relativeTo;
                                            var cy24: Int;
                                            cy24 = relativeTo39.cy;
                                            var cy25: Float;
                                            cy25 = relativeTo39.cy;
                                            var yr13: Float;
                                            yr13 = relativeTo39.yr;
                                            var var721: Float;
                                            var721 = cy25 + relativeTo39.yr;
                                            var hei7: Float;
                                            hei7 = relativeTo39.hei;
                                            var693 = var721 * 24.0 - relativeTo39.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy11: Int;
                                    e1Cy11 = e1.cy;
                                    var e1Cy12: Float;
                                    e1Cy12 = e1.cy;
                                    var e1Yr6: Float;
                                    e1Yr6 = e1.yr;
                                    var var735: Float;
                                    var735 = (e1Cy12 + e1.yr) * 24.0;
                                    var e1Hei10: Float;
                                    e1Hei10 = e1.hei;
                                    var var739: Float;
                                    var739 = var735 - e1.hei * 0.5;
                                    var heiPx4: Float;
                                    heiPx4 = hitArea2.heiPx;
                                    var var743: Float;
                                    var743 = var693 - hitArea2.heiPx * 0.5;
                                    var e1Radius9: Float;
                                    e1Radius9 = e1.radius;
                                    var748 = var739 >= var743 - e1.radius * 0.75;
                                } else {
                                    var748 = false;
                                }
                                if (var748) {
                                    var var751: Float;
                                    if (hitArea2.relativeTo == null) {
                                        var751 = hitArea2.y;
                                    } else {
                                        var relativeTo40: Entity;
                                        relativeTo40 = hitArea2.relativeTo;
                                        if (hitArea2.relativeTo.affects[0].length > 0) {
                                            var relativeTo41: Entity;
                                            relativeTo41 = hitArea2.relativeTo;
                                            var cy26: Int;
                                            cy26 = relativeTo41.cy;
                                            var cy27: Float;
                                            cy27 = relativeTo41.cy;
                                            var yr14: Float;
                                            yr14 = relativeTo41.yr;
                                            var var765: Float;
                                            var765 = cy27 + relativeTo41.yr;
                                            var relativeTo42: Entity;
                                            relativeTo42 = hitArea2.relativeTo;
                                            var751 = var765 * 24.0 - hitArea2.relativeTo.hei * 0.5 + hitArea2.y;
                                        } else {
                                            var relativeTo43: Entity;
                                            relativeTo43 = hitArea2.relativeTo;
                                            var cy28: Int;
                                            cy28 = relativeTo43.cy;
                                            var cy29: Float;
                                            cy29 = relativeTo43.cy;
                                            var yr15: Float;
                                            yr15 = relativeTo43.yr;
                                            var var779: Float;
                                            var779 = cy29 + relativeTo43.yr;
                                            var hei8: Float;
                                            hei8 = relativeTo43.hei;
                                            var751 = var779 * 24.0 - relativeTo43.hei * 0.5 + hitArea2.y;
                                        }
                                    }
                                    var e1Cy13: Int;
                                    e1Cy13 = e1.cy;
                                    var e1Cy14: Float;
                                    e1Cy14 = e1.cy;
                                    var e1Yr7: Float;
                                    e1Yr7 = e1.yr;
                                    var var793: Float;
                                    var793 = (e1Cy14 + e1.yr) * 24.0;
                                    var e1Hei11: Float;
                                    e1Hei11 = e1.hei;
                                    var var797: Float;
                                    var797 = var793 - e1.hei * 0.5;
                                    var heiPx5: Float;
                                    heiPx5 = hitArea2.heiPx;
                                    var var801: Float;
                                    var801 = var751 + hitArea2.heiPx * 0.5;
                                    var e1Radius10: Float;
                                    e1Radius10 = e1.radius;
                                    var186 = var797 < var801 + e1.radius * 0.75;
                                } else {
                                    var186 = false;
                                }
                            }
                        }
                    } else {
                        var186 = false;
                    }
                } else {
                    var186 = false;
                }
                var var847: Bool;
                if (var186 && !e1.cd.fastCheck.exists(1478492160)) {
                    var owner5: en.Hero;
                    owner5 = this.owner;
                    var is2: Bool;
                    is2 = Std.is(e1, en.inter.Door);
                    var var833: Bool;
                    if (!is2 && !Std.is(e1, en.active.EtheralDoorSocle)) {
                        var833 = false;
                    } else {
                        var var67: LevelMap;
                        if (owner5._level == null) {
                            var67 = null;
                        } else {
                            var67 = owner5._level.map;
                        }
                        var e1Cx15: Int;
                        e1Cx15 = e1.cx;
                        var e1Cy15: Int;
                        e1Cy15 = e1.cy;
                        if (e1Cx15 >= 0 && e1Cx15 < var67.wid && e1Cy15 >= 0 && e1Cy15 < var67.hei) {
                            var wid2: Int;
                            wid2 = var67.wid;
                            var833 = var67.collisions[e1Cx15 + e1Cy15 * var67.wid] & 1 != 0;
                        } else {
                            var833 = true;
                        }
                    }
                    if (var833) {
                        var e1Cx16: Int;
                        e1Cx16 = e1.cx;
                        var var836: Int;
                        var836 = e1.cx - 1;
                        var e1Cy16: Int;
                        e1Cy16 = e1.cy;
                        var847 = owner5.sightCheckCase(var836, e1.cy, false, null) || owner5.sightCheckCase(e1.cx + 1, e1.cy, false, null);
                    } else {
                        var cx16: Int;
                        cx16 = owner5.cx;
                        var cx17: Float;
                        cx17 = owner5.cx;
                        var xr9: Float;
                        xr9 = owner5.xr;
                        var var856: Int;
                        var856 = Std.int((cx17 + owner5.xr) * 24.0 / 24.0);
                        var cy30: Int;
                        cy30 = owner5.cy;
                        var cy31: Float;
                        cy31 = owner5.cy;
                        var yr16: Float;
                        yr16 = owner5.yr;
                        var var862: Float;
                        var862 = (cy31 + owner5.yr) * 24.0;
                        var hei9: Float;
                        hei9 = owner5.hei;
                        var var869: Int;
                        var869 = Std.int((var862 - owner5.hei * 0.5) / 24.0);
                        var e1Cx17: Int;
                        e1Cx17 = e1.cx;
                        var e1Cx18: Float;
                        e1Cx18 = e1.cx;
                        var e1Xr8: Float;
                        e1Xr8 = e1.xr;
                        var var878: Int;
                        var878 = Std.int((e1Cx18 + e1.xr) * 24.0 / 24.0);
                        var e1Cy17: Int;
                        e1Cy17 = e1.cy;
                        var e1Cy18: Float;
                        e1Cy18 = e1.cy;
                        var e1Yr8: Float;
                        e1Yr8 = e1.yr;
                        var var884: Float;
                        var884 = (e1Cy18 + e1.yr) * 24.0;
                        var e1Hei12: Float;
                        e1Hei12 = e1.hei;
                        var var891: Int;
                        var891 = Std.int((var884 - e1.hei * 0.5) / 24.0);
                        if (null != null) {
                            var var892: Int;
                            var892 = var856;
                            var var76: Int;
                            var76 = var869;
                            var var77: Int;
                            var77 = var878;
                            var var78: Int;
                            var78 = var891;
                            var var894: LevelMap;
                            if (owner5._level == null) {
                                var894 = null;
                            } else {
                                var894 = owner5._level.map;
                            }
                            var var70: LevelMap;
                            var var932: Array<Int>;
                            var var933: Int;
                            var var935: Int;
                            var var937: Int;
                            var var84: Bool;
                            if (var856 >= 0 && var856 < var894.wid && var869 >= 0 && var869 < var894.hei) {
                                var var913: Bool;
                                if (var856 >= 0 && var856 < var894.wid && var869 >= 0 && var869 < var894.hei) {
                                    var wid3: Int;
                                    wid3 = var894.wid;
                                    var913 = var894.collisions[var856 + var869 * var894.wid] & 1 != 0;
                                } else {
                                    var913 = true;
                                }
                                if (var913) {
                                    var wid5: Int;
                                    wid5 = var894.wid;
                                    if (var894.collisions[var856 + var869 * var894.wid] & 4 == 0) {
                                        if (false) {
                                            if (owner5._level == null) {
                                                var70 = null;
                                            } else {
                                                var70 = owner5._level.map;
                                            }
                                            if (var856 >= 0 && var856 < var70.wid && var869 >= 0 && var869 < var70.hei) {
                                                var932 = var70.collisions;
                                                var933 = var70.wid;
                                                var935 = var856 + var869 * var933;
                                                var937 = var932[var935];
                                                if (var937 & 8 != 0) {
                                                    if (var856 < 0 || var856 >= var70.wid || var869 + 1 < 0 || var869 + 1 >= var70.hei || var70.collisions[var856 + (var869 + 1) * var70.wid] & 1 != 0) {
                                                        var84 = var856 >= 0 && var856 < var70.wid && var869 - 1 >= 0 && var869 - 1 < var70.hei && var70.collisions[var856 + (var869 - 1) * var70.wid] & 512 != 0;
                                                    } else {
                                                        var84 = true;
                                                    }
                                                } else {
                                                    var84 = false;
                                                }
                                            } else {
                                                var84 = false;
                                            }
                                        } else {
                                            var84 = false;
                                        }
                                    } else {
                                        var84 = true;
                                    }
                                } else {
                                    var84 = true;
                                }
                            } else {
                                if (false) {
                                    if (owner5._level == null) {
                                        var70 = null;
                                    } else {
                                        var70 = owner5._level.map;
                                    }
                                    if (var856 >= 0 && var856 < var70.wid && var869 >= 0 && var869 < var70.hei) {
                                        var932 = var70.collisions;
                                        var933 = var70.wid;
                                        var935 = var856 + var869 * var933;
                                        var937 = var932[var935];
                                        if (var937 & 8 != 0) {
                                            if (var856 < 0 || var856 >= var70.wid || var869 + 1 < 0 || var869 + 1 >= var70.hei || var70.collisions[var856 + (var869 + 1) * var70.wid] & 1 != 0) {
                                                var84 = var856 >= 0 && var856 < var70.wid && var869 - 1 >= 0 && var869 - 1 < var70.hei && var70.collisions[var856 + (var869 - 1) * var70.wid] & 512 != 0;
                                            } else {
                                                var84 = true;
                                            }
                                        } else {
                                            var84 = false;
                                        }
                                    } else {
                                        var84 = false;
                                    }
                                } else {
                                    var84 = false;
                                }
                            }
                            var var86: Bool;
                            if (!var84) {
                                var var980: LevelMap;
                                if (owner5._level == null) {
                                    var980 = null;
                                } else {
                                    var980 = owner5._level.map;
                                }
                                var var982: Int;
                                var982 = cast(null, Int);
                                var wid6: Int;
                                wid6 = var980.wid;
                                var var985: Int;
                                var985 = var856 + var869 * var980.wid;
                                if (var985 >= var980.fastSpots.length) {
                                    var86 = false;
                                } else {
                                    var fastSpots2: Array<SpotFlags>;
                                    fastSpots2 = cast var980.fastSpots;
                                    var var87: SpotFlags;
                                    var87 = var980.fastSpots[var985];
                                    if (var87 != null) {
                                        var var993: Int;
                                        if (var982 > 31) {
                                            var993 = var87.high;
                                        } else {
                                            var993 = var87.low;
                                        }
                                        var86 = var993 & 1 << var982 != 0;
                                    } else {
                                        var86 = false;
                                    }
                                }
                            } else {
                                var86 = true;
                            }
                            var var1109: Bool;
                            if (var86) {
                                var var999: LevelMap;
                                if (owner5._level == null) {
                                    var999 = null;
                                } else {
                                    var999 = owner5._level.map;
                                }
                                var var82: LevelMap;
                                var var1040: Array<Int>;
                                var var1041: Int;
                                var var1043: Int;
                                var var1045: Int;
                                var var88: Bool;
                                if (var878 >= 0 && var878 < var999.wid && var891 >= 0 && var891 < var999.hei) {
                                    var var1021: Bool;
                                    if (var878 >= 0 && var878 < var999.wid && var891 >= 0 && var891 < var999.hei) {
                                        var wid7: Int;
                                        wid7 = var999.wid;
                                        var1021 = var999.collisions[var878 + var891 * var999.wid] & 1 != 0;
                                    } else {
                                        var1021 = true;
                                    }
                                    if (var1021) {
                                        var wid8: Int;
                                        wid8 = var999.wid;
                                        if (var999.collisions[var878 + var891 * var999.wid] & 4 == 0) {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var82 = null;
                                                } else {
                                                    var82 = owner5._level.map;
                                                }
                                                if (var878 >= 0 && var878 < var82.wid && var891 >= 0 && var891 < var82.hei) {
                                                    var1040 = var82.collisions;
                                                    var1041 = var82.wid;
                                                    var1043 = var878 + var891 * var1041;
                                                    var1045 = var1040[var1043];
                                                    if (var1045 & 8 != 0) {
                                                        if (var878 < 0 || var878 >= var82.wid || var891 + 1 < 0 || var891 + 1 >= var82.hei || var82.collisions[var878 + (var891 + 1) * var82.wid] & 1 != 0) {
                                                            var88 = var878 >= 0 && var878 < var82.wid && var891 - 1 >= 0 && var891 - 1 < var82.hei && var82.collisions[var878 + (var891 - 1) * var82.wid] & 512 != 0;
                                                        } else {
                                                            var88 = true;
                                                        }
                                                    } else {
                                                        var88 = false;
                                                    }
                                                } else {
                                                    var88 = false;
                                                }
                                            } else {
                                                var88 = false;
                                            }
                                        } else {
                                            var88 = true;
                                        }
                                    } else {
                                        var88 = true;
                                    }
                                } else {
                                    if (false) {
                                        if (owner5._level == null) {
                                            var82 = null;
                                        } else {
                                            var82 = owner5._level.map;
                                        }
                                        if (var878 >= 0 && var878 < var82.wid && var891 >= 0 && var891 < var82.hei) {
                                            var1040 = var82.collisions;
                                            var1041 = var82.wid;
                                            var1043 = var878 + var891 * var1041;
                                            var1045 = var1040[var1043];
                                            if (var1045 & 8 != 0) {
                                                if (var878 < 0 || var878 >= var82.wid || var891 + 1 < 0 || var891 + 1 >= var82.hei || var82.collisions[var878 + (var891 + 1) * var82.wid] & 1 != 0) {
                                                    var88 = var878 >= 0 && var878 < var82.wid && var891 - 1 >= 0 && var891 - 1 < var82.hei && var82.collisions[var878 + (var891 - 1) * var82.wid] & 512 != 0;
                                                } else {
                                                    var88 = true;
                                                }
                                            } else {
                                                var88 = false;
                                            }
                                        } else {
                                            var88 = false;
                                        }
                                    } else {
                                        var88 = false;
                                    }
                                }
                                var var89: Bool;
                                if (!var88) {
                                    var var1090: LevelMap;
                                    if (owner5._level == null) {
                                        var1090 = null;
                                    } else {
                                        var1090 = owner5._level.map;
                                    }
                                    var var1092: Int;
                                    var1092 = cast(null, Int);
                                    var wid9: Int;
                                    wid9 = var1090.wid;
                                    var var1095: Int;
                                    var1095 = var878 + var891 * var1090.wid;
                                    if (var1095 >= var1090.fastSpots.length) {
                                        var89 = false;
                                    } else {
                                        var fastSpots3: Array<SpotFlags>;
                                        fastSpots3 = cast var1090.fastSpots;
                                        var var1100: SpotFlags;
                                        var1100 = var1090.fastSpots[var1095];
                                        if (var1100 != null) {
                                            var var1104: Int;
                                            if (var1092 > 31) {
                                                var1104 = var1100.high;
                                            } else {
                                                var1104 = var1100.low;
                                            }
                                            var89 = var1104 & 1 << var1092 != 0;
                                        } else {
                                            var89 = false;
                                        }
                                    }
                                } else {
                                    var89 = true;
                                }
                                var1109 = !var89;
                            } else {
                                var1109 = true;
                            }
                            if (var1109) {
                                var847 = false;
                            } else {
                                var var1112: Int;
                                var1112 = var891 - var869;
                                var var1113: Int;
                                var1113 = var878 - var856;
                                var var1115: Int;
                                var1115 = (var1112 < 0 ? -var1112 : var1112);
                                var var1117: Int;
                                var1117 = (var1113 < 0 ? -var1113 : var1113);
                                var var1118: Bool;
                                var1118 = var1115 > var1117;
                                if (var1115 > var1117) {
                                    var892 = var869;
                                    var76 = var856;
                                    var77 = var891;
                                    var78 = var878;
                                }
                                if (var77 < var892) {
                                    var var1119: Int;
                                    var1119 = var892;
                                    var892 = var77;
                                    var77 = var1119;
                                    var var1120: Int;
                                    var1120 = var76;
                                    var76 = var78;
                                    var78 = var1120;
                                }
                                var var1121: Int;
                                var1121 = var77 - var892;
                                var var1122: Int;
                                var1122 = var78 - var76;
                                var var1124: Int;
                                var1124 = Math.floor((var78 - var76 < 0 ? -var1122 : var1122));
                                var var1128: Int;
                                var1128 = Math.floor(var1121 / 2.0);
                                var var93: Int;
                                var93 = var76;
                                var var94: Int;
                                var94 = (var76 < var78 ? 1 : -1);
                                var var1129: Bool;
                                var1129 = true;
                                if (var1118) {
                                    var var96: Int;
                                    var96 = var77 + 1;
                                    for (var1130 in var892...var96) {
                                        var var1132: LevelMap;
                                        if (owner5._level == null) {
                                            var1132 = null;
                                        } else {
                                            var1132 = owner5._level.map;
                                        }
                                        var var1165: LevelMap;
                                        var var1171: Array<Int>;
                                        var var1172: Int;
                                        var var1174: Int;
                                        var var1176: Int;
                                        var var102: Bool;
                                        if (var93 >= 0 && var93 < var1132.wid && var1130 >= 0 && var1130 < var1132.hei) {
                                            var var1151: Bool;
                                            if (var93 >= 0 && var93 < var1132.wid && var1130 >= 0 && var1130 < var1132.hei) {
                                                var wid4: Int;
                                                wid4 = var1132.wid;
                                                var1151 = var1132.collisions[var93 + var1130 * var1132.wid] & 1 != 0;
                                            } else {
                                                var1151 = true;
                                            }
                                            if (var1151) {
                                                var wid10: Int;
                                                wid10 = var1132.wid;
                                                if (var1132.collisions[var93 + var1130 * var1132.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner5._level == null) {
                                                            var1165 = null;
                                                        } else {
                                                            var1165 = owner5._level.map;
                                                        }
                                                        if (var93 >= 0 && var93 < var1165.wid && var1130 >= 0 && var1130 < var1165.hei) {
                                                            var1171 = var1165.collisions;
                                                            var1172 = var1165.wid;
                                                            var1174 = var93 + var1130 * var1172;
                                                            var1176 = var1171[var1174];
                                                            if (var1176 & 8 != 0) {
                                                                if (var93 < 0 || var93 >= var1165.wid || var1130 + 1 < 0 || var1130 + 1 >= var1165.hei || var1165.collisions[var93 + (var1130 + 1) * var1165.wid] & 1 != 0) {
                                                                    var102 = var93 >= 0 && var93 < var1165.wid && var1130 - 1 >= 0 && var1130 - 1 < var1165.hei && var1165.collisions[var93 + (var1130 - 1) * var1165.wid] & 512 != 0;
                                                                } else {
                                                                    var102 = true;
                                                                }
                                                            } else {
                                                                var102 = false;
                                                            }
                                                        } else {
                                                            var102 = false;
                                                        }
                                                    } else {
                                                        var102 = false;
                                                    }
                                                } else {
                                                    var102 = true;
                                                }
                                            } else {
                                                var102 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var1165 = null;
                                                } else {
                                                    var1165 = owner5._level.map;
                                                }
                                                if (var93 >= 0 && var93 < var1165.wid && var1130 >= 0 && var1130 < var1165.hei) {
                                                    var1171 = var1165.collisions;
                                                    var1172 = var1165.wid;
                                                    var1174 = var93 + var1130 * var1172;
                                                    var1176 = var1171[var1174];
                                                    if (var1176 & 8 != 0) {
                                                        if (var93 < 0 || var93 >= var1165.wid || var1130 + 1 < 0 || var1130 + 1 >= var1165.hei || var1165.collisions[var93 + (var1130 + 1) * var1165.wid] & 1 != 0) {
                                                            var102 = var93 >= 0 && var93 < var1165.wid && var1130 - 1 >= 0 && var1130 - 1 < var1165.hei && var1165.collisions[var93 + (var1130 - 1) * var1165.wid] & 512 != 0;
                                                        } else {
                                                            var102 = true;
                                                        }
                                                    } else {
                                                        var102 = false;
                                                    }
                                                } else {
                                                    var102 = false;
                                                }
                                            } else {
                                                var102 = false;
                                            }
                                        }
                                        var var104: Bool;
                                        if (!var102) {
                                            var var1219: LevelMap;
                                            if (owner5._level == null) {
                                                var1219 = null;
                                            } else {
                                                var1219 = owner5._level.map;
                                            }
                                            var var1221: Int;
                                            var1221 = cast(null, Int);
                                            var wid11: Int;
                                            wid11 = var1219.wid;
                                            var var1224: Int;
                                            var1224 = var93 + var1130 * var1219.wid;
                                            if (var1224 >= var1219.fastSpots.length) {
                                                var104 = false;
                                            } else {
                                                var fastSpots4: Array<SpotFlags>;
                                                fastSpots4 = cast var1219.fastSpots;
                                                var var1229: SpotFlags;
                                                var1229 = var1219.fastSpots[var1224];
                                                if (var1229 != null) {
                                                    var var1233: Int;
                                                    if (var1221 > 31) {
                                                        var1233 = var1229.high;
                                                    } else {
                                                        var1233 = var1229.low;
                                                    }
                                                    var104 = var1233 & 1 << var1221 != 0;
                                                } else {
                                                    var104 = false;
                                                }
                                            }
                                        } else {
                                            var104 = true;
                                        }
                                        if (!var104) {
                                            var1129 = false;
                                            break;
                                        }
                                        var var1239: Int;
                                        var1239 = var1128 - var1124;
                                        var1128 = var1239;
                                        if (var1239 < 0) {
                                            var93 += var94;
                                            var1128 += var1121;
                                        }
                                    }
                                } else {
                                    var var1245: Int;
                                    var1245 = var77 + 1;
                                    for (var1246 in var892...var1245) {
                                        var var1248: LevelMap;
                                        if (owner5._level == null) {
                                            var1248 = null;
                                        } else {
                                            var1248 = owner5._level.map;
                                        }
                                        var var1284: LevelMap;
                                        var var1290: Array<Int>;
                                        var var1291: Int;
                                        var var1293: Int;
                                        var var1295: Int;
                                        var var1339: Bool;
                                        if (var1246 >= 0 && var1246 < var1248.wid && var93 >= 0 && var93 < var1248.hei) {
                                            var var1270: Bool;
                                            if (var1246 >= 0 && var1246 < var1248.wid && var93 >= 0 && var93 < var1248.hei) {
                                                var wid12: Int;
                                                wid12 = var1248.wid;
                                                var1270 = var1248.collisions[var1246 + var93 * var1248.wid] & 1 != 0;
                                            } else {
                                                var1270 = true;
                                            }
                                            if (var1270) {
                                                var wid13: Int;
                                                wid13 = var1248.wid;
                                                if (var1248.collisions[var1246 + var93 * var1248.wid] & 4 == 0) {
                                                    if (false) {
                                                        if (owner5._level == null) {
                                                            var1284 = null;
                                                        } else {
                                                            var1284 = owner5._level.map;
                                                        }
                                                        if (var1246 >= 0 && var1246 < var1284.wid && var93 >= 0 && var93 < var1284.hei) {
                                                            var1290 = var1284.collisions;
                                                            var1291 = var1284.wid;
                                                            var1293 = var1246 + var93 * var1291;
                                                            var1295 = var1290[var1293];
                                                            if (var1295 & 8 != 0) {
                                                                if (var1246 < 0 || var1246 >= var1284.wid || var93 + 1 < 0 || var93 + 1 >= var1284.hei || var1284.collisions[var1246 + (var93 + 1) * var1284.wid] & 1 != 0) {
                                                                    var1339 = var1246 >= 0 && var1246 < var1284.wid && var93 - 1 >= 0 && var93 - 1 < var1284.hei && var1284.collisions[var1246 + (var93 - 1) * var1284.wid] & 512 != 0;
                                                                } else {
                                                                    var1339 = true;
                                                                }
                                                            } else {
                                                                var1339 = false;
                                                            }
                                                        } else {
                                                            var1339 = false;
                                                        }
                                                    } else {
                                                        var1339 = false;
                                                    }
                                                } else {
                                                    var1339 = true;
                                                }
                                            } else {
                                                var1339 = true;
                                            }
                                        } else {
                                            if (false) {
                                                if (owner5._level == null) {
                                                    var1284 = null;
                                                } else {
                                                    var1284 = owner5._level.map;
                                                }
                                                if (var1246 >= 0 && var1246 < var1284.wid && var93 >= 0 && var93 < var1284.hei) {
                                                    var1290 = var1284.collisions;
                                                    var1291 = var1284.wid;
                                                    var1293 = var1246 + var93 * var1291;
                                                    var1295 = var1290[var1293];
                                                    if (var1295 & 8 != 0) {
                                                        if (var1246 < 0 || var1246 >= var1284.wid || var93 + 1 < 0 || var93 + 1 >= var1284.hei || var1284.collisions[var1246 + (var93 + 1) * var1284.wid] & 1 != 0) {
                                                            var1339 = var1246 >= 0 && var1246 < var1284.wid && var93 - 1 >= 0 && var93 - 1 < var1284.hei && var1284.collisions[var1246 + (var93 - 1) * var1284.wid] & 512 != 0;
                                                        } else {
                                                            var1339 = true;
                                                        }
                                                    } else {
                                                        var1339 = false;
                                                    }
                                                } else {
                                                    var1339 = false;
                                                }
                                            } else {
                                                var1339 = false;
                                            }
                                        }
                                        var var1349: Bool;
                                        if (!var1339) {
                                            var var1341: LevelMap;
                                            if (owner5._level == null) {
                                                var1341 = null;
                                            } else {
                                                var1341 = owner5._level.map;
                                            }
                                            var var1343: Int;
                                            var1343 = cast(null, Int);
                                            var wid14: Int;
                                            wid14 = var1341.wid;
                                            var var1346: Int;
                                            var1346 = var1246 + var93 * var1341.wid;
                                            if (var1346 >= var1341.fastSpots.length) {
                                                var1349 = false;
                                            } else {
                                                var fastSpots5: Array<SpotFlags>;
                                                fastSpots5 = cast var1341.fastSpots;
                                                var var1352: SpotFlags;
                                                var1352 = var1341.fastSpots[var1346];
                                                if (var1352 != null) {
                                                    var var1356: Int;
                                                    if (var1343 > 31) {
                                                        var1356 = var1352.high;
                                                    } else {
                                                        var1356 = var1352.low;
                                                    }
                                                    var1349 = var1356 & 1 << var1343 != 0;
                                                } else {
                                                    var1349 = false;
                                                }
                                            }
                                        } else {
                                            var1349 = true;
                                        }
                                        if (!var1349) {
                                            var1129 = false;
                                            break;
                                        }
                                        var var1362: Int;
                                        var1362 = var1128 - var1124;
                                        var1128 = var1362;
                                        if (var1362 < 0) {
                                            var93 += var94;
                                            var1128 += var1121;
                                        }
                                    }
                                }
                                var847 = var1129;
                            }
                        } else {
                            var var1366: Int;
                            var1366 = var856;
                            var var1367: Int;
                            var1367 = var869;
                            var var1368: Int;
                            var1368 = var878;
                            var var1369: Int;
                            var1369 = var891;
                            var var105: ((Int, Int) -> Bool);
                            if (false) {
                                var105 = owner5.isPositionEmptyWithoutOneWay;
                            } else {
                                var105 = owner5.isPositionEmpty;
                            }
                            if (var105(var856, var869) && var105(var878, var891)) {
                                var var1373: Int;
                                var1373 = var891 - var869;
                                var var1374: Int;
                                var1374 = var878 - var856;
                                var var1376: Int;
                                var1376 = (var1373 < 0 ? -var1373 : var1373);
                                var var1378: Int;
                                var1378 = (var1374 < 0 ? -var1374 : var1374);
                                var var1379: Bool;
                                var1379 = var1376 > var1378;
                                if (var1376 > var1378) {
                                    var1366 = var869;
                                    var1367 = var856;
                                    var1368 = var891;
                                    var1369 = var878;
                                }
                                if (var1368 < var1366) {
                                    var var1380: Int;
                                    var1380 = var1366;
                                    var1366 = var1368;
                                    var1368 = var1380;
                                    var var1381: Int;
                                    var1381 = var1367;
                                    var1367 = var1369;
                                    var1369 = var1381;
                                }
                                var var1382: Int;
                                var1382 = var1368 - var1366;
                                var var1383: Int;
                                var1383 = var1369 - var1367;
                                var var1387: Int;
                                var1387 = Math.floor((var1369 - var1367 < 0 ? -var1383 : var1383));
                                var var1391: Int;
                                var1391 = Math.floor(var1382 / 2.0);
                                var var1392: Int;
                                var1392 = var1367;
                                var var1393: Int;
                                var1393 = (var1367 < var1369 ? 1 : -1);
                                var var1394: Bool;
                                var1394 = true;
                                if (var1379) {
                                    var var1397: Int;
                                    var1397 = var1368 + 1;
                                    for (var1398 in var1366...var1397) {
                                        var var1399: Bool;
                                        var1399 = var105(var1392, var1398);
                                        if (!var1399) {
                                            var1394 = false;
                                            break;
                                        }
                                        var var1401: Int;
                                        var1401 = var1391 - var1387;
                                        var1391 = var1401;
                                        if (var1401 < 0) {
                                            var1392 += var1393;
                                            var1391 += var1382;
                                        }
                                    }
                                } else {
                                    var var1407: Int;
                                    var1407 = var1368 + 1;
                                    for (var1408 in var1366...var1407) {
                                        var var1409: Bool;
                                        var1409 = var105(var1408, var1392);
                                        if (!var1409) {
                                            var1394 = false;
                                            break;
                                        }
                                        var var1411: Int;
                                        var1411 = var1391 - var1387;
                                        var1391 = var1411;
                                        if (var1411 < 0) {
                                            var1392 += var1393;
                                            var1391 += var1382;
                                        }
                                    }
                                }
                                var847 = var1394;
                            } else {
                                var847 = false;
                            }
                        }
                    }
                } else {
                    var847 = false;
                }
                if (var847) {
                    lastHit = e1;
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroWeapon(this, null);
                    var infProps: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    infProps = inf.props;
                    var propsDps: Dynamic;
                    propsDps = inf.props.dps;
                    var var1420: Float;
                    if (propsDps == null) {
                        var1420 = 0.0;
                    } else {
                        var typeof2: Type.ValueType;
                        typeof2 = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var1420 = cast(propsDps, Float);
                            case TBool:
                                var1420 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var112):
                                if (var112 != hl.types.ArrayBase) {
                                    if (var112 != String) {
                                        var1420 = 0.0;
                                    } else {
                                        var var1540: String;
                                        if (propsDps == null) {
                                            var1540 = null;
                                        } else {
                                            var1540 = Std.string(propsDps);
                                        }
                                        var1420 = cast(Std.parseInt("0x" + var1540.substr(1, 999)), Int);
                                    }
                                } else {
                                    var var115: Array<Float>;
                                    var115 = propsDps;
                                    if (var115.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var var1439: Float;
                                            var1439 = var115[0];
                                            var var1448: Float;
                                            if (null == null) {
                                                var1448 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var seed2: Float;
                                                seed2 = null.seed;
                                                var var1453: Float;
                                                var1453 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1453;
                                                var1448 = 0.9 + ((Std.int(var1453) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var var1466: Float;
                                            var1466 = var1439 * var1448;
                                            var typeof3: Type.ValueType;
                                            typeof3 = Type.typeof(var115[0]);
                                            var var117: Type.ValueType;
                                            var117 = Type.ValueType.TInt;
                                            var var1479: Float;
                                            if (typeof3 == var117) {
                                                var1479 = Std.int((var1466 > 0.0 ? var1466 + 0.5 : (var1466 < 0.0 ? var1466 - 0.5 : 0.0)));
                                            } else {
                                                var1479 = var1466;
                                            }
                                            var1420 = var1479;
                                        } else {
                                            var1420 = var115[0];
                                        }
                                    } else {
                                        if (false) {
                                            var1420 = (var115[0] + var115[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var var1497: Float;
                                                var1497 = var115[0];
                                                var1420 = var1497 + Math.random() * (var115[1] - var1497);
                                            } else {
                                                var var1513: Float;
                                                var1513 = var115[0];
                                                var seed3: Float;
                                                seed3 = null.seed;
                                                var var1521: Float;
                                                var1521 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var1521;
                                                var1420 = var1513 + ((Std.int(var1521) & 1073741823) : Int) % 10007 / 10007.0 * (var115[1] - var1513);
                                            }
                                        }
                                    }
                                }
                            default:
                                var1420 = 0.0;
                        }
                    }
                    var infProps2: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    infProps2 = inf.props;
                    a.overrideBaseDamage(var1420 * cast(inf.props.tick, Float));
                    a.removeTag(1);
                    a.addTag(14);
                    a.addTag(12);
                    var var118: DamageType;
                    var118 = DamageType.Electricity;
                    a.dmgType = var118;
                    var curSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                    curSkillInf = super.get_curSkillInf();
                    var breachBonus2: Float;
                    breachBonus2 = curSkillInf.breachBonus;
                    a.breachBonus = curSkillInf.breachBonus;
                    tool.atk.AttackUtils.hit(a, lastHit);
                    var lastHitCd2: tool.Cooldown;
                    lastHitCd2 = lastHit.cd;
                    var infProps3: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                    infProps3 = inf.props;
                    var propsTick: Float;
                    propsTick = cast(inf.props.tick, Float);
                    var lastHitCd: tool.Cooldown;
                    lastHitCd = lastHit.cd;
                    var var1567: Float;
                    var1567 = Math.ffloor(propsTick * lastHit.cd.baseFps * 1000.0);
                    var var1569: Float;
                    var1569 = var1567 / 1000.0;
                    var fastCheck2: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                    fastCheck2 = lastHitCd2.fastCheck;
                    var get3: Dynamic;
                    get3 = lastHitCd2.fastCheck.get(1478492160);
                    var var1573: tool.Cooldown.CdInst;
                    var1573 = get3;
                    if (var1573 != null && var1569 < var1573.frames && false) {
                        continue;
                    }
                    if (var1569 <= 0.0 && var1573 != null) {
                        if (var1573 != null) {
                            var cdList2: Array<tool.Cooldown.CdInst>;
                            cdList2 = cast lastHitCd2.cdList;
                            lastHitCd2.cdList.remove(var1573);
                            var1573.frames = 0.0;
                            lastHitCd2.fastCheck.remove(var1573.k);
                        }
                    } else {
                        if (var1573 != null) {
                            var1573.frames = var1569;
                        } else {
                            var cdInst2: tool.Cooldown.CdInst;
                            cdInst2 = new tool.Cooldown.CdInst(1478492160, var1569);
                            var fastCheck3: haxe.ds.IntMap<tool.Cooldown.CdInst>;
                            fastCheck3 = lastHitCd2.fastCheck;
                            lastHitCd2.fastCheck.set(1478492160, cdInst2);
                            lastHitCd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
            var dist: Float = 1.0;
            while (true) {
                var infProps4: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; };
                infProps4 = inf.props;
                var var1624: Bool;
                if (dist < cast(inf.props.width, Float)) {
                    var owner6: en.Hero;
                    owner6 = this.owner;
                    var map2: LevelMap;
                    map2 = this.owner._level.map;
                    var owner7: en.Hero;
                    owner7 = this.owner;
                    var ownerCx: Int;
                    ownerCx = this.owner.cx;
                    var owner8: en.Hero;
                    owner8 = this.owner;
                    var var1602: Int;
                    var1602 = ownerCx + this.owner.dir * Std.int(dist);
                    var owner9: en.Hero;
                    owner9 = this.owner;
                    var var1606: Int;
                    var1606 = this.owner.cy - 1;
                    var var1623: Bool;
                    if (var1602 >= 0 && var1602 < map2.wid && var1606 >= 0 && var1606 < map2.hei) {
                        var wid15: Int;
                        wid15 = map2.wid;
                        var1623 = map2.collisions[var1602 + var1606 * map2.wid] & 1 != 0;
                    } else {
                        var1623 = true;
                    }
                    var1624 = !var1623;
                } else {
                    var1624 = false;
                }
                if (!var1624) {
                    break;
                }
                dist += 1.0;
            }
            if ((this.hitIdx : Int) % 2 == 0) {
                dist -= 0.5 + Math.random();
            }
            dist = (dist > 1.0 ? dist : 1.0);
            var var1637: pr.Level = this.owner._level;
            var owner10: en.Hero = this.owner;
            var var1642: Float = owner10.cx + owner10.xr;
            var owner11: en.Hero = this.owner;
            var var1655: Float = (owner11.cy + owner11.yr) * 24.0 - owner11.hei * 0.5;
            var owner2: en.Hero = this.owner;
            var var1659: Float = owner2.cx + owner2.xr;
            var ownerDir: Int = this.owner.dir;
            var var1667: Float = 10.0 + Math.random() * 10.0;
            var owner12: en.Hero = this.owner;
            var1637.addTickLineAreaAffectS(var1642 * 24.0, var1655, var1659 * 24.0 + ownerDir * (24.0 * dist - var1667), (owner12.cy + owner12.yr) * 24.0 - owner12.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1), 93, cast(inf.props.aoeDuration, Float), cast(inf.props.dotDps, Float));
            if (lastHit == null) {
                var fx2: Fx;
                fx2 = this.owner._level.fx;
                var owner13: en.Hero;
                owner13 = this.owner;
                var var1705: Float;
                var1705 = owner13.cx + owner13.xr;
                var ownerDir2: Int;
                ownerDir2 = this.owner.dir;
                var var1713: Float;
                var1713 = 13.0 + Math.random() * 2.0;
                var owner14: en.Hero;
                owner14 = this.owner;
                var var1724: Float;
                var1724 = (owner14.cy + owner14.yr) * 24.0 - owner14.hei * 0.5;
                var var1727: Float;
                if (pr.Game.ME == null) {
                    var1727 = 0.0;
                } else {
                    var1727 = pr.Game.ME.ftime;
                }
                var var1737: Float;
                var1737 = var1724 + Math.cos(var1727 * cast(inf.props.speed, Float)) * 6.0;
                var var1749: Float;
                var1749 = var1737 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var owner3: en.Hero;
                owner3 = this.owner;
                var var1753: Float;
                var1753 = owner3.cx + owner3.xr;
                var ownerDir3: Int;
                ownerDir3 = this.owner.dir;
                var var1760: Float;
                var1760 = 10.0 + Math.random() * 25.0;
                var owner15: en.Hero;
                owner15 = this.owner;
                var var1782: Float;
                var1782 = (owner15.cy + owner15.yr) * 24.0 - owner15.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                var var1787: Bool;
                if (this.owner != null) {
                    var owner16: en.Hero;
                    owner16 = this.owner;
                    var1787 = owner16.life > 0 && !owner16.destroyed;
                } else {
                    var1787 = false;
                }
                var var1793: Int;
                var1793 = (var1787 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
                var var1799: Bool;
                if (this.owner != null) {
                    var owner17: en.Hero;
                    owner17 = this.owner;
                    var1799 = owner17.life > 0 && !owner17.destroyed;
                } else {
                    var1799 = false;
                }
                fx2.shieldLightningBolt(var1705 * 24.0 + ownerDir2 * var1713, var1749, var1753 * 24.0 + ownerDir3 * (24.0 * dist - var1760), var1782, 0.0, var1793, (var1799 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), false);
            } else {
                var fx3: Fx;
                fx3 = this.owner._level.fx;
                var owner18: en.Hero;
                owner18 = this.owner;
                var var1821: Float;
                var1821 = owner18.cx + owner18.xr;
                var ownerDir4: Int;
                ownerDir4 = this.owner.dir;
                var var1830: Float;
                var1830 = 13.0 + Math.random() * 2.0;
                var owner19: en.Hero;
                owner19 = this.owner;
                var var1841: Float;
                var1841 = (owner19.cy + owner19.yr) * 24.0 - owner19.hei * 0.5;
                var var1844: Float;
                if (pr.Game.ME == null) {
                    var1844 = 0.0;
                } else {
                    var1844 = pr.Game.ME.ftime;
                }
                var var1854: Float;
                var1854 = var1841 + Math.cos(var1844 * cast(inf.props.speed, Float)) * 6.0;
                var var1866: Float;
                var1866 = var1854 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
                var var1884: Float;
                var1884 = (lastHit.cx + lastHit.xr) * 24.0 + Math.random() * 10.0 * (Std.random(2) * 2 - 1);
                var var1906: Float;
                var1906 = (lastHit.cy + lastHit.yr) * 24.0 - lastHit.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
                var var1912: Bool;
                if (this.owner != null) {
                    var owner20: en.Hero;
                    owner20 = this.owner;
                    var1912 = owner20.life > 0 && !owner20.destroyed;
                } else {
                    var1912 = false;
                }
                var var1918: Int;
                var1918 = (var1912 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
                var var1924: Bool;
                if (this.owner != null) {
                    var owner21: en.Hero;
                    owner21 = this.owner;
                    var1924 = owner21.life > 0 && !owner21.destroyed;
                } else {
                    var1924 = false;
                }
                fx3.shieldLightningBolt(var1821 * 24.0 + ownerDir4 * var1830, var1866, var1884, var1906, 0.0, var1918, (var1924 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), true);
            }
            var fx4: Fx = this.owner._level.fx;
            var owner22: en.Hero = this.owner;
            var var1943: Float = owner22.cx + owner22.xr;
            var ownerDir5: Int = this.owner.dir;
            var var1952: Float = 13.0 + Math.random() * 2.0;
            var owner23: en.Hero = this.owner;
            var var1963: Float = (owner23.cy + owner23.yr) * 24.0 - owner23.hei * 0.5;
            var var1967: Float;
            if (pr.Game.ME == null) {
                var1967 = 0.0;
            } else {
                var1967 = pr.Game.ME.ftime;
            }
            var var1978: Float = var1963 + Math.cos(2.5 + var1967 * cast(inf.props.speed, Float)) * 6.0;
            var var1990: Float = var1978 + Math.random() * 5.0 * (Std.random(2) * 2 - 1);
            var owner24: en.Hero = this.owner;
            var var1995: Float = owner24.cx + owner24.xr;
            var ownerDir6: Int = this.owner.dir;
            var var2004: Float = 10.0 + Math.random() * 25.0;
            var owner25: en.Hero = this.owner;
            var var2027: Float = (owner25.cy + owner25.yr) * 24.0 - owner25.hei * 0.5 + Math.random() * 20.0 * (Std.random(2) * 2 - 1);
            var var2033: Bool;
            if (this.owner != null) {
                var owner26: en.Hero;
                owner26 = this.owner;
                var2033 = owner26.life > 0 && !owner26.destroyed;
            } else {
                var2033 = false;
            }
            var var2039: Int = (var2033 && this.owner.cd.fastCheck.exists(1470103552) ? 15613457 : 7569860);
            var var2045: Bool;
            if (this.owner != null) {
                var owner27: en.Hero;
                owner27 = this.owner;
                var2045 = owner27.life > 0 && !owner27.destroyed;
            } else {
                var2045 = false;
            }
            fx4.shieldLightningBolt(var1943 * 24.0 + ownerDir5 * var1952, var1990, var1995 * 24.0 + ownerDir6 * (24.0 * dist - var2004), var2027, 0.0, var2039, (var2045 && this.owner.cd.fastCheck.exists(1470103552) ? 16760576 : 4478114), lastHit != null);
            this.hitIdx++;
        }
    }

    public override function onShieldReleased(): Void {
        super.onShieldReleased();
        this.isHoldingAndLightning = false;
    }
}
