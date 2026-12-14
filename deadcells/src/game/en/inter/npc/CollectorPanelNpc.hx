// This file has been completely decompiled.
package en.inter.npc;

import level.LevelMap;
import level.Room;
import ui.LightTip;
import libs.data.GetText;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import ui.CollectorPanel;
class CollectorPanelNpc extends en.inter.Npc {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.npc.CollectorPanelNpc);
    public static var __eclids: Array<Int> = [19243, 151, 47977, 38538];

    public var itemPops: Int;

    public function new(lvl: pr.Level, id: NpcId) {
        this.itemPops = 0;
        super(lvl, id);
    }

    public function setDoor(wantOpen: Bool): Void {
        var var12: Room;
        var var13: LevelMap;
        var var14: Room;
        var var35: LevelMap;
        var var40: Int;
        for (e in (cast pr.Level.inlineL41(this._level.entitiesByClass, 64804) : Array<en.inter.door.TriggeredDoor>)) {
            if (e._level == null) {
                var12 = null;
            } else {
                if (e._level == null) {
                    var13 = null;
                } else {
                    var13 = e._level.map;
                }
                var12 = var13.getRoomAt(e.cx, e.cy);
            }
            if (this._level == null) {
                var14 = null;
            } else {
                if (this._level == null) {
                    var35 = null;
                } else {
                    var35 = this._level.map;
                }
                var14 = var35.getRoomAt(this.cx, this.cy);
            }
            if (var12 == var14 && !e.broken) {
                if (wantOpen && e._closed) {
                    if (e == null) {
                        var40 = this.dir;
                    } else {
                        var40 = ((e.cx + e.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1);
                    }
                    e.open(var40, null, null);
                    break;
                }
                if (!wantOpen && !e._closed && !this._level.game.user.itemMeta.hasPermanentItem("BossRune1")) {
                    e.closeFast(null);
                    break;
                }
            }
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Parler", null), null, null);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var cdInst: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        super.closeSay();
        this.openPanel();
        var cd2: tool.Cooldown = this.cd;
        var var20: Float = Math.ffloor(0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(522190848);
        if (get2 == null || var20 >= get2.frames || !false) {
            if (var20 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var20;
                } else {
                    cdInst = new tool.Cooldown.CdInst(522190848, var20);
                    cd2.fastCheck.set(522190848, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
    }

    public override function onGreet(h: en.Hero): Void {
        super.onGreet(h);
        h.revealBlueprints();
    }

    public override function fixedUpdate(): Void {
        var var5: Float;
        var var27: Float;
        var var33: Float;
        var var46: Float;
        var var18: Bool;
        var var60: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var76: Bool;
        super.fixedUpdate();
        var gameHero: en.Hero = this._level.game.hero;
        if (gameHero == null) {
            var5 = 99999.0;
        } else {
            if (gameHero == null) {
                var27 = 99999.0;
            } else {
                var33 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                var46 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                var27 = var33 * var33 + var46 * var46;
            }
            var5 = Math.sqrt(var27);
        }
        if (var5 <= 15.0) {
            var cd2: tool.Cooldown = this.cd;
            var var54: Float = 2.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(522190848)) {
                var18 = true;
            } else {
                var60 = Math.ffloor(var54 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(522190848);
                if (get2 == null || var60 >= get2.frames || !false) {
                    if (var60 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var60;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(522190848, var60);
                            cd2.fastCheck.set(522190848, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var18 = false;
            }
            var76 = !var18;
        } else {
            var76 = false;
        }
        if (var76) {
            if (this._level.game.hero.cells > 0 && this._level.game.user.itemMeta.hasItemToUnlock() || this._level.game.hero.blueprints.length != 0) {
                this.setDoor(false);
            } else {
                this.setDoor(true);
            }
        }
    }

    public function getIdleAnimForPanel(listMask: h2d.Mask): HSprite {
        var var3: Null<Int> = 0;
        var var6: Null<Float> = cast 0;
        var var7: Null<Float> = 0.5;
        if (var7 == null) {
            var7 = 0.0;
        }
        if (var6 == null) {
            var6 = 0.0;
        }
        if (var3 == null) {
            var3 = 0;
        }
        var hSprite: HSprite = new HSprite(this.spr.lib, "npcCollectorIdle", var3, null);
        if (listMask != null) {
            listMask.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var6, Float);
        pivot2.centerFactorY = cast(var7, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        return hSprite;
    }

    public function getPanelPixelOffset(): Int {
        return 30;
    }

    public function openPanel(): Void {
        new CollectorPanel(this);
    }

    public function onPanelClose(): Void {
    }

    public override function getCLID(): Int {
        return en.inter.npc.CollectorPanelNpc.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var itemPops2: Int = this.itemPops;
        if (itemPops2 >= 0 && itemPops2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = itemPops2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), itemPops2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("itemPops");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.npc.CollectorPanelNpc.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.itemPops = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var8: Int = input2.get(inPos2);
        if (var8 == 128) {
            var8 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.itemPops = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.npc.CollectorPanelNpc.__eclids;
    }
}
