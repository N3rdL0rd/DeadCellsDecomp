// This file has been completely decompiled.
package pow;

import level.LevelAudio;
import ui.HUD;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import ui.hud.Skill;
import Power;
import tool.Cooldown.Weapon;
import en.Active;

class DamageAura extends Power {
    public var parts: Array<HSprite>;
    @:s public var ang: Float = 0.0;
    @:s public var distScale: Float = 0.0;
    @:s public var range: Float;

    public function new(owner: Entity, i: tool.InventItem) {
        super(owner, i);
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        super.setDurationS(super.getModifiedDuration(cast(itemData.props.duration, Float)));
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        this.range = cast(itemData2.props.distance, Float) * 24.0;
        this.owner._level.lAudio.playEventAt(hxd.Res.sfx.active.active_laceration, (owner.cx + owner.xr) * 24.0, (owner.cy + owner.yr) * 24.0 - owner.hei * 0.5, 0.5, null, null);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().hideIcon();
        }
    }

    public function get_hudSkill(): Skill {
        var inventoryNbActives: Int = (cast this.owner : en.Hero).inventory.nbActives;
        for (i in 0...inventoryNbActives) {
            var owner: en.Hero;
            owner = (cast this.owner : en.Hero);
            var inventory: tool.Inventory;
            inventory = owner.inventory;
            if (owner.inventory.getActiveOn(i) == this.item) {
                return HUD.ME.skillPowers[i];
            }
        }
        return null;
    }

    public override function shouldChangeLevelWithHero(): Bool {
        return true;
    }

    public override function onEnd(): Void {
        super.onEnd();
        if (this.parts != null) {
            for (e in this.parts) {
                var level2: pr.Level;
                level2 = this.owner._level;
                var fx2: Fx;
                fx2 = level2.fx;
                level2.fx.smallIceExplosion(e.x, e.y, 8560063);
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
        var lAudio: LevelAudio = this.owner._level.lAudio;
        var loadCache: hxd.res.Sound = hxd.Res.sfx.active.active_laceration_end;
        var owner3: Entity = this.owner;
        var owner2: Entity = this.owner;
        lAudio.playEventAt(loadCache, (owner3.cx + owner3.xr) * 24.0, (owner2.cy + owner2.yr) * 24.0 - owner2.hei * 0.5, 0.5, null, null);
        (cast this.owner : en.Hero).startCooldownForItem(this.item, null);
        if (this.get_hudSkill() != null) {
            this.get_hudSkill().showIcon();
        }
    }

    public override function onDispose(): Void {
        super.onDispose();
        if (this.parts != null) {
            for (e in this.parts) {
                if (e != null && e.parent != null) {
                    e.parent.removeChild(e);
                }
            }
        }
    }

    public override function postUpdate(): Void {
        var flag: Bool;
        var itemData: Rows.ItemRow2;
        var itemData2: Rows.ItemRow2;
        super.postUpdate();
        if (this.parts == null) {
            this.parts = ([] : Array<HSprite>);
        }
        var cd2: tool.Cooldown = this.cd;
        var frames: Float = 0.06 * this.cd.baseFps;
        if (cd2.has("fx")) {
            flag = true;
        } else {
            cd2.setF("fx", frames, false);
            flag = false;
        }
        if (!flag) {
            this.owner._level.fx.damageAura(this.owner, this.range, 7961032, 0.3);
        }
        if (this.item == null) {
            itemData = null;
        } else {
            var item3: tool.InventItem = this.item;
            itemData = (cast item3.getItemData());
        }
        var propsCount: Null<Int> = itemData.props.count;
        for (i in 0...cast(propsCount, Int)) {
            var parts: Array<HSprite> = cast this.parts;
            var n: Int = parts.length;
            var e: HSprite = parts[i];
            if (e == null) {
                var assetsGameElements: SpriteLib = Assets.gameElements;
                var rtSpriteRandom: ((Int) -> Int) = null;
                var rtSpriteParent: h2d.Object = null;
                var rtSpriteZero: Int = 0;
                if (rtSpriteZero < 0 || !assetsGameElements.groups.exists("auraShard") || (assetsGameElements.groups.get("auraShard") : LibGroup).frames.length <= rtSpriteZero) {
                    throw "Unknown group " + "auraShard";
                }
                var rtSpriteRandom2: ((Int) -> Int) = (rtSpriteRandom == null ? Std.random : rtSpriteRandom);
                n = (assetsGameElements.groups.get("auraShard") : LibGroup).frames.length;
                n = rtSpriteRandom2(n);
                var n2: Null<Int> = n;
                var rtSpriteSmooth: Null<Bool> = null;
                if (n2 == null) {
                    n2 = 0;
                }
                var hSprite: HSprite = new HSprite(assetsGameElements, "auraShard", n2);
                if (rtSpriteParent != null) {
                    rtSpriteParent.addChild(hSprite);
                }
                var pivot: SpritePivot = hSprite.pivot;
                pivot.centerFactorX = 0.0;
                pivot.centerFactorY = 0.0;
                pivot.usingFactor = true;
                pivot.isUndefined = false;
                if (rtSpriteSmooth != null) {
                    hSprite.smooth = rtSpriteSmooth;
                }
                e = hSprite;
                var ePivot: SpritePivot = e.pivot;
                ePivot.centerFactorX = 0.5;
                ePivot.centerFactorY = 0.5;
                ePivot.usingFactor = true;
                ePivot.isUndefined = false;
                this.owner._level.scroller.addChildAt(e, Const.DP_FOREGROUND);
                this.parts.push(e);
            }
            var a: Float = this.ang + 6.28 * i / this.parts.length;
            var owner2: Entity = this.owner;
            var value2: Float = (owner2.spr != null ? owner2.spr.x : (owner2.cx + owner2.xr) * 24.0);
            var value3: Float = Math.cos(a) * this.range * this.distScale;
            e.x = value2 + value3 * (i % 2 == 0 ? 0.55 : 1.0);
            var owner3: Entity = this.owner;
            var value4: Float = (owner3.spr != null ? owner3.spr.y : (owner3.cy + owner3.yr) * 24.0);
            var value5: Float = value4 - this.owner.hei * 0.5;
            var value6: Float = Math.sin(a) * this.range * this.distScale;
            e.y = value5 + value6 * (i % 2 == 0 ? 0.7 : 1.0);
            e.alpha = (i % 2 == 0 ? 0.6 : 1.0);
            e.rotation = a;
        }
        var value7: Float = (1.0 - this.distScale) * 0.2;
        this.distScale += value7;
        var ang: Float = this.ang;
        if (this.item == null) {
            itemData2 = null;
        } else {
            var item4: tool.InventItem = this.item;
            itemData2 = (cast item4.getItemData());
        }
        this.ang = ang + cast(itemData2.props.speed, Float) * this.owner._level.tmod;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var owner2: Entity = this.owner;
        var e: tool.Team.TeamIterator;
        if (owner2._team == null) {
            e = null;
        } else {
            var team: tool.Team = owner2._team;
            e = team.opponentsIterator.reset(team);
        }
        var enumParam: String;
        while (e.hasNext()) {
            var e2: Entity;
            e2 = e.next();
            var owner5: Entity = this.owner;
            var e1CanBeHitBy: Bool = e2.canBeHitBy(this.owner);
            var flag: Bool;
            if (e1CanBeHitBy) {
                var owner4: Entity = this.owner;
                var dist: Float;
                if (e2 == null) {
                    dist = 99999.0;
                } else {
                    var cx2: Int;
                    cx2 = owner4.cx;
                    var cx3: Float;
                    cx3 = owner4.cx;
                    var xr2: Float;
                    xr2 = owner4.xr;
                    var value2: Float;
                    value2 = (cx3 + owner4.xr) * 24.0;
                    var cy2: Int;
                    cy2 = owner4.cy;
                    var cy3: Float;
                    cy3 = owner4.cy;
                    var yr2: Float;
                    yr2 = owner4.yr;
                    var value3: Float;
                    value3 = (cy3 + owner4.yr) * 24.0;
                    var hei2: Float;
                    hei2 = owner4.hei;
                    var value4: Float;
                    value4 = value3 - owner4.hei * 0.5;
                    var e1Cx: Int;
                    e1Cx = e2.cx;
                    var e1Cx2: Float;
                    e1Cx2 = e2.cx;
                    var e1Xr: Float;
                    e1Xr = e2.xr;
                    var value5: Float;
                    value5 = (e1Cx2 + e2.xr) * 24.0;
                    var e1Cy2: Int;
                    e1Cy2 = e2.cy;
                    var e1Cy3: Float;
                    e1Cy3 = e2.cy;
                    var e1Yr: Float;
                    e1Yr = e2.yr;
                    var value6: Float;
                    value6 = (e1Cy3 + e2.yr) * 24.0;
                    var e1Hei: Float;
                    e1Hei = e2.hei;
                    var value7: Float;
                    value7 = e2.hei * 0.5;
                    dist = Math.sqrt((value2 - value5) * (value2 - value5) + (value4 - (value6 - value7)) * (value4 - (value6 - value7)));
                }
                var e1Radius: Float = e2.radius;
                flag = dist <= this.range + e2.radius * 0.8;
            } else {
                flag = false;
            }
            var tr0_var361_2: Bool;
            if (flag && !e2.cd.has("dmgAura")) {
                var owner7: Entity = this.owner;
                var levelMap: level.LevelMap;
                var levelMap2: level.LevelMap;
                var levelMap3: level.LevelMap;
                var levelMap4: level.LevelMap;
                var fastSpot: level.LevelTypes.SpotFlags;
                var levelMap5: level.LevelMap;
                var levelMap6: level.LevelMap;
                var levelMap7: level.LevelMap;
                var fastSpot2: level.LevelTypes.SpotFlags;
                var tr0_var354: Int;
                var levelMap8: level.LevelMap;
                var levelMap9: level.LevelMap;
                var levelMap10: level.LevelMap;
                var fastSpot3: level.LevelTypes.SpotFlags;
                var levelMap11: level.LevelMap;
                var levelMap12: level.LevelMap;
                var levelMap13: level.LevelMap;
                var fastSpot4: level.LevelTypes.SpotFlags;
                var tr0_var615: Int;
                var tr0_rtFlag0:Bool = false;
                var tr0_rtLimit0:Null<Int> = null;
                var tr0_rtOwner0:Entity = owner7;
                var hasColl: Bool;
                if (Std.is(e2, en.inter.Door) || Std.is(e2, en.active.EtheralDoorSocle)) {
                    if (owner7._level == null) {
                        levelMap = null;
                    } else {
                        levelMap = owner7._level.map;
                    }
                    var tr0_eCx: Int = e2.cx;
                    var tr0_eCy: Int = e2.cy;
                    hasColl = levelMap.hasColl(tr0_eCx, tr0_eCy);
                } else {
                    hasColl = false;
                }
                if (hasColl) {
                    tr0_var361_2 = owner7.sightCheckCase(e2.cx - 1, e2.cy, (null : Null<Int>)) || owner7.sightCheckCase(e2.cx + 1, e2.cy, (null : Null<Int>));
                } else {
                    var ownerCx: Int = Std.int((owner7.cx + owner7.xr) * 24.0 / 24.0);
                    var ownerCenterCy: Int = Std.int(((owner7.cy + owner7.yr) * 24.0 - owner7.hei * 0.5) / 24.0);
                    var eCx: Int = Std.int((e2.cx + e2.xr) * 24.0 / 24.0);
                    var eCenterCy: Int = Std.int(((e2.cy + e2.yr) * 24.0 - e2.hei * 0.5) / 24.0);
                    if (tr0_rtLimit0 != null) {
                        var tr0_var127: Int = ownerCx;
                        var tr0_var29: Int = ownerCenterCy;
                        var tr0_var30: Int = eCx;
                        var tr0_var31: Int = eCenterCy;
                        if ((owner7 : Entity)._level == null) {
                            levelMap2 = null;
                        } else {
                            levelMap2 = (owner7 : Entity)._level.map;
                        }
                        var tr0_var37: Bool;
                        if (!(ownerCx >= 0 && ownerCx < levelMap2.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap2.hei) || levelMap2.hasColl(ownerCx, ownerCenterCy) && levelMap2.collisions[ownerCx + ownerCenterCy * levelMap2.wid] & 4 == 0) {
                            if (tr0_rtFlag0) {
                                if ((owner7 : Entity)._level == null) {
                                    levelMap3 = null;
                                } else {
                                    levelMap3 = (owner7 : Entity)._level.map;
                                }
                                if (ownerCx >= 0 && ownerCx < levelMap3.wid && ownerCenterCy >= 0 && ownerCenterCy < levelMap3.hei) {
                                    if (levelMap3.collisions[ownerCx + ownerCenterCy * levelMap3.wid] & 8 != 0) {
                                        if (levelMap3.hasColl(ownerCx, ownerCenterCy + 1)) {
                                            var tr0_rtIndex = ownerCenterCy - 1;
                                            tr0_var37 = ownerCx >= 0 && ownerCx < levelMap3.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap3.hei && levelMap3.collisions[ownerCx + (tr0_rtIndex) * levelMap3.wid] & 512 != 0;
                                        } else {
                                            tr0_var37 = true;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = false;
                                }
                            } else {
                                tr0_var37 = false;
                            }
                        } else {
                            tr0_var37 = true;
                        }
                        var tr0_var40: Bool;
                        if (!tr0_var37) {
                            if ((owner7 : Entity)._level == null) {
                                levelMap4 = null;
                            } else {
                                levelMap4 = (owner7 : Entity)._level.map;
                            }
                            var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                            var cellIdx: Int = ownerCx + ownerCenterCy * levelMap4.wid;
                            if (cellIdx >= levelMap4.fastSpots.length) {
                                tr0_var40 = false;
                            } else {
                                fastSpot = levelMap4.fastSpots[cellIdx];
                                if (fastSpot != null && (tr0_var217 > 31 ? fastSpot.high : fastSpot.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                            }
                        } else {
                            tr0_var40 = true;
                        }
                        var tr0_var341: Bool;
                        if (tr0_var40) {
                            if ((owner7 : Entity)._level == null) {
                                levelMap5 = null;
                            } else {
                                levelMap5 = (owner7 : Entity)._level.map;
                            }
                            var tr0_var44: Bool;
                            if (!(eCx >= 0 && eCx < levelMap5.wid && eCenterCy >= 0 && eCenterCy < levelMap5.hei) || levelMap5.hasColl(eCx, eCenterCy) && levelMap5.collisions[eCx + eCenterCy * levelMap5.wid] & 4 == 0) {
                                if (tr0_rtFlag0) {
                                    if ((owner7 : Entity)._level == null) {
                                        levelMap6 = null;
                                    } else {
                                        levelMap6 = (owner7 : Entity)._level.map;
                                    }
                                    if (eCx >= 0 && eCx < levelMap6.wid && eCenterCy >= 0 && eCenterCy < levelMap6.hei) {
                                        if (levelMap6.collisions[eCx + eCenterCy * levelMap6.wid] & 8 != 0) {
                                            if (levelMap6.hasColl(eCx, eCenterCy + 1)) {
                                                var tr0_rtIndex = eCenterCy - 1;
                                                tr0_var44 = eCx >= 0 && eCx < levelMap6.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap6.hei && levelMap6.collisions[eCx + (tr0_rtIndex) * levelMap6.wid] & 512 != 0;
                                            } else {
                                                tr0_var44 = true;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = false;
                                    }
                                } else {
                                    tr0_var44 = false;
                                }
                            } else {
                                tr0_var44 = true;
                            }
                            var tr0_var45: Bool;
                            if (!tr0_var44) {
                                if ((owner7 : Entity)._level == null) {
                                    levelMap7 = null;
                                } else {
                                    levelMap7 = (owner7 : Entity)._level.map;
                                }
                                var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                var cellIdx: Int = eCx + eCenterCy * levelMap7.wid;
                                if (cellIdx >= levelMap7.fastSpots.length) {
                                    tr0_var45 = false;
                                } else {
                                    fastSpot2 = levelMap7.fastSpots[cellIdx];
                                    if (fastSpot2 != null && (tr0_var324 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                }
                            } else {
                                tr0_var45 = true;
                            }
                            tr0_var341 = !tr0_var45;
                        } else {
                            tr0_var341 = true;
                        }
                        if (tr0_var341) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = eCenterCy - ownerCenterCy;
                            var diff2: Int = eCx - ownerCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var350: Bool = absDiff > absDiff2;
                            if (tr0_var350) {
                                tr0_var127 = ownerCenterCy;
                                tr0_var29 = ownerCx;
                                tr0_var30 = eCenterCy;
                                tr0_var31 = eCx;
                            }
                            if (tr0_var30 < tr0_var127) {
                                var tr0_var351: Int = tr0_var127;
                                tr0_var127 = tr0_var30;
                                tr0_var30 = tr0_var351;
                                var tr0_var352: Int = tr0_var29;
                                tr0_var29 = tr0_var31;
                                tr0_var31 = tr0_var352;
                            }
                            var diff3: Int = tr0_var30 - tr0_var127;
                            var diff4: Int = tr0_var31 - tr0_var29;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var360: Int = Math.floor(diff3 / 2.0);
                            var tr0_var49: Int = tr0_var29;
                            var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                            var tr0_var361: Bool = true;
                            if (tr0_var350) {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap8 = null;
                                    } else {
                                        levelMap8 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var58: Bool;
                                    if (!(tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (tr0_var49 >= 0 && tr0_var49 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[tr0_var49 + i * levelMap8.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap9 = null;
                                            } else {
                                                levelMap9 = tr0_rtOwner0._level.map;
                                            }
                                            if (tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                                if (levelMap9.collisions[tr0_var49 + i * levelMap9.wid] & 8 != 0) {
                                                    if (levelMap9.hasColl(tr0_var49, i + 1)) {
                                                        var tr0_rtIndex = i - 1;
                                                        tr0_var58 = tr0_var49 >= 0 && tr0_var49 < levelMap9.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap9.hei && levelMap9.collisions[tr0_var49 + (tr0_rtIndex) * levelMap9.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var58 = true;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = false;
                                            }
                                        } else {
                                            tr0_var58 = false;
                                        }
                                    } else {
                                        tr0_var58 = true;
                                    }
                                    var tr0_var60: Bool;
                                    if (!tr0_var58) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap10 = null;
                                        } else {
                                            levelMap10 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = tr0_var49 + i * levelMap10.wid;
                                        if (cellIdx >= levelMap10.fastSpots.length) {
                                            tr0_var60 = false;
                                        } else {
                                            fastSpot3 = levelMap10.fastSpots[cellIdx];
                                            if (fastSpot3 != null && (tr0_var453 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                        }
                                    } else {
                                        tr0_var60 = true;
                                    }
                                    if (!tr0_var60) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var127...(tr0_var30 + 1)) {
                                    if (tr0_rtOwner0._level == null) {
                                        levelMap11 = null;
                                    } else {
                                        levelMap11 = tr0_rtOwner0._level.map;
                                    }
                                    var tr0_var571: Bool;
                                    if (!(i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei) || (i >= 0 && i < levelMap11.wid && tr0_var49 >= 0 && tr0_var49 < levelMap11.hei ? levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i + tr0_var49 * levelMap11.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if (tr0_rtOwner0._level == null) {
                                                levelMap12 = null;
                                            } else {
                                                levelMap12 = tr0_rtOwner0._level.map;
                                            }
                                            if (i >= 0 && i < levelMap12.wid && tr0_var49 >= 0 && tr0_var49 < levelMap12.hei) {
                                                if (levelMap12.collisions[i + tr0_var49 * levelMap12.wid] & 8 != 0) {
                                                    if (levelMap12.hasColl(i, tr0_var49 + 1)) {
                                                        var tr0_rtIndex = tr0_var49 - 1;
                                                        tr0_var571 = i >= 0 && i < levelMap12.wid && tr0_rtIndex >= 0 && tr0_rtIndex < levelMap12.hei && levelMap12.collisions[i + (tr0_rtIndex) * levelMap12.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var571 = true;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = false;
                                            }
                                        } else {
                                            tr0_var571 = false;
                                        }
                                    } else {
                                        tr0_var571 = true;
                                    }
                                    var tr0_var581: Bool;
                                    if (!tr0_var571) {
                                        if (tr0_rtOwner0._level == null) {
                                            levelMap13 = null;
                                        } else {
                                            levelMap13 = tr0_rtOwner0._level.map;
                                        }
                                        var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                        var cellIdx: Int = i + tr0_var49 * levelMap13.wid;
                                        if (cellIdx >= levelMap13.fastSpots.length) {
                                            tr0_var581 = false;
                                        } else {
                                            fastSpot4 = levelMap13.fastSpots[cellIdx];
                                            if (fastSpot4 != null && (tr0_var575 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                        }
                                    } else {
                                        tr0_var581 = true;
                                    }
                                    if (!tr0_var581) {
                                        tr0_var361 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var360 - absDiff4;
                                    tr0_var360 = diff;
                                    if (diff < 0) {
                                        tr0_var49 += tr0_var50;
                                        tr0_var360 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var361;
                        }
                    } else {
                        var tr0_var598: Int = ownerCx;
                        var tr0_var599: Int = ownerCenterCy;
                        var tr0_var600: Int = eCx;
                        var tr0_var601: Int = eCenterCy;
                        var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? owner7.isPositionEmptyWithoutOneWay : owner7.isPositionEmpty);
                        if (!(tr0_var61(ownerCx, ownerCenterCy) && tr0_var61(eCx, eCenterCy))) {
                            tr0_var361_2 = false;
                        } else {
                            var diff: Int = eCenterCy - ownerCenterCy;
                            var diff2: Int = eCx - ownerCx;
                            var absDiff: Int = (diff < 0 ? -diff : diff);
                            var absDiff2: Int = (diff2 < 0 ? -diff2 : diff2);
                            var tr0_var611: Bool = absDiff > absDiff2;
                            if (tr0_var611) {
                                tr0_var598 = ownerCenterCy;
                                tr0_var599 = ownerCx;
                                tr0_var600 = eCenterCy;
                                tr0_var601 = eCx;
                            }
                            if (tr0_var600 < tr0_var598) {
                                var tr0_var612: Int = tr0_var598;
                                tr0_var598 = tr0_var600;
                                tr0_var600 = tr0_var612;
                                var tr0_var613: Int = tr0_var599;
                                tr0_var599 = tr0_var601;
                                tr0_var601 = tr0_var613;
                            }
                            var diff3: Int = tr0_var600 - tr0_var598;
                            var diff4: Int = tr0_var601 - tr0_var599;
                            var absDiff3: Int = (diff4 < 0 ? -diff4 : diff4);
                            var absDiff4: Int = Math.floor(absDiff3);
                            var tr0_var623: Int = Math.floor(diff3 / 2.0);
                            var tr0_var624: Int = tr0_var599;
                            var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                            var tr0_var626: Bool = true;
                            if (tr0_var611) {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(tr0_var624, i)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            } else {
                                for (i in tr0_var598...(tr0_var600 + 1)) {
                                    if (!tr0_var61(i, tr0_var624)) {
                                        tr0_var626 = false;
                                        break;
                                    }
                                    var diff: Int = tr0_var623 - absDiff4;
                                    tr0_var623 = diff;
                                    if (diff < 0) {
                                        tr0_var624 += tr0_var625;
                                        tr0_var623 += diff3;
                                    }
                                }
                            }
                            tr0_var361_2 = tr0_var626;
                        }
                    }
                }
            } else {
                tr0_var361_2 = false;
            }
            if (tr0_var361_2) {
                var owner8: Entity = this.owner;
                var item3: tool.InventItem = this.item;
                var itemData: Rows.ItemRow2;
                if (this.item == null) {
                    itemData = null;
                } else {
                    var item4: tool.InventItem;
                    item4 = this.item;
                    if (item4._itemData == null) {
                        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem = Data.item;
                        enumParam = item4.getKindId();
                        var byId2: haxe.ds.StringMap<Dynamic>;
                        byId2 = dataItem.byId;
                        item4._itemData = dataItem.byId.get(enumParam);
                    }
                    itemData = (cast item4._itemData);
                }
                var props2: Rows.ItemRowProps = itemData.props;
                var propsDps: Dynamic = itemData.props.dps;
                var propsDps3: Float;
                var trR0_var2: libs.Rand = null;
                var trR0_var3: Bool = false;
                if (propsDps == null) {
                    propsDps3 = 0.0;
                } else {
                    var trR0_typeof2: Type.ValueType = Type.typeof(propsDps);
                    switch (trR0_typeof2) {
                        case TInt, TFloat:
                            propsDps3 = cast(propsDps, Float);
                        case TBool:
                            propsDps3 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                        case TClass(Array):
                            var trR0_var15: Array<Float>;
                            trR0_var15 = propsDps;
                            if (trR0_var15.length == 1) {
                                if (trR0_var3 || Cdb.NO_RANDOM) {
                                    propsDps3 = trR0_var15[0];
                                } else {
                                    var trR0_var41: Float = trR0_var15[0];
                                    var trR0_var19: Float;
                                    if (trR0_var2 == null) {
                                        trR0_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                    } else {
                                        var trR0_var51: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var51;
                                        trR0_var19 = 0.9 + ((Std.int(trR0_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                    }
                                    var trR0_var63: Float = trR0_var41 * trR0_var19;
                                    propsDps3 = (Type.typeof(trR0_var15[0]) == Type.ValueType.TInt ? Std.int((trR0_var63 > 0.0 ? trR0_var63 + 0.5 : (trR0_var63 < 0.0 ? trR0_var63 - 0.5 : 0.0))) : trR0_var63);
                                }
                            } else {
                                if (trR0_var3) {
                                    propsDps3 = (trR0_var15[0] + trR0_var15[1]) * 0.5;
                                } else {
                                    if (trR0_var2 == null) {
                                        var trR0_var94: Float = trR0_var15[0];
                                        var trR0_var100: Float = trR0_var15[1];
                                        propsDps3 = trR0_var94 + Math.random() * (trR0_var100 - trR0_var94);
                                    } else {
                                        var trR0_var110: Float = trR0_var15[0];
                                        var trR0_var118: Float = (trR0_var2.seed * 16807.0) % 2147483647.0;
                                        trR0_var2.seed = trR0_var118;
                                        propsDps3 = trR0_var110 + ((Std.int(trR0_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR0_var15[1] - trR0_var110);
                                    }
                                }
                            }
                        case TClass(String):
                            enumParam = (propsDps == null ? null : Std.string(propsDps)).substr(1, 999);
                            propsDps3 = cast(Std.parseInt("0x" + enumParam), Int);
                        default:
                            propsDps3 = 0.0;
                    }
                }
                var itemData2: Rows.ItemRow2;
                if (this.item == null) {
                    itemData2 = null;
                } else {
                    var item5: tool.InventItem;
                    item5 = this.item;
                    if (item5._itemData == null) {
                        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem2 = Data.item;
                        enumParam = item5.getKindId();
                        var byId3: haxe.ds.StringMap<Dynamic>;
                        byId3 = dataItem2.byId;
                        item5._itemData = dataItem2.byId.get(enumParam);
                    }
                    itemData2 = (cast item5._itemData);
                }
                var props3: Rows.ItemRowProps = itemData2.props;
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(owner8, item3, propsDps3 * cast(itemData2.props.tick, Float));
                a.addTag(14);
                a.addTag(5);
                a.breachBonus = -1.0;
                tool.atk.AttackUtils.hit(a, e2);
                var e1Cd2: tool.Cooldown = e2.cd;
                var e1Cd: tool.Cooldown = e2.cd;
                var itemData3: Rows.ItemRow2;
                if (this.item == null) {
                    itemData3 = null;
                } else {
                    var item6: tool.InventItem;
                    item6 = this.item;
                    if (item6._itemData == null) {
                        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
                        dataItem3 = Data.item;
                        enumParam = item6.getKindId();
                        var byId4: haxe.ds.StringMap<Dynamic>;
                        byId4 = dataItem3.byId;
                        item6._itemData = dataItem3.byId.get(enumParam);
                    }
                    itemData3 = (cast item6._itemData);
                }
                var props4: Rows.ItemRowProps = itemData3.props;
                var propsTick: Float = cast(itemData3.props.tick, Float);
                var baseFps: Float = e1Cd.baseFps;
                var ffloor: Float = Math.ffloor(propsTick * e1Cd.baseFps * 1000.0);
                var frames: Float = ffloor / 1000.0;
                var fastCheck2: haxe.ds.IntMap<tool.Cooldown.ToolCdInst> = e1Cd2.fastCheck;
                var toolCdInst: Dynamic = e1Cd2.fastCheck.get(e1Cd2.key("dmgAura"));
                var toolCdInst2: tool.Cooldown.ToolCdInst = toolCdInst;
                if (toolCdInst2 != null && frames < toolCdInst2.frames && false) {
                    continue;
                }
                if (frames <= 0.0 && toolCdInst2 != null) {
                    if (toolCdInst2 != null) {
                        var cdList: Array<tool.Cooldown.ToolCdInst>;
                        cdList = cast e1Cd2.cdList;
                        e1Cd2.cdList.remove(toolCdInst2);
                        toolCdInst2.frames = 0.0;
                        e1Cd2.fastCheck.remove(toolCdInst2.k);
                    }
                } else {
                    if (toolCdInst2 != null) {
                        toolCdInst2.frames = frames;
                    } else {
                        var cdInst: tool.Cooldown.ToolCdInst;
                        cdInst = new tool.Cooldown.ToolCdInst(-1986002944, frames);
                        var fastCheck3: haxe.ds.IntMap<tool.Cooldown.ToolCdInst>;
                        fastCheck3 = e1Cd2.fastCheck;
                        e1Cd2.fastCheck.set(e1Cd2.key("dmgAura"), cdInst);
                        e1Cd2.cdList.push(cdInst);
                    }
                }
            }
        }
        var flag2: Bool;
        if (this.owner._level != null) {
            var n: Null<Int> = 5;
            var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this.owner._level.map.infos.flagsProps;
            if (null != null) {
                flag2 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    flag2 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (n != null) {
                        flag2 = infosFlagsProps.gameplayFlags & 1 << cast(n, Int) != 0;
                    } else {
                        if (null != null) {
                            flag2 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                        } else {
                            flag2 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                        }
                    }
                }
            }
        } else {
            flag2 = false;
        }
        if (flag2) {
            for (entity in this.owner._level.listCurrentQuadElements) {
                var owner3: Entity;
                owner3 = this.owner;
                var dist: Float;
                if (entity == null) {
                    dist = 99999.0;
                } else {
                    var cx6: Int;
                    cx6 = owner3.cx;
                    var cx7: Float;
                    cx7 = owner3.cx;
                    var xr4: Float;
                    xr4 = owner3.xr;
                    var value9: Float;
                    value9 = (cx7 + owner3.xr) * 24.0;
                    var cy6: Int;
                    cy6 = owner3.cy;
                    var cy7: Float;
                    cy7 = owner3.cy;
                    var yr4: Float;
                    yr4 = owner3.yr;
                    var value10: Float;
                    value10 = (cy7 + owner3.yr) * 24.0;
                    var hei4: Float;
                    hei4 = owner3.hei;
                    var value11: Float;
                    value11 = value10 - owner3.hei * 0.5;
                    var entityCx: Int;
                    entityCx = entity.cx;
                    var entityCx2: Float;
                    entityCx2 = entity.cx;
                    var entityXr: Float;
                    entityXr = entity.xr;
                    var value12: Float;
                    value12 = (entityCx2 + entity.xr) * 24.0;
                    var entityCy: Int;
                    entityCy = entity.cy;
                    var entityCy2: Float;
                    entityCy2 = entity.cy;
                    var entityYr: Float;
                    entityYr = entity.yr;
                    var value13: Float;
                    value13 = (entityCy2 + entity.yr) * 24.0;
                    var entityHei: Float;
                    entityHei = entity.hei;
                    var value14: Float;
                    value14 = entity.hei * 0.5;
                    dist = Math.sqrt((value9 - value12) * (value9 - value12) + (value11 - (value13 - value14)) * (value11 - (value13 - value14)));
                }
                var entityRadius: Float;
                entityRadius = entity.radius;
                if (this.range + entity.radius * 0.8 >= dist) {
                    var owner9: Entity;
                    owner9 = this.owner;
                    var owner6: en.Hero;
                    owner6 = (cast this.owner : en.Hero);
                    var itemData4: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData4 = null;
                    } else {
                        var item7: tool.InventItem;
                        item7 = this.item;
                        if (item7._itemData == null) {
                            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem4 = Data.item;
                            enumParam = item7.getKindId();
                            var byId5: haxe.ds.StringMap<Dynamic>;
                            byId5 = dataItem4.byId;
                            item7._itemData = dataItem4.byId.get(enumParam);
                        }
                        itemData4 = (cast item7._itemData);
                    }
                    var props5: Rows.ItemRowProps;
                    props5 = itemData4.props;
                    var propsDps2: Dynamic;
                    propsDps2 = itemData4.props.dps;
                    var propsDps4: Float;
                    var trR1_var2: libs.Rand = null;
                    var trR1_var3: Bool = false;
                    if (propsDps2 == null) {
                        propsDps4 = 0.0;
                    } else {
                        var trR1_typeof2: Type.ValueType = Type.typeof(propsDps2);
                        switch (trR1_typeof2) {
                            case TInt, TFloat:
                                propsDps4 = cast(propsDps2, Float);
                            case TBool:
                                propsDps4 = (cast(propsDps2, Bool) == true ? 1.0 : 0.0);
                            case TClass(Array):
                                var trR1_var15: Array<Float>;
                                trR1_var15 = propsDps2;
                                if (trR1_var15.length == 1) {
                                    if (trR1_var3 || Cdb.NO_RANDOM) {
                                        propsDps4 = trR1_var15[0];
                                    } else {
                                        var trR1_var41: Float = trR1_var15[0];
                                        var trR1_var19: Float;
                                        if (trR1_var2 == null) {
                                            trR1_var19 = 0.9 + Math.random() * 0.20000000000000007;
                                        } else {
                                            var trR1_var51: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var51;
                                            trR1_var19 = 0.9 + ((Std.int(trR1_var51) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                        }
                                        var trR1_var63: Float = trR1_var41 * trR1_var19;
                                        propsDps4 = (Type.typeof(trR1_var15[0]) == Type.ValueType.TInt ? Std.int((trR1_var63 > 0.0 ? trR1_var63 + 0.5 : (trR1_var63 < 0.0 ? trR1_var63 - 0.5 : 0.0))) : trR1_var63);
                                    }
                                } else {
                                    if (trR1_var3) {
                                        propsDps4 = (trR1_var15[0] + trR1_var15[1]) * 0.5;
                                    } else {
                                        if (trR1_var2 == null) {
                                            var trR1_var94: Float = trR1_var15[0];
                                            var trR1_var100: Float = trR1_var15[1];
                                            propsDps4 = trR1_var94 + Math.random() * (trR1_var100 - trR1_var94);
                                        } else {
                                            var trR1_var110: Float = trR1_var15[0];
                                            var trR1_var118: Float = (trR1_var2.seed * 16807.0) % 2147483647.0;
                                            trR1_var2.seed = trR1_var118;
                                            propsDps4 = trR1_var110 + ((Std.int(trR1_var118) & 1073741823) : Int) % 10007 / 10007.0 * (trR1_var15[1] - trR1_var110);
                                        }
                                    }
                                }
                            case TClass(String):
                                enumParam = (propsDps2 == null ? null : Std.string(propsDps2)).substr(1, 999);
                                propsDps4 = cast(Std.parseInt("0x" + enumParam), Int);
                            default:
                                propsDps4 = 0.0;
                        }
                    }
                    var itemData5: Rows.ItemRow2;
                    if (this.item == null) {
                        itemData5 = null;
                    } else {
                        var item8: tool.InventItem;
                        item8 = this.item;
                        if (item8._itemData == null) {
                            var dataItem5: cdb.Types.IndexId<Dynamic, Dynamic>;
                            dataItem5 = Data.item;
                            enumParam = item8.getKindId();
                            var byId6: haxe.ds.StringMap<Dynamic>;
                            byId6 = dataItem5.byId;
                            item8._itemData = dataItem5.byId.get(enumParam);
                        }
                        itemData5 = (cast item8._itemData);
                    }
                    var props6: Rows.ItemRowProps;
                    props6 = itemData5.props;
                    tool.atk.AttackUtils.createFromHeroAndHit(owner6, propsDps4 * cast(itemData5.props.tick, Float), null, entity);
                }
            }
        }
    }

    public override function onHeroLevelChanged(oldLevel: pr.Level): Void {
        super.onHeroLevelChanged(oldLevel);
        if (this.parts != null && this.shouldChangeLevelWithHero()) {
            for (part in this.parts) {
                this.owner._level.scroller.addChildAt(part, Const.DP_FOREGROUND);
            }
        }
    }
}
