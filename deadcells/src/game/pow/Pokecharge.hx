// This file has been completely decompiled.
package pow;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import ui.HUD;
import libs.data.GetText;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.SpriteLib.LibGroup;

class Pokecharge extends Power {
    public var target: en.Mob;
    public var ok: Bool;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var self: pow.Pokecharge = this;
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>) : Array<en.Mob>));
        dh.remove(function(element1) return element1.affects[60].length <= 0);
        for (i2 in 0...dh.elementsCount) {
            var flag: Bool;
            if (!dh.all[i2].out) {
                var item6: en.Mob;
                item6 = dh.all[i2].item;
                var pickFlag: Bool = false;
                var pickLimit: Null<Int> = null;
                var is2: Bool;
                is2 = Std.is(item6, en.inter.Door);
                var flag2: Bool;
                flag2 = (is2 || Std.is(item6, en.active.EtheralDoorSocle)) && ({ var levelMap: LevelMap = (owner._level == null ? null : owner._level.map); var cx2: Int = item6.cx; var cy2: Int = item6.cy; cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.collisions[cx2 + cy2 * levelMap.wid] & 1 != 0 : true; });
                var flag3: Bool;
                if (flag2) {
                    flag3 = owner.sightCheckCase((item6.cx - 1), item6.cy, (null : Null<Int>)) || owner.sightCheckCase(item6.cx + 1, item6.cy, (null : Null<Int>));
                } else {
                    var ownerCx: Float;
                    ownerCx = owner.cx;
                    var n: Int;
                    n = Std.int((ownerCx + owner.xr) * 24.0 / 24.0);
                    var ownerCy2: Float;
                    ownerCy2 = owner.cy;
                    var value: Float;
                    value = (ownerCy2 + owner.yr) * 24.0;
                    var n2: Int;
                    n2 = Std.int((value - owner.hei * 0.5) / 24.0);
                    var cx5: Float;
                    cx5 = item6.cx;
                    var n3: Int;
                    n3 = Std.int((cx5 + item6.xr) * 24.0 / 24.0);
                    var cy5: Float;
                    cy5 = item6.cy;
                    var value2: Float;
                    value2 = (cy5 + item6.yr) * 24.0;
                    var n4: Int;
                    n4 = Std.int((value2 - item6.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n5: Int;
                        n5 = n;
                        var n6: Int;
                        n6 = n2;
                        var n7: Int;
                        n7 = n3;
                        var n8: Int;
                        n8 = n4;
                        var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                        var flag4: Bool;
                        flag4 = (n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) && (!(levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); n >= 0 && n < probeMap.wid && n2 >= 0 && n2 < probeMap.hei && (probeMap.collisions[n + n2 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(n, n2 + 1)) || ({ var probeY: Int = n2 - 1; n >= 0 && n < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[n + probeY * probeMap.wid] & 512 != 0; }))); }));
                        var flag5: Bool;
                        if (!flag4) {
                            var levelMap3: LevelMap = (owner._level == null ? null : owner._level.map);
                            var pickLimit2: Int;
                            pickLimit2 = cast(pickLimit, Int);
                            var n9: Int;
                            n9 = n + n2 * levelMap3.wid;
                            if (n9 >= levelMap3.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpot: SpotFlags;
                                fastSpot = levelMap3.fastSpots[n9];
                                if (fastSpot != null && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0) { flag5 = true; } else { flag5 = false; }
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var levelMap4: LevelMap = (owner._level == null ? null : owner._level.map);
                            var flag7: Bool;
                            flag7 = (n3 >= 0 && n3 < levelMap4.wid && n4 >= 0 && n4 < levelMap4.hei) && (!(levelMap4.hasColl(n3, n4) && levelMap4.collisions[n3 + n4 * levelMap4.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); n3 >= 0 && n3 < probeMap.wid && n4 >= 0 && n4 < probeMap.hei && (probeMap.collisions[n3 + n4 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(n3, n4 + 1)) || ({ var probeY: Int = n4 - 1; n3 >= 0 && n3 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[n3 + probeY * probeMap.wid] & 512 != 0; }))); }));
                            var flag8: Bool;
                            if (!flag7) {
                                var levelMap5: LevelMap = (owner._level == null ? null : owner._level.map);
                                var pickLimit3: Int;
                                pickLimit3 = cast(pickLimit, Int);
                                var n10: Int;
                                n10 = n3 + n4 * levelMap5.wid;
                                if (n10 >= levelMap5.fastSpots.length) {
                                    flag8 = false;
                                } else {
                                    var fastSpot2: SpotFlags;
                                    fastSpot2 = levelMap5.fastSpots[n10];
                                    if (fastSpot2 != null && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0) { flag8 = true; } else { flag8 = false; }
                                }
                            } else {
                                flag8 = true;
                            }
                            flag6 = !flag8;
                        } else {
                            flag6 = true;
                        }
                        if (flag6) {
                            flag3 = false;
                        } else {
                            var n11: Int;
                            n11 = n4 - n2;
                            var n12: Int;
                            n12 = n3 - n;
                            var n13: Int;
                            n13 = (n11 < 0 ? -n11 : n11);
                            var n14: Int;
                            n14 = (n12 < 0 ? -n12 : n12);
                            var flag9: Bool;
                            flag9 = n13 > n14;
                            if (flag9) {
                                n5 = n2;
                                n6 = n;
                                n7 = n4;
                                n8 = n3;
                            }
                            if (n7 < n5) {
                                var n15: Int;
                                n15 = n5;
                                n5 = n7;
                                n7 = n15;
                                var n16: Int;
                                n16 = n6;
                                n6 = n8;
                                n8 = n16;
                            }
                            var n17: Int;
                            n17 = n7 - n5;
                            var n18: Int;
                            n18 = n8 - n6;
                            var n19: Int;
                            var n20: Int = (n18 < 0 ? -n18 : n18);
                            n19 = Math.floor(n20);
                            var n21: Int;
                            n21 = Math.floor(n17 / 2.0);
                            var n22: Int;
                            n22 = n6;
                            var n23: Int;
                            n23 = (n6 < n8 ? 1 : -1);
                            var flag10: Bool;
                            flag10 = true;
                            if (flag9) {
                                for (i3 in n5...n7 + 1) {
                                    var levelMap6: LevelMap = (owner._level == null ? null : owner._level.map);
                                    var flag11: Bool;
                                    flag11 = (n22 >= 0 && n22 < levelMap6.wid && i3 >= 0 && i3 < levelMap6.hei) && (!(levelMap6.hasColl(n22, i3) && levelMap6.collisions[n22 + i3 * levelMap6.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); n22 >= 0 && n22 < probeMap.wid && i3 >= 0 && i3 < probeMap.hei && (probeMap.collisions[n22 + i3 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(n22, i3 + 1)) || ({ var probeY: Int = i3 - 1; n22 >= 0 && n22 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[n22 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var flag12: Bool;
                                    if (!flag11) {
                                        var levelMap7: LevelMap = (owner._level == null ? null : owner._level.map);
                                        var pickLimit4: Int;
                                        pickLimit4 = cast(pickLimit, Int);
                                        var n24: Int;
                                        n24 = n22 + i3 * levelMap7.wid;
                                        if (n24 >= levelMap7.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpot3: SpotFlags;
                                            fastSpot3 = levelMap7.fastSpots[n24];
                                            if (fastSpot3 != null && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0) { flag12 = true; } else { flag12 = false; }
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag10 = false;
                                        break;
                                    }
                                    var n25: Int;
                                    n25 = n21 - n19;
                                    n21 = n25;
                                    if (n25 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            } else {
                                for (i4 in n5...n7 + 1) {
                                    var levelMap8: LevelMap = (owner._level == null ? null : owner._level.map);
                                    var flag13: Bool;
                                    flag13 = (i4 >= 0 && i4 < levelMap8.wid && n22 >= 0 && n22 < levelMap8.hei) && (!(levelMap8.hasColl(i4, n22) && levelMap8.collisions[i4 + n22 * levelMap8.wid] & 4 == 0)) || (pickFlag && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); i4 >= 0 && i4 < probeMap.wid && n22 >= 0 && n22 < probeMap.hei && (probeMap.collisions[i4 + n22 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(i4, n22 + 1)) || ({ var probeY: Int = n22 - 1; i4 >= 0 && i4 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[i4 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var flag14: Bool;
                                    if (!flag13) {
                                        var levelMap9: LevelMap = (owner._level == null ? null : owner._level.map);
                                        var pickLimit5: Int;
                                        pickLimit5 = cast(pickLimit, Int);
                                        var n26: Int;
                                        n26 = i4 + n22 * levelMap9.wid;
                                        if (n26 >= levelMap9.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpot4: SpotFlags;
                                            fastSpot4 = levelMap9.fastSpots[n26];
                                            if (fastSpot4 != null && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0) { flag14 = true; } else { flag14 = false; }
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag10 = false;
                                        break;
                                    }
                                    var n27: Int;
                                    n27 = n21 - n19;
                                    n21 = n27;
                                    if (n27 < 0) {
                                        n22 += n23;
                                        n21 += n17;
                                    }
                                }
                            }
                            flag3 = flag10;
                        }
                    } else {
                        var n28: Int;
                        n28 = n;
                        var n29: Int;
                        n29 = n2;
                        var n30: Int;
                        n30 = n3;
                        var n31: Int;
                        n31 = n4;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner.isPositionEmptyWithoutOneWay : owner.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                            flag3 = false;
                        } else {
                            var n32: Int;
                            n32 = n4 - n2;
                            var n33: Int;
                            n33 = n3 - n;
                            var n34: Int;
                            n34 = (n32 < 0 ? -n32 : n32);
                            var n35: Int;
                            n35 = (n33 < 0 ? -n33 : n33);
                            var flag15: Bool;
                            flag15 = n34 > n35;
                            if (flag15) {
                                n28 = n2;
                                n29 = n;
                                n30 = n4;
                                n31 = n3;
                            }
                            if (n30 < n28) {
                                var n36: Int;
                                n36 = n28;
                                n28 = n30;
                                n30 = n36;
                                var n37: Int;
                                n37 = n29;
                                n29 = n31;
                                n31 = n37;
                            }
                            var n38: Int;
                            n38 = n30 - n28;
                            var n39: Int;
                            n39 = n31 - n29;
                            var n40: Int;
                            var n41: Int = (n39 < 0 ? -n39 : n39);
                            n40 = Math.floor(n41);
                            var n42: Int;
                            n42 = Math.floor(n38 / 2.0);
                            var n43: Int;
                            n43 = n29;
                            var n44: Int;
                            n44 = (n29 < n31 ? 1 : -1);
                            var flag16: Bool;
                            flag16 = true;
                            if (flag15) {
                                for (i5 in n28...n30 + 1) {
                                    var flag17: Bool;
                                    flag17 = isPositionEmptyWithoutOneWay(n43, i5);
                                    if (!flag17) {
                                        flag16 = false;
                                        break;
                                    }
                                    var n45: Int;
                                    n45 = n42 - n40;
                                    n42 = n45;
                                    if (n45 < 0) {
                                        n43 += n44;
                                        n42 += n38;
                                    }
                                }
                            } else {
                                for (i6 in n28...n30 + 1) {
                                    var flag18: Bool;
                                    flag18 = isPositionEmptyWithoutOneWay(i6, n43);
                                    if (!flag18) {
                                        flag16 = false;
                                        break;
                                    }
                                    var n46: Int;
                                    n46 = n42 - n40;
                                    n42 = n46;
                                    if (n46 < 0) {
                                        n43 += n44;
                                        n42 += n38;
                                    }
                                }
                            }
                            flag3 = flag16;
                        }
                    }
                }
                var flag19: Bool;
                if (flag3) {
                    var value3: Float;
                    if (item6 == null) {
                        value3 = 99999.0;
                    } else {
                        var value4: Float;
                        if (item6 == null) {
                            value4 = 99999.0;
                        } else {
                            var ownerCx4: Float;
                            ownerCx4 = owner.cx;
                            var value5: Float;
                            value5 = ownerCx4 + owner.xr;
                            var cx7: Float;
                            cx7 = item6.cx;
                            var value6: Float;
                            value6 = value5 - (cx7 + item6.xr);
                            var ownerCy4: Float;
                            ownerCy4 = owner.cy;
                            var value7: Float;
                            value7 = ownerCy4 + owner.yr;
                            var value8: Float;
                            var footOffset2: Float = 0.020833333333333332;
                            value8 = value7 - footOffset2 * owner.hei;
                            var cy7: Float;
                            cy7 = item6.cy;
                            var value9: Float;
                            value9 = cy7 + item6.yr;
                            var value10: Float;
                            value10 = value9 - footOffset2 * item6.hei;
                            var deltaY2: Float = value8 - value10;
                            value4 = value6 * value6 + deltaY2 * deltaY2;
                        }
                        value3 = Math.sqrt(value4);
                    }
                    var itemData: Rows.ItemRow2;
                    if (self.item == null) {
                        itemData = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = self.item;
                        itemData = (cast item7.getItemData());
                    }
                    flag19 = value3 <= cast(itemData.props.distance, Float) * 1.5;
                } else {
                    flag19 = false;
                }
                flag = !flag19;
            } else {
                flag = false;
            }
            if (flag) {
                dh.all[i2].out = true;
            }
        }
        dh.score(function(element2) {
            var value11: Float;
            if (element2 == null) {
                value11 = 99999.0;
            } else {
                var value12: Float;
                if (element2 == null) {
                    value12 = 99999.0;
                } else {
                    var ownerCx6: Float;
                    ownerCx6 = owner.cx;
                    var value13: Float;
                    value13 = ownerCx6 + owner.xr;
                    var cx9: Float;
                    cx9 = element2.cx;
                    var value14: Float;
                    value14 = value13 - (cx9 + element2.xr);
                    var ownerCy6: Float;
                    ownerCy6 = owner.cy;
                    var value15: Float;
                    value15 = ownerCy6 + owner.yr;
                    var value16: Float;
                    var footOffset: Float = 0.020833333333333332;
                    value16 = value15 - footOffset * owner.hei;
                    var cy9: Float;
                    cy9 = element2.cy;
                    var value17: Float;
                    value17 = cy9 + element2.yr;
                    var value18: Float;
                    value18 = value17 - footOffset * element2.hei;
                    var deltaY: Float = value16 - value18;
                    value12 = value14 * value14 + deltaY * deltaY;
                }
                value11 = Math.sqrt(value12);
            }
            return -value11;
        });
        this.target = dh.getBest();
        this.ok = false;
        if (this.target == null) {
            owner.popError(Lang.t.get("Aucune cible",null), null);
        } else {
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item10: tool.InventItem;
                item10 = this.item;
                itemData2 = (cast item10.getItemData());
            }
            var ct: Null<Float> = itemData2.props.castTime;
            var play: AnimManager = owner.spr.get_anim().play("idleCastA", null, null);
            var speed: Float = (owner.spr.lib.groups.get("idleCastA") : LibGroup).anim.length / 30.0 / cast(ct, Float);
                        if (!play.destroyed && play.stack.length > 0) {
                play.stack[play.stack.length - 1].speed = speed;
            }
            play.play("castA", 1, true);
            play.loop(null);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(134217728, cast(ct, Float) * this.cd.baseFps, false);
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item11: tool.InventItem;
                item11 = this.item;
                itemData3 = (cast item11.getItemData());
            }
            super.setDurationS(cast(ct, Float) + cast(itemData3.props.duration, Float));
            if (this.isTooFar()) {
                super.setDurationS(cast(ct, Float) + 0.15);
                owner.popError(Lang.t.get("Trop loin!",null), 8885980);
            } else {
                var lifeRatio: Float;
                lifeRatio = this.target.getLifeRatio();
                var itemData4: Rows.ItemRow2;
                if (this.item == null) {
                    itemData4 = null;
                } else {
                    var item12: tool.InventItem;
                    item12 = this.item;
                    itemData4 = (cast item12.getItemData());
                }
                if (cast(itemData4.props.prct, Float) < lifeRatio) {
                    super.setDurationS(cast(ct, Float) + 0.15);
                    this.target.popError(Lang.t.get("Trop de vie!",null), 16764994);
                } else {
                    this.target.setAffectS(8, 0.6);
                    this.ok = true;
                }
            }
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var get3: tool.Cooldown.ToolCdInst = this.cd.fastCheck.get(241172480);
                        owner2.lockControlsS((get3 == null ? 0.0 : get3.frames) / this.cd.baseFps + 0.06);
            var audioTmp = this.owner._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/active_extractor.wav", hxd.res.Sound) : hxd.res.Sound), (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.8, null, null);
        }
    }

    public override function onDurationEnd(): Void {
        super.onDurationEnd();
        if (this.ok && this.target != null) {
            var k: String;
            if (this.target.forcedBlueprint == null) {
                var user: User;
                user = pr.Game.ME.user;
                var target: en.Mob;
                target = this.target;
                if (target._infos == null) {
                    target._infos = Data.mob.byId.get(target.type);
                }
                k = user.getPokebombBlueprintFor(target._infos.id, (cast this.owner : en.Hero).blueprints);
            } else {
                k = this.target.forcedBlueprint;
            }
            if (k != null) {
                (new en.loot.Blueprint(this.owner._level, this.target.cx, this.target.cy, k)).init();
                this.owner._level.game.log.text(Lang.t.get("Nouveau schéma découvert",null), 16772224, null, null);
                for (m in (cast pr.Level.inlineL41(this.owner._level.entitiesByClass, 32068) : Array<en.Mob>)) {
                    m.refreshIcons();
                }
            } else {
                this.owner._level.game.log.text(Lang.t.get("Aucun nouveau schéma",null), 16772224, null, null);
            }
            this.target.removeAllAffects(60);
            this.target.kill();
            this.removeItem();
        }
    }

    public function removeItem(): Void {
        (cast this.owner : en.Hero).inventory.remove(this.item);
        HUD.ME.initItems((cast this.owner : en.Hero));
        (cast this.owner : en.Hero).computeTiers();
    }

    public override function onEnd(): Void {
        super.onEnd();
        this.owner.spr.get_anim().stopWithStateAnims();
    }

    public function isTooFar(): Bool {
        var owner: Entity = this.owner;
        var target: en.Mob = this.target;
        var value: Float;
        if (target == null) {
            value = 99999.0;
        } else {
            var value2: Float;
            if (target == null) {
                value2 = 99999.0;
            } else {
                var value3: Float;
                value3 = owner.cx + owner.xr - (target.cx + target.xr);
                var value4: Float;
                value4 = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                value2 = value3 * value3 + value4 * value4;
            }
            value = Math.sqrt(value2);
        }
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        return value > cast(itemData.props.distance, Float);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.target == null) {
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        var flag: Bool;
        if (this.target != null) {
            var target7: en.Mob = this.target;
            flag = !(target7.life > 0 && !target7.destroyed);
        } else {
            flag = false;
        }
        if (flag) {
            this.owner.popError(Lang.t.get("Échec",null), null);
            this.removeItem();
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        if (this.owner.isUnconscious()) {
            this.owner.popError(Lang.t.get("Interruption",null), null);
            if (!this.destroyed) {
                this.destroyed = true;
                if (!this.owner.destroyed && this.owner._level != null) {
                    this.onEnd();
                }
            }
            return;
        }
        this.owner.lookAt(this.target);
        var flag2: Bool;
        if (!this.cd.fastCheck.exists(134217728)) {
            var anim: AnimManager = this.owner.spr.get_anim();
            flag2 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "castA");
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.owner.spr.get_anim().play("castA", null, null).loop(null);
        }
        var flag3: Bool;
        if (!this.cd.fastCheck.exists(134217728)) {
            var cd2: tool.Cooldown = this.cd;
            var value: Float = 0.12 * this.cd.baseFps;
            var flag4: Bool;
            if (cd2.fastCheck.exists(423624704)) {
                flag4 = true;
            } else {
                cd2._setF(423624704, value, false);
                flag4 = false;
            }
            flag3 = !flag4;
        } else {
            flag3 = false;
        }
        if (flag3) {
            var shootX: Float = this.owner.get_shootX();
            var shootY: Float = this.owner.get_shootY();
            var target8: en.Mob = this.target;
            var value3: Float = (target8.cx + target8.xr) * 24.0;
            var target2: en.Mob = this.target;
            var value4: Float = (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5;
            var d: Float = Math.sqrt((shootX - value3) * (shootX - value3) + (shootY - value4) * (shootY - value4));
            if (this.isTooFar()) {
                var itemData: Rows.ItemRow2;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item: tool.InventItem;
                    item = this.item;
                    itemData = (cast item.getItemData());
                }
                d = (cast(itemData.props.distance, Float) - 1.5) * 24.0;
            } else {
                if (!this.ok) {
                    d -= 36.0;
                }
            }
            var target3: en.Mob = this.target;
            var value5: Float = (target3.cy + target3.yr) * 24.0 - target3.hei * 0.5 - this.owner.get_shootY();
            var target4: en.Mob = this.target;
            var a: Float = Math.atan2(value5, (target4.cx + target4.xr) * 24.0 - this.owner.get_shootX());
            var c: Int = (this.ok ? 8443688 : 14182761);
            this.owner._level.fx.lightningBolt(this.owner.get_shootX(), this.owner.get_shootY(), this.owner.get_shootX() + Math.cos(a) * d, this.owner.get_shootY() + Math.sin(a) * d, Math.random() * 3.0 * (Std.random(2) * 2 - 1), c, c, 0.8, true, false);
            if (this.ok) {
                var target5: en.Mob;
                target5 = this.target;
                var target6: en.Mob;
                target6 = this.target;
                this.owner._level.fx.pokeCharge((target5.spr != null ? target5.spr.x : (target5.cx + target5.xr) * 24.0), (target6.spr != null ? target6.spr.y : (target6.cy + target6.yr) * 24.0) - this.target.hei * 0.5, 48.0, 1.0 - this.cd._getRatio(241172480), 9684253, 14784512);
            }
        }
    }
}
