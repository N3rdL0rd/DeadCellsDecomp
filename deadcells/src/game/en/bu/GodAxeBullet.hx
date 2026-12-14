// This file has been completely decompiled.
package en.bu;

import level.LevelAudio;
import level.LevelAudio.Event;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class GodAxeBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [62817, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.GodAxeBullet);

    public var rot: Float;
    public var rotDir: Int;
    public var weapon: tool.weap.GodAxeWeapon;
    public var retinas: Array<HSprite>;
    public var glowColIn: Int;
    public var glowColOut: Int;

    public function new(from: en.Hero, atk: tool.atk.AttackData, weap: tool.weap.GodAxeWeapon, ang: Float, spd: Float, colIn: Int, colOut: Int) {
        super(from, atk, ang, spd, null);
        this.glowColIn = colIn;
        this.glowColOut = colOut;
        this.radius = 19.200000000000003;
        this.frict = 0.94;
        this.rotDir = from.dir;
        this.weapon = weap;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function playBlockSound(): Void {
        var var10: Float;
        var var23: Float;
        var lAudio2: LevelAudio = this._level.lAudio;
        var loadCache2: hxd.res.Sound = (cast hxd.Res.get_loader().loadCache("sfx/weapon/weapon_shield_block.wav", hxd.res.Sound) : hxd.res.Sound);
        if (this.spr != null) {
            var10 = this.spr.x;
        } else {
            var10 = (this.cx + this.xr) * 24.0;
        }
        if (this.spr != null) {
            var23 = this.spr.y;
        } else {
            var23 = (this.cy + this.yr) * 24.0;
        }
        lAudio2.playEventAt(loadCache2, var10, var23, null, null, null);
    }

    public override function init(): Void {
        super.init();
        var e: Event = this._level.lAudio.playEventOn((cast hxd.Res.get_loader().loadCache("sfx/enm/enm_axe_loop.wav", hxd.res.Sound) : hxd.res.Sound), this, null, null, null);
        e.holdWhile(this.isAlive, true, 0.1, null);
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var28: LibGroup;
        var var82: LibGroup;
        var var33: FrameData;
        var var129: Null<Int>;
        var var131: Null<Float>;
        var var133: Null<Float>;
        var e: HSprite;
        var ePivot: SpritePivot;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprScaleX = this.sprScaleY = 1.0;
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
        if (spr2.groupName != "godAxe") {
            spr2.groupName = "godAxe";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var28 = lib3.currentGroup;
            } else {
                var28 = lib3.groups.get(groupName2);
            }
            spr2.group = var28;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var82 = lib2.currentGroup;
            } else {
                var82 = lib2.groups.get(groupName3);
            }
            if (var82 == null) {
                var33 = null;
            } else {
                var33 = var82.frames[0];
            }
            spr2.frameData = var33;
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
        this.rot = this.spr.rotation;
        super.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var var123: Array<HSprite> = ([] : Array<HSprite>);
        var123[1] = cast null;
        this.retinas = var123;
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var129 = 0;
            var131 = 0.5;
            var133 = 0.5;
            if (var133 == null) {
                var133 = 0.0;
            }
            if (var131 == null) {
                var131 = 0.0;
            }
            if (var129 == null) {
                var129 = 0;
            }
            e = new HSprite(Assets.gameElements, "godAxeBlur", var129, null);
            if (null != null) {
                null.addChild(e);
            }
            ePivot = e.pivot;
            ePivot.centerFactorX = cast(var131, Float);
            ePivot.centerFactorY = cast(var133, Float);
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (null != null) {
                e.smooth = null;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK);
            this.retinas[i] = e;
            e.alpha = 0.1 + 0.25 * (1.0 - i / (this.retinas.length - 1));
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
        for (s in this.retinas) {
            s.set_visible(!this.isOutOfGame && this.visible);
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.retinas) {
            if (e != null && e.parent != null) {
                e.parent.removeChild(e);
            }
        }
        this.retinas = null;
    }

    public override function initAmmo(a: en.loot.Ammo): Void {
        var var42: Bool;
        var var16: Float;
        var var69: Bool;
        var aSnappedEnt4: Entity;
        var var75: Bool;
        var aSnappedEnt: en.Mob;
        var var93: Bool;
        var aCd2: tool.Cooldown;
        var var103: Float;
        var get3: tool.Cooldown.CdInst;
        var cdInst2: tool.Cooldown.CdInst;
        super.initAmmo(a);
        var inf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; } = Data.item.byId.get("GodAxe");
        if (a.snappedEnt != null) {
            var aSnappedEnt2: Entity = a.snappedEnt;
            var42 = aSnappedEnt2.life > 0 && !aSnappedEnt2.destroyed;
        } else {
            var42 = false;
        }
        if (var42 && (null == null || a.snappedEnt == null)) {
            var16 = a.snappedEnt.getDiminishingFactor(15, 3, cast(inf.props.uses, Int), null);
        } else {
            var16 = 1.0;
        }
        var rootFactor: Float = var16;
        a.sprScaleX = this.sprScaleX;
        var dir2: Float = this.dir;
        var sprScaleY2: Float = this.sprScaleY;
        a.sprScaleY = dir2 * sprScaleY2;
        a.baseAng += this.dir * 0.25;
        a.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        var sprPivot: SpritePivot = a.spr.pivot;
        sprPivot.centerFactorX = 0.68;
        sprPivot.centerFactorY = 0.2;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        if (a.snappedEnt != null) {
            var aSnappedEnt3: Entity = a.snappedEnt;
            var69 = aSnappedEnt3.life > 0 && !aSnappedEnt3.destroyed;
        } else {
            var69 = false;
        }
        if (var69 && (null == null || a.snappedEnt == null)) {
            if (a.snappedEnt != null) {
                aSnappedEnt4 = a.snappedEnt;
                var75 = aSnappedEnt4.life > 0 && !aSnappedEnt4.destroyed;
            } else {
                var75 = false;
            }
            if (var75 && Std.is(a.snappedEnt, en.Mob)) {
                aSnappedEnt = (cast a.snappedEnt : en.Mob);
                if (aSnappedEnt._infos == null) {
                    aSnappedEnt._infos = Data.mob.byId.get(aSnappedEnt.type);
                }
                var93 = aSnappedEnt._infos.genTags & 1 << 2 != 0 || (cast a.snappedEnt : en.Mob).elite;
            } else {
                var93 = false;
            }
            if (var93) {
                aCd2 = a.cd;
                var103 = Math.ffloor(cast(inf.props.limit, Float) * a.cd.baseFps * 1000.0) / 1000.0;
                get3 = aCd2.fastCheck.get(958398464);
                if (get3 == null || var103 >= get3.frames || !false) {
                    if (var103 <= 0.0 && get3 != null) {
                        if (get3 != null) {
                            aCd2.cdList.remove(get3);
                            get3.frames = 0.0;
                            aCd2.fastCheck.remove(get3.k);
                        }
                    } else {
                        if (get3 != null) {
                            get3.frames = var103;
                        } else {
                            cdInst2 = new tool.Cooldown.CdInst(958398464, var103);
                            aCd2.fastCheck.set(958398464, cdInst2);
                            aCd2.cdList.push(cdInst2);
                        }
                    }
                }
            }
            a.lockFor((this.cd.fastCheck.exists(1512046592) ? 1.5 : 99999.0));
        } else {
            a.unlock();
        }
        a.doCustomFx = function() {
        var var12: Bool;
        var var25: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        if (!a.magneting && !a._level.game.hasCinematic()) {
            var fx2: Fx = a._level.fx;
            var aCd: tool.Cooldown = a.cd;
            var sprScaleY2: Float = 0.33 * a.cd.baseFps;
            if (aCd.fastCheck.exists(1514143744)) {
                var12 = true;
            } else {
                var25 = Math.ffloor(sprScaleY2 * 1000.0) / 1000.0;
                get2 = aCd.fastCheck.get(1514143744);
                if (get2 == null || var25 >= get2.frames || !false) {
                    if (var25 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            aCd.cdList.remove(get2);
                            get2.frames = 0.0;
                            aCd.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var25;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(1514143744, var25);
                            aCd.fastCheck.set(1514143744, cdInst);
                            aCd.cdList.push(cdInst);
                        }
                    }
                }
                var12 = false;
            }
            fx2.axeShine(a, 16746547, !var12);
        }
    };
        a.beforeFallFromEntity = () -> {
        if (a.snappedEnt != null && this.weapon != null) {
            var weapon2: tool.weap.GodAxeWeapon = this.weapon;
            if (!weapon2.destroyed) {
                this.weapon.recallDamage(a.snappedEnt);
            }
        }
        return;
    };
        a.doCustomUpdate = () -> {
        var aCd2: Bool;
        var var8: tool.Cooldown;
        var var37: Float;
        var var16: Bool;
        var var42: Float;
        var var20: tool.Cooldown.CdInst;
        var sprScaleY2: tool.Cooldown.CdInst;
        var var58: Bool;
        if (a.snappedEnt != null) {
            var snappedEnt2: Entity = a.snappedEnt;
            aCd2 = snappedEnt2.life > 0 && !snappedEnt2.destroyed;
        } else {
            aCd2 = false;
        }
        if (aCd2) {
            if (null != null) {
                if (a.snappedEnt == null) {
                    var8 = a.cd;
                    var37 = cast(inf.props.tick, Float) * a.cd.baseFps;
                    if (var8.fastCheck.exists(1516240896)) {
                        var16 = true;
                    } else {
                        var42 = Math.ffloor(var37 * 1000.0) / 1000.0;
                        var20 = var8.fastCheck.get(1516240896);
                        if (var20 == null || var42 >= var20.frames || !false) {
                            if (var42 <= 0.0 && var20 != null) {
                                if (var20 != null) {
                                    var8.cdList.remove(var20);
                                    var20.frames = 0.0;
                                    var8.fastCheck.remove(var20.k);
                                }
                            } else {
                                if (var20 != null) {
                                    var20.frames = var42;
                                } else {
                                    sprScaleY2 = new tool.Cooldown.CdInst(1516240896, var42);
                                    var8.fastCheck.set(1516240896, sprScaleY2);
                                    var8.cdList.push(sprScaleY2);
                                }
                            }
                        }
                        var16 = false;
                    }
                    var58 = !var16;
                } else {
                    var58 = false;
                }
            } else {
                var8 = a.cd;
                var37 = cast(inf.props.tick, Float) * a.cd.baseFps;
                if (var8.fastCheck.exists(1516240896)) {
                    var16 = true;
                } else {
                    var42 = Math.ffloor(var37 * 1000.0) / 1000.0;
                    var20 = var8.fastCheck.get(1516240896);
                    if (var20 == null || var42 >= var20.frames || !false) {
                        if (var42 <= 0.0 && var20 != null) {
                            if (var20 != null) {
                                var8.cdList.remove(var20);
                                var20.frames = 0.0;
                                var8.fastCheck.remove(var20.k);
                            }
                        } else {
                            if (var20 != null) {
                                var20.frames = var42;
                            } else {
                                sprScaleY2 = new tool.Cooldown.CdInst(1516240896, var42);
                                var8.fastCheck.set(1516240896, sprScaleY2);
                                var8.cdList.push(sprScaleY2);
                            }
                        }
                    }
                    var16 = false;
                }
                var58 = !var16;
            }
        } else {
            var58 = false;
        }
        if (var58) {
            a.snappedEnt._level.fx.roots(a.snappedEnt, cast(inf.props.aoeDuration, Float), cast(inf.props.color, Int), false);
            a.snappedEnt.setAffectS(15, cast(inf.props.aoeDuration, Float) * rootFactor, 0.0, null);
        }
        return;
    };
    }

    public override function postUpdate(): Void {
        var var30: HSprite;
        var var33: Float;
        var var41: Float;
        var var49: HSprite;
        var var69: HSprite;
        var var83: HSprite;
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
        this.rot += 0.45 * this.rotDir * super.get_tmod();
        var retinasLength: Int = this.retinas.length;
        for (i in 0...retinasLength) {
            var30 = this.retinas[i];
            var30.posChanged = true;
            if (this.spr != null) {
                var33 = this.spr.x;
            } else {
                var33 = (this.cx + this.xr) * 24.0;
            }
            var30.x = var33;
            var30.posChanged = true;
            if (this.spr != null) {
                var41 = this.spr.y;
            } else {
                var41 = (this.cy + this.yr) * 24.0;
            }
            var30.y = var41;
            var49 = this.retinas[i];
            var49.posChanged = true;
            var49.rotation = this.rot - 2.2 * (i + 1) / this.retinas.length * this.rotDir;
            var69 = this.retinas[i];
            var69.posChanged = true;
            var69.scaleX = this.rotDir * ((this.sprScaleX + this.sprScaleY) * 0.5);
            var83 = this.retinas[i];
            var83.posChanged = true;
            var83.scaleY = (this.sprScaleX + this.sprScaleY) * 0.5;
        }
        var spr3: HSprite = this.spr;
        spr3.posChanged = true;
        spr3.rotation = this.rot;
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.GodAxeBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.GodAxeBullet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var rotDir2: Int = this.rotDir;
        if (rotDir2 >= 0 && rotDir2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = rotDir2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), rotDir2);
            @:privateAccess out4.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("rotDir");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.GodAxeBullet.__clid);
        return schema;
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
        this.rotDir = var8;
    }

    public override dynamic function onBlock(byEnt: Bool): Void {
        this._level.fx.dirtExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 24.0, 6507316, 6451334);
    }
}
