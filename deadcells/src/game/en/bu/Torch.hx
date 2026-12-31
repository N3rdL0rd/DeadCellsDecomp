// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Bresenham;
import level.LevelAudio.Event;

class Torch extends en.Bullet {
    public static var __eclids: Array<Int> = [29846, 1428, 38538];

    public var r: Float = 0.0;
    public var sec: HSprite;
    public var weaponItem: tool.InventItem;
    @:s public var fireActive: Bool;

    public function new(from: Entity, atk: tool.atk.AttackData, i: tool.InventItem) {
        var ang: Float = (from.dir == 1 ? 0.0 : -3.14) - 0.45 * from.dir;
        this.weaponItem = i;
        super(from, atk, ang, 0.65, null);
        this.fireActive = true;
        this.radius = 14.399999999999999;
        this.maxDist = (cast 11) * 24.0;
        this.hasGravity = true;
        this.gravity = 0.065 * 0.85;
        this.endGravity = this.gravity * 1.3;
    }

    public override function init(): Void {
        super.init();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var loop: Event = la.playEventOn((cast loader.loadCache("sfx/weapon/weapon_throwtorch_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        var fadeOutTime: Null<Float> = null;
        loop.holdWhile(this.isAlive, true, fadeOutTime, null);
    }

    public override function initGfx(): Void {
        super.initGfx();
        {
            var spr: HSprite = this.spr;
            var assetsGameElements: SpriteLib = Assets.gameElements;
            var rtRandom = Std.random;
            var lib: SpriteLib = spr.lib;
            var rtFrame = 0;
            if (rtFrame < 0 || !lib.groups.exists("torchBullet") || (lib.groups.get("torchBullet") : LibGroup).frames.length <= rtFrame) {
                throw "Unknown group " + "torchBullet";
            }
            var n: Int = (rtRandom == null ? Std.random : rtRandom)((lib.groups.get("torchBullet") : LibGroup).frames.length);
            spr.set(assetsGameElements, "torchBullet", n);
        }
        super.set_sprAlpha(0.9);
        this.tail = en.BulletTail.Line(16757504, 1.0, cast 2);
        {
            var assetsGameElements2: SpriteLib = Assets.gameElements;
            var rtSpriteRandom: ((Int) -> Int) = Std.random;
            var rtSpriteParent: h2d.Object = null;
            var rtSpriteZero: Int = 0;
            if (rtSpriteZero < 0 || !assetsGameElements2.groups.exists("torchBullet") || rtSpriteZero >= (assetsGameElements2.groups.get("torchBullet") : LibGroup).frames.length) {
                throw "Unknown group " + "torchBullet";
            }
            var n2: Null<Int> = (rtSpriteRandom == null ? Std.random : rtSpriteRandom)((assetsGameElements2.groups.get("torchBullet") : LibGroup).frames.length);
            var rtSpriteSmooth: Null<Bool> = null;
            if (n2 == null) {
                n2 = 0;
            }
            var hSprite: HSprite = new HSprite(assetsGameElements2, "torchBullet", n2);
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
            this.sec = hSprite;
        }
        this._level.scroller.addChildAt(this.sec, Const.DP_ROOM_BACK);
        var secPivot: SpritePivot = this.sec.pivot;
        secPivot.centerFactorX = 0.5;
        secPivot.centerFactorY = 0.5;
        secPivot.usingFactor = true;
        secPivot.isUndefined = false;
        this.sec.alpha = 0.3;
        this.sec.blendMode = h2d.BlendMode.Add;
        var value: Null<Float> = cast 2;
        if (value == null) {
            value = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(16724736, 1.2 * cast(value, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        if (this.sec != null) {
            this.sec.set_visible(this.fireActive && !this.isOutOfGame && this.visible);
        }
    }

    public override function onReachSomething(): Void {
        var enumParam: String;
        super.onReachSomething();
        if (this.fireActive) {
            var map: LevelMap = this._level.map;
            var n: Int = this.lastStablePt.cx + this.lastStablePt.cy * map.wid;
            var levelMap: Bool;
            var fastSpot: SpotFlags;
            var n2: Int;
            if (n >= map.fastSpots.length) {
                levelMap = false;
            } else {
                fastSpot = map.fastSpots[n];
                var spotK: Int = 5;
                if (fastSpot != null && (spotK > 31 ? fastSpot.high : fastSpot.low) & 1 << spotK != 0) { levelMap = true; } else { levelMap = false; }
            }
            if (levelMap) {
                this._level.fx.fireWatered(this);
            } else {
                this._level.fx.fireSparks((this.lastStablePt.cx + 0.5) * 24.0, (this.lastStablePt.cy + 0.5) * 24.0);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_throwtorch_hit.wav", hxd.res.Sound) : hxd.res.Sound), (this.lastStablePt.cx + 0.5) * 24.0, (this.lastStablePt.cy + 0.5) * 24.0, null, null, null);
            }
            var weaponItem: tool.InventItem = this.weaponItem;
            if (weaponItem._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
                var kind: tool.InventItemKind = weaponItem.kind;
                switch (kind) {
                    case Weapon(enumParam104):
                        enumParam = enumParam104;
                    case Active(enumParam105):
                        enumParam = enumParam105;
                    case Talisman(enumParam106):
                        enumParam = enumParam106;
                    case BagItem(enumParam107):
                        enumParam = enumParam107;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam108):
                        enumParam = enumParam108;
                    case PreciousLoot(enumParam109):
                        enumParam = enumParam109;
                    case Meta(enumParam110):
                        enumParam = enumParam110;
                    case Perk(enumParam111):
                        enumParam = enumParam111;
                    case Skin(enumParam112):
                        enumParam = enumParam112;
                    case Head(enumParam113):
                        enumParam = enumParam113;
                    case Aspect(enumParam114):
                        enumParam = enumParam114;
                    case BossRushStatueUnlock(enumParam115):
                        enumParam = enumParam115;
                }
                weaponItem._itemData = dataItem.byId.get(enumParam);
            }
            var inf: Rows.ItemRow2 = (cast weaponItem._itemData);
            Bresenham.iterateDisc(this.cx, this.cy, Std.int(cast(inf.props.distance, Float)), (this_, x) -> {
        var weaponItem: Bool;
        var n3: Int;
        var flag: Bool;
        var n4: Bool;
        var flag3: Bool;
        var n2: Bool;
        var levelMap2: Bool;
        var fastSpot2: Bool;
        var ignoreOneWay: Bool = false;
        var ignoreSpotType: Null<Int> = null;
        var self: Entity = this;
        var cx: Int = this.lastStablePt.cx;
        var cy: Int = this.lastStablePt.cy;
        var this2: Int = this_;
        var n5: Int = x;
        var levelMap: LevelMap = (self._level == null ? null : self._level.map);
        var flag4: Bool;
        if (levelMap == null) {
            flag4 = true;
        } else {
            var levelMap3: LevelMap = (self._level == null ? null : self._level.map);
            var levelMap4: LevelMap;
            var flag5: Bool;
            flag5 = (cx >= 0 && cx < levelMap3.wid && cy >= 0 && cy < levelMap3.hei) && (!(levelMap3.hasColl(cx, cy) && levelMap3.collisions[cx + cy * levelMap3.wid] & 4 == 0)) || (ignoreOneWay && ({ levelMap4 = (self._level == null ? null : self._level.map); cx >= 0 && cx < levelMap4.wid && cy >= 0 && cy < levelMap4.hei && (levelMap4.collisions[cx + cy * levelMap4.wid] & 8 != 0 && (!(levelMap4.hasColl(cx, cy + 1)) || ({ var probeY: Int = cy - 1; cx >= 0 && cx < levelMap4.wid && probeY >= 0 && probeY < levelMap4.hei && levelMap4.collisions[cx + probeY * levelMap4.wid] & 512 != 0; }))); }));
            if (!flag5) {
                if (ignoreSpotType != null) {
                    var levelMap5: LevelMap = (self._level == null ? null : self._level.map);
                    var ignoreSpotType2: Int;
                    ignoreSpotType2 = cast(ignoreSpotType, Int);
                    var n6: Int;
                    n6 = cx + cy * levelMap5.wid;
                    if (n6 >= levelMap5.fastSpots.length) {
                        flag4 = false;
                    } else {
                        var fastSpot3: SpotFlags;
                        fastSpot3 = levelMap5.fastSpots[n6];
                        var flag6: Bool;
                        if (fastSpot3 != null && (ignoreSpotType2 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << ignoreSpotType2 != 0) { flag6 = true; } else { flag6 = false; }
                        flag4 = flag6;
                    }
                } else {
                    flag4 = false;
                }
            } else {
                flag4 = true;
            }
        }
        var flag7: Bool;
        if (flag4) {
            var levelMap6: LevelMap = (self._level == null ? null : self._level.map);
            var flag8: Bool;
            if (levelMap6 == null) {
                flag8 = true;
            } else {
                var levelMap7: LevelMap = (self._level == null ? null : self._level.map);
                var levelMap8: LevelMap;
                var flag2: Bool;
                flag2 = (this_ >= 0 && this_ < levelMap7.wid && x >= 0 && x < levelMap7.hei) && (!(levelMap7.hasColl(this_, x) && levelMap7.collisions[this_ + x * levelMap7.wid] & 4 == 0)) || (ignoreOneWay && ({ levelMap8 = (self._level == null ? null : self._level.map); this_ >= 0 && this_ < levelMap8.wid && x >= 0 && x < levelMap8.hei && (levelMap8.collisions[this_ + x * levelMap8.wid] & 8 != 0 && (!(levelMap8.hasColl(this_, x + 1)) || ({ var probeY: Int = x - 1; this_ >= 0 && this_ < levelMap8.wid && probeY >= 0 && probeY < levelMap8.hei && levelMap8.collisions[this_ + probeY * levelMap8.wid] & 512 != 0; }))); }));
                if (!flag2) {
                    if (ignoreSpotType != null) {
                        var levelMap9: LevelMap = (self._level == null ? null : self._level.map);
                        var ignoreSpotType3: Int;
                        ignoreSpotType3 = cast(ignoreSpotType, Int);
                        var n7: Int;
                        n7 = this_ + x * levelMap9.wid;
                        if (n7 >= levelMap9.fastSpots.length) {
                            flag8 = false;
                        } else {
                            var fastSpot4: SpotFlags;
                            fastSpot4 = levelMap9.fastSpots[n7];
                            var flag9: Bool;
                            if (fastSpot4 != null && (ignoreSpotType3 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << ignoreSpotType3 != 0) { flag9 = true; } else { flag9 = false; }
                            flag8 = flag9;
                        }
                    } else {
                        flag8 = false;
                    }
                } else {
                    flag8 = true;
                }
            }
            flag7 = !flag8;
        } else {
            flag7 = true;
        }
var flag3: Bool;
        if (flag7) {
            flag3 = false;
        } else {
        var n8: Int = x - cy;
        var n3: Int = this_ - cx;
        var n9: Int = (n8 < 0 ? -n8 : n8);
        var n10: Int = (n3 < 0 ? -n3 : n3);
        var flag: Bool = n9 > n10;
        if (flag) {
            var cx2: Int = cx;
            cx = cy;
            cy = cx2;
            this2 = x;
            n5 = this_;
        }
        if (this2 < cx) {
            var cx3: Int = cx;
            cx = this2;
            this2 = cx3;
            var cy2: Int = cy;
            cy = n5;
            n5 = cy2;
        }
        var n4: Int = this2 - cx;
        var n11: Int = n5 - cy;
        var n12: Int = (n11 < 0 ? -n11 : n11);
        var n13: Int = Math.floor(n12);
        var n14: Int = Math.floor(n4 / 2.0);
        var cy3: Int = cy;
        var n15: Int = (cy < n5 ? 1 : -1);
        var flag10: Bool = true;
        if (flag) {
            for (i in cx...this2 + 1) {
                var levelMap10: LevelMap = (self._level == null ? null : self._level.map);
                var flag11: Bool;
                if (levelMap10 == null) {
                    flag11 = true;
                } else {
                    var levelMap11: LevelMap = (self._level == null ? null : self._level.map);
                    var levelMap12: LevelMap;
                    var flag12: Bool;
                    flag12 = (cy3 >= 0 && cy3 < levelMap11.wid && i >= 0 && i < levelMap11.hei) && (!(levelMap11.hasColl(cy3, i) && levelMap11.collisions[cy3 + i * levelMap11.wid] & 4 == 0)) || (ignoreOneWay && ({ levelMap12 = (self._level == null ? null : self._level.map); cy3 >= 0 && cy3 < levelMap12.wid && i >= 0 && i < levelMap12.hei && (levelMap12.collisions[cy3 + i * levelMap12.wid] & 8 != 0 && (!(levelMap12.hasColl(cy3, i + 1)) || ({ var probeY: Int = i - 1; cy3 >= 0 && cy3 < levelMap12.wid && probeY >= 0 && probeY < levelMap12.hei && levelMap12.collisions[cy3 + probeY * levelMap12.wid] & 512 != 0; }))); }));
                    if (!flag12) {
                        if (ignoreSpotType != null) {
                            var levelMap13: LevelMap = (self._level == null ? null : self._level.map);
                            var ignoreSpotType4: Int;
                            ignoreSpotType4 = cast(ignoreSpotType, Int);
                            var n16: Int;
                            n16 = cy3 + i * levelMap13.wid;
                            if (n16 >= levelMap13.fastSpots.length) {
                                flag11 = false;
                            } else {
                                var fastSpot5: SpotFlags;
                                fastSpot5 = levelMap13.fastSpots[n16];
                                var flag13: Bool;
                                if (fastSpot5 != null && (ignoreSpotType4 > 31 ? fastSpot5.high : fastSpot5.low) & 1 << ignoreSpotType4 != 0) { flag13 = true; } else { flag13 = false; }
                                flag11 = flag13;
                            }
                        } else {
                            flag11 = false;
                        }
                    } else {
                        flag11 = true;
                    }
                }
                if (!flag11) {
                    flag10 = false;
                    break;
                }
                var n17: Int;
                n17 = n14 - n13;
                n14 = n17;
                if (n17 < 0) {
                    cy3 += n15;
                    n14 += n4;
                }
            }
        } else {
            for (i2 in cx...this2 + 1) {
                var levelMap2: LevelMap = (self._level == null ? null : self._level.map);
                var flag14: Bool;
                if (levelMap2 == null) {
                    flag14 = true;
                } else {
                    var levelMap14: LevelMap = (self._level == null ? null : self._level.map);
                    var levelMap15: LevelMap;
                    var flag15: Bool;
                    flag15 = (i2 >= 0 && i2 < levelMap14.wid && cy3 >= 0 && cy3 < levelMap14.hei) && (!(levelMap14.hasColl(i2, cy3) && levelMap14.collisions[i2 + cy3 * levelMap14.wid] & 4 == 0)) || (ignoreOneWay && ({ levelMap15 = (self._level == null ? null : self._level.map); i2 >= 0 && i2 < levelMap15.wid && cy3 >= 0 && cy3 < levelMap15.hei && (levelMap15.collisions[i2 + cy3 * levelMap15.wid] & 8 != 0 && (!(levelMap15.hasColl(i2, cy3 + 1)) || ({ var probeY: Int = cy3 - 1; i2 >= 0 && i2 < levelMap15.wid && probeY >= 0 && probeY < levelMap15.hei && levelMap15.collisions[i2 + probeY * levelMap15.wid] & 512 != 0; }))); }));
                    if (!flag15) {
                        if (ignoreSpotType != null) {
                            var levelMap16: LevelMap = (self._level == null ? null : self._level.map);
                            var ignoreSpotType5: Int;
                            ignoreSpotType5 = cast(ignoreSpotType, Int);
                            var n18: Int;
                            n18 = i2 + cy3 * levelMap16.wid;
                            if (n18 >= levelMap16.fastSpots.length) {
                                flag14 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap16.fastSpots[n18];
                                var flag16: Bool;
                                if (fastSpot2 != null && (ignoreSpotType5 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << ignoreSpotType5 != 0) { flag16 = true; } else { flag16 = false; }
                                flag14 = flag16;
                            }
                        } else {
                            flag14 = false;
                        }
                    } else {
                        flag14 = true;
                    }
                }
                if (!flag14) {
                    flag10 = false;
                    break;
                }
                var n19: Int;
                n19 = n14 - n13;
                n14 = n19;
                if (n19 < 0) {
                    cy3 += n15;
                    n14 += n4;
                }
            }
        }
            flag3 = flag10;
        }

        if (flag3) {
            this._level.addAreaAffectS(this_, x, cast(inf.props.aoeDuration, Float), 88, cast(inf.props.duration, Float), Const.scaleHeroValueToTier(inf.props.dps, this.atk.sourceTier) * this.atk.dmgMultiplier, cast this.weaponItem.affixes);
        }
        return;
    });
        }
    }

    public override function reachMaxDist(): Void {
        super.reachMaxDist();
        if (this.fireActive && super.distToGroundCase() > 1.5) {
            this.fireActive = false;
            this.spr.set(null, "torchBulletOff");
            this.sec.set(null, "torchBulletOff");
            this.tail = en.BulletTail.None;
            this._level.fx.torchDepleted((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        var sec: HSprite = this.sec;
        if (sec != null && sec.parent != null) {
            sec.parent.removeChild(sec);
        }
        this.sec = null;
    }

    public override function postUpdate(): Void {
        super.set_sprAlpha((this.fireActive ? 1.0 : 0.5));
        super.postUpdate();
        var dir: Int;
        if (this.dx > 0.0) {
            dir = 1;
        } else {
            if (this.dx < 0.0) {
                dir = -1;
            } else {
                dir = this.dir;
            }
        }
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
        this.r += (this.dx + this.bdx) * 0.8 * super.get_tmod();
        var spr2: HSprite = this.spr;
        spr2.rotation = this.r;
        var spr3: HSprite = this.spr;
        spr3.scaleX = this.dir;
        var sec2: HSprite = this.sec;
        sec2.x = (this.spr != null ? this.spr.x : (this.cx + this.xr) * 24.0);
        sec2.y = (this.spr != null ? this.spr.y : (this.cy + this.yr) * 24.0);
        var sec3: HSprite = this.sec;
        sec3.rotation = this.r - this.dir * 1.3;
        var sec4: HSprite = this.sec;
        sec4.scaleX = this.spr.scaleX;
        this.sec.alpha = this.sprAlpha * 0.4;
        this.sec.set_visible(this.fireActive);
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.dy == 0.0) {
            if (this._level != null && (this._level == null ? null : this._level.map) != null) {
                if ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1)) {
                    if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                        flag = true;
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
                        var cx: Int = this.cx;
                        var cy: Int = this.cy;
                        flag = cx >= 0 && cx < levelMap.wid && cy >= 0 && cy < levelMap.hei && levelMap.collisions[cx + cy * levelMap.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                    var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                    var cx2: Int = this.cx;
                    var cy2: Int = this.cy;
                    flag = cx2 >= 0 && cx2 < levelMap2.wid && cy2 >= 0 && cy2 < levelMap2.hei && levelMap2.collisions[cx2 + cy2 * levelMap2.wid] & 512 != 0;
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
        } else {
            flag = false;
        }
        if (flag) {
            this.onReachSomething();
            super.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return Torch.__eclids;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        if (this.fireActive) {
            this.onReachSomething();
        } else {
            super.attachFakeBulletBounce();
        }
    }
}
