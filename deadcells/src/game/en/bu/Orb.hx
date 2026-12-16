// This file has been completely decompiled.
package en.bu;

import level.LevelAudio.Event;
import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class Orb extends en.Bullet {
    public static var __eclids: Array<Int> = [37167, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.Orb);

    public var item: tool.InventItem;
    public var startColor: Int;
    public var endColor: Int;
    public var curDmg: Float;
    public var speed: Float;
    public var tickrate: Float;

    public function new(from: Entity, item: tool.InventItem) {
        var var12: String = "";
        var cdInst: tool.Cooldown.CdInst;
        this.item = item;
        var item2: tool.InventItem = this.item;
        if (item2._itemData == null) {
            var dataItem: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind2: tool.InventItemKind = item2.kind;
            switch (kind2) {
                case Weapon(enumParam182):
                    var12 = enumParam182;
                case Active(enumParam183):
                    var12 = enumParam183;
                case Talisman(enumParam184):
                    var12 = enumParam184;
                case BagItem(enumParam185):
                    var12 = enumParam185;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam186):
                    var12 = enumParam186;
                case PreciousLoot(enumParam187):
                    var12 = enumParam187;
                case Meta(enumParam188):
                    var12 = enumParam188;
                case Perk(enumParam189):
                    var12 = enumParam189;
                case Skin(enumParam190):
                    var12 = enumParam190;
                case Head(enumParam191):
                    var12 = enumParam191;
                case Aspect(enumParam192):
                    var12 = enumParam192;
                case BossRushStatueUnlock(enumParam193):
                    var12 = enumParam193;
            }
            item2._itemData = dataItem.byId.get(var12);
        }
        this.speed = cast(item2._itemData.props.speed, Float);
        var item3: tool.InventItem = this.item;
        if (item3._itemData == null) {
            var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind3: tool.InventItemKind = item3.kind;
            switch (kind3) {
                case Weapon(enumParam194):
                    var12 = enumParam194;
                case Active(enumParam195):
                    var12 = enumParam195;
                case Talisman(enumParam196):
                    var12 = enumParam196;
                case BagItem(enumParam197):
                    var12 = enumParam197;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam198):
                    var12 = enumParam198;
                case PreciousLoot(enumParam199):
                    var12 = enumParam199;
                case Meta(enumParam200):
                    var12 = enumParam200;
                case Perk(enumParam201):
                    var12 = enumParam201;
                case Skin(enumParam202):
                    var12 = enumParam202;
                case Head(enumParam203):
                    var12 = enumParam203;
                case Aspect(enumParam204):
                    var12 = enumParam204;
                case BossRushStatueUnlock(enumParam205):
                    var12 = enumParam205;
            }
            item3._itemData = dataItem2.byId.get(var12);
        }
        this.tickrate = cast(item3._itemData.props.tick, Float);
        if (item.hasAffix("DoubleSpeed")) {
            this.speed *= 2.0;
            this.tickrate *= 0.5;
        }
        super(from, tool.atk.AttackUtils.createFromHero(null, 0, null), (from.dir == 1 ? 0.0 : 3.14), this.speed, null);
        var var96: Int = (this.parent.dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var96) {
            this.onDirChange(var96);
        }
        this.dir = var96;
        this.maxDist = 2399976.0;
        this.pierceCount += 99999;
        this.switchToMagicOnPierce = false;
        var item4: tool.InventItem = this.item;
        if (item4._itemData == null) {
            var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind4: tool.InventItemKind = item4.kind;
            switch (kind4) {
                case Weapon(enumParam206):
                    var12 = enumParam206;
                case Active(enumParam207):
                    var12 = enumParam207;
                case Talisman(enumParam208):
                    var12 = enumParam208;
                case BagItem(enumParam209):
                    var12 = enumParam209;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam210):
                    var12 = enumParam210;
                case PreciousLoot(enumParam211):
                    var12 = enumParam211;
                case Meta(enumParam212):
                    var12 = enumParam212;
                case Perk(enumParam213):
                    var12 = enumParam213;
                case Skin(enumParam214):
                    var12 = enumParam214;
                case Head(enumParam215):
                    var12 = enumParam215;
                case Aspect(enumParam216):
                    var12 = enumParam216;
                case BossRushStatueUnlock(enumParam217):
                    var12 = enumParam217;
            }
            item4._itemData = dataItem3.byId.get(var12);
        }
        this.radius = cast(item4._itemData.props.size, Float) * 24.0;
        this.curDmg = 0.0;
        var cd2: tool.Cooldown = this.cd;
        var cd3: tool.Cooldown = this.cd;
        var item5: tool.InventItem = this.item;
        if (item5._itemData == null) {
            var dataItem4: cdb.Types.IndexId<Dynamic, Dynamic> = Data.item;
            var kind5: tool.InventItemKind = item5.kind;
            switch (kind5) {
                case Weapon(enumParam218):
                    var12 = enumParam218;
                case Active(enumParam219):
                    var12 = enumParam219;
                case Talisman(enumParam220):
                    var12 = enumParam220;
                case BagItem(enumParam221):
                    var12 = enumParam221;
                case __D_Passive:
                    var12 = null;
                case Consumable(enumParam222):
                    var12 = enumParam222;
                case PreciousLoot(enumParam223):
                    var12 = enumParam223;
                case Meta(enumParam224):
                    var12 = enumParam224;
                case Perk(enumParam225):
                    var12 = enumParam225;
                case Skin(enumParam226):
                    var12 = enumParam226;
                case Head(enumParam227):
                    var12 = enumParam227;
                case Aspect(enumParam228):
                    var12 = enumParam228;
                case BossRushStatueUnlock(enumParam229):
                    var12 = enumParam229;
            }
            item5._itemData = dataItem4.byId.get(var12);
        }
        var var156: Float = Math.ffloor(cast(item5._itemData.props.duration, Float) * cd3.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(-1979711488);
        if (get2 == null || !(var156 < get2.frames) || !false) {
            if (var156 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var156;
                } else {
                    cdInst = new tool.Cooldown.CdInst(-1979711488, var156);
                    cd2.fastCheck.set(-1979711488, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        var audioRecv1 = this._level.lAudio;
        var loader1: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv1.playEvent((cast loader1.loadCache("sfx/active/active_orb.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var e: Event = audioRecv.playEventOn((cast loader.loadCache("sfx/active/spell_thunder.wav", hxd.res.Sound) : hxd.res.Sound), this, 0.5, null, null);
        e.holdWhile(this.isAlive, true, 0.2, null);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var58: LibGroup;
        var var21: FrameData;
        super.initGfx();
        var spr2: HSprite = this.spr;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = null;
            if (spr2.allocated) {
                spr2.lib.addChild(spr2);
            }
            if (spr2.pivot.isUndefined) {
                pivot2 = spr2.pivot;
                pivot2.centerFactorX = spr2.lib.defaultCenterX;
                pivot2.centerFactorY = spr2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (spr2.groupName != "empty") {
            spr2.groupName = "empty";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            spr2.group = var16;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var58 = lib2.currentGroup;
            } else {
                var58 = lib2.groups.get(groupName3);
            }
            if (var58 == null) {
                var21 = null;
            } else {
                var21 = var58.frames[0];
            }
            spr2.frameData = var21;
            if (spr2.frameData == null) {
                throw 'Unknown frame: ${spr2.groupName}(${0})';
            }
            if (spr2.rawTile == null) {
                spr2.rawTile = spr2.lib.pages[spr2.frameData.page].clone();
            } else {
                spr2.rawTile.setTexture(spr2.lib.pages[spr2.frameData.page].innerTex);
            }
            if (spr2.lastPage != spr2.frameData.page && spr2.onPageChange != null) {
                spr2.onPageChange();
            }
            spr2.lastPage = spr2.frameData.page;
            spr2.setFrame(0);
        } else {
            spr2.setEmptyTexture();
        }
        var var30: Null<Float> = cast 2;
        if (var30 == null) {
            var30 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(10207982, 1.2 * cast(var30, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        this.startColor = 7819992;
        this.endColor = 12455956;
    }

    public override function block(byEnt: Bool): Void {
    }

    public override function onTouchValidTarget(e: Entity): Void {
    }

    public override function postUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var var53: Int;
        super.postUpdate();
        var cd2: tool.Cooldown = this.cd;
        var var30: Float = 0.06 * this.cd.baseFps;
        if (cd2.fastCheck.exists(423624704)) {
            var9 = true;
        } else {
            var var33: Float = Math.ffloor(var30 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(423624704);
            if (get2 == null || !(var33 < get2.frames) || !false) {
                if (var33 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var33;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(423624704, var33);
                        cd2.fastCheck.set(423624704, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            if (this.cd.fastCheck.exists(-1927282688)) {
                var53 = 16745984;
            } else {
                var53 = this.startColor;
            }
            var endColor2: Int = this.endColor;
            var var57: Float = 1.0 - this.cd._getRatio(-1979711488);
            var var59: Float = var53 >>> 16;
            var var64: Float = var59 + ((endColor2 >>> 16) - var59) * var57;
            var var69: Float = var53 >>> 8 & 255;
            var var20: Float = var69 + ((endColor2 >>> 8 & 255) - var69) * var57;
            var var78: Float = var53 & 255;
            var var22: Float = var78 + ((endColor2 & 255) - var78) * var57;
            var color: Int = Std.int((var64 > 0.0 ? var64 + 0.5 : (var64 < 0.0 ? var64 - 0.5 : 0.0))) << 16 | Std.int((var20 > 0.0 ? var20 + 0.5 : (var20 < 0.0 ? var20 - 0.5 : 0.0))) << 8 | Std.int((var22 > 0.0 ? var22 + 0.5 : (var22 < 0.0 ? var22 - 0.5 : 0.0)));
            this._level.fx.orb((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.dx * 24.0, this.radius, color);
        }
    }

    public function explode(): Void {
        var e: tool.Team.TeamIterator;
        var e1: Entity;
        var var101: Float;
        var var103: Float;
        var var111: Float;
        var var124: Float;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var35: String = "";
        var r: Int = 3;
        this._level.fx.deflagration((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24 * r, this.startColor, this.startColor);
        FlashLight.create(this._level, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, this.startColor, 24 * r * 2, cast 2, null, null);
        var var87: Null<Float> = 0.1;
        if (var87 == null) {
            var87 = 0.35;
        }
        this._level.fx.customMask(this.startColor, cast(var87, Float), 0.04, 0.1, 0.15000000000000002, null);
        super.destroy();
        var parent2: Entity = this.parent;
        if (parent2._team == null) {
            e = null;
        } else {
            var var97: tool.Team = parent2._team;
            e = var97.opponentsIterator.reset(var97);
        }
        while (e.hasNext()) {
            e1 = e.next();
            if (e1 == null) {
                var101 = 99999.0;
            } else {
                if (e1 == null) {
                    var103 = 99999.0;
                } else {
                    var111 = this.cx + this.xr - (e1.cx + e1.xr);
                    var124 = this.cy + this.yr - 0.020833333333333332 * this.hei - (e1.cy + e1.yr - 0.020833333333333332 * e1.hei);
                    var103 = var111 * var111 + var124 * var124;
                }
                var101 = Math.sqrt(var103);
            }
            if (r >= var101) {
                var item2: tool.InventItem = this.item;
                if (item2._itemData == null) {
                    dataItem = Data.item;
                    kind2 = item2.kind;
                    switch (kind2) {
                        case Weapon(enumParam175):
                            var35 = enumParam175;
                        case Active(enumParam176):
                            var35 = enumParam176;
                        case Talisman(enumParam177):
                            var35 = enumParam177;
                        case BagItem(enumParam178):
                            var35 = enumParam178;
                        case __D_Passive:
                            var35 = null;
                        case Consumable(enumParam179):
                            var35 = enumParam179;
                        case PreciousLoot(enumParam180):
                            var35 = enumParam180;
                        case Meta(enumParam181):
                            var35 = enumParam181;
                        case Perk(enumParam182):
                            var35 = enumParam182;
                        case Skin(enumParam183):
                            var35 = enumParam183;
                        case Head(enumParam184):
                            var35 = enumParam184;
                        case Aspect(enumParam185):
                            var35 = enumParam185;
                        case BossRushStatueUnlock(enumParam186):
                            var35 = enumParam186;
                    }
                    item2._itemData = dataItem.byId.get(var35);
                }
                var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(this, item2._itemData.props.power, null, e1);
                var dir2: Float = this.dir;
                var var149: Float = (a.isSuccess() ? 0.3 : 0.1);
                e1.bump(dir2 * var149, 0.0, null);
            }
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_grenade_flash.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function fixedUpdate(): Void {
        var var9: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var e: tool.Team.TeamIterator;
        var var101: tool.Team;
        var e1: Entity;
        var var22: Bool;
        var var106: Float;
        var var112: Float;
        var var120: Float;
        var var126: Float;
        var var134: Float;
        var parent3: Entity;
        var item2: tool.InventItem;
        var item3: tool.InventItem;
        var dataItem: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind2: tool.InventItemKind;
        var var36: String = "";
        var propsDps: Dynamic;
        var var167: Float;
        var typeof2: Type.ValueType;
        var var283: String;
        var var48: Array<Float>;
        var var182: Float;
        var var191: Float;
        var var196: Float;
        var var209: Float;
        var var222: Float;
        var var240: Float;
        var var256: Float;
        var var264: Float;
        var item4: tool.InventItem;
        var dataItem2: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind3: tool.InventItemKind;
        var a: tool.atk.AttackData;
        var cd3: tool.Cooldown;
        var var332: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var e1Cd: tool.Cooldown;
        var var356: Float;
        var var360: Bool;
        var var365: Float;
        var get4: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var var393: Bool;
        var var396: Float;
        var var398: Float;
        var var408: Float;
        var var423: Float;
        var dataItem3: cdb.Types.IndexId<Dynamic, Dynamic>;
        var kind4: tool.InventItemKind;
        var var454: Bool;
        var var59: LevelMap;
        var var63: LevelMap;
        var cx2: Int;
        var cy3: Int;
        var var492: Bool;
        super.fixedUpdate();
        if (this.cd.fastCheck.exists(-1927282688)) {
            this.dx = this.dir * this.speed * 0.02;
        } else {
            this.dx = this.dir * this.speed;
        }
        var cd2: tool.Cooldown = this.cd;
        var var79: Float = this.tickrate * this.cd.baseFps;
        if (cd2.fastCheck.exists(1463812096)) {
            var9 = true;
        } else {
            var var85: Float = Math.ffloor(var79 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1463812096);
            if (get2 == null || !(var85 < get2.frames) || !false) {
                if (var85 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var85;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1463812096, var85);
                        cd2.fastCheck.set(1463812096, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            var9 = false;
        }
        if (!var9) {
            var parent2: Entity = this.parent;
            if (parent2._team == null) {
                e = null;
            } else {
                var101 = parent2._team;
                e = var101.opponentsIterator.reset(var101);
            }
            while (e.hasNext()) {
                e1 = e.next();
                if (e1 == null) {
                    var22 = false;
                } else {
                    if (e1 == null) {
                        var106 = 99999.0;
                    } else {
                        var112 = (this.cx + this.xr) * 24.0;
                        var120 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                        var126 = (e1.cx + e1.xr) * 24.0;
                        var134 = (e1.cy + e1.yr) * 24.0 - e1.hei * 0.5;
                        var106 = (var112 - var126) * (var112 - var126) + (var120 - var134) * (var120 - var134);
                    }
                    var22 = var106 <= (this.radius + e1.radius) * (this.radius + e1.radius);
                }
                if (var22) {
                    parent3 = this.parent;
                    item2 = this.item;
                    item3 = this.item;
                    if (item3._itemData == null) {
                        dataItem = Data.item;
                        kind2 = item3.kind;
                        switch (kind2) {
                            case Weapon(enumParam498):
                                var36 = enumParam498;
                            case Active(enumParam499):
                                var36 = enumParam499;
                            case Talisman(enumParam500):
                                var36 = enumParam500;
                            case BagItem(enumParam501):
                                var36 = enumParam501;
                            case __D_Passive:
                                var36 = null;
                            case Consumable(enumParam502):
                                var36 = enumParam502;
                            case PreciousLoot(enumParam503):
                                var36 = enumParam503;
                            case Meta(enumParam504):
                                var36 = enumParam504;
                            case Perk(enumParam505):
                                var36 = enumParam505;
                            case Skin(enumParam506):
                                var36 = enumParam506;
                            case Head(enumParam507):
                                var36 = enumParam507;
                            case Aspect(enumParam508):
                                var36 = enumParam508;
                            case BossRushStatueUnlock(enumParam509):
                                var36 = enumParam509;
                        }
                        item3._itemData = dataItem.byId.get(var36);
                    }
                    propsDps = item3._itemData.props.dps;
                    if (propsDps == null) {
                        var167 = 0.0;
                    } else {
                        typeof2 = Type.typeof(propsDps);
                        switch (typeof2) {
                            case TInt, TFloat:
                                var167 = cast(propsDps, Float);
                            case TBool:
                                var167 = (cast(propsDps, Bool) == true ? 1.0 : 0.0);
                            case TClass(var45):
                                if (var45 != hl.types.ArrayBase) {
                                    if (var45 != String) {
                                        var167 = 0.0;
                                    } else {
                                        if (propsDps == null) {
                                            var283 = null;
                                        } else {
                                            var283 = Std.string(propsDps);
                                        }
                                        var36 = var283.substr(1, 999);
                                        var167 = cast(Std.parseInt("0x" + var36), Int);
                                    }
                                } else {
                                    var48 = propsDps;
                                    if (var48.length == 1) {
                                        if (!false && !Cdb.NO_RANDOM) {
                                            var182 = var48[0];
                                            if (null == null) {
                                                var191 = 0.9 + Math.random() * 0.20000000000000007;
                                            } else {
                                                var196 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var196;
                                                var191 = 0.9 + ((Std.int(var196) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                            }
                                            var209 = var182 * var191;
                                            if (Type.typeof(var48[0]) == Type.ValueType.TInt) {
                                                var222 = Std.int((var209 > 0.0 ? var209 + 0.5 : (var209 < 0.0 ? var209 - 0.5 : 0.0)));
                                            } else {
                                                var222 = var209;
                                            }
                                            var167 = var222;
                                        } else {
                                            var167 = var48[0];
                                        }
                                    } else {
                                        if (false) {
                                            var167 = (var48[0] + var48[1]) * 0.5;
                                        } else {
                                            if (null == null) {
                                                var240 = var48[0];
                                                var167 = var240 + Math.random() * (var48[1] - var240);
                                            } else {
                                                var256 = var48[0];
                                                var264 = (null.seed * 16807.0) % 2147483647.0;
                                                null.seed = var264;
                                                var167 = var256 + ((Std.int(var264) & 1073741823) : Int) % 10007 / 10007.0 * (var48[1] - var256);
                                            }
                                        }
                                    }
                                }
                            default:
                                var167 = 0.0;
                        }
                    }
                    item4 = this.item;
                    if (item4._itemData == null) {
                        dataItem2 = Data.item;
                        kind3 = item4.kind;
                        switch (kind3) {
                            case Weapon(enumParam510):
                                var36 = enumParam510;
                            case Active(enumParam511):
                                var36 = enumParam511;
                            case Talisman(enumParam512):
                                var36 = enumParam512;
                            case BagItem(enumParam513):
                                var36 = enumParam513;
                            case __D_Passive:
                                var36 = null;
                            case Consumable(enumParam514):
                                var36 = enumParam514;
                            case PreciousLoot(enumParam515):
                                var36 = enumParam515;
                            case Meta(enumParam516):
                                var36 = enumParam516;
                            case Perk(enumParam517):
                                var36 = enumParam517;
                            case Skin(enumParam518):
                                var36 = enumParam518;
                            case Head(enumParam519):
                                var36 = enumParam519;
                            case Aspect(enumParam520):
                                var36 = enumParam520;
                            case BossRushStatueUnlock(enumParam521):
                                var36 = enumParam521;
                        }
                        item4._itemData = dataItem2.byId.get(var36);
                    }
                    a = tool.atk.AttackUtils.createFromHeroItem(parent3, item2, var167 * cast(item4._itemData.props.tick, Float));
                    a.carrier = this;
                    a.removeTag(1);
                    tool.atk.AttackUtils.hit(a, e1);
                    if (a.isSuccess()) {
                        this.curDmg += a.finalDmg;
                        cd3 = this.cd;
                        var332 = Math.ffloor(this.tickrate * 0.75 * this.cd.baseFps * 1000.0) / 1000.0;
                        get3 = cd3.fastCheck.get(-1927282688);
                        if (get3 == null || !(var332 < get3.frames) || !false) {
                            if (var332 <= 0.0 && get3 != null) {
                                if (get3 != null) {
                                    cd3.cdList.remove(get3);
                                    get3.frames = 0.0;
                                    cd3.fastCheck.remove(get3.k);
                                }
                            } else {
                                if (get3 != null) {
                                    get3.frames = var332;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(-1927282688, var332);
                                    cd3.fastCheck.set(-1927282688, cdInst2);
                                    cd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        e1Cd = e1.cd;
                        var356 = 15.0 * e1.cd.baseFps;
                        if (e1Cd.fastCheck.exists(-1925185536)) {
                            var360 = true;
                        } else {
                            var365 = Math.ffloor(var356 * 1000.0) / 1000.0;
                            get4 = e1Cd.fastCheck.get(-1925185536);
                            if (get4 == null || !(var365 < get4.frames) || !false) {
                                if (var365 <= 0.0 && get4 != null) {
                                    if (get4 != null) {
                                        e1Cd.cdList.remove(get4);
                                        get4.frames = 0.0;
                                        e1Cd.fastCheck.remove(get4.k);
                                    }
                                } else {
                                    if (get4 != null) {
                                        get4.frames = var365;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(-1925185536, var365);
                                        e1Cd.fastCheck.set(-1925185536, cdInst3);
                                        e1Cd.cdList.push(cdInst3);
                                    }
                                }
                            }
                            var360 = false;
                        }
                        if (!var360) {
                            e1.setAffectS(8, 0.5);
                        }
                    }
                }
            }
        }
        if (this.parent != null) {
            var parent4: Entity = this.parent;
            var393 = !(parent4.life > 0 && !parent4.destroyed);
        } else {
            var393 = true;
        }
        if (!var393) {
            var parent5: Entity = this.parent;
            if (parent5 == null) {
                var396 = 99999.0;
            } else {
                if (parent5 == null) {
                    var398 = 99999.0;
                } else {
                    var408 = this.cx + this.xr - (parent5.cx + parent5.xr);
                    var423 = this.cy + this.yr - 0.020833333333333332 * this.hei - (parent5.cy + parent5.yr - 0.020833333333333332 * parent5.hei);
                    var398 = var408 * var408 + var423 * var423;
                }
                var396 = Math.sqrt(var398);
            }
            var item5: tool.InventItem = this.item;
            if (item5._itemData == null) {
                dataItem3 = Data.item;
                kind4 = item5.kind;
                switch (kind4) {
                    case Weapon(enumParam522):
                        var36 = enumParam522;
                    case Active(enumParam523):
                        var36 = enumParam523;
                    case Talisman(enumParam524):
                        var36 = enumParam524;
                    case BagItem(enumParam525):
                        var36 = enumParam525;
                    case __D_Passive:
                        var36 = null;
                    case Consumable(enumParam526):
                        var36 = enumParam526;
                    case PreciousLoot(enumParam527):
                        var36 = enumParam527;
                    case Meta(enumParam528):
                        var36 = enumParam528;
                    case Perk(enumParam529):
                        var36 = enumParam529;
                    case Skin(enumParam530):
                        var36 = enumParam530;
                    case Head(enumParam531):
                        var36 = enumParam531;
                    case Aspect(enumParam532):
                        var36 = enumParam532;
                    case BossRushStatueUnlock(enumParam533):
                        var36 = enumParam533;
                }
                item5._itemData = dataItem3.byId.get(var36);
            }
            var454 = var396 >= cast(item5._itemData.props.distance, Float);
        } else {
            var454 = true;
        }
        if (var454) {
            this.explode();
        }
        if (!this.ignoreWalls) {
            if (this._level == null) {
                var59 = null;
            } else {
                var59 = this._level.map;
            }
            var var459: Int = this.cx + this.dir;
            var cy2: Int = this.cy;
            if (!(var459 < 0 || var459 >= var59.wid || cy2 < 0 || cy2 >= var59.hei || var59.collisions[var459 + cy2 * var59.wid] & 1 != 0)) {
                if (this._level == null) {
                    var63 = null;
                } else {
                    var63 = this._level.map;
                }
                cx2 = this.cx;
                cy3 = this.cy;
                var492 = cx2 < 0 || cx2 >= var63.wid || cy3 < 0 || cy3 >= var63.hei || var63.collisions[cx2 + cy3 * var63.wid] & 1 != 0;
            } else {
                var492 = true;
            }
        } else {
            var492 = false;
        }
        if (var492) {
            this.explode();
        }
        if (!this.cd.fastCheck.exists(-1979711488)) {
            this.explode();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.Orb.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.Orb.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.item);
        var curDmg2: Float = this.curDmg;
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.size) < (@:privateAccess out2.pos) + 4) {
            (@:privateAccess out2.__expand(0));
        }
        if ((@:privateAccess out2.pos) & 3 == 0) {
            (@:privateAccess out2.b).setF32((@:privateAccess out2.pos), curDmg2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, curDmg2);
            ((@:privateAccess out2.b)).blit((@:privateAccess out2.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out2.pos += 4;
        var speed2: Float = this.speed;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), speed2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, speed2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var tickrate2: Float = this.tickrate;
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
            (@:privateAccess out4.__expand(0));
        }
        if ((@:privateAccess out4.pos) & 3 == 0) {
            (@:privateAccess out4.b).setF32((@:privateAccess out4.pos), tickrate2);
        } else {
            var bytesAlignBuffer3: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer3.setF32(0, tickrate2);
            ((@:privateAccess out4.b)).blit((@:privateAccess out4.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out4.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("item");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("curDmg");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("speed");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("tickrate");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.Orb.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.item = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.curDmg = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.speed = float2;
        var float3: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.tickrate = float3;
    }
}
