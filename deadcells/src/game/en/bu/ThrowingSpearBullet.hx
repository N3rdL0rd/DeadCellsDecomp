// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
class ThrowingSpearBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [46449, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.ThrowingSpearBullet);

    public var glowColIn: Int;
    public var glowColOut: Int;
    public var ownerHero: en.Hero;
    public var touchedEnnemy: Bool;

    public function new(from: en.Hero, atk: tool.atk.AttackData, ang: Float, spd: Float, _glowColIn: Int, _glowColOut: Int) {
        super(from, atk, ang, spd, null);
        this.ownerHero = from;
        this.radius = 19.200000000000003;
        this.frict = 0.94;
        this.switchToMagicOnPierce = false;
        this.glowColIn = _glowColIn;
        this.glowColOut = _glowColOut;
        this.touchedEnnemy = false;
        super.initOrigin(from.get_shootX(), from.get_shootY());
    }

    public override function init(): Void {
        super.init();
    }

    public override function initAmmo(a: en.loot.Ammo): Void {
        var var40: Float;
        var cdInst2: tool.Cooldown.CdInst;
        super.initAmmo(a);
        var sprPivot: SpritePivot = a.spr.pivot;
        sprPivot.centerFactorX = 0.88;
        sprPivot.centerFactorY = 0.5;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var var34: Float = (this.sprScaleX + this.sprScaleY) * 0.5;
        a.sprScaleX = a.sprScaleY = var34 * 0.8;
        a.setGlowColor(this.glowColIn, this.glowColOut, null, null);
        if (this.cd.fastCheck.exists(1512046592)) {
            var40 = 0.5;
        } else {
            var40 = cast((cast Data.item.byId.get("ThrowingSpear") : { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; }).props.duration, Float);
        }
        a.lockFor(var40);
        a.allowManualRecovery = true;
        var aCd2: tool.Cooldown = a.cd;
        var var49: Float = Math.ffloor(0.2 * a.cd.baseFps * 1000.0) / 1000.0;
        var get3: tool.Cooldown.CdInst = aCd2.fastCheck.get(1954545664);
        if (get3 == null || !(var49 < get3.frames) || !false) {
            if (var49 <= 0.0 && get3 != null) {
                if (get3 != null) {
                    aCd2.cdList.remove(get3);
                    get3.frames = 0.0;
                    aCd2.fastCheck.remove(get3.k);
                }
            } else {
                if (get3 != null) {
                    get3.frames = var49;
                } else {
                    cdInst2 = new tool.Cooldown.CdInst(1954545664, var49);
                    aCd2.fastCheck.set(1954545664, cdInst2);
                    aCd2.cdList.push(cdInst2);
                }
            }
        }
        a.doCustomFx = function() {
        var var4: Float;
        var var29: Float;
        var var15: Bool;
        var cdInst: tool.Cooldown.CdInst;
        var fx2: Fx = a._level.fx;
        if (a.spr != null) {
            var4 = a.spr.x;
        } else {
            var4 = (a.cx + a.xr) * 24.0;
        }
        if (a.spr != null) {
            var29 = a.spr.y;
        } else {
            var29 = (a.cy + a.yr) * 24.0;
        }
        var var36: Float = a.spr.rotation + 3.14;
        var aCd: tool.Cooldown = a.cd;
        var var38: Float = 0.33 * a.cd.baseFps;
        if (aCd.fastCheck.exists(1514143744)) {
            var15 = true;
        } else {
            var var42: Float = Math.ffloor(var38 * 1000.0) / 1000.0;
            var get2: tool.Cooldown.CdInst = aCd.fastCheck.get(1514143744);
            if (get2 == null || !(var42 < get2.frames) || !false) {
                if (var42 <= 0.0 && get2 != null) {
                    if (get2 != null) {
                        aCd.cdList.remove(get2);
                        get2.frames = 0.0;
                        aCd.fastCheck.remove(get2.k);
                    }
                } else {
                    if (get2 != null) {
                        get2.frames = var42;
                    } else {
                        cdInst = new tool.Cooldown.CdInst(1514143744, var42);
                        aCd.fastCheck.set(1514143744, cdInst);
                        aCd.cdList.push(cdInst);
                    }
                }
            }
            var15 = false;
        }
        fx2.spearShine(var4, var29, var36, 40.0, 5728667, !var15);
    };
        a.onManualPickUp = () -> {
        var var5: Float;
        var var32: Float;
        var fx2: Fx = this._level.fx;
        if (a.spr != null) {
            var5 = a.spr.x;
        } else {
            var5 = (a.cx + a.xr) * 24.0;
        }
        if (a.spr != null) {
            var32 = a.spr.y;
        } else {
            var32 = (a.cy + a.yr) * 24.0;
        }
        fx2.pickUpSpear(var5, var32, a.spr.rotation + 3.14, 40.0, 5728667);
        var audioRecv = a._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/inter/pick_spear.wav", hxd.res.Sound) : hxd.res.Sound), (a.cx + a.xr) * 24.0, (a.cy + a.yr) * 24.0 - a.hei * 0.5, null, null, null);
        return;
    };
        a.doCustomUpdate = () -> {
        var var4: LevelMap;
        var var11: LevelMap;
        var var54: Int;
        var var17: Bool;
        var var18: SpotFlags;
        var var59: Int;
        var var66: LevelMap;
        var var76: Int;
        var var21: Bool;
        var var81: SpotFlags;
        var var85: Int;
        var var92: LevelMap;
        var var102: Int;
        var var105: Bool;
        var var108: SpotFlags;
        var var112: Int;
        var var117: Bool;
        if (!a.magneting) {
            if (this._level == null) {
                var4 = null;
            } else {
                var4 = this._level.map;
            }
            var cx2: Int = a.cx;
            var cy2: Int = a.cy;
            if (cx2 < 0 || cx2 >= var4.wid || cy2 < 0 || cy2 >= var4.hei || var4.collisions[cx2 + cy2 * var4.wid] & 1 != 0) {
                if (this._level == null) {
                    var11 = null;
                } else {
                    var11 = this._level.map;
                }
                var54 = a.cx - a.dir + a.cy * var11.wid;
                if (var54 >= var11.fastSpots.length) {
                    var17 = false;
                } else {
                    var18 = var11.fastSpots[var54];
                    if (var18 != null) {
                        if (31 < 17) {
                            var59 = var18.high;
                        } else {
                            var59 = var18.low;
                        }
                        var17 = var59 & 1 << 17 != 0;
                    } else {
                        var17 = false;
                    }
                }
            } else {
                var17 = false;
            }
            if (!var17) {
                if (this._level == null) {
                    var66 = null;
                } else {
                    var66 = this._level.map;
                }
                var76 = a.cx + a.cy * var66.wid;
                if (var76 >= var66.fastSpots.length) {
                    var21 = false;
                } else {
                    var81 = var66.fastSpots[var76];
                    if (var81 != null) {
                        if (31 < 17) {
                            var85 = var81.high;
                        } else {
                            var85 = var81.low;
                        }
                        var21 = var85 & 1 << 17 != 0;
                    } else {
                        var21 = false;
                    }
                }
            } else {
                var21 = true;
            }
            if (!var21) {
                if (this._level == null) {
                    var92 = null;
                } else {
                    var92 = this._level.map;
                }
                var102 = a.cx + a.cy * var92.wid;
                if (var102 >= var92.fastSpots.length) {
                    var105 = false;
                } else {
                    var108 = var92.fastSpots[var102];
                    if (var108 != null) {
                        if (31 < 27) {
                            var112 = var108.high;
                        } else {
                            var112 = var108.low;
                        }
                        var117 = var112 & 1 << 27 != 0;
                    } else {
                        var117 = false;
                    }
                    var105 = var117;
                }
            } else {
                var105 = true;
            }
        } else {
            var105 = false;
        }
        if (var105) {
            a.fallFromEntity(null);
            a.cancelVelocities();
            a.startMagnet(this.ownerHero);
            a.unlock();
        }
        return;
    };
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var28: LibGroup;
        var var69: LibGroup;
        var var33: FrameData;
        super.initGfx();
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        super.initSprite(assetsGameElements, null, 0.5, 0.5, null, true, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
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
        if (spr2.groupName != "throwingSpear") {
            spr2.groupName = "throwingSpear";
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
                var69 = lib2.currentGroup;
            } else {
                var69 = lib2.groups.get(groupName3);
            }
            if (var69 == null) {
                var33 = null;
            } else {
                var33 = var69.frames[0];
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
        var s: GlowKey = new GlowKey(null);
        (cast this.spr.addShader(s) : GlowKey);
        super.setGlowColor(this.glowColIn, this.glowColOut, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.ThrowingSpearBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.ThrowingSpearBullet.__clid;
    }
}
