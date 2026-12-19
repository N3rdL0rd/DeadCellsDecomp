// This file has been completely decompiled.
package en;

import level.LevelMap;
import libs.heaps.ImageExtender;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpritePivot;
import shader.GlowKey;
class TombstoneEntity extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.TombstoneEntity);
    public static var __eclids: Array<Int> = [16736, 38538];

    public var modelNum: Int;
    public var weaponItem: tool.InventItem;
    public var groundSprite: HSprite;
    public var killOnLand: Bool;
    public var etheral: Bool;
    public var doomedMob: en.Mob;
    public var wave: Int;
    public var targetMobs: Array<en.Mob>;
    public var dmgRatio: Float;

    public function new(lvl: pr.Level, cx: Int, cy: Int, item: tool.InventItem, owner: en.Hero, modelNum: Int, dir: Int, doomedMob: en.Mob, dmgRatio: Float = 0.0, wave: Int = -1, targetMobs: Array<en.Mob>) {
        this.doomedMob = null;
        this.etheral = false;
        this.killOnLand = false;
        this.modelNum = 1;
        super(lvl, cx, cy);
        var mapMobLifeTier: Int = lvl.map.mobLifeTier;
        super.setBrutalityTier(mapMobLifeTier);
        super.setSurvivalTier(mapMobLifeTier);
        super.setTacticTier(mapMobLifeTier);
        this.hei = 72.0;
        this.radius = 18.0;
        this.useRectHitbox = true;
        super.set_targetable(true);
        this.weaponItem = item;
        this.parent = owner;
        super.set_team(this._level.teamMob);
        this.modelNum = modelNum;
        var var48: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var48) {
            this.onDirChange(var48);
        }
        this.dir = var48;
        this.wave = wave;
        this.targetMobs = targetMobs;
        this.dmgRatio = dmgRatio;
        if (doomedMob != null) {
            this.doomedMob = doomedMob;
            super.setPosPixel((doomedMob.cx + doomedMob.xr) * 24.0, (doomedMob.cy + doomedMob.yr) * 24.0 - doomedMob.hei * 0.5 - 24.0 * cast(this.get_itemInf().props.height, Float));
            this.killOnLand = true;
            this.etheral = true;
            super.disableAllPhysics();
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(1426063360, cast(this.get_itemInf().props.duration, Float) * this.cd.baseFps, false);
            super.setAffectS(5, cast(this.get_itemInf().props.duration, Float) + cast(this.get_itemInf().props.duration2, Float));
        } else {
            super.setAffectS(5, 0.5);
        }
        var life: Float = Const.scaleMobLifeToTier(this.get_itemInf().props.life, Std.int((this.brutalityTier + this.survivalTier + this.tacticTier) / 3.0));
        super.initLife(life, null);
        super.setAffectS(21, 99999.0);
        super.setAffectS(18, 99999.0);
        super.setAffectS(80, 99999.0);
    }

    public function get_itemInf(): { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<DynElem>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<{ var affix: String; }>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<DynElem>; var tags: Array<{ var tag: String; }>; var tier1: String; var tier2: String; } {
        return cast Data.item.byId.get("Tombstone");
    }

    public function get_weaponInf(): { var airControlAlways: Bool; var allowCrouch: Bool; var cannotBeCanceledByWeapon: Bool; var isACancel: Bool; var item: String; var strikeChain: Array<{ var animId: String; @:optional var animSpd: Null<Float>; var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; var fxId: String; var fxProps: { @:optional var fxInnerColor: Null<Int>; var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; var power: Dynamic; var props: { var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; var hitFx: String; var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; var sfxCharge: String; var sfxHit: String; var sfxProps: { var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; var sfxRelease: String; }>; } {
        return Cdb.getWeapon("Tombstone");
    }

    public function addTargetedMobs(array: Array<en.Mob>): Void {
        var var23: Bool;
        if (this.targetMobs != null && (this.cd.fastCheck.exists(1426063360) || this.cd.fastCheck.exists(1430257664))) {
            if (this._level != null) {
                var var9: LevelMap;
                if (this._level == null) {
                    var9 = null;
                } else {
                    var9 = this._level.map;
                }
                if (var9 != null) {
                    var var37: LevelMap;
                    if (this._level == null) {
                        var37 = null;
                    } else {
                        var37 = this._level.map;
                    }
                    var cx2: Int;
                    cx2 = this.cx;
                    var var40: Int;
                    var40 = this.cy + 1;
                    var var64: LevelMap;
                    var var66: Int;
                    var var67: Int;
                    if (var37.hasColl(cx2, var40)) {
                        var yr2: Float;
                        yr2 = this.yr;
                        var var13: LevelMap;
                        if (this._level == null) {
                            var13 = null;
                        } else {
                            var13 = this._level.map;
                        }
                        var groundYr: Float;
                        groundYr = var13.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                        if (yr2 >= groundYr && this.dy == 0.0) {
                            var23 = true;
                        } else {
                            if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                                if (this._level == null) {
                                    var64 = null;
                                } else {
                                    var64 = this._level.map;
                                }
                                var66 = this.cx;
                                var67 = this.cy;
                                var23 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
                            } else {
                                var23 = false;
                            }
                        }
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var64 = null;
                            } else {
                                var64 = this._level.map;
                            }
                            var66 = this.cx;
                            var67 = this.cy;
                            var23 = var66 >= 0 && var66 < var64.wid && var67 >= 0 && var67 < var64.hei && var64.collisions[var66 + var67 * var64.wid] & 512 != 0;
                        } else {
                            var23 = false;
                        }
                    }
                } else {
                    var23 = false;
                }
            } else {
                var23 = false;
            }
        } else {
            var23 = true;
        }
        if (var23) {
            return;
        }
        for (mob in this.targetMobs) {
            if (array.indexOf(mob, null) == -1) {
                array.push(mob);
            }
        }
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public override function initGfx(): Void {
        super.initGfx();
        var var3: Int = this.modelNum;
        var3 *= 10;
        var var5: hl.Ref<Int> = new hl.Ref(var3);
        var var6: hl.Bytes = Native.n6267_itos(var3, var5);
        var spriteName: String = "Weapon_Tombstone" + (@:privateAccess String.__alloc__(var6, var3));
        var depth: Int = (this.etheral ? Const.DP_FOREGROUND : Const.DP_ROOM_MAIN_BACK);
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        var var15: Null<Float> = 0.5;
        var var16: Null<Float> = 0.9;
        var var17: Null<Int> = depth;
        super.initSprite(assetsGameElements, spriteName, var15, var16, var17, null, null, ImageExtender.toNormalMap((cast loader.loadCache("atlas/gameElements_n.png", hxd.res.Image) : hxd.res.Image)));
        this.sprScaleX = -1.0;
        super.set_sprAlpha((this.etheral ? 0.5 : 1.0));
        super.set_easeSpritePos(true);
        var sprName: String = (Math.random() > 0.5 ? "earthClodA" : "earthClodB");
        this.groundSprite = new HSprite(Assets.gameElements, sprName, this.spr);
        var groundSpritePivot: SpritePivot = this.groundSprite.pivot;
        groundSpritePivot.centerFactorX = 0.5;
        groundSpritePivot.centerFactorY = 0.5;
        groundSpritePivot.usingFactor = true;
        groundSpritePivot.isUndefined = false;
        var groundSprite2: HSprite = this.groundSprite;
        groundSprite2.posChanged = true;
        groundSprite2.x = 0.0;
        groundSprite2.posChanged = true;
        groundSprite2.y = 0.0;
        var groundSprite3: HSprite = this.groundSprite;
        var var41: Bool;
        if (this._level != null) {
            var var30: LevelMap = (this._level == null ? null : this._level.map);
            if (var30 != null) {
                var var76: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var79: Int;
                var79 = this.cy + 1;
                var var104: LevelMap;
                var var106: Int;
                var var107: Int;
                if (var76.hasColl(cx2, var79)) {
                    var yr2: Float;
                    yr2 = this.yr;
                    var var34: LevelMap = (this._level == null ? null : this._level.map);
                    var groundYr: Float;
                    groundYr = var34.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr2 >= groundYr && this.dy == 0.0) {
                        var41 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var104 = null;
                            } else {
                                var104 = this._level.map;
                            }
                            var106 = this.cx;
                            var107 = this.cy;
                            var41 = var106 >= 0 && var106 < var104.wid && var107 >= 0 && var107 < var104.hei && var104.collisions[var106 + var107 * var104.wid] & 512 != 0;
                        } else {
                            var41 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var104 = null;
                        } else {
                            var104 = this._level.map;
                        }
                        var106 = this.cx;
                        var107 = this.cy;
                        var41 = var106 >= 0 && var106 < var104.wid && var107 >= 0 && var107 < var104.hei && var104.collisions[var106 + var107 * var104.wid] & 512 != 0;
                    } else {
                        var41 = false;
                    }
                }
            } else {
                var41 = false;
            }
        } else {
            var41 = false;
        }
        groundSprite3.set_visible(var41);
        this.setGlowColor(cast(this.get_itemInf().props.color, Int), this.get_itemInf().props.color2, null, null);
        super.enableBar(16776960, true);
        if (this.etheral) {
            super.colorize(4456635, 0.5);
        }
        var var48: Bool;
        if (this._level != null) {
            var var138: LevelMap = (this._level == null ? null : this._level.map);
            if (var138 != null) {
                var var141: LevelMap = (this._level == null ? null : this._level.map);
                var cx3: Int;
                cx3 = this.cx;
                var var146: Int;
                var146 = this.cy + 1;
                var var178: LevelMap;
                var var180: Int;
                var var181: Int;
                if (var141.hasColl(cx3, var146)) {
                    var yr3: Float;
                    yr3 = this.yr;
                    var var166: LevelMap = (this._level == null ? null : this._level.map);
                    var groundYr2: Float;
                    groundYr2 = var166.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (yr3 >= groundYr2 && this.dy == 0.0) {
                        var48 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var178 = null;
                            } else {
                                var178 = this._level.map;
                            }
                            var180 = this.cx;
                            var181 = this.cy;
                            var48 = var180 >= 0 && var180 < var178.wid && var181 >= 0 && var181 < var178.hei && var178.collisions[var180 + var181 * var178.wid] & 512 != 0;
                        } else {
                            var48 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var178 = null;
                        } else {
                            var178 = this._level.map;
                        }
                        var180 = this.cx;
                        var181 = this.cy;
                        var48 = var180 >= 0 && var180 < var178.wid && var181 >= 0 && var181 < var178.hei && var178.collisions[var180 + var181 * var178.wid] & 512 != 0;
                    } else {
                        var48 = false;
                    }
                }
            } else {
                var48 = false;
            }
        } else {
            var48 = false;
        }
        if (var48) {
            var spr2: HSprite = this.spr;
            var var200: Int = -this.dir;
            var var204: Float = 0.15 + Math.random() * 0.05000000000000002;
            spr2.posChanged = true;
            spr2.rotation = var200 * var204;
            var groundSprite4: HSprite = this.groundSprite;
            groundSprite4.posChanged = true;
            var sprRotation: Float = this.spr.rotation;
            groundSprite4.rotation = -sprRotation;
        }
    }

    public override function setGlowColor(inner: Int, outer: Null<Int>, power: Null<Float>, sspr: HSprite): Void {
        if (sspr == null) {
            sspr = this.spr;
        }
        var glowShader: GlowKey = (cast sspr.getShader(GlowKey) : GlowKey);
        var glowAnimationMask: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        var scale: Null<Float> = this.get_itemInf().props.size;
        var var20: hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = new hl.NativeArray<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }>(1);
        var var23: { @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; } = cast {};
        var23.inner = inner;
        var23.outer = outer;
        var23.power = power;
        var23.animationTextureMask = glowAnimationMask;
        var23.animationSpeed = this.get_itemInf().props.speed;
        var23.animationScale = new h3d.Vector(cast(scale, Float) / glowAnimationMask.width, cast(scale, Float) / glowAnimationMask.height);
        var20[0] = cast var23;
        var colorsData: Array<{ @:optional var animationIntensity: Null<Float>; @:optional var animationScale: h3d.Vector; @:optional var animationSpeed: Null<Float>; @:optional var animationTextureMask: h3d.mat.Texture; var inner: Int; @:optional var key: Null<Int>; @:optional var outer: Null<Int>; @:optional var power: Null<Float>; }> = cast hl.types.ArrayObj.alloc(var20);
        if (glowShader == null) {
            glowShader = new GlowKey(colorsData);
            (cast sspr.addShader(glowShader) : GlowKey);
        } else {
            glowShader.setGlowDatas(colorsData);
        }
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var spr2: HSprite = this.spr;
        var var43: Int = -this.dir;
        var var45: Float = 0.15 + Math.random() * 0.05000000000000002;
        spr2.posChanged = true;
        spr2.rotation = var43 * var45;
        this.groundSprite.set_visible(true);
        var groundSprite2: HSprite = this.groundSprite;
        groundSprite2.posChanged = true;
        var sprRotation: Float = this.spr.rotation;
        groundSprite2.rotation = -sprRotation;
        if (this.cd.fastCheck.exists(1430257664)) {
            this.glasDamage();
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1430257664);
        }
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/weapon/weapon_tombstone_hit3.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, null, null);
        var parent2: Entity = this.parent;
        if (parent2.life > 0 && !parent2.destroyed && !this.parent.cd._hasSetF(1434451968, 0.1 * this.parent.cd.baseFps, false)) {
            this._level.viewport.bumpAng(-Math.PI * 0.5, 1.5);
            this._level.viewport.shakeS(0.3, 1.1, 0.3);
        }
        var var139: Bool;
        if (!this.killOnLand) {
            var map2: LevelMap = this._level.map;
            var cx2: Int = this.cx;
            var cy2: Int = this.cy;
            var139 = map2.hasColl(cx2, cy2);
        } else {
            var139 = true;
        }
        if (var139) {
            super.kill();
        } else {
            this._level.fx.groundStones((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null, 1.33);
            if (this.etheral) {
                super.uncolorize();
                super.set_sprAlpha(1.0);
                super.setDepth(Const.DP_ROOM_MAIN_BACK);
            }
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return Std.is(by, en.Hero);
        }
        return false;
    }

    public override function applyAttackResult(a: tool.atk.AttackData): Void {
        if (!a.hasTag(18) && (a.source == null || !Std.is(a.source, en.Hero) || a.carrier != null || a.hasTag(14) || a.hasTag(29))) {
            return;
        }
        super.applyAttackResult(a);
    }

    public override function onDie(): Void {
        super.onDie();
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEventAt((cast loader.loadCache("sfx/active/active_depop.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
        if (this.etheral) {
            tool.OnionSkin.fromEntity(this, null, 4456635, 0.5);
            this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4456635, 5587165, 0.6, 0.3);
        } else {
            this._level.fx.solidExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 4678275, 8672070, 0.7);
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        var cd2: tool.Cooldown;
        var cd3: tool.Cooldown;
        if (k == "kill") {
            super.kill();
        } else {
            if (k == "hover") {
                tool.OnionSkin.fromEntity(this, null, 4456635, 0.5, 0.2);
                cd2 = this.cd;
                cd2._setF(1430257664, cast(this.get_itemInf().props.duration2, Float) * this.cd.baseFps, false);
                cd3 = this.cd;
                cd3._setF(1035993088, this.cd.baseFps, false);
                this.hasGravity = true;
                this.collisionMode = CollisionMode.Normal;
                this.ignoreGround = { cx: this.doomedMob.cx, untilY: this.doomedMob.cy };
            } else {
                if (k == "glasDamage") {
                    this.glasDamage();
                }
            }
        }
    }

    public function doWeaponGlas(): Void {
        var var40: Bool;
        if (this.parent != null) {
            var parent2: Entity = this.parent;
            var40 = !(parent2.life > 0 && !parent2.destroyed);
        } else {
            var40 = true;
        }
        if (var40) {
            return;
        }
        var pHero: en.Hero = (cast this.parent : en.Hero);
        var parentItem: tool.InventItem = pHero.inventory.getByPermanentId(this.weaponItem.permanentId);
        var parentWeapon: tool.Cooldown.Weapon = pHero.weaponsManager.findItemInMain(parentItem);
        if (parentWeapon == null) {
            parentWeapon = pHero.weaponsManager.findItemInBackpack(parentItem);
        }
        if (parentWeapon != null) {
            var tombstone: tool.weap.Tombstone = (cast parentWeapon : tool.weap.Tombstone);
            if (parentItem.hasAffix("CascadingTomb")) {
                var weaponSkillInf: { @:optional var animId: String; @:optional var animSpd: Null<Float>; @:optional var area: { var height: Float; var offsetCaseX: Float; var offsetCaseY: Float; var shape: Int; var width: Float; }; var breachBonus: Float; var canCrit: Bool; var charge: Float; var coolDown: Float; @:optional var critMul: Null<Float>; var dynamicCharge: Int; @:optional var earlyCombo: Null<Float>; @:optional var fxId: String; @:optional var fxProps: { @:optional var fxInnerColor: Null<Int>; @:optional var fxOffset: Dynamic; @:optional var fxOuterColor: Null<Int>; @:optional var fxScale: Dynamic; @:optional var fxStartFrame: Null<Int>; }; @:optional var glowColor: Null<Int>; var hitFrame: Int; var lockCtrlAfter: Float; @:optional var onionSkinFrame: Null<Int>; @:optional var onionSkinOffX: Null<Float>; @:optional var power: Dynamic; @:optional var props: { @:optional var altAnim: String; @:optional var angle: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bump: Null<Float>; @:optional var bump2: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var count: Null<Int>; @:optional var dps: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var fullCharge: Null<Float>; @:optional var hitFx: String; @:optional var item: String; @:optional var limit: Null<Float>; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var pct: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Float>; @:optional var scale: Null<Float>; @:optional var speed: Null<Float>; @:optional var threshold: Null<Float>; @:optional var tick: Null<Float>; }; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxProps: { @:optional var sfxAlt: String; @:optional var sfxChargeFadeOutTime: Null<Float>; @:optional var sfxChargePitch: Dynamic; @:optional var sfxChargeVolume: Null<Float>; @:optional var sfxHitFadeOutTime: Null<Float>; @:optional var sfxHitPitch: Dynamic; @:optional var sfxHitVolume: Null<Float>; @:optional var sfxReleaseFadeOutTime: Null<Float>; @:optional var sfxReleasePitch: Dynamic; @:optional var sfxReleaseVolume: Null<Float>; }; @:optional var sfxRelease: String; };
                weaponSkillInf = this.get_weaponInf().strikeChain[this.get_weaponInf().strikeChain.length - 1];
                var var21: tool.Team.TeamMobIterator;
                if (pHero._team == null) {
                    var21 = null;
                } else {
                    var var50: tool.Team;
                    var50 = pHero._team;
                    var21 = var50.opponentMobsIterator.reset(var50);
                }
                while (var21.team.opposingTeams != null) {
                    if (var21.teamIdx >= var21.team.opposingTeams.length) {
                        break;
                    }
                    if (var21.team.opposingTeams[var21.teamIdx] != null) {
                        if (var21.memberIdx >= var21.team.opposingTeams[var21.teamIdx].asMobs.length) {
                            break;
                        }
                        var mob: en.Mob;
                        mob = var21.next();
                        var var35: Bool;
                        if (mob != this.doomedMob) {
                            var doomedMob2: en.Mob;
                            doomedMob2 = this.doomedMob;
                            var var27: Float;
                            if (doomedMob2 == null) {
                                var27 = 99999.0;
                            } else {
                                var var80: Float;
                                var80 = (mob.cx + mob.xr) * 24.0;
                                var var88: Float;
                                var88 = (mob.cy + mob.yr) * 24.0 - mob.hei * 0.5;
                                var var94: Float;
                                var94 = (doomedMob2.cx + doomedMob2.xr) * 24.0;
                                var var102: Float;
                                var102 = (doomedMob2.cy + doomedMob2.yr) * 24.0 - doomedMob2.hei * 0.5;
                                var27 = Math.sqrt((var80 - var94) * (var80 - var94) + (var88 - var102) * (var88 - var102));
                            }
                            var35 = var27 <= cast(weaponSkillInf.props.range, Float) * 24.0;
                        } else {
                            var35 = false;
                        }
                        if (var35) {
                            this.targetMobs.push(mob);
                            mob.customStatuses.remove("affectTombstone");
                            mob.refreshIcons();
                            mob.customStatuses.push("affectTombstone");
                            mob.refreshIcons();
                        }
                    } else {
                        break;
                    }
                }
            }
            tombstone.doGlas(this.wave + 1, cast this.targetMobs);
        }
    }

    public function glasDamage(): Void {
        var var47: Bool;
        if (this.doomedMob != null) {
            var doomedMob2: en.Mob = this.doomedMob;
            var47 = !(doomedMob2.life > 0 && !doomedMob2.destroyed);
        } else {
            var47 = true;
        }
        if (var47) {
            super.kill();
            return;
        }
        var parent2: en.Hero = (cast this.parent : en.Hero);
        var weaponItem2: tool.InventItem = this.weaponItem;
        var propsPower: Dynamic = this.get_itemInf().props.power;
        var var14: Float;
        if (propsPower == null) {
            var14 = 0.0;
        } else {
            var typeof2: Type.ValueType = Type.typeof(propsPower);
            switch (typeof2) {
                case TInt, TFloat:
                    var14 = cast(propsPower, Float);
                case TBool:
                    var14 = (cast(propsPower, Bool) == true ? 1.0 : 0.0);
                case TClass(var20):
                    if (var20 != hl.types.ArrayBase) {
                        if (var20 != String) {
                            var14 = 0.0;
                        } else {
                            var var34: String;
                            if (propsPower == null) {
                                var34 = null;
                            } else {
                                var34 = Std.string(propsPower);
                            }
                            var14 = cast(Std.parseInt("0x" + var34.substr(1, 999)), Int);
                        }
                    } else {
                        var var23: Array<Float>;
                        var23 = propsPower;
                        if (var23.length == 1) {
                            if (!false && !Cdb.NO_RANDOM) {
                                var var64: Float;
                                var64 = var23[0];
                                var var26: Float;
                                if (null == null) {
                                    var26 = 0.9 + Math.random() * 0.20000000000000007;
                                } else {
                                    var var74: Float;
                                    var74 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var74;
                                    var26 = 0.9 + ((Std.int(var74) & 1073741823) : Int) % 10007 / 10007.0 * 0.20000000000000007;
                                }
                                var var86: Float;
                                var86 = var64 * var26;
                                var var99: Float;
                                if (Type.typeof(var23[0]) == Type.ValueType.TInt) {
                                    var99 = Std.int((var86 > 0.0 ? var86 + 0.5 : (var86 < 0.0 ? var86 - 0.5 : 0.0)));
                                } else {
                                    var99 = var86;
                                }
                                var14 = var99;
                            } else {
                                var14 = var23[0];
                            }
                        } else {
                            if (false) {
                                var14 = (var23[0] + var23[1]) * 0.5;
                            } else {
                                if (null == null) {
                                    var var117: Float;
                                    var117 = var23[0];
                                    var14 = var117 + Math.random() * (var23[1] - var117);
                                } else {
                                    var var133: Float;
                                    var133 = var23[0];
                                    var var141: Float;
                                    var141 = (null.seed * 16807.0) % 2147483647.0;
                                    null.seed = var141;
                                    var14 = var133 + ((Std.int(var141) & 1073741823) : Int) % 10007 / 10007.0 * (var23[1] - var133);
                                }
                            }
                        }
                    }
                default:
                    var14 = 0.0;
            }
        }
        var atk: tool.atk.AttackData = tool.atk.AttackUtils.createFromHeroItem(parent2, weaponItem2, var14 * this.dmgRatio);
        atk.addTag(14);
        atk.addTag(7);
        this.doomedMob.setAffectS(8, cast(this.get_itemInf().props.duration3, Float));
        tool.atk.AttackUtils.hit(atk, this.doomedMob);
        super.removeAllAffects(5);
        if (this.doomedMob.life <= 0) {
            this.killOnLand = false;
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1035993088);
            this.doWeaponGlas();
        } else {
            if (this.parent != null && !this.parent.destroyed) {
                var parentCd: tool.Cooldown;
                parentCd = this.parent.cd;
                parentCd._setF(1432354816, 0.3 * this.parent.cd.baseFps, false);
            }
        }
    }

    public function setPosFluid(x: Float, y: Float): Void {
        this.cx = Std.int(x / 24.0);
        this.cy = Std.int(y / 24.0);
        this.xr = (x - this.cx * 24) / 24.0;
        this.yr = (y - this.cy * 24) / 24.0;
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(1430257664)) {
            this.dy = cast(this.get_itemInf().props.bump, Float);
        }
        super.fixedUpdate();
        if (this.etheral && this.doomedMob != null && (this.cd.fastCheck.exists(1426063360) || this.cd.fastCheck.exists(1430257664))) {
            var doomedMob3: en.Mob = this.doomedMob;
            if (doomedMob3.life > 0 && !doomedMob3.destroyed) {
                var posY: Float;
                posY = (this.cy + this.yr) * 24.0;
                if (this.cd.fastCheck.exists(1426063360)) {
                    var doomedMob2: en.Mob;
                    doomedMob2 = this.doomedMob;
                    posY = (doomedMob2.cy + doomedMob2.yr) * 24.0 - doomedMob2.hei * 0.5 - 24.0 * (cast(this.get_itemInf().props.height, Float) + cast(this.get_itemInf().props.distance, Float) * (1.0 - this.cd._getRatio(1426063360)));
                }
                var doomedMob4: en.Mob;
                doomedMob4 = this.doomedMob;
                this.setPosFluid((doomedMob4.cx + doomedMob4.xr) * 24.0, posY);
            } else {
                super.destroy();
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var var19: Bool;
        if (this._level != null) {
            var var3: LevelMap = (this._level == null ? null : this._level.map);
            if (var3 != null) {
                var var42: LevelMap = (this._level == null ? null : this._level.map);
                var cx2: Int;
                cx2 = this.cx;
                var var44: Int;
                var44 = this.cy + 1;
                var var63: LevelMap;
                var var65: Int;
                var var66: Int;
                if (cx2 < 0 || cx2 >= var42.wid || var44 < 0 || var44 >= var42.hei || var42.collisions[cx2 + var44 * var42.wid] & 1 != 0) {
                    var var13: Float;
                    var13 = this.yr;
                    var var9: LevelMap = (this._level == null ? null : this._level.map);
                    var groundYr: Float;
                    groundYr = var9.getGroundYr(this.cx, this.cy, this.xr, this.yr);
                    if (var13 >= groundYr && this.dy == 0.0) {
                        var19 = true;
                    } else {
                        if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            if (this._level == null) {
                                var63 = null;
                            } else {
                                var63 = this._level.map;
                            }
                            var65 = this.cx;
                            var66 = this.cy;
                            var19 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                        } else {
                            var19 = false;
                        }
                    }
                } else {
                    if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        if (this._level == null) {
                            var63 = null;
                        } else {
                            var63 = this._level.map;
                        }
                        var65 = this.cx;
                        var66 = this.cy;
                        var19 = var65 >= 0 && var65 < var63.wid && var66 >= 0 && var66 < var63.hei && var63.collisions[var65 + var66 * var63.wid] & 512 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = false;
            }
        } else {
            var19 = false;
        }
        if (!var19 && this.etheral && !this.cd.fastCheck.exists(1426063360) && !this.cd._hasSetF(1436549120, 0.1 * this.cd.baseFps, false)) {
            tool.OnionSkin.fromEntity(this, null, 4456635, 0.25, 0.4);
        }
    }

    public override function getCLID(): Int {
        return en.TombstoneEntity.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var modelNum2: Int = this.modelNum;
        if (modelNum2 >= 0 && modelNum2 < 128) {
            var out2: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
                (@:privateAccess out2.__expand(0));
            }
            var b2: hl.Bytes = (@:privateAccess out2.b);
            var pos2: Int = (@:privateAccess out2.pos);
            @:privateAccess out2.pos = pos2 + 1;
            b2[pos2] = modelNum2;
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
            (@:privateAccess out4.b).setI32((@:privateAccess out4.pos), modelNum2);
            @:privateAccess out4.pos += 4;
        }
        __ctx.addKnownRef(this.weaponItem);
        var var45: Int = (this.killOnLand ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var45;
        var var55: Int = (this.etheral ? 1 : 0);
        var out6: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out6.pos) == (@:privateAccess out6.size)) {
            (@:privateAccess out6.__expand(0));
        }
        var b5: hl.Bytes = (@:privateAccess out6.b);
        var pos5: Int = (@:privateAccess out6.pos);
        @:privateAccess out6.pos = pos5 + 1;
        b5[pos5] = var55;
        __ctx.addKnownRef(this.doomedMob);
        var wave2: Int = this.wave;
        if (wave2 >= 0 && wave2 < 128) {
            var out7: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out7.pos) == (@:privateAccess out7.size)) {
                (@:privateAccess out7.__expand(0));
            }
            var b6: hl.Bytes = (@:privateAccess out7.b);
            var pos6: Int = (@:privateAccess out7.pos);
            @:privateAccess out7.pos = pos6 + 1;
            b6[pos6] = wave2;
        } else {
            var out8: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out8.pos) == (@:privateAccess out8.size)) {
                (@:privateAccess out8.__expand(0));
            }
            var b7: hl.Bytes = (@:privateAccess out8.b);
            var pos7: Int = (@:privateAccess out8.pos);
            @:privateAccess out8.pos = pos7 + 1;
            b7[pos7] = 128;
            var out9: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out9.size) < (@:privateAccess out9.pos) + 4) {
                (@:privateAccess out9.__expand(0));
            }
            (@:privateAccess out9.b).setI32((@:privateAccess out9.pos), wave2);
            @:privateAccess out9.pos += 4;
        }
        var targetMobs2: Array<en.Mob> = cast this.targetMobs;
        if (targetMobs2 == null) {
            var out10: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out10.pos) == (@:privateAccess out10.size)) {
                (@:privateAccess out10.__expand(0));
            }
            var b8: hl.Bytes = (@:privateAccess out10.b);
            var pos8: Int = (@:privateAccess out10.pos);
            @:privateAccess out10.pos = pos8 + 1;
            b8[pos8] = 0;
        } else {
            var var107: Int = targetMobs2.length + 1;
            if (var107 >= 0 && var107 < 128) {
                var out11: haxe.io.BytesBuffer;
                out11 = __ctx.out;
                if ((@:privateAccess out11.pos) == (@:privateAccess out11.size)) {
                    (@:privateAccess out11.__expand(0));
                }
                var b9: hl.Bytes;
                b9 = (@:privateAccess out11.b);
                var pos9: Int;
                pos9 = (@:privateAccess out11.pos);
                @:privateAccess out11.pos = pos9 + 1;
                b9[pos9] = var107;
            } else {
                var out12: haxe.io.BytesBuffer;
                out12 = __ctx.out;
                if ((@:privateAccess out12.pos) == (@:privateAccess out12.size)) {
                    (@:privateAccess out12.__expand(0));
                }
                var b10: hl.Bytes;
                b10 = (@:privateAccess out12.b);
                var pos10: Int;
                pos10 = (@:privateAccess out12.pos);
                @:privateAccess out12.pos = pos10 + 1;
                b10[pos10] = 128;
                var out13: haxe.io.BytesBuffer;
                out13 = __ctx.out;
                if ((@:privateAccess out13.size) < (@:privateAccess out13.pos) + 4) {
                    (@:privateAccess out13.__expand(0));
                }
                (@:privateAccess out13.b).setI32((@:privateAccess out13.pos), var107);
                @:privateAccess out13.pos += 4;
            }
            for (var141 in targetMobs2) {
                __ctx.addKnownRef(var141);
            }
        }
        var dmgRatio2: Float = this.dmgRatio;
        var out14: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out14.size) < (@:privateAccess out14.pos) + 4) {
            (@:privateAccess out14.__expand(0));
        }
        if ((@:privateAccess out14.pos) & 3 == 0) {
            (@:privateAccess out14.b).setF32((@:privateAccess out14.pos), dmgRatio2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, dmgRatio2);
            ((@:privateAccess out14.b)).blit((@:privateAccess out14.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out14.pos += 4;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("modelNum");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("weaponItem");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("tool.InventItem"));
        schema.fieldsNames.push("killOnLand");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("etheral");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("doomedMob");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.Mob"));
        schema.fieldsNames.push("wave");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.fieldsNames.push("targetMobs");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PArray((hxbit.PropTypeDesc.PSerializable("en.Mob") : Dynamic)));
        schema.fieldsNames.push("dmgRatio");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.TombstoneEntity.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.modelNum = 1;
        this.killOnLand = false;
        this.etheral = false;
        this.doomedMob = null;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var var27: Int = __ctx.input.get(__ctx.inPos++);
        if (var27 == 128) {
            var27 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.modelNum = var27;
        this.weaponItem = (cast __ctx.getRef(tool.InventItem, tool.InventItem.__clid) : tool.InventItem);
        this.killOnLand = __ctx.input.get(__ctx.inPos++) != 0;
        this.etheral = __ctx.input.get(__ctx.inPos++) != 0;
        this.doomedMob = (cast __ctx.getRef(en.Mob, en.Mob.__clid) : en.Mob);
        var var54: Int = __ctx.input.get(__ctx.inPos++);
        if (var54 == 128) {
            var54 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.wave = var54;
        var var65: Int = __ctx.input.get(__ctx.inPos++);
        if (var65 == 128) {
            var65 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        var var18: Array<en.Mob>;
        if (var65 == 0) {
            var18 = null;
        } else {
            var18 = ([] : Array<en.Mob>);
            var var76: Int = var65 - 1;
            for (var21 in 0...var76) {
                var e0: en.Mob;
                e0 = (cast __ctx.getRef(en.Mob, en.Mob.__clid) : en.Mob);
                var18[var21] = e0;
            }
        }
        this.targetMobs = var18;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.dmgRatio = float;
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.TombstoneEntity.__eclids;
    }
}
