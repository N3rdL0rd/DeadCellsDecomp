// This file has been completely decompiled.
package pow;

import level.LevelMap;
import libs.heaps.HParticle;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class SeismicStomp extends Power {
    @:s public var offsetCx: Int = 0;
    @:s public var stompStart: Float = -1.0;
    @:s public var stompRight: Float = -1.0;
    @:s public var stompLeft: Float = -1.0;
    @:s public var stompY: Int = -1;
    @:s public var startY: Float = -1.0;
    @:s public var fxRc: Int;
    @:s public var fxC: Int;
    public var fxBigRockTile: tool.FxTileCache.FxTile;
    public var fxSmallRockTile: tool.FxTileCache.FxTile;
    public var diveSkill: tool.mainSkills.DiveAttack;

    public function new(o: Entity, i: tool.InventItem, isDown: Bool, noJump: Bool = false, offsetCx: Int = 0, fxRc: Null<Int> = 5840463, fxC: Null<Int> = 16204843, fxBigRockTile: tool.FxTileCache.FxTile, fxSmallRockTile: tool.FxTileCache.FxTile) {
        super(o, i);
        super.setDurationS(4.0);
        var flag: Bool;
        if (!o.cd.fastCheck.exists(39845888)) {
            if (o._level != null && (o._level == null ? null : o._level.map) != null) {
                var levelMap: LevelMap = (o._level == null ? null : o._level.map);
                var oCx: Int = o.cx;
                var n: Int = o.cy + 1;
                if (!(levelMap.hasColl(oCx, n) && o.yr >= (o._level == null ? null : o._level.map).getGroundYr(o.cx, o.cy, o.xr, o.yr) && o.dy == 0.0)) {
                    if (!o.ignoreSlopes && Math.abs(o.dy) < 0.1) {
                        var levelMap2: LevelMap = (o._level == null ? null : o._level.map);
                        var cx: Int = o.cx;
                        var cy: Int = o.cy;
                        flag = cx >= 0 && cx < levelMap2.wid && cy >= 0 && cy < levelMap2.hei && levelMap2.collisions[cx + cy * levelMap2.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = true;
                }
            } else {
                flag = false;
            }
        } else {
            flag = true;
        }
        var inAir: Bool = !flag;
        var oDx: Float = o.dx;
        var bX: Float;
        if ((oDx < 0.0 ? -oDx : oDx) > 0.0) {
            var oDir: Int = o.dir;
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                itemData = (cast item3.getItemData());
            }
            bX = oDir * cast(itemData.props.speed2, Float);
        } else {
            bX = 0.0;
        }
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        var bY: Float = -cast(itemData2.props.speed2, Float) / (isDown && inAir ? 2.0 : 1.0);
        var owner2: Entity = this.owner;
        this.startY = (owner2.cy + owner2.yr) * 24.0;
        this.offsetCx = offsetCx;
        this.fxRc = cast(fxRc, Int);
        this.fxC = cast(fxC, Int);
        this.fxBigRockTile = fxBigRockTile;
        this.fxSmallRockTile = fxSmallRockTile;
        if (noJump) {
            this.onOwnerDiveAttackLand();
        } else {
            o.bump(bX, bY, true);
            var audioTmp = this.owner._level.lAudio;
            var loaderTmp = hxd.Res.get_loader();
            audioTmp.playEvent((cast loaderTmp.loadCache("sfx/hero/jump2.wav", hxd.res.Sound) : hxd.res.Sound), 0.75, null, null);
            if (inAir) {
                var owner4: Entity;
                owner4 = this.owner;
                var owner3: Entity;
                owner3 = this.owner;
                var p: HParticle;
                p = this.owner._level.fx.playAnimOld("fxAirDash", (owner4.cx + owner4.xr) * 24.0, (owner3.cy + owner3.yr) * 24.0, 1, 0.5, cast 1, true);
                var colorWeight: Float = 1.0;
                var value: Float = ({ var rgb1: UInt = 16777215; rgb1 >>> 16; } : UInt);
                var value2: Float = value + (({ var rgb2: UInt = 16776960; rgb2 >>> 16; } : UInt) - value) * colorWeight;
                p.r = Std.int((value2 > 0.0 ? value2 + 0.5 : (value2 < 0.0 ? value2 - 0.5 : 0.0))) / 255.0;
                var value3: Float = ({ var rgb1: UInt = 16777215; rgb1 >>> 8 & 255; } : UInt);
                var value4: Float = value3 + (({ var rgb2: UInt = 16776960; rgb2 >>> 8 & 255; } : UInt) - value3) * colorWeight;
                p.g = Std.int((value4 > 0.0 ? value4 + 0.5 : (value4 < 0.0 ? value4 - 0.5 : 0.0))) / 255.0;
                var value5: Float = ({ var rgb1: UInt = 16777215; rgb1 & 255; } : UInt);
                var value6: Float = value5 + (({ var rgb2: UInt = 16776960; rgb2 & 255; } : UInt) - value5) * colorWeight;
                p.b = Std.int((value6 > 0.0 ? value6 + 0.5 : (value6 < 0.0 ? value6 - 0.5 : 0.0))) / 255.0;
                p.a = 0.4;
                var pT: h2d.Tile;
                pT = p.t;
                pT.dx = -Std.int(0.5 * pT.width);
                pT.dy = -Std.int(0.7 * pT.height);
                p.animXr = 0.5;
                p.animYr = 0.7;
            }
            var cd3: tool.Cooldown = this.cd;
            var cd2: tool.Cooldown = this.cd;
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                itemData3 = (cast item5.getItemData());
            }
            cd3._setF(1382023168, cast(itemData3.props.duration, Float) / (isDown && inAir ? 2.0 : 1.0) * cd2.baseFps, false);
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                itemData4 = (cast item6.getItemData());
            }
            o.setAffectS(13, cast(itemData4.props.duration, Float) / (isDown && inAir ? 2.0 : 1.0) + 0.5);
            (cast this.owner : en.Hero).setAffectS(22, 4.0);
        }
        var diveAttackData: Rows.HeroSkillsRow = this.getDiveAttackData();
        this.diveSkill = new tool.mainSkills.ForcedDiveAttack((cast this.owner : en.Hero), this.owner._level.game, diveAttackData);
        (cast this.owner : en.Hero).heroSignals.diveCanceledSignal.add(this.destroy, true, null, null);
        (cast this.owner : en.Hero).heroSignals.diveAttackLandSignal.add(this.onOwnerDiveAttackLand, null, null, null);
    }

    public override function onEnd(): Void {
        super.onEnd();
        (cast this.owner : en.Hero).removeAllAffects(22);
        (cast this.owner : en.Hero).removeAllAffects(12);
    }

    public function onOwnerDiveAttackLand(): Void {
        (cast this.owner : en.Hero).removeAllAffects(12);
        this.owner.dx = this.owner.bdx = 0.0;
        this.stompStart = this.owner.cx + this.offsetCx;
        this.stompY = this.owner.cy;
        var ownerCx: Int = this.owner.cx;
        this.stompLeft = this.stompRight = ownerCx + 0.5;
        var map2: LevelMap = this.owner._level.map;
        var n: Int = this.owner.cx - 1;
        var stompY2: Int = this.stompY;
        var flag: Bool;
        if (!(map2.hasColl(n, stompY2))) {
            var map3: LevelMap = this.owner._level.map;
            var n2: Int = this.owner.cx - 1;
            var n3: Int = this.stompY + 1;
            flag = !(map3.hasColl(n2, n3));
        } else {
            flag = true;
        }
        if (flag) {
            this.stompLeft = -1.0;
        }
        var map5: LevelMap = this.owner._level.map;
        var n4: Int = this.owner.cx + 1;
        var stompY3: Int = this.stompY;
        var flag2: Bool;
        if (!(map5.hasColl(n4, stompY3))) {
            var map4: LevelMap = this.owner._level.map;
            var n5: Int = this.owner.cx + 1;
            var n6: Int = this.stompY + 1;
            flag2 = !(map4.hasColl(n5, n6));
        } else {
            flag2 = true;
        }
        if (flag2) {
            this.stompRight = -1.0;
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._unsetK(1377828864);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(1379926016, 2.0 * this.cd.baseFps, false);
        (cast this.owner : en.Hero).removeAllAffects(22);
        var owner: en.Hero = (cast this.owner : en.Hero);
        var itemData: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
        }
        owner.setAffectS(22, cast(itemData.props.buff, Float));
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(1382023168) && this.owner.dy >= 0.0) {
            this.owner.dy = 0.0;
        }
        if (!this.cd.fastCheck.exists(1382023168) && !this.cd.fastCheck.exists(1377828864) && !this.cd.fastCheck.exists(1379926016)) {
            var prevDx: Float = this.owner.dx;
            var prevBdx: Float = this.owner.bdx;
            var owner5: Entity = this.owner;
            var value: Float = this.startY - (owner5.cy + owner5.yr) * 24.0;
            var dist: Float = (value < 0.0 ? -value : value);
            var itemData: Rows.ItemRow2;
            if (this.item == null) {
                itemData = null;
            } else {
                var item3: tool.InventItem;
                item3 = this.item;
                itemData = (cast item3.getItemData());
            }
            var tie: Float = cast(itemData.props.height, Float) * 24.0;
            this.diveSkill.overrideHeightIgnored((dist < tie ? 0 : 1));
            this.diveSkill.prepare();
            var owner2: en.Hero = (cast this.owner : en.Hero);
            var itemData2: Rows.ItemRow2;
            if (this.item == null) {
                itemData2 = null;
            } else {
                var item4: tool.InventItem;
                item4 = this.item;
                itemData2 = (cast item4.getItemData());
            }
            owner2.disableRepellingForS(cast(itemData2.props.duration2, Float), null);
            var owner3: en.Hero = (cast this.owner : en.Hero);
            var itemData3: Rows.ItemRow2;
            if (this.item == null) {
                itemData3 = null;
            } else {
                var item5: tool.InventItem;
                item5 = this.item;
                itemData3 = (cast item5.getItemData());
            }
            owner3.setAffectS(11, cast(itemData3.props.duration2, Float));
            var owner4: en.Hero = (cast this.owner : en.Hero);
            var itemData4: Rows.ItemRow2;
            if (this.item == null) {
                itemData4 = null;
            } else {
                var item6: tool.InventItem;
                item6 = this.item;
                itemData4 = (cast item6.getItemData());
            }
            owner4.setAffectS(12, cast(itemData4.props.duration2, Float));
            this.owner.dx = prevDx;
            var owner6: Entity = this.owner;
            var itemData5: Rows.ItemRow2;
            if (this.item == null) {
                itemData5 = null;
            } else {
                var item7: tool.InventItem;
                item7 = this.item;
                itemData5 = (cast item7.getItemData());
            }
            owner6.bump(prevBdx, cast(itemData5.props.power2, Float), null);
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1382023168);
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(1377828864, 99999.0 * this.cd.baseFps, false);
        }
        var flag: Bool;
        if (this.cd.fastCheck.exists(1379926016) && (this.stompLeft != -1.0 || this.stompRight != -1.0)) {
            var cd4: tool.Cooldown = this.cd;
            var cd5: tool.Cooldown = this.cd;
            var itemData6: Rows.ItemRow2;
            if (this.item == null) {
                itemData6 = null;
            } else {
                var item8: tool.InventItem;
                item8 = this.item;
                itemData6 = (cast item8.getItemData());
            }
            var value2: Float = cast(itemData6.props.tick, Float) * cd5.baseFps;
            var flag2: Bool;
            if (cd4.fastCheck.exists(1384120320)) {
                flag2 = true;
            } else {
                cd4._setF(1384120320, value2, false);
                flag2 = false;
            }
            flag = !flag2;
        } else {
            flag = false;
        }
        if (flag) {
            var itemData7: Rows.ItemRow2;
            if (this.item == null) {
                itemData7 = null;
            } else {
                var item9: tool.InventItem;
                item9 = this.item;
                itemData7 = (cast item9.getItemData());
            }
            this.stompHit(itemData7, this.stompLeft, this.stompY, -1);
            var itemData8: Rows.ItemRow2;
            if (this.item == null) {
                itemData8 = null;
            } else {
                var item10: tool.InventItem;
                item10 = this.item;
                itemData8 = (cast item10.getItemData());
            }
            this.stompHit(itemData8, this.stompRight, this.stompY, 1);
            if (this.stompLeft != -1.0) {
                var stompLeft2: Float;
                var rtBatchstompLeft = this;
                stompLeft2 = rtBatchstompLeft.stompLeft;
                var itemData9: Rows.ItemRow2;
                if (this.item == null) {
                    itemData9 = null;
                } else {
                    var item11: tool.InventItem;
                    item11 = this.item;
                    itemData9 = (cast item11.getItemData());
                }
                rtBatchstompLeft.stompLeft = stompLeft2 - cast(itemData9.props.speed, Float);
                var stompLeft3: Float;
                stompLeft3 = this.stompLeft;
                var stompStart2: Float;
                stompStart2 = this.stompStart;
                var itemData10: Rows.ItemRow2;
                if (this.item == null) {
                    itemData10 = null;
                } else {
                    var item12: tool.InventItem;
                    item12 = this.item;
                    itemData10 = (cast item12.getItemData());
                }
                var flag3: Bool;
                if (!(stompStart2 - cast(itemData10.props.distance, Float) >= stompLeft3)) {
                    var map2: LevelMap;
                    map2 = this.owner._level.map;
                    var stompLeft4: Int;
                    stompLeft4 = Std.int(this.stompLeft);
                    var stompY2: Int;
                    stompY2 = this.stompY;
                    flag3 = map2.hasColl(stompLeft4, stompY2) && !this.checkIfCanDestroyCollision(Std.int(this.stompLeft), this.stompY);
                } else {
                    flag3 = true;
                }
                var flag4: Bool;
                if (!flag3) {
                    var map3: LevelMap;
                    map3 = this.owner._level.map;
                    var stompLeft5: Int;
                    stompLeft5 = Std.int(this.stompLeft);
                    var n: Int;
                    n = this.stompY + 1;
                    flag4 = !(map3.hasColl(stompLeft5, n));
                } else {
                    flag4 = true;
                }
                if (flag4) {
                    this.stompLeft = -1.0;
                }
            }
            if (this.stompRight != -1.0) {
                var stompRight2: Float;
                var rtBatchstompRight = this;
                stompRight2 = rtBatchstompRight.stompRight;
                var itemData11: Rows.ItemRow2;
                if (this.item == null) {
                    itemData11 = null;
                } else {
                    var item13: tool.InventItem;
                    item13 = this.item;
                    itemData11 = (cast item13.getItemData());
                }
                rtBatchstompRight.stompRight = stompRight2 + cast(itemData11.props.speed, Float);
                var stompRight3: Float;
                stompRight3 = this.stompRight;
                var stompStart3: Float;
                stompStart3 = this.stompStart;
                var itemData12: Rows.ItemRow2;
                if (this.item == null) {
                    itemData12 = null;
                } else {
                    var item14: tool.InventItem;
                    item14 = this.item;
                    itemData12 = (cast item14.getItemData());
                }
                var flag5: Bool;
                if (!(stompRight3 >= stompStart3 + cast(itemData12.props.distance, Float))) {
                    var map4: LevelMap;
                    map4 = this.owner._level.map;
                    var stompRight4: Int;
                    stompRight4 = Std.int(this.stompRight);
                    var stompY3: Int;
                    stompY3 = this.stompY;
                    flag5 = map4.hasColl(stompRight4, stompY3) && !this.checkIfCanDestroyCollision(Std.int(this.stompRight), this.stompY);
                } else {
                    flag5 = true;
                }
                var flag6: Bool;
                if (!flag5) {
                    var map5: LevelMap;
                    map5 = this.owner._level.map;
                    var stompRight5: Int;
                    stompRight5 = Std.int(this.stompRight);
                    var n2: Int;
                    n2 = this.stompY + 1;
                    flag6 = !(map5.hasColl(stompRight5, n2));
                } else {
                    flag6 = true;
                }
                if (flag6) {
                    this.stompRight = -1.0;
                }
            }
        }
        if (this.stompLeft == -1.0 && this.stompRight == -1.0 && !this.cd.fastCheck.exists(1382023168) && !this.cd.fastCheck.exists(1377828864) && !this.destroyed) {
            this.destroyed = true;
            if (!this.owner.destroyed && this.owner._level != null) {
                this.onEnd();
            }
        }
    }

    public function checkIfCanDestroyCollision(caseX: Int, caseY: Int): Bool {
        var destroyedCollision: Bool = false;
        var flag: Bool;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                flag = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == caseX && entity.cy == caseY) {
                    var owner2: en.Hero;
                    owner2 = (cast this.owner : en.Hero);
                    var itemData: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData = null;
                    } else {
                        var item3: tool.InventItem;
                        item3 = this.item;
                        itemData = (cast item3.getItemData());
                    }
                    tool.atk.AttackUtils.createFromHeroAndHit(owner2, itemData.props.power, null, entity);
                    if (Std.is(entity, en.inter.BreakableTile)) {
                        destroyedCollision = true;
                    }
                    for (nearEntity in this.owner._level.listCurrentQuadElements) {
                        if (nearEntity.cx == caseX && nearEntity.cy == caseY - 1 || nearEntity.cx == caseX && nearEntity.cy == caseY - 2) {
                            var owner3: en.Hero;
                            owner3 = (cast this.owner : en.Hero);
                            var itemData2: Rows.ItemRow2;
                            if (this.item == null) {
                                itemData2 = null;
                            } else {
                                var item4: tool.InventItem;
                                item4 = this.item;
                                itemData2 = (cast item4.getItemData());
                            }
                            tool.atk.AttackUtils.createFromHeroAndHit(owner3, itemData2.props.power, null, nearEntity);
                        }
                    }
                }
            }
        }
        return destroyedCollision;
    }

    public function stompHit(inf: Rows.ItemRow2, scx: Float, scy: Int, dir: Int): Void {
        if (inf.props.distance != null) {
            var value: Float = scx - this.stompStart;
            var varPow: Float;
            var pow: Float = 1.0 - (value < 0.0 ? -value : value) / cast(inf.props.distance, Float);
            varPow = pow;
        }
        this.owner._level.fx.khStomp((scx + 0.5) * 24.0, (scy + 1) * 24, this.fxRc, this.fxC, this.fxBigRockTile, this.fxSmallRockTile);
        var audioTmp = this.owner._level.lAudio;
        var loaderTmp = hxd.Res.get_loader();
        audioTmp.playEventAt((cast loaderTmp.loadCache("sfx/active/stomp_char3.wav", hxd.res.Sound) : hxd.res.Sound), scx * 24.0, scy * 24, null, null, null);
        this.owner._level.viewport.shakeS(0.0, 0.3, 1.0);
        var owner2: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            if (e2.life > 0 && !e2.destroyed && e2.canBeHitBy(this.owner) && e2.cy >= scy - 1 && scy >= e2.cy) {
                var value2: Float = (e2.cx + e2.xr) * 24.0 - scx * 24.0;
                var flag: Bool;
                if ((value2 < 0.0 ? -value2 : value2) <= 48.0) {
                    var e1Cd: tool.Cooldown;
                    e1Cd = e2.cd;
                    var n: Int;
                    n = 1386217472 | (this.item.permanentId & 2097151);
                    var value3: Float;
                    value3 = cast(inf.props.effectCD, Float) * e2.cd.baseFps;
                    var flag2: Bool;
                    if (e1Cd.fastCheck.exists(n)) {
                        flag2 = true;
                    } else {
                        var value4: Float;
                        e1Cd._setF(n, value3, false);
                        flag2 = false;
                    }
                    flag = !flag2;
                } else {
                    flag = false;
                }
                if (flag) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromHeroItem((cast this.owner : en.Hero), this.item, inf.props.power);
                    a.addTag(7);
                    a.addTag(9);
                    a.addTag(14);
                    tool.atk.AttackUtils.hit(a, e2);
                    if (a.isSuccess()) {
                        var owner3: Entity;
                        owner3 = this.owner;
                        var dir2: Int = (e2 == null ? owner3.dir : ((e2.cx + e2.xr) * 24.0 < (owner3.cx + owner3.xr) * 24.0 ? -1 : 1));
                        e2.bump(dir2 * cast(inf.props.bump, Float), 0.3, null);
                    }
                }
            }
        }
        var flag3: Bool;
        if (this.owner._level != null) {
            var n2: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (n2 != null) {
                flag3 = infosFlagsProps.gameplayFlags & 1 << cast(n2, Int) != 0;
            } else {
                if (null != null) {
                    flag3 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (null != null) {
                        flag3 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
                    } else {
                        if (null != null) {
                            flag3 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag3 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag3 = false;
        }
        if (flag3) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                if (entity.cx == Std.int(scx + dir) && entity.cy == scy) {
                    tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), inf.props.power, null, entity);
                    for (nearEntity in this.owner._level.listCurrentQuadElements) {
                        if (nearEntity.cx == Std.int(scx + dir) && nearEntity.cy == scy - 1 || nearEntity.cx == Std.int(scx + dir) && nearEntity.cy == scy - 2) {
                            tool.atk.AttackUtils.createFromHeroAndHit((cast this.owner : en.Hero), inf.props.power, null, nearEntity);
                        }
                    }
                }
            }
        }
    }

    public function getDiveAttackData(): Rows.HeroSkillsRow {
        var rtBatchRecord: { var id: String; var name: String; var props: { var coyoteTime: Float; var globalShieldRallyMalus: Float; var gravityFactor: Float; var heroLife: Float; var onHitGlobalShield: Float; var rallyLossPct: Float; var rallyLossTick: Float; var rallyPerHit: Float; var rallyPerHitCap: Float; var runSpd: Float; var speedComboClimb: Float; var speedComboDecayKills: Int; var speedComboDecayTime: Float; var speedComboMaxMobs: Float; var speedComboRoll: Float; var speedComboRun: Float; var unrallyableDamage: Float; }; var skills: Array<DynElem>; var sounds: { var death: String; var dmg: String; var duck: String; var fall: String; var stun: String; }; } = cast Data.hero.byId.get("Beheaded");
        var rtBatchList = (cast rtBatchRecord.skills : Array<Rows.HeroSkillsRow>);
        var rtBatchPos = 0;
        while (rtBatchPos < rtBatchList.length) {
            var skill = rtBatchList[rtBatchPos++];
            if (skill.skill == "DiveAttack") {
                return skill;
            }
        }
        tool.log.LogUtils.logError("Dive Attack skill data not found", cast { fileName: "src/pow/SeismicStomp.hx", lineNumber: 213, className: "pow.SeismicStomp", methodName: "getDiveAttackData" });
        return null;
    }

    public override function postUpdate(): Void {
        var flag: Bool;
        var value: Float;
        var get2: tool.Cooldown.ToolCdInst;
        var cdInst: tool.Cooldown.ToolCdInst;
        var flag2: Bool;
        super.postUpdate();
        if (this.cd.fastCheck.exists(1377828864)) {
            var cd2: tool.Cooldown = this.cd;
            var value2: Float = 0.001 * this.cd.baseFps;
            if (cd2.fastCheck.exists(1388314624)) {
                flag = true;
            } else {
                cd2._setF(1388314624, value2, false);
                flag = false;
            }
            flag2 = !flag;
        } else {
            flag2 = false;
        }
        if (flag2) {
            tool.OnionSkin.fromEntity(this.owner, null, 16737860, cast 1, 0.5);
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        (cast this.owner : en.Hero).heroSignals.diveCanceledSignal.remove(this.destroy);
        (cast this.owner : en.Hero).heroSignals.diveAttackLandSignal.remove(this.onOwnerDiveAttackLand);
    }
}
