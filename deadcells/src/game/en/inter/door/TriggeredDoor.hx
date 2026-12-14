// This file has been completely decompiled.
package en.inter.door;

import level.LevelMap;
import level.Room;
import ui.HUD;
import ui.LightTip;
import ui.Pointer;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class TriggeredDoor extends en.inter.Door {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.inter.door.TriggeredDoor);
    public static var __eclids: Array<Int> = [64804, 30924, 47977, 38538];

    public var markerCustomId: String;

    public function new(lvl: pr.Level, x: Int, y: Int, customId: String, opened: Bool = false) {
        var var15: Room;
        var var16: LevelMap;
        var var21: Null<Int>;
        var var45: Room;
        var var47: LevelMap;
        var var63: User;
        super(lvl, x, y);
        this.markerCustomId = customId;
        this.hei = 96.0;
        this.radius = 24.0;
        this.locked = true;
        super.set_breakable(false);
        this.autoClose = false;
        this.triggerability = Triggerability.Always;
        super.set_closed(!opened);
        if (this._level == null) {
            var15 = null;
        } else {
            if (this._level == null) {
                var16 = null;
            } else {
                var16 = this._level.map;
            }
            var15 = var16.getRoomAt(this.cx, this.cy);
        }
        if (var15.rTemplate == "CemCavernExit") {
            var userStory: tool.StoryManager = this._level.game.user.story;
            if (userStory.counters.exists("cavernDoorOpened")) {
                var21 = userStory.counters.get("cavernDoorOpened");
            } else {
                var21 = 0;
            }
            if (var21 == 1) {
                super.set_closed(false);
            }
        }
        if (this._level == null) {
            var45 = null;
        } else {
            if (this._level == null) {
                var47 = null;
            } else {
                var47 = this._level.map;
            }
            var45 = var47.getRoomAt(this.cx, this.cy);
        }
        if (var45.rType == "Collector") {
            super.initLife(Std.int(cast 2), null);
            super.setAffectS(26, 99999.0, 0.0, null);
            super.set_breakable(true);
            if (this._level == null) {
                var63 = null;
            } else {
                var63 = this._level.game.user;
            }
            if (var63.br_numActivated() == 5) {
                this.broken = true;
                super.set_closed(false);
                this.life = 0;
            }
        }
    }

    public override function minimapTracking(): Void {
        var var3: LevelMap;
        super.minimapTracking();
        if (this._closed) {
            if (this._level == null) {
                var3 = null;
            } else {
                var3 = this._level.map;
            }
            if (!var3.hasMarker("NoMinimap", this.cx, this.cy)) {
                HUD.ME.minimap.track(this, 14300965, "minimapMagicGate", null, null, null, null, null);
            }
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this._breakable) {
            super.initDoorSkin((this.broken ? "collectorDoorBroken" : "collectorDoor"), "collectorDoorSide", "hingeBigDoors", null, 7, null);
            this.openSideId = "collectorDoorSideOpen";
        } else {
            super.initDoorSkin("magicDoor", "magicDoorSide", "hingeBigDoors", "magicDoorGradient", null, null);
        }
        if (this._breakable) {
            super.enableBar(13336905, true);
        }
    }

    public override function onDie(): Void {
        var pivot2: SpritePivot;
        var var16: LibGroup;
        var var50: LibGroup;
        var var21: FrameData;
        super.onDie();
        var face2: HSprite = this.face;
        if (null != null) {
            if (null.pages == null || null.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (face2.allocated && face2.lib != null) {
                face2.lib.removeChild(face2);
            }
            face2.lib = null;
            if (face2.allocated) {
                face2.lib.addChild(face2);
            }
            if (face2.pivot.isUndefined) {
                pivot2 = face2.pivot;
                pivot2.centerFactorX = face2.lib.defaultCenterX;
                pivot2.centerFactorY = face2.lib.defaultCenterY;
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
            }
        }
        if (face2.groupName != "collectorDoorBroken") {
            face2.groupName = "collectorDoorBroken";
        }
        if (!face2.destroyed && face2.lib != null && face2.groupName != null) {
            var lib3: SpriteLib = face2.lib;
            var groupName2: String = face2.groupName;
            if (groupName2 == null) {
                var16 = lib3.currentGroup;
            } else {
                var16 = lib3.groups.get(groupName2);
            }
            face2.group = var16;
            var lib2: SpriteLib = face2.lib;
            var groupName3: String = face2.groupName;
            if (groupName3 == null) {
                var50 = lib2.currentGroup;
            } else {
                var50 = lib2.groups.get(groupName3);
            }
            if (var50 == null) {
                var21 = null;
            } else {
                var21 = var50.frames[0];
            }
            face2.frameData = var21;
            if (face2.frameData == null) {
                throw 'Unknown frame: ${face2.groupName}(${0})';
            }
            if (face2.rawTile == null) {
                face2.rawTile = face2.lib.pages[face2.frameData.page].clone();
            } else {
                face2.rawTile.setTexture(face2.lib.pages[face2.frameData.page].innerTex);
            }
            if (face2.lastPage != face2.frameData.page && face2.onPageChange != null) {
                face2.onPageChange();
            }
            face2.lastPage = face2.frameData.page;
            face2.setFrame(0);
        } else {
            face2.setEmptyTexture();
        }
        this.side.set_visible(false);
    }

    public override function updateDoorSkin(): Void {
        super.updateDoorSkin();
        this.side.set_visible(this.spr.visible && this.life > 0);
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        var var6: Room;
        var var8: LevelMap;
        var byCd: tool.Cooldown;
        var byCd2: tool.Cooldown;
        var get2: tool.Cooldown.CdInst;
        var var24: Float;
        var var48: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var70: Room;
        var var72: LevelMap;
        var var82: String;
        var byCd3: tool.Cooldown;
        var byCd4: tool.Cooldown;
        var get4: tool.Cooldown.CdInst;
        var var97: Float;
        var var109: Float;
        var get5: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var var135: Room;
        var var137: LevelMap;
        var var147: String;
        var byCd5: tool.Cooldown;
        var byCd6: tool.Cooldown;
        var get6: tool.Cooldown.CdInst;
        var var162: Float;
        var var174: Float;
        var get7: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        var random2: Int;
        var var205: String;
        var byCd7: tool.Cooldown;
        var byCd8: tool.Cooldown;
        var get8: tool.Cooldown.CdInst;
        var var232: Float;
        var var244: Float;
        var get9: tool.Cooldown.CdInst;
        var cdInst4: tool.Cooldown.CdInst;
        super.onActivate(by, lp);
        if (this._level == null) {
            var6 = null;
        } else {
            if (this._level == null) {
                var8 = null;
            } else {
                var8 = this._level.map;
            }
            var6 = var8.getRoomAt(this.cx, this.cy);
        }
        if (var6.rType == "Collector") {
            var var34: String = GetText.inlineL113(Lang.t, "Cette porte ne s'ouvrira pas si j'ai encore des cellules sur moi.", null);
            if (by.life > 0 && !by.destroyed) {
                by.say(var34, null, null, null);
                if (by.lastSay != null) {
                    byCd = by.cd;
                    byCd2 = by.cd;
                    get2 = by.cd.fastCheck.get(226492416);
                    if (get2 == null) {
                        var24 = 0.0;
                    } else {
                        var24 = get2.frames;
                    }
                    var48 = Math.ffloor(var24 / by.cd.baseFps * 0.7 * byCd2.baseFps * 1000.0) / 1000.0;
                    get3 = byCd.fastCheck.get(226492416);
                    if (get3 == null || var48 >= get3.frames || !false) {
                        if (var48 <= 0.0 && get3 != null) {
                            if (get3 != null) {
                                byCd.cdList.remove(get3);
                                get3.frames = 0.0;
                                byCd.fastCheck.remove(get3.k);
                            }
                        } else {
                            if (get3 != null) {
                                get3.frames = var48;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(226492416, var48);
                                byCd.fastCheck.set(226492416, cdInst);
                                byCd.cdList.push(cdInst);
                            }
                        }
                    }
                    by.lastSay.hideBg();
                    by.lastSay.tf.set_textColor(16777215);
                }
            }
        } else {
            if (this._level == null) {
                var70 = null;
            } else {
                if (this._level == null) {
                    var72 = null;
                } else {
                    var72 = this._level.map;
                }
                var70 = var72.getRoomAt(this.cx, this.cy);
            }
            if (var70.rTemplate == "PerkShop") {
                var82 = GetText.inlineL113(Lang.t, "Cette porte ne s'ouvrira pas tant que je n'aurai pas choisi des Mutations.", null);
                if (by.life > 0 && !by.destroyed) {
                    by.say(var82, null, null, null);
                    if (by.lastSay != null) {
                        byCd3 = by.cd;
                        byCd4 = by.cd;
                        get4 = by.cd.fastCheck.get(226492416);
                        if (get4 == null) {
                            var97 = 0.0;
                        } else {
                            var97 = get4.frames;
                        }
                        var109 = Math.ffloor(var97 / by.cd.baseFps * 0.7 * byCd4.baseFps * 1000.0) / 1000.0;
                        get5 = byCd3.fastCheck.get(226492416);
                        if (get5 == null || var109 >= get5.frames || !false) {
                            if (var109 <= 0.0 && get5 != null) {
                                if (get5 != null) {
                                    byCd3.cdList.remove(get5);
                                    get5.frames = 0.0;
                                    byCd3.fastCheck.remove(get5.k);
                                }
                            } else {
                                if (get5 != null) {
                                    get5.frames = var109;
                                } else {
                                    cdInst2 = new tool.Cooldown.CdInst(226492416, var109);
                                    byCd3.fastCheck.set(226492416, cdInst2);
                                    byCd3.cdList.push(cdInst2);
                                }
                            }
                        }
                        by.lastSay.hideBg();
                        by.lastSay.tf.set_textColor(16777215);
                    }
                }
            } else {
                if (this._level == null) {
                    var135 = null;
                } else {
                    if (this._level == null) {
                        var137 = null;
                    } else {
                        var137 = this._level.map;
                    }
                    var135 = var137.getRoomAt(this.cx, this.cy);
                }
                if (var135.rTemplate == "BossRushUpChoice") {
                    var147 = GetText.inlineL113(Lang.t, "U31_BOSSRUSH_TIER_DOOR_HINT", null);
                    if (by.life > 0 && !by.destroyed) {
                        by.say(var147, null, null, null);
                        if (by.lastSay != null) {
                            byCd5 = by.cd;
                            byCd6 = by.cd;
                            get6 = by.cd.fastCheck.get(226492416);
                            if (get6 == null) {
                                var162 = 0.0;
                            } else {
                                var162 = get6.frames;
                            }
                            var174 = Math.ffloor(var162 / by.cd.baseFps * 0.7 * byCd6.baseFps * 1000.0) / 1000.0;
                            get7 = byCd5.fastCheck.get(226492416);
                            if (get7 == null || var174 >= get7.frames || !false) {
                                if (var174 <= 0.0 && get7 != null) {
                                    if (get7 != null) {
                                        byCd5.cdList.remove(get7);
                                        get7.frames = 0.0;
                                        byCd5.fastCheck.remove(get7.k);
                                    }
                                } else {
                                    if (get7 != null) {
                                        get7.frames = var174;
                                    } else {
                                        cdInst3 = new tool.Cooldown.CdInst(226492416, var174);
                                        byCd5.fastCheck.set(226492416, cdInst3);
                                        byCd5.cdList.push(cdInst3);
                                    }
                                }
                            }
                            by.lastSay.hideBg();
                            by.lastSay.tf.set_textColor(16777215);
                        }
                    }
                } else {
                    random2 = Std.random(4);
                    var205 = switch (random2) {
                        case 1: GetText.inlineL113(Lang.t, "Je ne peux pas l'ouvrir d'ici.", null);
                        case 2: GetText.inlineL113(Lang.t, "Cette porte est bloquée...", null);
                        case 3: GetText.inlineL113(Lang.t, "Un mécanisme bloque la porte.", null);
                        default: GetText.inlineL113(Lang.t, "Cette porte s'ouvre depuis un autre endroit.", null);
                    }
                    if (by.life > 0 && !by.destroyed) {
                        by.say(var205, null, null, null);
                        if (by.lastSay != null) {
                            byCd7 = by.cd;
                            byCd8 = by.cd;
                            get8 = by.cd.fastCheck.get(226492416);
                            if (get8 == null) {
                                var232 = 0.0;
                            } else {
                                var232 = get8.frames;
                            }
                            var244 = Math.ffloor(var232 / by.cd.baseFps * 0.7 * byCd8.baseFps * 1000.0) / 1000.0;
                            get9 = byCd7.fastCheck.get(226492416);
                            if (get9 == null || var244 >= get9.frames || !false) {
                                if (var244 <= 0.0 && get9 != null) {
                                    if (get9 != null) {
                                        byCd7.cdList.remove(get9);
                                        get9.frames = 0.0;
                                        byCd7.fastCheck.remove(get9.k);
                                    }
                                } else {
                                    if (get9 != null) {
                                        get9.frames = var244;
                                    } else {
                                        cdInst4 = new tool.Cooldown.CdInst(226492416, var244);
                                        byCd7.fastCheck.set(226492416, cdInst4);
                                        byCd7.cdList.push(cdInst4);
                                    }
                                }
                            }
                            by.lastSay.hideBg();
                            by.lastSay.tf.set_textColor(16777215);
                        }
                    }
                }
            }
        }
    }

    public override function onDistantTrigger(trigger: en.Interactive, by: Entity): Void {
        var cd2: tool.Cooldown;
        var var76: Float;
        var var25: Bool;
        var var82: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var98: Bool;
        var e: Pointer;
        super.onDistantTrigger(trigger, by);
        if (this._closed) {
            this._level.lAudio.playEventAt((cast hxd.Res.get_loader().loadCache("sfx/inter/door_iron1.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
            var var55: Float = by.cx + by.xr - (this.cx + this.xr);
            var var68: Float = by.cy + by.yr - 0.020833333333333332 * by.hei - (this.cy + this.yr - 0.020833333333333332 * this.hei);
            if (Math.sqrt(var55 * var55 + var68 * var68) >= 6.0) {
                cd2 = this.cd;
                var76 = 99999.0 * this.cd.baseFps;
                if (cd2.fastCheck.exists(-1780482048)) {
                    var25 = true;
                } else {
                    var82 = Math.ffloor(var76 * 1000.0) / 1000.0;
                    get2 = cd2.fastCheck.get(-1780482048);
                    if (get2 == null || var82 >= get2.frames || !false) {
                        if (var82 <= 0.0 && get2 != null) {
                            if (get2 != null) {
                                cd2.cdList.remove(get2);
                                get2.frames = 0.0;
                                cd2.fastCheck.remove(get2.k);
                            }
                        } else {
                            if (get2 != null) {
                                get2.frames = var82;
                            } else {
                                cdInst = new tool.Cooldown.CdInst(-1780482048, var82);
                                cd2.fastCheck.set(-1780482048, cdInst);
                                cd2.cdList.push(cdInst);
                            }
                        }
                    }
                    var25 = false;
                }
                var98 = !var25;
            } else {
                var98 = false;
            }
            if (var98) {
                e = new Pointer(this, GetText.inlineL113(Lang.t, "Porte ouverte", null), 12.0, 7308211);
                e.killOnReach = true;
            }
            super.openFast(((this.cx + this.xr) * 24.0 < (by.cx + by.xr) * 24.0 ? -1 : 1), null);
            if (Std.is(trigger, en.inter.PressurePlate) && !(cast trigger : en.inter.PressurePlate).multiUse) {
                super.applyPermanentlyOpen();
            }
        } else {
            super.closeFast(null);
        }
    }

    public override function onFocus(): Void {
        super.onFocus();
        if (this._closed) {
            var e: LightTip = super.createLightTip(null);
            e.addActivate(GetText.inlineL113(Lang.t, "Ouvrir", null), null, null);
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getCLID(): Int {
        return en.inter.door.TriggeredDoor.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        var out3: haxe.io.BytesBuffer;
        var b3: hl.Bytes;
        var pos3: Int;
        var out4: haxe.io.BytesBuffer;
        var b4: hl.Bytes;
        var pos4: Int;
        var out5: haxe.io.BytesBuffer;
        super.serialize(__ctx);
        var markerCustomId2: String = this.markerCustomId;
        if (markerCustomId2 == null) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = 0;
        } else {
            var ofString2: haxe.io.Bytes = haxe.io.Bytes.ofString(markerCustomId2, null);
            var var18: Int = ofString2.length + 1;
            if (var18 >= 0 && var18 < 128) {
                out3 = __ctx.out;
                if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
                    (@:privateAccess out3.__expand(0));
                }
                b3 = (@:privateAccess out3.b);
                pos3 = (@:privateAccess out3.pos);
                @:privateAccess out3.pos = pos3 + 1;
                b3[pos3] = var18;
            } else {
                out4 = __ctx.out;
                if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                    (@:privateAccess out4.__expand(0));
                }
                b4 = (@:privateAccess out4.b);
                pos4 = (@:privateAccess out4.pos);
                @:privateAccess out4.pos = pos4 + 1;
                b4[pos4] = 128;
                out5 = __ctx.out;
                if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
                    (@:privateAccess out5.__expand(0));
                }
                (@:privateAccess out5.b).setI32((@:privateAccess out5.pos), var18);
                @:privateAccess out5.pos += 4;
            }
            (@:privateAccess __ctx.out.__add((@:privateAccess ofString2.b), 0, ofString2.length));
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("markerCustomId");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PString);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.inter.door.TriggeredDoor.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        var var8: String;
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var11: Int = input2.get(inPos2);
        if (var11 == 128) {
            var11 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        if (var11 == 0) {
            var8 = null;
        } else {
            var8 = __ctx.input.getString(__ctx.inPos, var11 - 1, null);
            __ctx.inPos += var11 - 1;
        }
        this.markerCustomId = var8;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.door.TriggeredDoor.__eclids;
    }
}
