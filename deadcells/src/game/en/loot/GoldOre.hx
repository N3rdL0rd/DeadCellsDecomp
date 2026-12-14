// This file has been completely decompiled.
package en.loot;

import level.LevelAudio;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class GoldOre extends en.Loot {
    public static var __eclids: Array<Int> = [19532, 35645, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.loot.GoldOre);

    public var value: Int;
    public var fromCombo: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, val: Null<Int> = 1, combo: Bool = false) {
        var cdInst: tool.Cooldown.CdInst;
        this.fromCombo = false;
        super(lvl, x, y);
        this.fromCombo = combo;
        this.value = cast(val, Int);
        this.magnetDist = cast 7;
        this.tailColor = 16749082;
        this.needSightToMagnet = false;
        this.detectsWater = false;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        var cd2: tool.Cooldown = this.cd;
        var var41: Float = Math.ffloor((0.2 + Math.random() * 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(455081984);
        if (get2 == null || var41 >= get2.frames || !false) {
            if (var41 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var41;
                } else {
                    cdInst = new tool.Cooldown.CdInst(455081984, var41);
                    cd2.fastCheck.set(455081984, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.canBePickedByEntity = true;
    }

    public static function create(lvl: pr.Level, x: Int, y: Int, val: Null<Int> = 1, combo: Bool = false): en.loot.GoldOre {
        var e: en.loot.GoldOre = new en.loot.GoldOre(lvl, x, y, val, combo);
        e.init();
        return e;
    }

    public override function initGfx(): Void {
        var var52: LibGroup;
        var pivot2: SpritePivot;
        var lib4: SpriteLib;
        var groupName3: String;
        var var80: LibGroup;
        var lib3: SpriteLib;
        var groupName4: String;
        var var84: LibGroup;
        var var87: FrameData;
        super.initGfx();
        super.initSprite(Assets.common, "goldNugget", null, null, null, null, null, null);
        super.setDepth(Const.DP_ROOM_BACK);
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var groupName2: String = spr2.groupName;
            var var16: ((Int) -> Int) = (null == null ? Std.random : null);
            var lib2: SpriteLib = spr2.lib;
            if (groupName2 == null || 0 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + groupName2;
            }
            if (groupName2 == null) {
                var52 = lib2.currentGroup;
            } else {
                var52 = lib2.groups.get(groupName2);
            }
            var var57: Int = (var16 == null ? Std.random : var16)(var52.frames.length);
            if (null != null) {
                if (null.pages == null || null.pages.length == 0) {
                    throw "sprite sheet has no backing texture, please generate one";
                }
                if (groupName2 == null) {
                    spr2.groupName = null;
                    spr2.group = null;
                    spr2.frameData = null;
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
            if (groupName2 != null && groupName2 != spr2.groupName) {
                spr2.groupName = groupName2;
            }
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
                lib4 = spr2.lib;
                groupName3 = spr2.groupName;
                if (groupName3 == null) {
                    var80 = lib4.currentGroup;
                } else {
                    var80 = lib4.groups.get(groupName3);
                }
                spr2.group = var80;
                lib3 = spr2.lib;
                groupName4 = spr2.groupName;
                if (groupName4 == null) {
                    var84 = lib3.currentGroup;
                } else {
                    var84 = lib3.groups.get(groupName4);
                }
                if (var84 == null) {
                    var87 = null;
                } else {
                    var87 = var84.frames[var57];
                }
                spr2.frameData = var87;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($var57)';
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
                spr2.setFrame(var57);
            } else {
                spr2.setEmptyTexture();
            }
        }
    }

    public override function postUpdate(): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.postUpdate();
        if (!this.cd.fastCheck.exists(455081984)) {
            var cd2: tool.Cooldown = this.cd;
            var var26: Float = Math.ffloor((0.2 + Math.random() * 0.2) * this.cd.baseFps * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(455081984);
            if (get2 == null || var26 >= get2.frames || !false) {
                if (var26 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        cd2.cdList.remove(get2);
                        get2.frames = 0.0;
                        cd2.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var26;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(455081984, var26);
                        cd2.fastCheck.set(455081984, cdInst);
                        cd2.cdList.push(cdInst);
                    }
                }
            }
            this._level.fx.moneyShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
    }

    public override function onDropAsLoot(): Void {
        var var10: hxd.res.Sound;
        super.onDropAsLoot();
        var lAudio2: LevelAudio = this._level.lAudio;
        if (Std.random(2) == 0) {
            var10 = (cast hxd.Res.get_loader().loadCache("sfx/inter/drop_gold_1.wav", hxd.res.Sound) : hxd.res.Sound);
        } else {
            var10 = (cast hxd.Res.get_loader().loadCache("sfx/inter/drop_gold_2.wav", hxd.res.Sound) : hxd.res.Sound);
        }
        lAudio2.playEventAt(var10, (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        this.pickUpFeedBack();
        if (this.fromCombo) {
            h.addGoldCombo(this.value);
        } else {
            h.addMoney(this.value);
        }
    }

    public override function pickUpByEntity(e: Entity): Void {
        super.pickUpByEntity(e);
        this.pickUpFeedBack(false);
        if (Std.is(e, en.mob.U28_VacuumCleaner)) {
            (cast e : en.mob.U28_VacuumCleaner).pickUp(this.value);
        }
    }

    public override function pickUpFeedBack(isHero: Bool = true): Void {
        var var75: CdInst;
        super.pickUpFeedBack();
        this._level.fx.pickUpMoney((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        if (isHero && !this._level.cd.fastCheck.exists(134217728)) {
            var cd2: Cooldown = this._level.cd;
            var var56: Float = Math.ffloor(0.05 * this._level.cd.baseFps * 1000.0) / 1000.0;
            var var16: CdInst = cd2._getCdObject(134217728);
            if (var16 == null || var56 >= var16.frames || !false) {
                if (var56 <= 0.0) {
                    if (var16 != null) {
                        cd2.cdList.remove(var16);
                        var16.frames = 0.0;
                        var16.cb = null;
                        cd2.fastCheck.remove(var16.k);
                    }
                } else {
                    cd2.fastCheck.set(134217728, true);
                    if (var16 != null) {
                        var16.frames = var56;
                    } else {
                        cd2.cdList.push(new CdInst(134217728, var56));
                    }
                }
                if (null != null) {
                    if (var56 <= 0.0) {
                        (null : () -> Dynamic)();
                    } else {
                        var75 = cd2._getCdObject(134217728);
                        if (var75 == null) {
                            throw 'cannot bind onComplete(${134217728}): cooldown ${134217728} isn\'t running';
                        }
                        var75.cb = null;
                    }
                }
            }
            this._level.lAudio.playEvent((cast hxd.Res.get_loader().loadCache("sfx/inter/gold_1.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.GoldOre.__eclids;
    }

    public override function getCLID(): Int {
        return en.loot.GoldOre.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var value2: Int = this.value;
        if (value2 >= 0 && value2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = value2;
        } else {
            var out3: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                (@:privateAccess out3.__expand(0));
            }
            var b3: hl.Bytes = (@:privateAccess out3.b);
            var pos3: Int = (@:privateAccess out3.pos);
            @:privateAccess out3.pos = pos3 + 1;
            b3[pos3] = 128;
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.size) < (@:privateAccess out4.pos) + 4) {
                (@:privateAccess out4.__expand(0));
            }
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), value2);
            @:privateAccess out4.pos += 4;
        }
        var var35: Int = (this.fromCombo ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var35;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("value");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("fromCombo");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.loot.GoldOre.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.fromCombo = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var9: Int = input2.get(inPos2);
        if (var9 == 128) {
            var9 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.value = var9;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.fromCombo = input3.get(inPos3) != 0;
    }
}
