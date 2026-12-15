// This file has been completely decompiled.
package pr;

import level.LevelDisp;
import level.disp.AncientTemple;
import libs.Process;
class AncientTempleManager extends Process implements hxbit.Serializable {
    public static var __clid: Int = hxbit.Serializer.registerClass(pr.AncientTempleManager);

    public var lvl: pr.Level;
    public var isOpened: Bool;
    public var __uid: Int;

    public function new(lvl: pr.Level) {
        var var7: Int = hxbit.Serializer.SEQ << 24;
        var var10: Int = hxbit.Serializer.UID + 1;
        hxbit.Serializer.UID = var10;
        this.__uid = var7 | var10;
        super(lvl);
        this.lvl = lvl;
        this.isOpened = false;
    }

    public function onResume(): Void {
        var var12: LevelDisp;
        var disp: AncientTemple;
        if (!this.isOpened) {
            if (this.lvl.game.subLevels[0] != this.lvl) {
                if (this.lvl.game.subLevels[0].atManager.isOpened) {
                    var12 = this.lvl.lDisp;
                    disp = Std.downcast(var12, AncientTemple);
                    if (disp == null) {
                        throw "nope, should be disp.AncientTemple";
                    }
                    this.isOpened = true;
                    disp.switchColors(this.isOpened);
                    if (!tool.MusicManager.isCurrentMusic("templecutpart2")) {
                        Audio.ME.playMusic(tool.MusicManager.get("templecutpart2", null), null);
                    }
                }
            }
        } else {
            var12 = this.lvl.lDisp;
            disp = Std.downcast(var12, AncientTemple);
            if (disp == null) {
                throw "nope, should be disp.AncientTemple";
            }
            this.isOpened = true;
            disp.switchColors(this.isOpened);
            if (!tool.MusicManager.isCurrentMusic("templecutpart2")) {
                Audio.ME.playMusic(tool.MusicManager.get("templecutpart2", null), null);
            }
        }
    }

    public function onReload(): Void {
        super.init();
        this.onResume();
    }

    public function updateState(): Void {
        var var16: Bool;
        var atstCd: tool.Cooldown;
        var var124: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var attachMob2: en.Mob;
        var var149: Int;
        if (!this.isOpened) {
            var length2: Int = (this.lvl.entitiesByClass.get(54511) : Array<Dynamic>).length;
            var var41: Array<en.inter.button.ATSwitch> = ([] : Array<en.inter.button.ATSwitch>);
            for (var15 in (cast this.lvl.entitiesByClass.get(54511) : Array<en.inter.button.ATSwitch>)) {
                if (var15.isActivated()) {
                    var41.push(var15);
                }
            }
            var16 = length2 - var41.length <= 0;
        } else {
            var16 = false;
        }
        if (var16) {
            Audio.ME.stopMusic(cast 1);
            var lvlLDisp: LevelDisp = this.lvl.lDisp;
            var disp: AncientTemple = Std.downcast(lvlLDisp, AncientTemple);
            if (disp == null) {
                throw "nope, should be disp.AncientTemple";
            }
            this.lvl.cm.__beginNewQueue();
            this.lvl.cm.__add(function(): Void {

    
        }, 1000, null);
            this.lvl.cm.__add(function(): Void {
        this.isOpened = true;
    }, 0, null);
            this.lvl.cm.__add(function() {
        var var2: Null<Float> = 0.5;
        var var4: Null<Float> = 0.25;
        if (var4 == null) {
            var4 = 0.1;
        }
        if (var2 == null) {
            var2 = 0.35;
        }
        this.lvl.fx.customMask(16744448, cast(var2, Float), 0.04, cast(var4, Float), cast(var4, Float) * 1.5, null);
    }, 0, null);
            this.lvl.cm.__add(function(): Void {
        this.lvl.viewport.shakeS(0.0, 1.0, 5.5);
    }, 0, null);
            this.lvl.cm.__add(function(): Void {
        disp.switchColors(this.isOpened);
    }, 0, null);
            this.lvl.cm.__add(function(): Void {
        var audioTmp1 = this.lvl.lAudio;
        var loaderTmp1 = hxd.Res.get_loader();
        audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/cine/temple_change.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }, 0, null);
            this.lvl.cm.__add(function(): Void {

    
        }, 5500, null);
            this.lvl.cm.__add(function(): Void {
        Audio.ME.playMusic(tool.MusicManager.get("templecutpart2", null), null);
    }, 0, null);
            for (atd in (cast pr.Level.inlineL41(this.lvl.entitiesByClass, 9227) : Array<en.inter.door.ATDoor>)) {
                atd.toggle();
            }
            for (atst in (cast pr.Level.inlineL41(this.lvl.entitiesByClass, 51765) : Array<en.inter.ATStatue>)) {
                if (atst.lMob.outOfStoneInstantly) {
                    atst.isReleased = true;
                    atstCd = atst.cd;
                    var124 = Math.ffloor(0.2 * atst.cd.baseFps * 1000.0) / 1000.0;
                    get2 = atstCd.fastCheck.get(52428800);
                    if (get2 != null && var124 < get2.frames && false) {
                    } else {
                        if (var124 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                atstCd.cdList.remove(get2);
                                get2.frames = 0.0;
                                atstCd.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var124;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(52428800, var124);
                                atstCd.fastCheck.set(52428800, cdInst);
                                atstCd.cdList.push(cdInst);
                            }
                        }
                    }
                    attachMob2 = atst._level.attachMob(atst.lMob);
                    attachMob2.setPosCase(atst.cx, atst.cy, null, null);
                    var149 = (atst.dir >= 0 ? 1 : -1);
                    if (attachMob2.onDirChange != null && attachMob2.dir != var149) {
                        attachMob2.onDirChange(var149);
                    }
                    attachMob2.dir = var149;
                    attachMob2.hidden = false;
                    attachMob2.enableRepelling();
                    attachMob2.visible = true;
                }
            }
        }
    }

    public override function update(): Void {
        super.update();
    }

    public function getCLID(): Int {
        return pr.AncientTempleManager.__clid;
    }

    public function serialize(__ctx: hxbit.Serializer): Void {
        __ctx.addKnownRef(this.lvl);
        var var5: Int = (this.isOpened ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
    }

    public function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = new hxbit.Schema();
        schema.fieldsNames.push("lvl");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("pr.Level"));
        schema.fieldsNames.push("isOpened");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(pr.AncientTempleManager.__clid);
        return schema;
    }

    public function unserializeInit(): Void {
    }

    public function unserialize(__ctx: hxbit.Serializer): Void {
        this.lvl = (cast __ctx.getRef(pr.Level, pr.Level.__clid) : pr.Level);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.isOpened = input2.get(inPos2) != 0;
    }


}
