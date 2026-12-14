// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
class GroundPart extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.GroundPart);
    public static var __eclids: Array<Int> = [45246, 38538];

    public var bounces: Int;
    public var rot: Float;
    public var scaleFade: Float;
    public var canDamage: Bool;
    public var isWood: Bool;
    public var canHit: Bool;
    public var source: Entity;

    public function new(lvl: pr.Level, cx: Int, cy: Int, _source: Entity, fastDestroy: Null<Bool> = false, _isWood: Bool = false) {
        var cdInst: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        var cdInst3: tool.Cooldown.CdInst;
        super(lvl, cx, cy);
        this.canDamage = true;
        this.bounces = 1 + Std.random(2);
        var mapMobDmgTier: Int = this._level.map.mobDmgTier;
        super.setBrutalityTier(mapMobDmgTier);
        super.setSurvivalTier(mapMobDmgTier);
        super.setTacticTier(mapMobDmgTier);
        this.radius = 12.0;
        this.hei = 12.0;
        this.dx = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
        this.dy = -0.1 + Math.random() * 0.4;
        this.frict = 0.85 + Math.random() * 0.07000000000000006;
        var var50: Float = Math.random() * 0.30000000000000004;
        this.sprScaleX = this.sprScaleY = 0.8 + var50;
        this.rot = (0.1 + Math.random() * 0.4) * (Std.random(2) * 2 - 1);
        this.isWood = _isWood;
        this.source = _source;
        this.scaleFade = 0.98 + Math.random() * 0.0050000000000000044;
        var cd2: tool.Cooldown = this.cd;
        var var79: Float = Math.ffloor(Math.random() * 0.3 * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(400556032);
        if (get2 == null || var79 >= get2.frames || !false) {
            if (var79 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var79;
                } else {
                    cdInst = new tool.Cooldown.CdInst(400556032, var79);
                    cd2.fastCheck.set(400556032, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        if (!cast(fastDestroy, Bool)) {
            var cd3: tool.Cooldown = this.cd;
            var var108: Float = Math.ffloor((10.0 + Math.random() * 5.0) * this.cd.baseFps * 1000.0) / 1000.0;
            var get3: tool.Cooldown.CdInst = cd3.fastCheck.get(132120576);
            if (get3 == null || var108 >= get3.frames || !false) {
                if (var108 <= 0.0 && get3 != null) {
                    if (get3 != null) {
                        cd3.cdList.remove(get3);
                        get3.frames = 0.0;
                        cd3.fastCheck.remove(get3.k);
                    }
                } else {
                    if (get3 != null) {
                        get3.frames = var108;
                    } else {
                        cdInst2 = new tool.Cooldown.CdInst(132120576, var108);
                        cd3.fastCheck.set(132120576, cdInst2);
                        cd3.cdList.push(cdInst2);
                    }
                }
            }
        } else {
            var cd4: tool.Cooldown = this.cd;
            var var141: Float = Math.ffloor((0.5 + Math.random() * 0.5) * this.cd.baseFps * 1000.0) / 1000.0;
            var get4: tool.Cooldown.CdInst = cd4.fastCheck.get(132120576);
            if (get4 == null || var141 >= get4.frames || !false) {
                if (var141 <= 0.0 && get4 != null) {
                    if (get4 != null) {
                        cd4.cdList.remove(get4);
                        get4.frames = 0.0;
                        cd4.fastCheck.remove(get4.k);
                    }
                } else {
                    if (get4 != null) {
                        get4.frames = var141;
                    } else {
                        cdInst3 = new tool.Cooldown.CdInst(132120576, var141);
                        cd4.fastCheck.set(132120576, cdInst3);
                        cd4.cdList.push(cdInst3);
                    }
                }
            }
        }
        this.detectsWater = false;
        this.hasGravity = true;
        this.colLayer = 32;
    }

    public override function initGfx(): Void {
        var var57: LibGroup;
        var pivot2: SpritePivot;
        var lib4: SpriteLib;
        var groupName3: String;
        var var86: LibGroup;
        var lib3: SpriteLib;
        var groupName4: String;
        var var90: LibGroup;
        var var93: FrameData;
        super.initGfx();
        super.set_easeSpritePos(true);
        super.initSprite(Assets.gameElements, (this.isWood ? "woodPart" : "groundPart"), 0.5, cast 1, Const.DP_ROOM_MAIN, null, null, null);
        var spr2: HSprite = this.spr;
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var groupName2: String = spr2.groupName;
            var var17: ((Int) -> Int) = (null == null ? Std.random : null);
            var lib2: SpriteLib = spr2.lib;
            if (groupName2 == null || 0 < 0 || !lib2.groups.exists(groupName2) || (lib2.groups.get(groupName2) : LibGroup).frames.length <= 0) {
                throw "Unknown group " + groupName2;
            }
            if (groupName2 == null) {
                var57 = lib2.currentGroup;
            } else {
                var57 = lib2.groups.get(groupName2);
            }
            var var62: Int = (var17 == null ? Std.random : var17)(var57.frames.length);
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
                    var86 = lib4.currentGroup;
                } else {
                    var86 = lib4.groups.get(groupName3);
                }
                spr2.group = var86;
                lib3 = spr2.lib;
                groupName4 = spr2.groupName;
                if (groupName4 == null) {
                    var90 = lib3.currentGroup;
                } else {
                    var90 = lib3.groups.get(groupName4);
                }
                if (var90 == null) {
                    var93 = null;
                } else {
                    var93 = var90.frames[var62];
                }
                spr2.frameData = var93;
                if (spr2.frameData == null) {
                    throw 'Unknown frame: ${spr2.groupName}($var62)';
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
                spr2.setFrame(var62);
            } else {
                spr2.setEmptyTexture();
            }
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function onTouch(e: Entity): Void {
        var var13: Bool;
        var var44: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var57: Bool;
        var var81: Float;
        var var84: Float;
        var var91: Float;
        var var96: Float;
        var var108: Float;
        var var122: Float;
        var var125: Float;
        var var141: Float;
        var var149: Float;
        super.onTouch(e);
        if (this.canDamage) {
            var cd2: tool.Cooldown = this.cd;
            var var39: Int = 402653184 | (e.__uid & 2097151);
            var var40: Float = 0.5 * this.cd.baseFps;
            if (cd2.fastCheck.exists(var39)) {
                var13 = true;
            } else {
                var44 = Math.ffloor(var40 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(var39);
                if (get2 == null || var44 >= get2.frames || !false) {
                    if (var44 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var44;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(var39, var44);
                            cd2.fastCheck.set(var39, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            var57 = !var13;
        } else {
            var57 = false;
        }
        if (var57 && e.canBeHitBy(this) && this.canHit && e._team == this._level.teamMob && Std.is(e, en.Mob) && (this.source == null || !Std.is(this.source, en.Mob))) {
            var var25: Array<Float> = [50.0];
            if (var25.length == 1) {
                if (Cdb.NO_RANDOM) {
                    var81 = var25[0];
                } else {
                    var84 = var25[0];
                    if (null == null) {
                        var91 = 0.9 + Math.random() * 0.20000000000000007;
                    } else {
                        var96 = (null.seed * 16807.0) % 2147483647.0;
                        null.seed = var96;
                        var91 = 0.9 + ((Std.int(var96) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                    }
                    var108 = var84 * var91;
                    if (Type.typeof(var25[0]) == Type.ValueType.TInt) {
                        var122 = Std.int((var108 > 0.0 ? var108 + 0.5 : (var108 < 0.0 ? var108 - 0.5 : 0.0)));
                    } else {
                        var122 = var108;
                    }
                    var81 = var122;
                }
            } else {
                if (null == null) {
                    var125 = var25[0];
                    var81 = var125 + Math.random() * (var25[1] - var125);
                } else {
                    var141 = var25[0];
                    var149 = (null.seed * 16807.0) % 2147483647.0;
                    null.seed = var149;
                    var81 = var141 + ((Std.int(var149) & 1073741823) : Int) % 10007 / 10007.0 * (var25[1] - var141);
                }
            }
            var a: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroAndHit(this, var81, null, e);
            if (a.isSuccess()) {
                e.setAffectS(8, cast 4, 0.0, null);
            }
        }
    }

    public override function onTouchGround(): Void {
        var var13: Bool;
        var var44: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        this.canDamage = false;
        if (this.bounces > 0) {
            var spr2: HSprite = this.spr;
            var var27: Float = Math.random() * 0.2 * (Std.random(2) * 2 - 1);
            spr2.posChanged = true;
            spr2.rotation = var27;
            this.dy = -this.dy * (0.3 + Math.random() * 0.10000000000000003);
            var cd2: tool.Cooldown = this.cd;
            var var37: Float = 99999.0 * this.cd.baseFps;
            if (cd2.fastCheck.exists(404750336)) {
                var13 = true;
            } else {
                var44 = Math.ffloor(var37 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(404750336);
                if (get2 == null || var44 >= get2.frames || !false) {
                    if (var44 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var44;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(404750336, var44);
                            cd2.fastCheck.set(404750336, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var13 = false;
            }
            if (!var13) {
                this.dx += (0.03 + Math.random() * 0.22) * (Std.random(2) * 2 - 1);
            } else {
                this.dx += (0.02 + Math.random() * 0.039999999999999994) * (Std.random(2) * 2 - 1);
            }
            this.frict = 0.7;
        } else {
            this.rot *= 0.5;
            this.dx *= 0.5;
            this.dy = 0.0;
        }
        this.bounces--;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        var rotation2: Float = spr2.rotation;
        var var10: Float = (this.rot - this.spr.rotation) * 0.16;
        spr2.rotation = rotation2 + var10;
    }

    public override function onFatalFallStart(delay: Float = 1.0): Void {
        super.onFatalFallStart(delay);
        this.destroy();
    }

    public override function onLeaveMap(): Void {
        super.onLeaveMap();
        this.destroy();
    }

    public override function destroy(): Void {
        super.destroy();
    }

    public override function fixedUpdate(): Void {
        var var9: LevelMap;
        var var41: LevelMap;
        var cx2: Int;
        var var44: Int;
        var yr2: Float;
        var var13: LevelMap;
        var groundYr: Float;
        var var21: Bool;
        var var69: LevelMap;
        var var71: Int;
        var var72: Int;
        var var25: Bool;
        var var100: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var116: Bool;
        super.fixedUpdate();
        this.hasGravity = !this.cd.fastCheck.exists(400556032);
        if (Math.abs(this.dx) + Math.abs(this.dy) < 0.01) {
            this.canHit = false;
        } else {
            this.canHit = true;
        }
        if (this._level != null) {
            if (this._level == null) {
                var9 = null;
            } else {
                var9 = this._level.map;
            }
            if (var9 != null) {
                if (this._level == null) {
                    var41 = null;
                } else {
                    var41 = this._level.map;
                }
                cx2 = this.cx;
                var44 = this.cy + 1;
                if (cx2 < 0 || cx2 >= var41.wid || var44 < 0 || var44 >= var41.hei || var41.collisions[cx2 + var44 * var41.wid] & 1 != 0) {
                    yr2 = this.yr;
                    if (this._level == null) {
                        var13 = null;
                    } else {
                        var13 = this._level.map;
                    }
                    groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var21 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var69 = null;
                            } else {
                                var69 = this._level.map;
                            }
                            var71 = this.cx;
                            var72 = this.cy;
                            var21 = var71 >= 0 && var71 < var69.wid && var72 >= 0 && var72 < var69.hei && var69.collisions[var71 + var72 * var69.wid] & 512 != 0;
                        } else {
                            var21 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var69 = null;
                        } else {
                            var69 = this._level.map;
                        }
                        var71 = this.cx;
                        var72 = this.cy;
                        var21 = var71 >= 0 && var71 < var69.wid && var72 >= 0 && var72 < var69.hei && var69.collisions[var71 + var72 * var69.wid] & 512 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = false;
            }
        } else {
            var21 = false;
        }
        if (var21 && !this.cd.fastCheck.exists(132120576)) {
            var cd2: tool.Cooldown = this.cd;
            var var94: Float = 0.3 * this.cd.baseFps;
            if (cd2.fastCheck.exists(406847488)) {
                var25 = true;
            } else {
                var100 = Math.ffloor(var94 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(406847488);
                if (get2 == null || var100 >= get2.frames || !false) {
                    if (var100 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var100;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(406847488, var100);
                            cd2.fastCheck.set(406847488, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var25 = false;
            }
            var116 = !var25;
        } else {
            var116 = false;
        }
        if (var116) {
            var var122: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
            this.sprScaleX = this.sprScaleY = var122 * 0.97;
            if ((this.sprScaleX + this.sprScaleY) * 0.5 <= 0.1) {
                this.destroy();
            }
        }
    }

    public override function getCLID(): Int {
        return en.GroundPart.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var bounces2: Int = this.bounces;
        if (bounces2 >= 0 && bounces2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = bounces2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), bounces2);
            @:privateAccess out4.pos += 4;
        }
        var rot2: Float = this.rot;
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.size) < (@:privateAccess out5.pos) + 4) {
            (@:privateAccess out5.__expand(0));
        }
        if ((@:privateAccess out5.pos) & 3 == 0) {
            (@:privateAccess out5.b).setF32((@:privateAccess out5.pos), rot2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, rot2);
            ((@:privateAccess out5.b)).blit((@:privateAccess out5.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out5.pos += 4;
        var scaleFade2: Float = this.scaleFade;
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
            (@:privateAccess out6.__expand(0));
        }
        if ((@:privateAccess out6.pos) & 3 == 0) {
            (@:privateAccess out6.b).setF32((@:privateAccess out6.pos), scaleFade2);
        } else {
            var bytesAlignBuffer2: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer2.setF32(0, scaleFade2);
            ((@:privateAccess out6.b)).blit((@:privateAccess out6.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out6.pos += 4;
        var var91: Int = (this.canDamage ? 1 : 0);
        var out7: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
            (@:privateAccess out7.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out7.b);
        var pos4: Int = (@:privateAccess out7.pos);
        @:privateAccess out7.pos = pos4 + 1;
        b4[pos4] = var91;
        var var101: Int = (this.isWood ? 1 : 0);
        var out8: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
            (@:privateAccess out8.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out8.b);
        var pos5: Int = (@:privateAccess out8.pos);
        @:privateAccess out8.pos = pos5 + 1;
        b5[pos5] = var101;
        var var111: Int = (this.canHit ? 1 : 0);
        var out9: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out9.pos) == (@:privateAccess out9.size)) {
            (@:privateAccess out9.__expand(0));
        }
        var b6: hl.Bytes = (@:privateAccess out9.b);
        var pos6: Int = (@:privateAccess out9.pos);
        @:privateAccess out9.pos = pos6 + 1;
        b6[pos6] = var111;
        __ctx.addKnownRef(this.source);
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("bounces");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("rot");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("scaleFade");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("canDamage");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("isWood");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("canHit");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("source");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("Entity"));
        schema.isFinal = hxbit.Serializer.isClassFinal(en.GroundPart.__clid);
        return schema;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        var var5: Int = inPos2;
        __ctx.inPos = inPos2 + 1;
        var var15: Int = input2.get(inPos2);
        if (var15 == 128) {
            var15 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.bounces = var15;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.rot = float;
        var float2: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.scaleFade = float2;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.canDamage = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.isWood = input4.get(inPos4) != 0;
        var input5: haxe.io.Bytes = __ctx.input;
        var inPos5: Int = __ctx.inPos;
        __ctx.inPos = inPos5 + 1;
        this.canHit = input5.get(inPos5) != 0;
        this.source = (cast __ctx.getRef(Entity, Entity.__clid) : Entity);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.GroundPart.__eclids;
    }
}
