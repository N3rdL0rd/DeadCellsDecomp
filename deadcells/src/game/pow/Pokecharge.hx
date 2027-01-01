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
        var dh: tool.DecisionHelper<en.Mob> = new tool.DecisionHelper<en.Mob>((cast this.owner._level.getEntities(en.Mob) : Array<en.Mob>));
        dh.remove(function(element1) return element1.affects[60].length <= 0);
        for (i2 in 0...dh.elementsCount) {
            var flag: Bool;
            if (!dh.all[i2].out) {
                var item6: en.Mob = dh.all[i2].item;
                var pickFlag: Bool = false;
                var pickLimit: Null<Int> = null;
                var is2: Bool = Std.is(item6, en.inter.Door);
                var flag2: Bool = (is2 || Std.is(item6, en.active.EtheralDoorSocle))
                    && ({ var levelMap: LevelMap = (owner._level == null ? null : owner._level.map); var cx2: Int = item6.cx; var cy2: Int = item6.cy; cx2 >= 0 && cx2 < levelMap.wid && cy2 >= 0 && cy2 < levelMap.hei ? levelMap.collisions[cx2 + cy2 * levelMap.wid] & 1 != 0 : true; });
                var flag3: Bool;
                if (flag2) {
                    flag3 = owner.sightCheckCase((item6.cx - 1), item6.cy, (null : Null<Int>)) || owner.sightCheckCase(item6.cx + 1, item6.cy, (null : Null<Int>));
                } else {
                    var ownerCx: Float = owner.cx;
                    var cx: Int = Std.int((ownerCx + owner.xr) * 24.0 / 24.0);
                    var ownerCy2: Float = owner.cy;
                    var value: Float = (ownerCy2 + owner.yr) * 24.0;
                    var cy: Int = Std.int((value - owner.hei * 0.5) / 24.0);
                    var cx5: Float = item6.cx;
                    var cx2: Int = Std.int((cx5 + item6.xr) * 24.0 / 24.0);
                    var cy5: Float = item6.cy;
                    var value2: Float = (cy5 + item6.yr) * 24.0;
                    var cy2: Int = Std.int((value2 - item6.hei * 0.5) / 24.0);
                    if (pickLimit != null) {
                        var n5: Int = cx;
                        var n6: Int = cy;
                        var n7: Int = cx2;
                        var n8: Int = cy2;
                        var levelMap2: LevelMap = (owner._level == null ? null : owner._level.map);
                        var flag4: Bool = (cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei) && (!(levelMap2.hasColl(cx, cy) && levelMap2.collisions[cx + cy * levelMap2.wid] & 4 == 0))
                            || (pickFlag && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); cx >= 0 && cx < probeMap.wid && cy >= 0 && cy < probeMap.hei && (probeMap.collisions[cx + cy * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(cx, cy + 1)) || ({ var probeY: Int = cy - 1; cx >= 0 && cx < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[cx + probeY * probeMap.wid] & 512 != 0; }))); }));
                        var flag5: Bool;
                        if (!flag4) {
                            var levelMap3: LevelMap = (owner._level == null ? null : owner._level.map);
                            var pickLimit2: Int = cast(pickLimit, Int);
                            var cellIdx: Int = cx + cy * levelMap3.wid;
                            if (cellIdx >= levelMap3.fastSpots.length) {
                                flag5 = false;
                            } else {
                                var fastSpot: SpotFlags = levelMap3.fastSpots[cellIdx];
                                flag5 = fastSpot != null
                                    && (pickLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << pickLimit2 != 0;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (flag5) {
                            var levelMap4: LevelMap = (owner._level == null ? null : owner._level.map);
                            var flag7: Bool = (cx2 >= 0 && cx2 < levelMap4.wid && cy2 >= 0 && cy2 < levelMap4.hei) && (!(levelMap4.hasColl(cx2, cy2) && levelMap4.collisions[cx2 + cy2 * levelMap4.wid] & 4 == 0))
                                || (pickFlag && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); cx2 >= 0 && cx2 < probeMap.wid && cy2 >= 0 && cy2 < probeMap.hei && (probeMap.collisions[cx2 + cy2 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(cx2, cy2 + 1)) || ({ var probeY: Int = cy2 - 1; cx2 >= 0 && cx2 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[cx2 + probeY * probeMap.wid] & 512 != 0; }))); }));
                            var flag8: Bool;
                            if (!flag7) {
                                var levelMap5: LevelMap = (owner._level == null ? null : owner._level.map);
                                var pickLimit3: Int = cast(pickLimit, Int);
                                var cellIdx: Int = cx2 + cy2 * levelMap5.wid;
                                if (cellIdx >= levelMap5.fastSpots.length) {
                                    flag8 = false;
                                } else {
                                    var fastSpot2: SpotFlags = levelMap5.fastSpots[cellIdx];
                                    flag8 = fastSpot2 != null
                                        && (pickLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << pickLimit3 != 0;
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
                            var dy: Int = cy2 - cy;
                            var dx: Int = cx2 - cx;
                            var absDy: Int = (dy < 0 ? -dy : dy);
                            var absDx: Int = (dx < 0 ? -dx : dx);
                            var steep: Bool = absDy > absDx;
                            if (steep) {
                                n5 = cy;
                                n6 = cx;
                                n7 = cy2;
                                n8 = cx2;
                            }
                            if (n7 < n5) {
                                var n15: Int = n5;
                                n5 = n7;
                                n7 = n15;
                                var n16: Int = n6;
                                n6 = n8;
                                n8 = n16;
                            }
                            var diff: Int = n7 - n5;
                            var diff2: Int = n8 - n6;
                            var absDiff2: Int;
                            var absDiff: Int = (diff2 < 0 ? -diff2 : diff2);
                            absDiff2 = Math.floor(absDiff);
                            var n21: Int = Math.floor(diff / 2.0);
                            var n22: Int = n6;
                            var n23: Int = (n6 < n8 ? 1 : -1);
                            var flag10: Bool = true;
                            if (steep) {
                                for (i3 in n5...n7 + 1) {
                                    var levelMap6: LevelMap = (owner._level == null ? null : owner._level.map);
                                    var flag11: Bool = (n22 >= 0 && n22 < levelMap6.wid && i3 >= 0 && i3 < levelMap6.hei) && (!(levelMap6.hasColl(n22, i3) && levelMap6.collisions[n22 + i3 * levelMap6.wid] & 4 == 0))
                                        || (pickFlag && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); n22 >= 0 && n22 < probeMap.wid && i3 >= 0 && i3 < probeMap.hei && (probeMap.collisions[n22 + i3 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(n22, i3 + 1)) || ({ var probeY: Int = i3 - 1; n22 >= 0 && n22 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[n22 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var flag12: Bool;
                                    if (!flag11) {
                                        var levelMap7: LevelMap = (owner._level == null ? null : owner._level.map);
                                        var pickLimit4: Int = cast(pickLimit, Int);
                                        var cellIdx: Int = n22 + i3 * levelMap7.wid;
                                        if (cellIdx >= levelMap7.fastSpots.length) {
                                            flag12 = false;
                                        } else {
                                            var fastSpot3: SpotFlags = levelMap7.fastSpots[cellIdx];
                                            flag12 = fastSpot3 != null
                                                && (pickLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << pickLimit4 != 0;
                                        }
                                    } else {
                                        flag12 = true;
                                    }
                                    if (!flag12) {
                                        flag10 = false;
                                        break;
                                    }
                                    var diff2: Int = n21 - absDiff2;
                                    n21 = diff2;
                                    if (diff2 < 0) {
                                        n22 += n23;
                                        n21 += diff;
                                    }
                                }
                            } else {
                                for (i4 in n5...n7 + 1) {
                                    var levelMap8: LevelMap = (owner._level == null ? null : owner._level.map);
                                    var flag13: Bool = (i4 >= 0 && i4 < levelMap8.wid && n22 >= 0 && n22 < levelMap8.hei) && (!(levelMap8.hasColl(i4, n22) && levelMap8.collisions[i4 + n22 * levelMap8.wid] & 4 == 0))
                                        || (pickFlag && ({ var probeMap: LevelMap = (owner._level == null ? null : owner._level.map); i4 >= 0 && i4 < probeMap.wid && n22 >= 0 && n22 < probeMap.hei && (probeMap.collisions[i4 + n22 * probeMap.wid] & 8 != 0 && (!(probeMap.hasColl(i4, n22 + 1)) || ({ var probeY: Int = n22 - 1; i4 >= 0 && i4 < probeMap.wid && probeY >= 0 && probeY < probeMap.hei && probeMap.collisions[i4 + probeY * probeMap.wid] & 512 != 0; }))); }));
                                    var flag14: Bool;
                                    if (!flag13) {
                                        var levelMap9: LevelMap = (owner._level == null ? null : owner._level.map);
                                        var pickLimit5: Int = cast(pickLimit, Int);
                                        var cellIdx: Int = i4 + n22 * levelMap9.wid;
                                        if (cellIdx >= levelMap9.fastSpots.length) {
                                            flag14 = false;
                                        } else {
                                            var fastSpot4: SpotFlags = levelMap9.fastSpots[cellIdx];
                                            flag14 = fastSpot4 != null
                                                && (pickLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << pickLimit5 != 0;
                                        }
                                    } else {
                                        flag14 = true;
                                    }
                                    if (!flag14) {
                                        flag10 = false;
                                        break;
                                    }
                                    var diff2: Int = n21 - absDiff2;
                                    n21 = diff2;
                                    if (diff2 < 0) {
                                        n22 += n23;
                                        n21 += diff;
                                    }
                                }
                            }
                            flag3 = flag10;
                        }
                    } else {
                        var n28: Int = cx;
                        var n29: Int = cy;
                        var n30: Int = cx2;
                        var n31: Int = cy2;
                        var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool) = (pickFlag ? owner.isPositionEmptyWithoutOneWay : owner.isPositionEmpty);
                        if (!(isPositionEmptyWithoutOneWay(cx, cy) && isPositionEmptyWithoutOneWay(cx2, cy2))) {
                            flag3 = false;
                        } else {
                            var dy: Int = cy2 - cy;
                            var dx: Int = cx2 - cx;
                            var absDy: Int = (dy < 0 ? -dy : dy);
                            var absDx: Int = (dx < 0 ? -dx : dx);
                            var steep: Bool = absDy > absDx;
                            if (steep) {
                                n28 = cy;
                                n29 = cx;
                                n30 = cy2;
                                n31 = cx2;
                            }
                            if (n30 < n28) {
                                var n36: Int = n28;
                                n28 = n30;
                                n30 = n36;
                                var n37: Int = n29;
                                n29 = n31;
                                n31 = n37;
                            }
                            var diff: Int = n30 - n28;
                            var diff2: Int = n31 - n29;
                            var absDiff2: Int;
                            var absDiff: Int = (diff2 < 0 ? -diff2 : diff2);
                            absDiff2 = Math.floor(absDiff);
                            var n42: Int = Math.floor(diff / 2.0);
                            var n43: Int = n29;
                            var n44: Int = (n29 < n31 ? 1 : -1);
                            var flag16: Bool = true;
                            if (steep) {
                                for (i5 in n28...n30 + 1) {
                                    var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(n43, i5);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff2: Int = n42 - absDiff2;
                                    n42 = diff2;
                                    if (diff2 < 0) {
                                        n43 += n44;
                                        n42 += diff;
                                    }
                                }
                            } else {
                                for (i6 in n28...n30 + 1) {
                                    var isPositionEmptyWithoutOneWay2: Bool = isPositionEmptyWithoutOneWay(i6, n43);
                                    if (!isPositionEmptyWithoutOneWay2) {
                                        flag16 = false;
                                        break;
                                    }
                                    var diff2: Int = n42 - absDiff2;
                                    n42 = diff2;
                                    if (diff2 < 0) {
                                        n43 += n44;
                                        n42 += diff;
                                    }
                                }
                            }
                            flag3 = flag16;
                        }
                    }
                }
                var flag19: Bool;
                if (flag3) {
                    var dist: Float;
                    if (item6 == null) {
                        dist = 99999.0;
                    } else {
                        var distSq: Float;
                        if (item6 == null) {
                            distSq = 99999.0;
                        } else {
                            var ownerCx4: Float = owner.cx;
                            var value5: Float = ownerCx4 + owner.xr;
                            var cx7: Float = item6.cx;
                            var value6: Float = value5 - (cx7 + item6.xr);
                            var ownerCy4: Float = owner.cy;
                            var value7: Float = ownerCy4 + owner.yr;
                            var value8: Float;
                            var footOffset2: Float = 0.020833333333333332;
                            value8 = value7 - footOffset2 * owner.hei;
                            var cy7: Float = item6.cy;
                            var value9: Float = cy7 + item6.yr;
                            var value10: Float = value9 - footOffset2 * item6.hei;
                            var deltaY2: Float = value8 - value10;
                            distSq = value6 * value6 + deltaY2 * deltaY2;
                        }
                        dist = Math.sqrt(distSq);
                    }
                    var itemData: Data.Item;
                    if (self.item == null) {
                        itemData = null;
                    } else {
                        var item7: tool.InventItem = self.item;
                        itemData = (item7.getItemData());
                    }
                    flag19 = dist <= cast(itemData.props.distance, Float) * 1.5;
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
            var dist: Float;
            if (element2 == null) {
                dist = 99999.0;
            } else {
                var distSq: Float;
                if (element2 == null) {
                    distSq = 99999.0;
                } else {
                    var ownerCx6: Float = owner.cx;
                    var value13: Float = ownerCx6 + owner.xr;
                    var cx9: Float = element2.cx;
                    var value14: Float = value13 - (cx9 + element2.xr);
                    var ownerCy6: Float = owner.cy;
                    var value15: Float = ownerCy6 + owner.yr;
                    var value16: Float;
                    var footOffset: Float = 0.020833333333333332;
                    value16 = value15 - footOffset * owner.hei;
                    var cy9: Float = element2.cy;
                    var value17: Float = cy9 + element2.yr;
                    var value18: Float = value17 - footOffset * element2.hei;
                    var deltaY: Float = value16 - value18;
                    distSq = value14 * value14 + deltaY * deltaY;
                }
                dist = Math.sqrt(distSq);
            }
            return -dist;
        });
        this.target = dh.getBest();
        this.ok = false;
        if (this.target == null) {
            owner.popError(Lang.t._("Aucune cible"), null);
        } else {
            var itemData2: Data.Item;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item10: tool.InventItem = this.item;
                itemData2 = (item10.getItemData());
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
            cd2.setF("charging", cast(ct, Float) * this.cd.baseFps, false);
            var itemData3: Data.Item;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item11: tool.InventItem = this.item;
                itemData3 = (item11.getItemData());
            }
            super.setDurationS(cast(ct, Float) + cast(itemData3.props.duration, Float));
            if (this.isTooFar()) {
                super.setDurationS(cast(ct, Float) + 0.15);
                owner.popError(Lang.t._("Trop loin!"), 8885980);
            } else {
                var lifeRatio: Float = this.target.getLifeRatio();
                var itemData4: Data.Item;
                if (this.item == null) {
                    itemData4 = null;
                } else {
                    var item12: tool.InventItem = this.item;
                    itemData4 = (item12.getItemData());
                }
                if (cast(itemData4.props.prct, Float) < lifeRatio) {
                    super.setDurationS(cast(ct, Float) + 0.15);
                    this.target.popError(Lang.t._("Trop de vie!"), 16764994);
                } else {
                    this.target.setAffectS(8, 0.6);
                    this.ok = true;
                }
            }
            var owner2: en.Hero = (cast this.owner : en.Hero);
                        owner2.lockControlsS(this.cd.getF("duration") / this.cd.baseFps + 0.06);
            this.owner._level.lAudio.playEventAt(hxd.Res.sfx.active.active_extractor, (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.8, null, null);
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
                k = user.getPokebombBlueprintFor(target._infos.id.toString(), (cast this.owner : en.Hero).blueprints);
            } else {
                k = this.target.forcedBlueprint;
            }
            if (k != null) {
                (new en.loot.Blueprint(this.owner._level, this.target.cx, this.target.cy, k)).init();
                this.owner._level.game.log.text(Lang.t._("Nouveau schéma découvert"), 16772224, null, null);
                for (m in this.owner._level.getEntities(en.Mob)) {
                    m.refreshIcons();
                }
            } else {
                this.owner._level.game.log.text(Lang.t._("Aucun nouveau schéma"), 16772224, null, null);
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
        var dist: Float;
        if (target == null) {
            dist = 99999.0;
        } else {
            var distSq: Float;
            if (target == null) {
                distSq = 99999.0;
            } else {
                var dx: Float = owner.cx + owner.xr - (target.cx + target.xr);
                var ownerCenterY: Float = owner.cy + owner.yr - 0.020833333333333332 * owner.hei - (target.cy + target.yr - 0.020833333333333332 * target.hei);
                distSq = dx * dx + ownerCenterY * ownerCenterY;
            }
            dist = Math.sqrt(distSq);
        }
        var itemData: Data.Item;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (item.getItemData());
        }
        return dist > cast(itemData.props.distance, Float);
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
            this.owner.popError(Lang.t._("Échec"), null);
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
            this.owner.popError(Lang.t._("Interruption"), null);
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
        if (!this.cd.has("charging")) {
            var anim: AnimManager = this.owner.spr.get_anim();
            flag2 = !(!anim.destroyed && anim.stack.length > 0 && anim.stack[0].group == "castA");
        } else {
            flag2 = false;
        }
        if (flag2) {
            this.owner.spr.get_anim().play("castA", null, null).loop(null);
        }
        var flag3: Bool;
        if (!this.cd.has("charging")) {
            var cd2: tool.Cooldown = this.cd;
            var frames: Float = 0.12 * this.cd.baseFps;
            var flag4: Bool;
            if (cd2.has("fx")) {
                flag4 = true;
            } else {
                cd2.setF("fx", frames, false);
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
            var targetX: Float = (target8.cx + target8.xr) * 24.0;
            var target2: en.Mob = this.target;
            var targetCenterY: Float = (target2.cy + target2.yr) * 24.0 - target2.hei * 0.5;
            var d: Float = Math.sqrt((shootX - targetX) * (shootX - targetX) + (shootY - targetCenterY) * (shootY - targetCenterY));
            if (this.isTooFar()) {
                var itemData: Data.Item;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item: tool.InventItem;
                    item = this.item;
                    itemData = (item.getItemData());
                }
                d = (cast(itemData.props.distance, Float) - 1.5) * 24.0;
            } else {
                if (!this.ok) {
                    d -= 36.0;
                }
            }
            var target3: en.Mob = this.target;
            var dy: Float = (target3.cy + target3.yr) * 24.0 - target3.hei * 0.5 - this.owner.get_shootY();
            var target4: en.Mob = this.target;
            var a: Float = Math.atan2(dy, (target4.cx + target4.xr) * 24.0 - this.owner.get_shootX());
            var c: Int = (this.ok ? 8443688 : 14182761);
            this.owner._level.fx.lightningBolt(this.owner.get_shootX(), this.owner.get_shootY(), this.owner.get_shootX() + Math.cos(a) * d, this.owner.get_shootY() + Math.sin(a) * d, Math.random() * 3.0 * (Std.random(2) * 2 - 1), c, c, 0.8, true, false);
            if (this.ok) {
                var target5: en.Mob = this.target;
                var target6: en.Mob = this.target;
                this.owner._level.fx.pokeCharge((target5.spr != null ? target5.spr.x : (target5.cx + target5.xr) * 24.0), (target6.spr != null ? target6.spr.y : (target6.cy + target6.yr) * 24.0) - this.target.hei * 0.5, 48.0, 1.0 - this.cd.getRatio("duration"), 9684253, 14784512);
            }
        }
    }
}
