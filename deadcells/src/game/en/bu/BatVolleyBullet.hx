// This file has been completely decompiled.
package en.bu;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
class BatVolleyBullet extends en.Bullet {
    public static var __eclids: Array<Int> = [10715, 1428, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.bu.BatVolleyBullet);

    public var hasHit: Bool;
    public var itemInf: { var ambiantDesc: String; var castCD: Float; var cellCost: Int; var commonProps: { @:optional var actcdr: Null<Float>; @:optional var actcdrIncPerTier: Null<Float>; @:optional var ammo: Null<Int>; @:optional var ammoRecoveryStart: Null<Float>; @:optional var ammoRecoveryTick: Null<Float>; @:optional var autoTransformAfter: Null<Float>; @:optional var ceilToolTipValues: Null<Bool>; @:optional var chance: Null<Float>; @:optional var customScaling: Null<Float>; @:optional var deployTimer: Null<Float>; @:optional var disableFloatAnim: Null<Bool>; @:optional var enableAutoPick: Null<Bool>; @:optional var explosionRange: Null<Float>; @:optional var grenadeKickPow: Null<Float>; @:optional var highActivationPriority: Null<Bool>; @:optional var item: String; @:optional var legendaryForm: String; @:optional var linkedItems: Array<Dynamic>; @:optional var longPressPickup: Null<Bool>; @:optional var minPerks: Null<Int>; @:optional var neverCompensateCost: Null<Bool>; @:optional var perkInFirstShopOnly: Null<Bool>; @:optional var reqItem: String; @:optional var reqUnlocks: Null<Int>; @:optional var revealedAtStart: Null<Bool>; @:optional var scaledValueCap: Null<Float>; @:optional var targetable: Null<Bool>; }; var dlc: String; var droppable: Bool; var gameplayDesc: String; var group: Int; var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; var id: String; var legendAffixes: Array<Dynamic>; var moneyCost: Int; var name: String; var props: { @:optional var ang: Null<Float>; @:optional var aoeDuration: Null<Float>; @:optional var bonus: Null<Float>; @:optional var buff: Null<Float>; @:optional var bump: Null<Float>; @:optional var castTime: Null<Float>; @:optional var chance: Null<Float>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var cooldown: Null<Float>; @:optional var count: Null<Int>; @:optional var debuff: Null<Float>; @:optional var distance: Null<Float>; @:optional var dotDps: Null<Float>; @:optional var dps: Dynamic; @:optional var dps2: Dynamic; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var duration3: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var effectCharge: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var item2: String; @:optional var life: Null<Int>; @:optional var limit: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Float>; @:optional var maxNumberOfMarks: Null<Int>; @:optional var min: Null<Float>; @:optional var mob: String; @:optional var offsetX: Null<Float>; @:optional var offsetY: Null<Float>; @:optional var power: Dynamic; @:optional var power2: Dynamic; @:optional var power3: Dynamic; @:optional var prct: Null<Float>; @:optional var prct2: Null<Float>; @:optional var prct3: Null<Float>; @:optional var range: Null<Float>; @:optional var size: Null<Float>; @:optional var speed: Null<Float>; @:optional var speed2: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerOnHit: Null<Bool>; @:optional var uses: Null<Int>; @:optional var width: Null<Float>; }; var synergy: Array<Dynamic>; var tags: Array<Dynamic>; var tier1: String; var tier2: String; };
    public var theta: Float;
    public var amplitude: Float;
    public var waveFrequency: Float;
    public var bigBrains: Bool;
    public var hitWallCount: Int;
    public var alphaTween: Tween;

