// This file has been completely decompiled.
package en.pet;

import libs.heaps.ImageExtender;
import libs.heaps.slib.SpriteLib;
import libs.heaps.slib.HSprite;
import tool.Cooldown.Weapon;
import en.Active;

class SpeedRunner extends en.Pet {
    public static var __eclids: Array<Int> = [63942, 48197, 38538];

    @:s public var color: Int = 2415519;
    @:s public var tx: Float;
    @:s public var ty: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, p: Entity, i: tool.InventItem) {
        var itemData: Rows.ItemRow2;
        super(lvl, x, y, p, i);
        super.disableAllPhysics();
        this.tx = (this.cx + this.xr) * 24.0;
        this.ty = (this.cy + this.yr) * 24.0;
        if (this._baseInfCache == null) {
            var item: tool.InventItem = this.item;
            itemData = (cast item.getItemData());
            this._baseInfCache = itemData;
        } else {
            itemData = this._baseInfCache;
        }
        var propsFrict: Null<Float> = itemData.props.frict;
        this.frict = cast(propsFrict, Float);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(689963008, 0.5 * this.cd.baseFps, false);
    }

    public override function initGfx(): Void {
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var dpForeground: Int = Const.DP_FOREGROUND;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, "shard", 0.5, 0.5, dpForeground, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        super.set_easeSpritePos(true);
    }

    public override function init(): Void {
        super.init();
    }

    public override function depop(): Void {
        super.depop();
        var parent = this.parent;
        this._level.fx.frostExplosion(
            (this.cx + this.xr) * 24.0,
            (this.cy + this.yr) * 24.0 - this.hei * 0.5,
            -(parent == null ? this.dir : ((this.cx + this.xr) * 24.0 > (parent.cx + parent.xr) * 24.0 ? -1 : 1)),
            24.0, this.color);
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= this.hei * 0.5;
        var spr3: HSprite = this.spr;
        var x: Float = spr3.x + Math.cos(pr.Game.ME.ftime * 0.031) * 2.0;
        spr3.x = x;
        var spr4: HSprite = this.spr;
        var y: Float = spr4.y + Math.sin(pr.Game.ME.ftime * 0.041) * 2.0;
        spr4.y = y;
        var c: Int = (this.cd != null && this.cd.fastCheck.exists(230686720) ? 16728064 : this.color);
        this._level.fx.tailLine(this, c, 0.2, 1.0, 1.0, cast 0, this.hei * 0.5);
        if (this.isBuffingHero() && !this.cd._hasSetF(692060160, 0.03 * this.cd.baseFps, false)) {
            this._level.fx.powerLink((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast this.parent : en.Hero).get_headX(), (cast this.parent : en.Hero).get_headY(), 0.0, 6895050, 0.35);
        }
    }

    public function goto(x: Float, y: Float): Void {
        this.tx = x;
        this.ty = y;
    }

    public override function onHeroTeleport(): Void {
        super.onHeroTeleport();
        this.goto((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
    }

    public function onMobDeath(): Void {
        var itemData: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item4: Rows.ItemRow2;
        var item5: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var item6: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item7: Rows.ItemRow2;
        var item8: tool.InventItem;
        var itemData4: Rows.ItemRow2;
        this._level.fx.smallIceExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 6895050);
        this._level.fx.powerLink((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, (cast this.parent : en.Hero).get_headX(), (cast this.parent : en.Hero).get_headY(), 0.0, 6895050, 0.8);
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var buffedInfCache: Rows.ItemRow2;
        if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
            if (this._buffedInfCache != null) {
                buffedInfCache = this._buffedInfCache;
            } else {
                if (this._baseInfCache == null) {
                    var item3: tool.InventItem;
                    item3 = this.item;
                    itemData = (cast item3.getItemData());
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                commonProps2 = itemData.commonProps;
                item4 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                if (item4 == null) {
                    if (this._baseInfCache == null) {
                        item5 = this.item;
                        itemData2 = (cast item5.getItemData());
                        this._baseInfCache = itemData2;
                        buffedInfCache = itemData2;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item6 = this.item;
                        itemData3 = (cast item6.getItemData());
                        this._baseInfCache = itemData3;
                    } else {
                        itemData3 = this._baseInfCache;
                    }
                    commonProps3 = itemData3.commonProps;
                    item7 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                    this._buffedInfCache = item7;
                    buffedInfCache = item7;
                }
            }
        } else {
            if (this._baseInfCache == null) {
                item8 = this.item;
                itemData4 = (cast item8.getItemData());
                this._baseInfCache = itemData4;
                buffedInfCache = itemData4;
            } else {
                buffedInfCache = this._baseInfCache;
            }
        }
        cd2._setF(666894336, Const.scaleHeroValueToTier(buffedInfCache.props.duration, (cast this.parent : en.Hero).getRelevantTierFor(this.item)) * cd3.baseFps, false);
    }

    public function isBuffingHero(): Bool {
        return this.cd.fastCheck.exists(666894336);
    }

    public override function fixedUpdate(): Void {
        var parent2: Entity;
        var value: Float;
        var parent3: Entity;
        var value2: Float;
        var item3: tool.InventItem;
        var itemData: Rows.ItemRow2;
        var a: Float;
        var dx2: Float;
        var value3: Float;
        var buffedInfCache: Rows.ItemRow2;
        var item4: tool.InventItem;
        var itemData2: Rows.ItemRow2;
        var commonProps2: Rows.ItemRowCommonProps;
        var item5: Rows.ItemRow2;
        var item6: tool.InventItem;
        var itemData3: Rows.ItemRow2;
        var item7: tool.InventItem;
        var itemData4: Rows.ItemRow2;
        var commonProps3: Rows.ItemRowCommonProps;
        var item8: Rows.ItemRow2;
        var item9: tool.InventItem;
        var itemData5: Rows.ItemRow2;
        var dy2: Float;
        var value4: Float;
        var buffedInfCache2: Rows.ItemRow2;
        var item10: tool.InventItem;
        var itemData6: Rows.ItemRow2;
        var commonProps4: Rows.ItemRowCommonProps;
        var item11: Rows.ItemRow2;
        var item12: tool.InventItem;
        var itemData7: Rows.ItemRow2;
        var item13: tool.InventItem;
        var itemData8: Rows.ItemRow2;
        var commonProps5: Rows.ItemRowCommonProps;
        var item14: Rows.ItemRow2;
        var item15: tool.InventItem;
        var itemData9: Rows.ItemRow2;
        var flag: Bool;
        var buffedInfCache3: Rows.ItemRow2;
        var item16: tool.InventItem;
        var itemData10: Rows.ItemRow2;
        var commonProps6: Rows.ItemRowCommonProps;
        var item17: Rows.ItemRow2;
        var item18: tool.InventItem;
        var itemData11: Rows.ItemRow2;
        var item19: tool.InventItem;
        var itemData12: Rows.ItemRow2;
        var commonProps7: Rows.ItemRowCommonProps;
        var item20: Rows.ItemRow2;
        var item21: tool.InventItem;
        var itemData13: Rows.ItemRow2;
        var buffedInfCache4: Rows.ItemRow2;
        var item22: tool.InventItem;
        var itemData14: Rows.ItemRow2;
        var commonProps8: Rows.ItemRowCommonProps;
        var item23: Rows.ItemRow2;
        var item24: tool.InventItem;
        var itemData15: Rows.ItemRow2;
        var item25: tool.InventItem;
        var itemData16: Rows.ItemRow2;
        var commonProps9: Rows.ItemRowCommonProps;
        var item26: Rows.ItemRow2;
        var item27: tool.InventItem;
        var itemData17: Rows.ItemRow2;
        super.fixedUpdate();
        if (!super.aiLocked()) {
            if (!this.cd._hasSetF(694157312, 0.2 * this.cd.baseFps, false)) {
                parent2 = this.parent;
                value = (parent2.cx + parent2.xr) * 24.0 - this.parent.dir * 25;
                parent3 = this.parent;
                value2 = parent3.cy + parent3.yr;
                if (this._baseInfCache == null) {
                    item3 = this.item;
                    itemData = (cast item3.getItemData());
                    this._baseInfCache = itemData;
                } else {
                    itemData = this._baseInfCache;
                }
                this.goto(value, value2 * 24.0 - cast(itemData.props.distance, Float) * 24.0);
            }
            var value5: Float = (this.cx + this.xr) * 24.0;
            var value6: Float = (this.cy + this.yr) * 24.0;
            var tx2: Float = this.tx;
            var ty2: Float = this.ty;
            var d: Float = Math.sqrt((value5 - tx2) * (value5 - tx2) + (value6 - ty2) * (value6 - ty2));
            if (d > 5.0) {
                a = Math.atan2(this.ty - (this.cy + this.yr) * 24.0, this.tx - (this.cx + this.xr) * 24.0);
                var rtBody = this;
                dx2 = rtBody.dx;
                value3 = Math.cos(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        buffedInfCache = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            item4 = this.item;
                            itemData2 = (cast item4.getItemData());
                            this._baseInfCache = itemData2;
                        } else {
                            itemData2 = this._baseInfCache;
                        }
                        commonProps2 = itemData2.commonProps;
                        item5 = (cast ((cast commonProps2 : Data.Item_commonProps).item));
                        if (item5 == null) {
                            if (this._baseInfCache == null) {
                                item6 = this.item;
                                itemData3 = (cast item6.getItemData());
                                this._baseInfCache = itemData3;
                                buffedInfCache = itemData3;
                            } else {
                                buffedInfCache = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item7 = this.item;
                                itemData4 = (cast item7.getItemData());
                                this._baseInfCache = itemData4;
                            } else {
                                itemData4 = this._baseInfCache;
                            }
                            commonProps3 = itemData4.commonProps;
                            item8 = (cast ((cast commonProps3 : Data.Item_commonProps).item));
                            this._buffedInfCache = item8;
                            buffedInfCache = item8;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item9 = this.item;
                        itemData5 = (cast item9.getItemData());
                        this._baseInfCache = itemData5;
                        buffedInfCache = itemData5;
                    } else {
                        buffedInfCache = this._baseInfCache;
                    }
                }
                rtBody.dx = dx2 + value3 * cast(buffedInfCache.props.speed, Float);
                dy2 = rtBody.dy;
                value4 = Math.sin(a);
                if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                    if (this._buffedInfCache != null) {
                        buffedInfCache2 = this._buffedInfCache;
                    } else {
                        if (this._baseInfCache == null) {
                            item10 = this.item;
                            itemData6 = (cast item10.getItemData());
                            this._baseInfCache = itemData6;
                        } else {
                            itemData6 = this._baseInfCache;
                        }
                        commonProps4 = itemData6.commonProps;
                        item11 = (cast ((cast commonProps4 : Data.Item_commonProps).item));
                        if (item11 == null) {
                            if (this._baseInfCache == null) {
                                item12 = this.item;
                                itemData7 = (cast item12.getItemData());
                                this._baseInfCache = itemData7;
                                buffedInfCache2 = itemData7;
                            } else {
                                buffedInfCache2 = this._baseInfCache;
                            }
                        } else {
                            if (this._baseInfCache == null) {
                                item13 = this.item;
                                itemData8 = (cast item13.getItemData());
                                this._baseInfCache = itemData8;
                            } else {
                                itemData8 = this._baseInfCache;
                            }
                            commonProps5 = itemData8.commonProps;
                            item14 = (cast ((cast commonProps5 : Data.Item_commonProps).item));
                            this._buffedInfCache = item14;
                            buffedInfCache2 = item14;
                        }
                    }
                } else {
                    if (this._baseInfCache == null) {
                        item15 = this.item;
                        itemData9 = (cast item15.getItemData());
                        this._baseInfCache = itemData9;
                        buffedInfCache2 = itemData9;
                    } else {
                        buffedInfCache2 = this._baseInfCache;
                    }
                }
                rtBody.dy = dy2 + value4 * cast(buffedInfCache2.props.speed, Float);
            }
            if (d <= 30.0) {
                this.dx *= 0.92;
                this.dy *= 0.92;
            }
        }
        if (this.isBuffingHero() && (cast this.parent : en.Hero) != null) {
            var parent4: en.Hero = (cast this.parent : en.Hero);
            flag = parent4.life > 0 && !parent4.destroyed;
        } else {
            flag = false;
        }
        if (flag) {
            var parent5: en.Hero = (cast this.parent : en.Hero);
            if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    buffedInfCache3 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item16 = this.item;
                        itemData10 = (cast item16.getItemData());
                        this._baseInfCache = itemData10;
                    } else {
                        itemData10 = this._baseInfCache;
                    }
                    commonProps6 = itemData10.commonProps;
                    item17 = (cast ((cast commonProps6 : Data.Item_commonProps).item));
                    if (item17 == null) {
                        if (this._baseInfCache == null) {
                            item18 = this.item;
                            itemData11 = (cast item18.getItemData());
                            this._baseInfCache = itemData11;
                            buffedInfCache3 = itemData11;
                        } else {
                            buffedInfCache3 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item19 = this.item;
                            itemData12 = (cast item19.getItemData());
                            this._baseInfCache = itemData12;
                        } else {
                            itemData12 = this._baseInfCache;
                        }
                        commonProps7 = itemData12.commonProps;
                        item20 = (cast ((cast commonProps7 : Data.Item_commonProps).item));
                        this._buffedInfCache = item20;
                        buffedInfCache3 = item20;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    item21 = this.item;
                    itemData13 = (cast item21.getItemData());
                    this._baseInfCache = itemData13;
                    buffedInfCache3 = itemData13;
                } else {
                    buffedInfCache3 = this._baseInfCache;
                }
            }
            var propsPrct: Float = cast(buffedInfCache3.props.prct2, Float);
            if (this.cd != null && this.cd.fastCheck.exists(230686720)) {
                if (this._buffedInfCache != null) {
                    buffedInfCache4 = this._buffedInfCache;
                } else {
                    if (this._baseInfCache == null) {
                        item22 = this.item;
                        itemData14 = (cast item22.getItemData());
                        this._baseInfCache = itemData14;
                    } else {
                        itemData14 = this._baseInfCache;
                    }
                    commonProps8 = itemData14.commonProps;
                    item23 = (cast ((cast commonProps8 : Data.Item_commonProps).item));
                    if (item23 == null) {
                        if (this._baseInfCache == null) {
                            item24 = this.item;
                            itemData15 = (cast item24.getItemData());
                            this._baseInfCache = itemData15;
                            buffedInfCache4 = itemData15;
                        } else {
                            buffedInfCache4 = this._baseInfCache;
                        }
                    } else {
                        if (this._baseInfCache == null) {
                            item25 = this.item;
                            itemData16 = (cast item25.getItemData());
                            this._baseInfCache = itemData16;
                        } else {
                            itemData16 = this._baseInfCache;
                        }
                        commonProps9 = itemData16.commonProps;
                        item26 = (cast ((cast commonProps9 : Data.Item_commonProps).item));
                        this._buffedInfCache = item26;
                        buffedInfCache4 = item26;
                    }
                }
            } else {
                if (this._baseInfCache == null) {
                    item27 = this.item;
                    itemData17 = (cast item27.getItemData());
                    this._baseInfCache = itemData17;
                    buffedInfCache4 = itemData17;
                } else {
                    buffedInfCache4 = this._baseInfCache;
                }
            }
            var scaleHeroValueToTier: Float = Const.scaleHeroValueToTier(buffedInfCache4.props.prct, (cast this.parent : en.Hero).getRelevantTierFor(this.item));
            parent5.setAffectS(116, propsPrct < scaleHeroValueToTier ? propsPrct : scaleHeroValueToTier, 0.1, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.pet.SpeedRunner.__eclids;
    }
}
