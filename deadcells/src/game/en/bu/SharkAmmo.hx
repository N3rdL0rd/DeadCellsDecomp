// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.SpritePivot;
import tool.Cooldown.Weapon;
import en.Active;

class SharkAmmo extends en.loot.Ammo {
    @:generated public static function create(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, parent: Entity): en.bu.SharkAmmo {
        var e: en.bu.SharkAmmo = new en.bu.SharkAmmo(lvl, x, y, i, parent);
        e.init();
        return e;
    }

    public var victim: Entity;
    public var hero: en.Hero;
    public var hasSnapped: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, i: tool.InventItem, parent: Entity) {
        var enumParam: String;
        super(lvl, x, y, i, null);
        this.victim = null;
        this.hero = null;
        if (Std.is(parent, en.Hero)) {
            this.hero = (cast parent : en.Hero);
        }
        this.hasSnapped = false;
        if (i._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var iKind: tool.InventItemKind = i.kind;
            switch (iKind) {
                case Weapon(enumParam79):
                    enumParam = enumParam79;
                case Active(enumParam80):
                    enumParam = enumParam80;
                case Talisman(enumParam81):
                    enumParam = enumParam81;
                case BagItem(enumParam82):
                    enumParam = enumParam82;
                case __D_Passive:
                    enumParam = null;
                case Consumable(enumParam83):
                    enumParam = enumParam83;
                case PreciousLoot(enumParam84):
                    enumParam = enumParam84;
                case Meta(enumParam85):
                    enumParam = enumParam85;
                case Perk(enumParam86):
                    enumParam = enumParam86;
                case Skin(enumParam87):
                    enumParam = enumParam87;
                case Head(enumParam88):
                    enumParam = enumParam88;
                case Aspect(enumParam89):
                    enumParam = enumParam89;
                case BossRushStatueUnlock(enumParam90):
                    enumParam = enumParam90;
            }
            i._itemData = dataItem.byId.get(enumParam);
        }
        var itemProps: Rows.ItemRowProps = i._itemData.props;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(371195904, cast(itemProps.duration2, Float) * this.cd.baseFps, false);
        this.radius *= cast(itemProps.size, Float);
        this.hei *= cast(itemProps.size, Float);
    }

    @:generated public static var __eclids: Array<Int> = [11566, 60619, 35645, 38538];

    public override function initGfx(): Void {
        super.initGfx();
        var get2: SpriteLib = Assets.lib.get("atlas/Shark_Weapon_Gnaw.atlas");
        var dpRoomMain: Int = Const.DP_ROOM_MAIN;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(get2, "gnaw", 0.5, 0.5, dpRoomMain, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/Shark_Weapon_Gnaw0_n.png", hxd.res.Image) : hxd.res.Image)));
        this.spr.get_anim().registerStateAnim("gnaw", 0, null, null);
    }

    public override function stickToEntity(b: en.Bullet, e: Entity): Void {
        var value: Float = Math.atan2(b.dy + b.bdy, b.dx + b.bdx);
        var value2: Float = 0.0;
        while (value2 < -3.141592653589793) {
            value2 += 6.283185307179586;
        }
        while (value2 > 3.141592653589793) {
            value2 -= 6.283185307179586;
        }
        var value3: Float = value;
        while (value3 < -3.141592653589793) {
            value3 += 6.283185307179586;
        }
        while (value3 > 3.141592653589793) {
            value3 -= 6.283185307179586;
        }
        var value4: Float = value2 - value3;
        while (value4 < -3.141592653589793) {
            value4 += 6.283185307179586;
        }
        while (value4 > 3.141592653589793) {
            value4 -= 6.283185307179586;
        }
        var bDir: Int = ((value4 < 0.0 ? -value4 : value4) <= 1.57 ? 1 : -1);
        this.snapEntity(e, bDir);
        b.initAmmo(this);
    }

    public function snapEntity(e: Entity, bDir: Int): Void {
        var enumParam: String;
        var prct: Null<Float>;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        if (Std.is(e, en.Mob)) {
            super.setPosPixel((e.cx + e.xr) * 24.0 - bDir * e.radius * (Math.random() * 0.2), (e.cy + e.yr) * 24.0 - e.hei * 0.5 + e.radius * (0.2 + Math.random() * 0.3) * ((e.cy + e.yr) * 24.0 - e.hei * 0.5 < (this.cy + this.yr) * 24.0 - this.hei * 0.5 ? 1 : -1));
        } else {
            var value: Float = e.cx + e.xr;
            var value2: Float = Math.random() * 7.0;
            super.setPosPixel(value * 24.0 - bDir * (8.0 + value2), (this.cy + this.yr) * 24.0);
        }
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.55;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        this.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
        this.snappedEnt = e;
        var victimIsHero: Bool = false;
        if (Std.is(this.snappedEnt, en.Mob)) {
            this.victim = this.snappedEnt;
        } else {
            if (Std.is(this.snappedEnt, en.Hero)) {
                this.victim = this.snappedEnt;
                this.hero = (cast this.victim : en.Hero);
                victimIsHero = true;
            }
        }
        if (this.victim != null) {
            var item3: tool.InventItem = this.item;
            if (item3._itemData == null) {
                var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
                dataItem = Data.item;
                var kind2: tool.InventItemKind;
                kind2 = item3.kind;
                switch (kind2) {
                    case Weapon(enumParam279):
                        enumParam = enumParam279;
                    case Active(enumParam280):
                        enumParam = enumParam280;
                    case Talisman(enumParam281):
                        enumParam = enumParam281;
                    case BagItem(enumParam282):
                        enumParam = enumParam282;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam283):
                        enumParam = enumParam283;
                    case PreciousLoot(enumParam284):
                        enumParam = enumParam284;
                    case Meta(enumParam285):
                        enumParam = enumParam285;
                    case Perk(enumParam286):
                        enumParam = enumParam286;
                    case Skin(enumParam287):
                        enumParam = enumParam287;
                    case Head(enumParam288):
                        enumParam = enumParam288;
                    case Aspect(enumParam289):
                        enumParam = enumParam289;
                    case BossRushStatueUnlock(enumParam290):
                        enumParam = enumParam290;
                }
                item3._itemData = dataItem.byId.get(enumParam);
            }
            var inf: Rows.ItemRow2 = (cast item3._itemData);
            var victim2: Entity = this.victim;
            victim2.dx *= 0.5;
            var victim3: Entity = this.victim;
            victim3.dy *= 0.5;
            super.cancelVelocities();
            var f: Float = this.victim.getDiminishingFactor(62, 1, 10, null);
            var value3: Float = cast(inf.props.duration, Float) * f;
            if (Std.is(this.victim, en.mob.Boss)) {
                prct = inf.props.prct;
            } else {
                prct = 1.0;
            }
            var duration: Float = value3 * cast(prct, Float);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(958398464, duration * this.cd.baseFps, false);
            this.victim.setAffectS(15, duration);
            var dotDmg: Float = 0.0;
            if (this.hero != null) {
                dotDmg = this.hero.getDoTValue(this.item, inf.props.dotDps, this.victim, null);
            }
            this.hasEntityTouchChecks = false;
            if (victimIsHero) {
                this.hero.setAffectS(89, duration, dotDmg, null);
            } else {
                (cast this.victim : en.Mob).setAffectS(89, duration, dotDmg, null);
            }
        } else {
            var cd3: tool.Cooldown = this.cd;
            var cd4: tool.Cooldown = this.cd;
            var item4: tool.InventItem = this.item;
            if (item4._itemData == null) {
                dataItem2 = Data.item;
                kind3 = item4.kind;
                switch (kind3) {
                    case Weapon(enumParam291):
                        enumParam = enumParam291;
                    case Active(enumParam292):
                        enumParam = enumParam292;
                    case Talisman(enumParam293):
                        enumParam = enumParam293;
                    case BagItem(enumParam294):
                        enumParam = enumParam294;
                    case __D_Passive:
                        enumParam = null;
                    case Consumable(enumParam295):
                        enumParam = enumParam295;
                    case PreciousLoot(enumParam296):
                        enumParam = enumParam296;
                    case Meta(enumParam297):
                        enumParam = enumParam297;
                    case Perk(enumParam298):
                        enumParam = enumParam298;
                    case Skin(enumParam299):
                        enumParam = enumParam299;
                    case Head(enumParam300):
                        enumParam = enumParam300;
                    case Aspect(enumParam301):
                        enumParam = enumParam301;
                    case BossRushStatueUnlock(enumParam302):
                        enumParam = enumParam302;
                }
                item4._itemData = dataItem2.byId.get(enumParam);
            }
            cd3._setF(958398464, cast(item4._itemData.props.duration, Float) * cd4.baseFps, false);
        }
        this.snapOff = { ox: (this.cx + this.xr) * 24.0 - (e.cx + e.xr) * 24.0, oy: (this.cy + this.yr) * 24.0 - (e.cy + e.yr) * 24.0, dir: e.dir };
        super.disableAllPhysics(this.hasEntityTouchChecks);
        super.cancelVelocities();
        this.hasSnapped = true;
    }

    public override function init(): Void {
        super.init();
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.victim != null && this.cd.fastCheck.exists(958398464)) {
            var victim2: Entity = this.victim;
            victim2.dx *= 0.5;
            var victim3: Entity = this.victim;
            victim3.dy *= 0.5;
        }
    }

    public override function startMagnet(e: Entity): Void {
        super.startMagnet(e);
        this.hasEntityTouchChecks = false;
    }

    public override function onTouch(e: Entity): Void {
        super.onTouch(e);
        var flag: Bool;
        if (this.snappedEnt == null && Std.is(e, en.Mob) && e.canBeHitBy(this)) {
            var hasColl: Bool;
            var rtFlag:Bool = false;
            var rtLimit:Null<Int> = null;
            var rtOwner:Entity = this;
            if (Std.is(e, en.inter.Door) || Std.is(e, en.active.EtheralDoorSocle)) {
                var levelMap: LevelMap;
                if (this._level == null) {
                    levelMap = null;
                } else {
                    levelMap = this._level.map;
                }
                var eCx: Int;
                eCx = e.cx;
                var eCy: Int;
                eCy = e.cy;
                hasColl = levelMap.hasColl(eCx, eCy);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                flag = super.sightCheckCase(e.cx - 1, e.cy, (null : Null<Int>)) || super.sightCheckCase(e.cx + 1, e.cy, (null : Null<Int>));
            } else {
                var n: Int;
                n = Std.int((this.cx + this.xr) * 24.0 / 24.0);
                var n2: Int;
                n2 = Std.int(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0);
                var n3: Int;
                n3 = Std.int((e.cx + e.xr) * 24.0 / 24.0);
                var n4: Int;
                n4 = Std.int(((e.cy + e.yr) * 24.0 - e.hei * 0.5) / 24.0);
                if (rtLimit != null) {
                    var n5: Int;
                    n5 = n;
                    var n6: Int;
                    n6 = n2;
                    var n7: Int;
                    n7 = n3;
                    var n8: Int;
                    n8 = n4;
                    var levelMap2: LevelMap;
                    if ((this : Entity)._level == null) {
                        levelMap2 = null;
                    } else {
                        levelMap2 = (this : Entity)._level.map;
                    }
                    var levelMap3: LevelMap;
                    var flag2: Bool;
                    if (!(n >= 0 && n < levelMap2.wid && n2 >= 0 && n2 < levelMap2.hei) || levelMap2.hasColl(n, n2) && levelMap2.collisions[n + n2 * levelMap2.wid] & 4 == 0) {
                        if (rtFlag) {
                            if ((this : Entity)._level == null) {
                                levelMap3 = null;
                            } else {
                                levelMap3 = (this : Entity)._level.map;
                            }
                            if (n >= 0 && n < levelMap3.wid && n2 >= 0 && n2 < levelMap3.hei) {
                                if (levelMap3.collisions[n + n2 * levelMap3.wid] & 8 != 0) {
                                    if (levelMap3.hasColl(n, n2 + 1)) {
                                        var rtIndex = n2 - 1;
                                        flag2 = n >= 0 && n < levelMap3.wid && rtIndex >= 0 && rtIndex < levelMap3.hei && levelMap3.collisions[n + (rtIndex) * levelMap3.wid] & 512 != 0;
                                    } else {
                                        flag2 = true;
                                    }
                                } else {
                                    flag2 = false;
                                }
                            } else {
                                flag2 = false;
                            }
                        } else {
                            flag2 = false;
                        }
                    } else {
                        flag2 = true;
                    }
                    var flag3: Bool;
                    if (!flag2) {
                        var levelMap4: LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap4 = null;
                        } else {
                            levelMap4 = (this : Entity)._level.map;
                        }
                        var rtLimit2: Int;
                        rtLimit2 = cast(rtLimit, Int);
                        var n9: Int;
                        n9 = n + n2 * levelMap4.wid;
                        if (n9 >= levelMap4.fastSpots.length) {
                            flag3 = false;
                        } else {
                            var fastSpot: SpotFlags;
                            fastSpot = levelMap4.fastSpots[n9];
                            if (fastSpot != null && (rtLimit2 > 31 ? fastSpot.high : fastSpot.low) & 1 << rtLimit2 != 0) { flag3 = true; } else { flag3 = false; }
                        }
                    } else {
                        flag3 = true;
                    }
                    var flag4: Bool;
                    if (flag3) {
                        var levelMap5: LevelMap;
                        if ((this : Entity)._level == null) {
                            levelMap5 = null;
                        } else {
                            levelMap5 = (this : Entity)._level.map;
                        }
                        var levelMap6: LevelMap;
                        var flag5: Bool;
                        if (!(n3 >= 0 && n3 < levelMap5.wid && n4 >= 0 && n4 < levelMap5.hei) || levelMap5.hasColl(n3, n4) && levelMap5.collisions[n3 + n4 * levelMap5.wid] & 4 == 0) {
                            if (rtFlag) {
                                if ((this : Entity)._level == null) {
                                    levelMap6 = null;
                                } else {
                                    levelMap6 = (this : Entity)._level.map;
                                }
                                if (n3 >= 0 && n3 < levelMap6.wid && n4 >= 0 && n4 < levelMap6.hei) {
                                    if (levelMap6.collisions[n3 + n4 * levelMap6.wid] & 8 != 0) {
                                        if (levelMap6.hasColl(n3, n4 + 1)) {
                                            var rtIndex = n4 - 1;
                                            flag5 = n3 >= 0 && n3 < levelMap6.wid && rtIndex >= 0 && rtIndex < levelMap6.hei && levelMap6.collisions[n3 + (rtIndex) * levelMap6.wid] & 512 != 0;
                                        } else {
                                            flag5 = true;
                                        }
                                    } else {
                                        flag5 = false;
                                    }
                                } else {
                                    flag5 = false;
                                }
                            } else {
                                flag5 = false;
                            }
                        } else {
                            flag5 = true;
                        }
                        var flag6: Bool;
                        if (!flag5) {
                            var levelMap7: LevelMap;
                            if ((this : Entity)._level == null) {
                                levelMap7 = null;
                            } else {
                                levelMap7 = (this : Entity)._level.map;
                            }
                            var rtLimit3: Int;
                            rtLimit3 = cast(rtLimit, Int);
                            var n10: Int;
                            n10 = n3 + n4 * levelMap7.wid;
                            if (n10 >= levelMap7.fastSpots.length) {
                                flag6 = false;
                            } else {
                                var fastSpot2: SpotFlags;
                                fastSpot2 = levelMap7.fastSpots[n10];
                                if (fastSpot2 != null && (rtLimit3 > 31 ? fastSpot2.high : fastSpot2.low) & 1 << rtLimit3 != 0) { flag6 = true; } else { flag6 = false; }
                            }
                        } else {
                            flag6 = true;
                        }
                        flag4 = !flag6;
                    } else {
                        flag4 = true;
                    }
                    if (flag4) {
                        flag = false;
                    } else {
                        var n11: Int;
                        n11 = n4 - n2;
                        var n12: Int;
                        n12 = n3 - n;
                        var n13: Int;
                        n13 = (n11 < 0 ? -n11 : n11);
                        var n14: Int;
                        n14 = (n12 < 0 ? -n12 : n12);
                        var flag7: Bool;
                        flag7 = n13 > n14;
                        if (flag7) {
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
                        var flag8: Bool;
                        flag8 = true;
                        if (flag7) {
                            var n24: Int;
                            for (i in n5...(n7 + 1)) {
                                var levelMap8: LevelMap;
                                if (rtOwner._level == null) {
                                    levelMap8 = null;
                                } else {
                                    levelMap8 = rtOwner._level.map;
                                }
                                var levelMap9: LevelMap;
                                var flag9: Bool;
                                if (!(n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei) || (n22 >= 0 && n22 < levelMap8.wid && i >= 0 && i < levelMap8.hei ? levelMap8.collisions[n22 + i * levelMap8.wid] & 1 != 0 : true) && levelMap8.collisions[n22 + i * levelMap8.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap9 = null;
                                        } else {
                                            levelMap9 = rtOwner._level.map;
                                        }
                                        if (n22 >= 0 && n22 < levelMap9.wid && i >= 0 && i < levelMap9.hei) {
                                            if (levelMap9.collisions[n22 + i * levelMap9.wid] & 8 != 0) {
                                                if (levelMap9.hasColl(n22, i + 1)) {
                                                    var rtIndex = i - 1;
                                                    flag9 = n22 >= 0 && n22 < levelMap9.wid && rtIndex >= 0 && rtIndex < levelMap9.hei && levelMap9.collisions[n22 + (rtIndex) * levelMap9.wid] & 512 != 0;
                                                } else {
                                                    flag9 = true;
                                                }
                                            } else {
                                                flag9 = false;
                                            }
                                        } else {
                                            flag9 = false;
                                        }
                                    } else {
                                        flag9 = false;
                                    }
                                } else {
                                    flag9 = true;
                                }
                                var flag10: Bool;
                                if (!flag9) {
                                    var levelMap10: LevelMap;
                                    if (rtOwner._level == null) {
                                        levelMap10 = null;
                                    } else {
                                        levelMap10 = rtOwner._level.map;
                                    }
                                    var rtLimit4: Int;
                                    rtLimit4 = cast(rtLimit, Int);
                                    var wid4: Int;
                                    var n25: Int;
                                    n25 = n22 + i * levelMap10.wid;
                                    if (n25 >= levelMap10.fastSpots.length) {
                                        flag10 = false;
                                    } else {
                                        var fastSpot3: SpotFlags;
                                        fastSpot3 = levelMap10.fastSpots[n25];
                                        if (fastSpot3 != null && (rtLimit4 > 31 ? fastSpot3.high : fastSpot3.low) & 1 << rtLimit4 != 0) { flag10 = true; } else { flag10 = false; }
                                    }
                                } else {
                                    flag10 = true;
                                }
                                if (!flag10) {
                                    flag8 = false;
                                    break;
                                }
                                n21 -= n19;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        } else {
                            var n26: Int;
                            for (i2 in n5...(n7 + 1)) {
                                var levelMap11: LevelMap;
                                if (rtOwner._level == null) {
                                    levelMap11 = null;
                                } else {
                                    levelMap11 = rtOwner._level.map;
                                }
                                var levelMap12: LevelMap;
                                var flag11: Bool;
                                if (!(i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei) || (i2 >= 0 && i2 < levelMap11.wid && n22 >= 0 && n22 < levelMap11.hei ? levelMap11.collisions[i2 + n22 * levelMap11.wid] & 1 != 0 : true) && levelMap11.collisions[i2 + n22 * levelMap11.wid] & 4 == 0) {
                                    if (rtFlag) {
                                        if (rtOwner._level == null) {
                                            levelMap12 = null;
                                        } else {
                                            levelMap12 = rtOwner._level.map;
                                        }
                                        if (i2 >= 0 && i2 < levelMap12.wid && n22 >= 0 && n22 < levelMap12.hei) {
                                            if (levelMap12.collisions[i2 + n22 * levelMap12.wid] & 8 != 0) {
                                                if (levelMap12.hasColl(i2, n22 + 1)) {
                                                    var rtIndex = n22 - 1;
                                                    flag11 = i2 >= 0 && i2 < levelMap12.wid && rtIndex >= 0 && rtIndex < levelMap12.hei && levelMap12.collisions[i2 + (rtIndex) * levelMap12.wid] & 512 != 0;
                                                } else {
                                                    flag11 = true;
                                                }
                                            } else {
                                                flag11 = false;
                                            }
                                        } else {
                                            flag11 = false;
                                        }
                                    } else {
                                        flag11 = false;
                                    }
                                } else {
                                    flag11 = true;
                                }
                                var flag12: Bool;
                                if (!flag11) {
                                    var levelMap13: LevelMap;
                                    if (rtOwner._level == null) {
                                        levelMap13 = null;
                                    } else {
                                        levelMap13 = rtOwner._level.map;
                                    }
                                    var rtLimit5: Int;
                                    rtLimit5 = cast(rtLimit, Int);
                                    var wid7: Int;
                                    var n27: Int;
                                    n27 = i2 + n22 * levelMap13.wid;
                                    if (n27 >= levelMap13.fastSpots.length) {
                                        flag12 = false;
                                    } else {
                                        var fastSpot4: SpotFlags;
                                        fastSpot4 = levelMap13.fastSpots[n27];
                                        if (fastSpot4 != null && (rtLimit5 > 31 ? fastSpot4.high : fastSpot4.low) & 1 << rtLimit5 != 0) { flag12 = true; } else { flag12 = false; }
                                    }
                                } else {
                                    flag12 = true;
                                }
                                if (!flag12) {
                                    flag8 = false;
                                    break;
                                }
                                n21 -= n19;
                                if (n21 < 0) {
                                    n22 += n23;
                                    n21 += n17;
                                }
                            }
                        }
                        flag = flag8;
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
                    var isPositionEmptyWithoutOneWay: ((Int, Int) -> Bool);
                    if (rtFlag) {
                        isPositionEmptyWithoutOneWay = this.isPositionEmptyWithoutOneWay;
                    } else {
                        isPositionEmptyWithoutOneWay = this.isPositionEmpty;
                    }
                    if (!(isPositionEmptyWithoutOneWay(n, n2) && isPositionEmptyWithoutOneWay(n3, n4))) {
                        flag = false;
                    } else {
                        var n32: Int;
                        n32 = n4 - n2;
                        var n33: Int;
                        n33 = n3 - n;
                        var n34: Int;
                        n34 = (n32 < 0 ? -n32 : n32);
                        var n35: Int;
                        n35 = (n33 < 0 ? -n33 : n33);
                        var flag13: Bool;
                        flag13 = n34 > n35;
                        if (flag13) {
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
                        var flag14: Bool;
                        flag14 = true;
                        if (flag13) {
                            var n45: Int;
                            for (i3 in n28...(n30 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(n43, i3)) {
                                    flag14 = false;
                                    break;
                                }
                                n42 -= n40;
                                if (n42 < 0) {
                                    n43 += n44;
                                    n42 += n38;
                                }
                            }
                        } else {
                            var n46: Int;
                            for (i4 in n28...(n30 + 1)) {
                                if (!isPositionEmptyWithoutOneWay(i4, n43)) {
                                    flag14 = false;
                                    break;
                                }
                                n42 -= n40;
                                if (n42 < 0) {
                                    n43 += n44;
                                    n42 += n38;
                                }
                            }
                        }
                        flag = flag14;
                    }
                }
            }
        } else {
            flag = false;
        }
        if (flag) {
            var dir: Int = (e == null ? this.dir : ((this.cx + this.xr) * 24.0 > (e.cx + e.xr) * 24.0 ? -1 : 1));
            var dir2: Int = (dir >= 0 ? 1 : -1);
            if (this.onDirChange != null && this.dir != dir2) {
                this.onDirChange(dir2);
            }
            @:bypassAccessor this.dir = dir2;
            var value: Float;
            if (e == null) {
                value = 0.0;
            } else {
                value = Math.atan2((e.cy + e.yr) * 24.0 - e.hei * 0.5 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), (e.cx + e.xr) * 24.0 - (this.cx + this.xr) * 24.0);
            }
            this.baseAng = value + Math.random() * 0.15 * (Std.random(2) * 2 - 1);
            this.ang = this.baseAng + (0.05 + Math.random() * 0.09999999999999999) * (Std.random(2) * 2 - 1);
            this.snapEntity(e, this.dir);
        }
    }

    public override function stickInWall(b: en.Bullet): Void {
        super.stickInWall(b);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_shark_hitfloor.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.SharkAmmo.__eclids;
    }

    public override dynamic function beforeFallFromEntity(): Void {
        this.victim = null;
        this.hasGravity = false;
    }
}