    public function new(from: en.Hero, atk: tool.atk.AttackData, ang: Float, spd: Float, dir: Int, bigBrains: Bool = false) {
        var cdInst: tool.Cooldown.CdInst;
        this.hitWallCount = 0;
        this.theta = 0.0;
        this.hasHit = false;
        super(from, atk, ang, spd, null);
        this.itemInf = Data.item.byId.get("BatVolley");
        this.radius = 24.0;
        this.frict = 1.0;
        var var41: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var41) {
            this.onDirChange(var41);
        }
        this.dir = var41;
        super.initOrigin(from.get_shootX(), from.get_shootY());
        var cd2: tool.Cooldown = this.cd;
        var var53: Float = Math.ffloor(cast(this.itemInf.props.duration, Float) * this.cd.baseFps * 1000.0) / 1000.0;
        var get2: tool.Cooldown.CdInst = cd2.fastCheck.get(1035993088);
        if (get2 == null || var53 >= get2.frames || !false) {
            if (var53 <= 0.0 && get2 != null) {
                if (get2 != null) {
                    cd2.cdList.remove(get2);
                    get2.frames = 0.0;
                    cd2.fastCheck.remove(get2.k);
                }
            } else {
                if (get2 != null) {
                    get2.frames = var53;
                } else {
                    cdInst = new tool.Cooldown.CdInst(1035993088, var53);
                    cd2.fastCheck.set(1035993088, cdInst);
                    cd2.cdList.push(cdInst);
                }
            }
        }
        this.isAlwaysUpdated = true;
        this.bigBrains = bigBrains;
        this.hitSound = (cast hxd.Res.get_loader().loadCache("sfx/enm/enm_zmb_dmg.wav", hxd.res.Sound) : hxd.res.Sound);
        this.hitFrequency = 1.0;
        this.colLayer = 32;
    }

    public override function init(): Void {
        this.itemInf = Data.item.byId.get("BatVolley");
        this.amplitude = cast(this.itemInf.props.height, Float);
        this.waveFrequency = cast(this.itemInf.props.size, Float);
        super.init();
        if (this.atk == null) {
            this.destroy();
        }
    }

    public override function initGfx(): Void {
        var pivot2: SpritePivot;
        var var17: LibGroup;
        var var67: LibGroup;
        var var22: FrameData;
        var var39: (Void -> Float);
        var var41: ((Float) -> Void);
        var var45: Float;
        super.initGfx();
        var spr2: HSprite = this.spr;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        if (assetsGameElements != null) {
            if (assetsGameElements.pages == null || assetsGameElements.pages.length == 0) {
                throw "sprite sheet has no backing texture, please generate one";
            }
            if (spr2.allocated && spr2.lib != null) {
                spr2.lib.removeChild(spr2);
            }
            spr2.lib = assetsGameElements;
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
        if (spr2.groupName != "batVolley") {
            spr2.groupName = "batVolley";
        }
        if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var lib3: SpriteLib = spr2.lib;
            var groupName2: String = spr2.groupName;
            if (groupName2 == null) {
                var17 = lib3.currentGroup;
            } else {
                var17 = lib3.groups.get(groupName2);
            }
            spr2.group = var17;
            var lib2: SpriteLib = spr2.lib;
            var groupName3: String = spr2.groupName;
            if (groupName3 == null) {
                var67 = lib2.currentGroup;
            } else {
                var67 = lib2.groups.get(groupName3);
            }
            if (var67 == null) {
                var22 = null;
            } else {
                var22 = var67.frames[0];
            }
            spr2.frameData = var22;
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
        this.spr.get_anim().registerStateAnim("batVolley", 0, 0.7, function(): Bool {
        if (this.life > 0) {
            return !this.destroyed;
        }
        return false;
    }, true, null);
        this.sprScaleX = this.sprScaleY = 1.0;
        var tw2: Tweenie = this.tw;
        var var38: (Void -> Dynamic) = () -> this.spr.alpha;
        if (var38 == null) {
            var39 = null;
        } else {
            var39 = () -> cast(var38(), Float);
        }
        var var40: ((Dynamic) -> Void) = (_setV) -> this.spr.alpha = cast(_setV, Float);
        var41 = var40;
        var var112: Null<Float> = cast 0;
        if (null == null) {
            var45 = Math.random();
        } else {
            var45 = (null : () -> Dynamic)();
        }
        var _tween: Tween = Tweenie.inlineL357(tw2, var39, var41, var112, 1.0, (0.15 + 0.1 * var45) * 1000.0);
        this.alphaTween = _tween;
    }

    public override function onTouchValidTarget(e: Entity): Void {
        this.atk.setTag(2, this.hasHit);
        super.onTouchValidTarget(e);
        var var7: Null<Float> = 1.0;
        if (var7 == null) {
            var7 = 1.0;
        }
        super.removeAllLights(true);
        super.createLight(8388608, 1.2 * cast(var7, Float), 5.0 * (0.9 + Math.random() * 0.20000000000000007), 0.35);
        this.hasHit = true;
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        this.dy = -1.0 * Math.sin(this.theta * this.waveFrequency) * this.amplitude;
        this.theta += super.get_tmod();
    }

    public override function destroy(): Void {
        super.destroy();
        this.alphaTween.endWithoutCallbacks();
    }

    public override function setSpriteTransform(): Void {
    }

    public override function blockOnCollision(): Void {
        super.blockOnCollision();
        Splatter.singleHeavy(this);
    }

    public override function onStep(): Void {
        var var1: LevelMap;
        var var4: Float;
        var var47: Int;
        if (this._level == null) {
            var1 = null;
        } else {
            var1 = this._level.map;
        }
        if (this.spr != null) {
            var4 = this.spr.x;
        } else {
            var4 = (this.cx + this.xr) * 24.0;
        }
        var var29: Int = Std.int((var4 + this.dir * 15) / 24.0);
        var cy2: Int = this.cy;
        var hasCollOnNextSpot: Bool = var29 < 0 || var29 >= var1.wid || cy2 < 0 || cy2 >= var1.hei || var1.collisions[var29 + cy2 * var1.wid] & 1 != 0;
        if (hasCollOnNextSpot && !this.destroyed) {
            if (this.bigBrains) {
                var47 = (this.dir * -1 >= 0 ? 1 : -1);
                if (this.onDirChange != null && this.dir != var47) {
                    this.onDirChange(var47);
                }
                this.dir = var47;
                this.dx *= -1.0;
                this.hitWallCount++;
            } else {
                this.blockOnCollision();
            }
        }
        super.onStep();
    }

    public override function onPierce(): Void {
        this.tail = en.BulletTail.Line(16711680, 0.7, null);
    }

    public override function getTailColor(): Int {
        return 16711680;
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "kill") {
            this.destroy();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.bu.BatVolleyBullet.__eclids;
    }

    public override function getCLID(): Int {
        return en.bu.BatVolleyBullet.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        var var3: Int = (this.hasHit ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var3;
        var var15: Int = (this.bigBrains ? 1 : 0);
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.pos) == (@:privateAccess out3.size)) {
            (@:privateAccess out3.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out3.b);
        var pos3: Int = (@:privateAccess out3.pos);
        @:privateAccess out3.pos = pos3 + 1;
        b3[pos3] = var15;
        var hitWallCount2: Int = this.hitWallCount;
        if (hitWallCount2 >= 0 && hitWallCount2 < 128) {
            var out4: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
                (@:privateAccess out4.__expand(0));
            }
            var b4: hl.Bytes = (@:privateAccess out4.b);
            var pos4: Int = (@:privateAccess out4.pos);
            @:privateAccess out4.pos = pos4 + 1;
            b4[pos4] = hitWallCount2;
        } else {
            var out5: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
                (@:privateAccess out5.__expand(0));
            }
            var b5: hl.Bytes = (@:privateAccess out5.b);
            var pos5: Int = (@:privateAccess out5.pos);
            @:privateAccess out5.pos = pos5 + 1;
            b5[pos5] = 128;
            var out6: haxe.io.BytesBuffer = __ctx.out;
            if ((@:privateAccess out6.size) < (@:privateAccess out6.pos) + 4) {
                (@:privateAccess out6.__expand(0));
            }
            (@:privateAccess out6.b).setI32((@:privateAccess out6.pos), hitWallCount2);
            @:privateAccess out6.pos += 4;
        }
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("hasHit");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("bigBrains");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("hitWallCount");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PInt);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.bu.BatVolleyBullet.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.hasHit = false;
        this.theta = 0.0;
        this.hitWallCount = 0;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.hasHit = input2.get(inPos2) != 0;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.bigBrains = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        var var20: Int = inPos4;
        __ctx.inPos = inPos4 + 1;
        var var22: Int = input4.get(inPos4);
        if (var22 == 128) {
            var22 = __ctx.input.getInt32(__ctx.inPos);
            __ctx.inPos += 4;
        }
        this.hitWallCount = var22;
    }

    public override dynamic function onCountered(): Void {
        this.blockOnCollision();
    }

    public override dynamic function onBlock(byEntity: Bool): Void {
    }
}
