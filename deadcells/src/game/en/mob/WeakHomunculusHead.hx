// This file has been completely decompiled.
package en.mob;

import level.LevelAudio;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import libs.heaps.HParticle;
import libs.heaps.HParticle.ParticlePool;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class WeakHomunculusHead extends Entity {
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.WeakHomunculusHead);
    public static var __eclids: Array<Int> = [4821, 38538];

    public var body: en.mob.BootlegHomunculus;
    public var skillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
    public var comeBackDir: Int;
    public var attachedToBody: Bool;
    public var frameWalkSpd: Float;
    public var frameClimbSpeed: Float;
    public var moveCos: Float;
    public var accelFactor: Float;
    public var jumpExtra: Int;
    public var wallClimbing: Bool;
    public var onHead: Bool;
    public var rotation: Float;
    public var color: Int;
    public var hasMoveSounds: Bool;
    public var victim: Entity;
    public var backParts: Array<HSprite>;
    public var parts: Array<HSprite>;
    public var eye: HSprite;
    public var pool: ParticlePool;
    public var fxSb: HSpriteBatch;
    public var ligamentSb: HSpriteBatch;
    public var ligaments: Array<tool.HomunculusLigament>;
    public var bodyScale: Float;
    public var moveSoundToggle: Bool;

    public function new(lvl: pr.Level, x: Int, y: Int, body: en.mob.BootlegHomunculus, skillInf: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; }, attachedToBody: Bool) {
        this.wallClimbing = false;
        this.jumpExtra = 0;
        this.accelFactor = 0.0;
        this.moveCos = 0.0;
        this.frameClimbSpeed = 0.0;
        this.frameWalkSpd = 0.0;
        super(lvl, x, y);
        this.body = body;
        this.skillInf = skillInf;
        this.attachedToBody = attachedToBody;
        this.onHead = true;
        this.xr = 0.5;
        if (body._infos == null) {
            body._infos = Data.mob.byId.get(body.type);
        }
        this.color = cast(body._infos.flesh1, Int);
        this.hei = 15.84;
        super.set_targetable(false);
        super.set_team(this._level.teamMob);
        this.baseWeight = 0.0;
        this.rotation = 0.0;
        this.hasMoveSounds = true;
        var var52: Int = Std.int((body.brutalityTier + body.survivalTier + body.tacticTier) / 3.0);
        super.setBrutalityTier(var52);
        super.setSurvivalTier(var52);
        super.setTacticTier(var52);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(801112064, 0.28 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(803209216, 99999.0 * this.cd.baseFps, false);
    }

    public override function shouldSave(): Bool {
        return false;
    }

    public override function initGfx(): Void {
                var e: tool.HomunculusLigament;
        super.initGfx();
        var layer: Int = Const.DP_ROOM_FRONT_HERO;
        super.set_easeSpritePos(true);
        this.bodyScale = 1.0;
        var var6: Array<HSprite> = ([] : Array<HSprite>);
        var6[8] = cast null;
        this.parts = var6;
        var partsLength2: Int = this.parts.length;
        var var72: Array<HSprite> = ([] : Array<HSprite>);
        if (partsLength2 > 0) {
            var72[partsLength2 - 1] = cast null;
        }
        this.backParts = var72;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var spriteFrame: Int = 0;
        if (spriteFrame < 0 || !assetsGameElements.groups.exists("bodyPart") || (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length <= spriteFrame) {
            throw "Unknown group " + "bodyPart";
        }
        var max: Int = (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length;
        for (i in 0...(this.parts.length)) {
            var var28: Null<Int>;
            var28 = i % max;
            var var29: Null<Float>;
            var29 = 0.5;
            var var30: Null<Float>;
            var30 = 0.9;
            if (var30 == null) {
                var30 = 0.0;
            }
            if (var29 == null) {
                var29 = 0.0;
            }
            if (var28 == null) {
                var28 = 0;
            }
            var parent1: h2d.Object<Dynamic> = null;
            var smooth1: Null<Bool> = null;
            var e1: HSprite;
            e1 = new HSprite(Assets.gameElements, "bodyPart", var28);
            if (parent1 != null) {
                parent1.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(var29, Float);
            e1Pivot.centerFactorY = cast(var30, Float);
            e1Pivot.usingFactor = true;
            e1Pivot.isUndefined = false;
            if (smooth1 != null) {
                e1.smooth = smooth1;
            }
            var body2: en.mob.BootlegHomunculus;
            body2 = this.body;
            if (body2._infos == null) {
                body2._infos = Data.mob.byId.get(body2.type);
            }
            var flesh22: Int;
            flesh22 = cast(body2._infos.flesh2, Int);
            var e1Color: h3d.Vector;
            e1Color = e1.color;
            var var111: Null<Float>;
            var111 = 1.0;
            if (var111 == null) {
                var111 = 1.0;
            }
            var var116: Int;
            var116 = Std.int(cast(var111, Float) * 255.0) << 24 | flesh22;
            e1Color.x = (var116 >> 16 & 255) / 255.0;
            e1Color.y = (var116 >> 8 & 255) / 255.0;
            e1Color.z = (var116 & 255) / 255.0;
            e1Color.w = (var116 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e1, layer);
            this.backParts[i] = e1;
        }
        for (i in 0...(this.parts.length)) {
            var var145: Null<Int>;
            var145 = i % max;
            var var147: Null<Float>;
            var147 = 0.5;
            var var149: Null<Float>;
            var149 = 0.9;
            if (var149 == null) {
                var149 = 0.0;
            }
            if (var147 == null) {
                var147 = 0.0;
            }
            if (var145 == null) {
                var145 = 0;
            }
            var parent2: h2d.Object<Dynamic> = null;
            var smooth2: Null<Bool> = null;
            var e11: HSprite;
            e11 = new HSprite(Assets.gameElements, "bodyPart", var145);
            if (parent2 != null) {
                parent2.addChild(e11);
            }
            var e11Pivot: SpritePivot;
            e11Pivot = e11.pivot;
            e11Pivot.centerFactorX = cast(var147, Float);
            e11Pivot.centerFactorY = cast(var149, Float);
            e11Pivot.usingFactor = true;
            e11Pivot.isUndefined = false;
            if (smooth2 != null) {
                e11.smooth = smooth2;
            }
            var var181: Int;
            if (i % 3 == 0) {
                var body3: en.mob.BootlegHomunculus;
                body3 = this.body;
                if (body3._infos == null) {
                    body3._infos = Data.mob.byId.get(body3.type);
                }
                var181 = cast(body3._infos.flesh2, Int);
            } else {
                var181 = this.color;
            }
            var e11Color: h3d.Vector;
            e11Color = e11.color;
            var var185: Null<Float>;
            var185 = 1.0;
            if (var185 == null) {
                var185 = 1.0;
            }
            var var194: Int;
            var194 = Std.int(cast(var185, Float) * 255.0) << 24 | var181;
            e11Color.x = (var194 >> 16 & 255) / 255.0;
            e11Color.y = (var194 >> 8 & 255) / 255.0;
            e11Color.z = (var194 & 255) / 255.0;
            e11Color.w = (var194 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e11, layer);
            this.parts[i] = e11;
        }
        var var223: Null<Int> = 0;
        var var225: Null<Float> = 0.5;
        var var227: Null<Float> = 0.5;
        if (var227 == null) {
            var227 = 0.0;
        }
        if (var225 == null) {
            var225 = 0.0;
        }
        if (var223 == null) {
            var223 = 0;
        }
        var parent3: h2d.Object<Dynamic> = null;
        var smooth3: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", var223);
        if (parent3 != null) {
            parent3.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var225, Float);
        pivot2.centerFactorY = cast(var227, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (smooth3 != null) {
            hSprite.smooth = smooth3;
        }
        this.eye = hSprite;
        var eye2: HSprite = this.eye;
        eye2.posChanged = true;
        eye2.rotation = 1.57;
        var eyeColor: h3d.Vector = this.eye.color;
        var var251: Null<Float> = 1.0;
        if (var251 == null) {
            var251 = 1.0;
        }
        var var260: Int = Std.int(cast(var251, Float) * 255.0) << 24 | 54783;
        eyeColor.x = (var260 >> 16 & 255) / 255.0;
        eyeColor.y = (var260 >> 8 & 255) / 255.0;
        eyeColor.z = (var260 & 255) / 255.0;
        eyeColor.w = (var260 >>> 24) / 255.0;
        var eye3: HSprite = this.eye;
        eye3.posChanged = true;
        eye3.x = (this.cx + this.xr) * 24.0;
        eye3.posChanged = true;
        eye3.y = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        this._level.scroller.addChildAt(this.eye, layer);
        var assetsFx2: SpriteLib = Assets.fx;
        if (assetsFx2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.pool = new ParticlePool(assetsFx2.pages[0], 100, 30);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.fxSb = new HSpriteBatch(assetsFx.pages[0], null);
        this.fxSb.hasRotationScale = true;
        this.fxSb.blendMode = h2d.BlendMode.Add;
        this._level.scroller.addChildAt(this.fxSb, layer);
        var assetsGameElements2: SpriteLib = Assets.gameElements;
        if (assetsGameElements2.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.ligamentSb = new HSpriteBatch(assetsGameElements2.pages[0], null);
        this.ligamentSb.hasRotationScale = true;
        this._level.scroller.addChildAt(this.ligamentSb, Const.DP_FOREGROUND);
        this.ligaments = ([] : Array<tool.HomunculusLigament>);
        if (this.attachedToBody) {
            var n: Int = 4;
            for (i in 0...n) {
                e = new tool.HomunculusLigament(this.ligamentSb, 8 + i, 0.8 + Math.random() * 0.19999999999999996, 8152895);
                e.offX = (2.0 + Math.random() * 7.0) * (Std.random(2) * 2 - 1);
                e.offY = (2.0 + Math.random() * 4.0) * (Std.random(2) * 2 - 1);
                e.curveDist = 70.0 + 30 * i / (n - 1) + Math.random() * 15.0;
                this.ligaments.push(e);
            }
        }
        super.initSprite(Assets.gameElements, "empty", 0.5, 1.0, layer, null, null, null);
        super.createConfLight("PlayableHomunculus");
        this.bodyScale = 0.2;
        this.onRelocate();
    }

    public override function initSpeechDeck(): Void {
    }

    public function onRelocate(): Void {
        if (this.parts == null || this.destroyed) {
            return;
        }
        var fxSb2: HSpriteBatch = this.fxSb;
        fxSb2.posChanged = true;
        fxSb2.x = this.spr.x;
        fxSb2.posChanged = true;
        fxSb2.y = this.spr.y;
        var eye2: HSprite = this.eye;
        eye2.posChanged = true;
        eye2.x = this.spr.x;
        eye2.posChanged = true;
        eye2.y = this.spr.y;
        var parts2: Array<HSprite> = cast this.parts;
        var p: HSprite = null;
        for (p_it in parts2) {
            p = p_it;
            p.posChanged = true;
            p.x = this.spr.x;
            p.posChanged = true;
            p.y = this.spr.y;
        }
        for (p in this.backParts) {
            p.posChanged = true;
            p.x = this.spr.x;
            p.posChanged = true;
            p.y = this.spr.y;
        }
    }

    public override function canBeHitBy(by: Entity): Bool {
        if (super.canBeHitBy(by)) {
            return this.attachedToBody;
        }
        return false;
    }

    public override function setPosCase(x: Int, y: Int, xr: Null<Float>, yr: Null<Float>): Void {
        super.setPosCase(x, y, xr, yr);
        this.onRelocate();
    }

    public override function setPosPixel(x: Float, y: Float): Void {
        super.setPosPixel(x, y);
        this.onRelocate();
    }

    public override function setDepth(layer: Int): Void {
        super.setDepth(layer);
        var p: HSprite = null;
        for (p_it in this.backParts) {
            p = p_it;
            this._level.scroller.addChildAt(p, layer);
        }
        for (p in this.parts) {
            this._level.scroller.addChildAt(p, layer);
        }
        this._level.scroller.addChildAt(this.fxSb, layer);
        this._level.scroller.addChildAt(this.eye, layer);
    }

    public override function setSpriteParent(body: h2d.Object<Dynamic>): Void {
        super.setSpriteParent(body);
        var p: HSprite = null;
        for (p_it in this.backParts) {
            p = p_it;
            body.addChild(p);
        }
        for (p in this.parts) {
            body.addChild(p);
        }
        body.addChild(this.fxSb);
        body.addChild(this.eye);
    }

    public override function dispose(): Void {
        super.dispose();
        this.pool.dispose();
        var fxSb2: HSpriteBatch = this.fxSb;
        if (fxSb2 != null && fxSb2.parent != null) {
            fxSb2.parent.removeChild(fxSb2);
        }
        var eye2: HSprite = this.eye;
        if (eye2 != null && eye2.parent != null) {
            eye2.parent.removeChild(eye2);
        }
        var e1: HSprite = null;
        for (e1_it in this.parts) {
            e1 = e1_it;
            if (e1 != null && e1.parent != null) {
                e1.parent.removeChild(e1);
            }
        }
        this.parts = null;
        for (e1 in this.backParts) {
            if (e1 != null && e1.parent != null) {
                e1.parent.removeChild(e1);
            }
        }
        this.backParts = null;
        for (e in this.ligaments) {
            e.dispose();
        }
        var ligamentSb2: HSpriteBatch = this.ligamentSb;
        if (ligamentSb2 != null && ligamentSb2.parent != null) {
            ligamentSb2.parent.removeChild(ligamentSb2);
        }
        this.ligamentSb = null;
    }

    public override function onDie(): Void {
        super.onDie();
        this._level.fx.headDotsExplosion((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 16208154);
        if (this.body != null) {
            this._level.fx.dirtExplosion(this.body.get_headX(), this.body.get_headY(), 24.0, this.color, 4026967);
        }
    }

    public function dash(dir: Int): Void {
        var var2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != var2) {
            this.onDirChange(var2);
        }
        this.dir = var2;
        this.collisionMode = CollisionMode.Normal;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1170210816, 0.2 * this.cd.baseFps, false);
    }

    public function comeBack(): Void {
        if (this.life <= 0 || this.destroyed || this.cd.fastCheck.exists(1166016512)) {
            return;
        }
        this.body.throwHead.startCooldown(null);
        this.collisionMode = CollisionMode.None;
        super.cancelVelocities();
        var body2: en.mob.BootlegHomunculus = this.body;
        var var25: Int = (body2 == null ? this.dir : ((body2.cx + body2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.comeBackDir = var25;
        this.victim = null;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1166016512, 99999.0 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._unsetK(1170210816);
        var body3: en.mob.BootlegHomunculus = this.body;
        var a: Float = (body3 == null ? 0.0 : Math.atan2(body3.get_headY() - 4.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), body3.get_headX() - (this.cx + this.xr) * 24.0));
        super.bump(-Math.cos(a) * 0.5, -Math.sin(a) * 0.5, null);
        var cd4: tool.Cooldown = this.cd;
        cd4._setF(1172307968, 0.3 * this.cd.baseFps, false);
    }

    public function isAttachedToVictim(): Bool {
        if (this.victim != null) {
            var victim2: Entity = this.victim;
            if (victim2.life > 0) {
                return !victim2.destroyed;
            }
            return false;
        }
        return false;
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        if (this.cd.fastCheck.exists(801112064)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(801112064);
        }
        if (this.hasMoveSounds) {
            var audioTmp1 = this._level.lAudio;
            var loaderTmp1 = hxd.Res.get_loader();
            audioTmp1.playEvent((cast loaderTmp1.loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound) : hxd.res.Sound), 0.25, null, null);
            var audioTmp2 = this._level.lAudio;
            var loaderTmp2 = hxd.Res.get_loader();
            audioTmp2.playEvent((cast loaderTmp2.loadCache("sfx/enm/intro_slime_land.wav", hxd.res.Sound) : hxd.res.Sound), 0.33, null, null);
        }
        if (floors >= 1.0) {
            var cd3: tool.Cooldown = this.cd;
            cd3._setF(255852544, 0.15 * this.cd.baseFps, false);
            this._level.viewport.shakeS(0.3, 0.5, 0.4);
            this._level.fx.homunculusLand((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.color);
            this._level.fx.landDirt((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0);
        } else {
            if (floors >= 0.5) {
                this._level.viewport.shakeS(0.3, 0.5, 0.15);
                this._level.fx.homunculusLand((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, this.color);
                this._level.fx.landSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0, null);
            }
        }
    }

    public override function canCrawlThrought(x: Int, y: Int): Bool {
        var var3: LevelMap = (this._level == null ? null : this._level.map);
        var var17: Int;
        if (x >= 0 && x < var3.wid && y >= 0 && y < var3.hei) {
            var17 = var3.collisions[x + y * var3.wid];
        } else {
            return false;
        }
        return var17 & 64 != 0;
    }

    public override function postUpdate(): Void {
        if(this.isAttachedToVictim()){
            var headX: Float = this.victim.get_headX();
            var victim3: Entity = this.victim;
            var xx=(headX + (victim3.cx+victim3.xr)*24.0)*0.5;var headY=this.victim.get_headY();var victim4=this.victim;this.setPosPixel(xx,(headY+((victim4.cy+victim4.yr)*24.-victim4.hei*0.5))*0.5);
        }
        super.postUpdate();
        if (this.wallClimbing) {
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.x += 5 * this.dir;
        }
        {    var eye2: HSprite = this.eye;
            var deltax=eye2.x+(this.spr.x + this.dir * (this.dx + this.bdx != 0.0 ? 6 : 3) + Math.cos(pr.Game.ME.ftime * 0.052) * 2.0-this.eye.x)*0.6;
            eye2.posChanged = true;
            eye2.x=deltax;}
        {    var eye3: HSprite = this.eye;
            var deltay=eye3.y+(this.spr.y - 9.0*this.bodyScale + Math.sin(pr.Game.ME.ftime * 0.07)-this.eye.y)*0.8;
            eye3.posChanged = true;
            eye3.y=deltay;}
        {    var eye4: HSprite = this.eye;
            var eyeX: Float = Std.int(this.eye.x);
            eye4.posChanged = true;
            eye4.x = eyeX;}
        {    var eye5: HSprite = this.eye;
            var eyeY: Float = Std.int(this.eye.y);
            eye5.posChanged = true;
            eye5.y = eyeY;}
        this.eye.set_visible(this.visible);
        var fxSb2: HSpriteBatch = this.fxSb;
        fxSb2.posChanged = true;
        fxSb2.x = this.eye.x;
        fxSb2.posChanged = true;
        fxSb2.y = this.eye.y;
        this.fxSb.set_visible(this.visible);
        if (this.wallClimbing) {
            var eye6: HSprite = this.eye;
            eye6.posChanged = true;
            eye6.x += 5 * -this.dir;
        }
        if(!this.onHead){    var var30: Bool;
            if (this.visible) {
                var30 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var30 = false;
            }
            var var11: Float;
            var var256: Bool;
            if (var30 && this.dx + this.bdx != 0.0) {
                var256=!this.cd._hasSetF(1904214016,0.05*this.cd.baseFps,false);
            } else {
                var256 = false;
            }
            var var44: Float;
            var var45: Float;
            var var47: Float;
            var var49: Float;
            var var51: Float;
            var var50: Float;
            var var53: Float;
            var var54: Float;
            if (var256) {
                var fx2: Fx = this._level.fx;
                var baseColor=this.color;var cr=baseColor>>16&255;var cg=baseColor>>8&255;var cb=baseColor&255;var var303=cr/255.;var var306=cg/255.;var var309=cb/255.;
                var var310: Float;
                if (var306 >= var303 && var309 >= var303) {
                    var310 = var303;
                } else {
                    if (var309 >= var306) {
                        var310 = var306;
                    } else {
                        var310 = var309;
                    }
                }
                var var47:Float;        if (var303 >= var306 && var303 >= var309) {
                    var47 = var303;
                } else {
                    if (var306 >= var309) {
                        var47 = var306;
                    } else {
                        var47 = var309;
                    }
                }
                var var48: Float = var47 - var310;
                var var49: Float = 0.0;
                var var50=0.0; var value=0.0;
                if (var48 != 0.0) {
                    var50 = var48 / var47;
                    var var316: Float = ((var47 - var303) / 6.0 + var48 / 2.0) / var48;
                    var var322: Float = ((var47 - var306) / 6.0 + var48 / 2.0) / var48;
                    var var328: Float = ((var47 - var309) / 6.0 + var48 / 2.0) / var48;
                    if (var303 == var47) {
                        var49 = var328 - var322;
                    } else {
                        if (var306 == var47) {
                            var49 = 0.3333333333333333 + var316 - var328;
                        } else {
                            if (var309 == var47) {
                                var49 = 0.6666666666666666 + var322 - var316;
                            }
                        }
                    }
                    if (var49 < 0.0) {
                        var49 += 1.0;
                    }
                    if (var49 > 1.0) {
                        var49 -= 1.0;
                    }
                }
                value=0.4;
                var red=0; var green=0; var blue=0;
                var fr=0.0; var fg=0.0; var fb=0.0;
                if(var50==0.0) {
                    var n = Math.round(value*255.);
                    blue=n; green=n; red=n;
                } else {
                    var d=var49*6.;
                    var n=Math.floor(d);
                    var p=value*(1.0-var50);
                    var q=value*(1.0-var50*(d-n));
                    var t=value*(1.0-var50*(1.0-(d-n)));
                    if(n==0||n==6){fr=value;fg=t;fb=p;}
                    else if(n==1){fr=q;fg=value;fb=p;}
                    else if(n==2){fr=p;fg=value;fb=t;}
                    else if(n==3){fr=p;fg=q;fb=value;}
                    else if(n==4){fr=t;fg=p;fb=value;}
                    else {fr=value;fg=p;fb=q;}
                    red=Math.round(fr*255.);
                    green=Math.round(fg*255.);
                    blue=Math.round(fb*255.);
                }
                fx2.homunculusWalk(this,red<<16|green<<8|blue);
            }
            var var357: Bool;
            if (this.hasMoveSounds) {
                var357 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var357 = false;
            }
            var var62: Bool;
            if (var357) {
                var var359: Float = this.dx + this.bdx;
                var62 = (var359 < 0.0 ? -var359 : var359) >= 0.05;
            } else {
                var62 = false;
            }
            var var387: Bool;
            if (var62) {
                var387=!this.cd._hasSetF(1906311168,0.5*this.cd.baseFps,false);
            } else {
                var387 = false;
            }
            var var56: Float;
            if (var387) {
                var fx3: Fx = this._level.fx;
                var baseColor=this.color;var cr=baseColor>>16&255;var cg=baseColor>>8&255;var cb=baseColor&255;var var303=cr/255.;var var306=cg/255.;var var309=cb/255.;
                var var310: Float;
                if (var306 >= var303 && var309 >= var303) {
                    var310 = var303;
                } else {
                    if (var309 >= var306) {
                        var310 = var306;
                    } else {
                        var310 = var309;
                    }
                }
                var var47:Float;        if (var303 >= var306 && var303 >= var309) {
                    var47 = var303;
                } else {
                    if (var306 >= var309) {
                        var47 = var306;
                    } else {
                        var47 = var309;
                    }
                }
                var var48: Float = var47 - var310;
                var var49: Float = 0.0;
                var var50=0.0; var value=0.0;
                if (var48 != 0.0) {
                    var50 = var48 / var47;
                    var var316: Float = ((var47 - var303) / 6.0 + var48 / 2.0) / var48;
                    var var322: Float = ((var47 - var306) / 6.0 + var48 / 2.0) / var48;
                    var var328: Float = ((var47 - var309) / 6.0 + var48 / 2.0) / var48;
                    if (var303 == var47) {
                        var49 = var328 - var322;
                    } else {
                        if (var306 == var47) {
                            var49 = 0.3333333333333333 + var316 - var328;
                        } else {
                            if (var309 == var47) {
                                var49 = 0.6666666666666666 + var322 - var316;
                            }
                        }
                    }
                    if (var49 < 0.0) {
                        var49 += 1.0;
                    }
                    if (var49 > 1.0) {
                        var49 -= 1.0;
                    }
                }
                value=0.4;
                var red=0; var green=0; var blue=0;
                var fr=0.0; var fg=0.0; var fb=0.0;
                if(var50==0.0) {
                    var n = Math.round(value*255.);
                    blue=n; green=n; red=n;
                } else {
                    var d=var49*6.;
                    var n=Math.floor(d);
                    var p=value*(1.0-var50);
                    var q=value*(1.0-var50*(d-n));
                    var t=value*(1.0-var50*(1.0-(d-n)));
                    if(n==0||n==6){fr=value;fg=t;fb=p;}
                    else if(n==1){fr=q;fg=value;fb=p;}
                    else if(n==2){fr=p;fg=value;fb=t;}
                    else if(n==3){fr=p;fg=q;fb=value;}
                    else if(n==4){fr=t;fg=p;fb=value;}
                    else {fr=value;fg=p;fb=q;}
                    red=Math.round(fr*255.);
                    green=Math.round(fg*255.);
                    blue=Math.round(fb*255.);
                }
                fx3.homunculusWalk(this,red<<16|green<<8|blue);
                var lAudio2: LevelAudio = this._level.lAudio;
                var var73: hxd.res.Sound = (this.moveSoundToggle ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound); }) : hxd.res.Sound) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/intro_slime_move2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                lAudio2.playEvent(var73, 0.5, null, null);
                var moveSoundToggle2: Bool = this.moveSoundToggle;
                this.moveSoundToggle = !moveSoundToggle2;
            }
            if (this.visible && !this.cd._hasSetF(377487360, 0.03*this.cd.baseFps, false)) {
                this._level.fx.tailLine(this, 16208154, 0.5, 1.0, 0.6);
                var var484: Float = this.dx + this.bdx;
                var var487:Bool; if(!((var484<0.?-var484:var484)>=0.07)){var v=this.dy+this.bdy;var487=(v<0.?-v:v)>=0.07;}else var487=true;if(var487){this._level.fx.tailHomunculus(this,this.color,this.wallClimbing?(this.dir*5:Float):cast 0,cast 0);
                }
            }
            var var564: Bool;
            if (this.visible && this.hasMoveSounds) {
                var564 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                var564 = false;
            }
            var var78: Bool;
            if (var564) {
                var var567: Float = this.dx + this.bdx;
                var78 = (var567 < 0.0 ? -var567 : var567) >= 0.05;
            } else {
                var78 = false;
            }
            if (var78 && !this.cd.fastCheck.exists(1908408320)) {
                this.cd._setF(1908408320, 99999.0*this.cd.baseFps, false);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                var e11: Event = audioRecv.playEvent((cast loader.loadCache("sfx/enm/intro_slime_move_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null);
                e11.holdWhile(function(): Bool {
                    var headY: LevelMap;
                    var var30: Int;
                    var var12: LevelMap;
                    var var56: LevelMap;
                    var lAudio2: Int;
                    var var6: Bool;
                    if (this.life > 0 && !this.destroyed) {
                        var var21: LevelMap;
                        var var21: Float = this.dx + this.bdx;
                        var6 = (var21 < 0.0 ? -var21 : var21) >= 0.05;
                    } else {
                        var6 = false;
                    }
                    if(var6)return this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));return false;
                }, true, (null : Null<(hxd.snd.Channel) -> Void>));
            }
            var var83: Bool;
            if (this.cd.fastCheck.exists(1908408320)) {
                var var610: Float = this.dx + this.bdx;
                var83 = (var610 < 0.0 ? -var610 : var610) < 0.05;
            } else {
                var83 = false;
            }
            if (var83) {
                var cd6: tool.Cooldown = this.cd;
                cd6._unsetK(1908408320);
            }
            if (this.wallClimbing) {
                this.rotation+=(this.dy+this.bdy)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.)*super.get_tmod();
            } else {
                this.rotation+=((this.dx+this.bdx)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?1.:0.5)+(this.dy+this.bdy)*0.4)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?1.:0.5)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.)*super.get_tmod();
            }}
        var pcx=0;var pcy=0;    for (i in 0...this.parts.length) {
            var a=this.rotation+6.28*i/this.parts.length;var var1077:Bool;if(this.collisionMode!=CollisionMode.None){var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));var1077=!ground;}else var1077=false;var fallStretch=var1077&&this.bodyScale>=0.9;
            var e1: HSprite = this.parts[i];
            e1.set_visible(this.visible);
            var spr4: HSprite = this.spr;
            var sprX: Float = spr4.x;
            var var1088: Float = Math.cos(a);
            var var1091: Float = var1088 * (!fallStretch ? 5 : 3);
            var bodyScale2: Float = this.bodyScale;
            var tx: Float = sprX + var1091 * bodyScale2;
            var spr5: HSprite = this.spr;
            var sprY: Float = spr5.y;
            var var1096: Float = Math.sin(a);
            var var1099: Float = var1096 * (!fallStretch ? 8 : 12);
            var bodyScale3: Float = this.bodyScale;
            var ty: Float = sprY + var1099 * bodyScale3;
            pcx=Std.int(tx/24.);
            pcy=Std.int(ty/24.);
            {
                var map=this._level==null?null:this._level.map;
                var check:Bool;
                if(map.hasColl(pcx,pcy)){
                    var lm=this._level==null?null:this._level.map;
                    var flagged=pcx>=0&&pcx<lm.wid&&pcy>=0&&pcy<lm.hei&&lm.collisions[pcx+pcy*lm.wid]&64!=0;
                    check=!flagged;
                }else check=false;
                var pass:Bool;
                if(check){
                    var lm=this._level==null?null:this._level.map;
                    var down=if(pcx>=0&&pcx<lm.wid&&pcy>=0&&pcy<lm.hei){
                        if(lm.collisions[pcx+pcy*lm.wid]&8!=0){
                            var by=pcy+1;if(lm.hasColl(pcx,by)){
                                var ay=pcy-1;pcx>=0&&pcx<lm.wid&&ay>=0&&ay<lm.hei&&lm.collisions[pcx+ay*lm.wid]&512!=0;
                            }else true;
                        }else false;
                    }else false;
                    pass=!down;
                }else pass=false;
                if(pass)ty=Std.int(ty/24.)*24;}
            e1.posChanged = true;
            var e1X: Float = e1.x;
            var e1X2: Float = e1.x;
            var var1216: Float = tx - e1X;
            e1.x = e1X + var1216 * 0.75;
            e1.posChanged = true;
            var e1Y: Float = e1.y;
            var e1Y2: Float = e1.y;
            var var1223: Float = ty - e1Y;
            e1.y = e1Y + var1223 * 0.75;
            var bodyScale4: Float = this.bodyScale;
            var scaleFactor=bodyScale4 * (1.0 + 0.3 * Math.cos(pr.Game.ME.ftime * 0.031 + i * 0.9));
            e1.posChanged = true;
            e1.scaleX=scaleFactor;
            var bodyScale5: Float = this.bodyScale;
            var sc=1.0+0.3*Math.sin(pr.Game.ME.ftime * 0.042 + i * 1.2);
            e1.posChanged = true;
            e1.scaleY=bodyScale5*(sc+(!fallStretch?0.:0.2));
            var e2: HSprite = this.backParts[i];
            e2.set_visible(this.visible);
            var spr3: HSprite = this.spr;
            var sprX2: Float = spr3.x;
            var dir2: Int = this.dir;
            var var1270: Float = sprX2 + -dir2;
            var var1271: Float = Math.cos(a);
            var var1274: Float = var1271 * (!fallStretch ? 6 : 4);
            var bodyScale6: Float = this.bodyScale;
            var tx1: Float = var1270 + var1274 * bodyScale6;
            var spr6: HSprite = this.spr;
            var sprY2: Float = spr6.y;
            var var1279: Float = Math.sin(a);
            var var1282: Float = var1279 * (!fallStretch ? 9 : 13);
            var bodyScale7: Float = this.bodyScale;
            var ty1: Float = sprY2 + var1282 * bodyScale7;
            pcx = Std.int(tx1 / 24.0);
            pcy = Std.int(ty1 / 24.0);
            {
                var map=this._level==null?null:this._level.map;
                var check:Bool;
                if(map.hasColl(pcx,pcy)){
                    var lm=this._level==null?null:this._level.map;
                    var flagged=pcx>=0&&pcx<lm.wid&&pcy>=0&&pcy<lm.hei&&lm.collisions[pcx+pcy*lm.wid]&64!=0;
                    check=!flagged;
                }else check=false;
                var pass:Bool;
                if(check){
                    var lm=this._level==null?null:this._level.map;
                    var down=if(pcx>=0&&pcx<lm.wid&&pcy>=0&&pcy<lm.hei){
                        if(lm.collisions[pcx+pcy*lm.wid]&8!=0){
                            var by=pcy+1;if(lm.hasColl(pcx,by)){
                                var ay=pcy-1;pcx>=0&&pcx<lm.wid&&ay>=0&&ay<lm.hei&&lm.collisions[pcx+ay*lm.wid]&512!=0;
                            }else true;
                        }else false;
                    }else false;
                    pass=!down;
                }else pass=false;
                if(pass)ty1=Std.int(ty1/24.)*24;}
            e2.posChanged = true;
            var e2X: Float = e2.x;
            var e2X2: Float = e2.x;
            var var1398: Float = tx1 - e2X;
            e2.x = e2X + var1398 * 0.75;
            e2.posChanged = true;
            var e2Y: Float = e2.y;
            var e2Y2: Float = e2.y;
            var var1405: Float = ty1 - e2Y;
            e2.y = e2Y + var1405 * 0.75;
            var bodyScale8: Float = this.bodyScale;
            var scaleFactor=bodyScale8 * (1.0 + 0.3 * Math.cos(pr.Game.ME.ftime * 0.031 + i * 1.7));
            e2.posChanged = true;
            e2.scaleX=scaleFactor;
            var bodyScale9: Float = this.bodyScale;
            var sc=1.0+0.3*Math.sin(pr.Game.ME.ftime * 0.042 + i * 0.7);
            e2.posChanged = true;
            e2.scaleY=bodyScale9*(sc+(!fallStretch?0.:0.2));
        }
        if (this.eye.visible && !this.cd._hasSetF(1910505472, 0.02*this.cd.baseFps, false)) {
            var assetsFxTile: tool.FxTileCache = Assets.fxTile;
            var p: HParticle = this.pool.alloc(this.fxSb, assetsFxTile._fxDotWhite[Std.random(assetsFxTile._fxDotWhite.length)], Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, (null : { var __alloc: Int; }), null);
            var body2: en.mob.BootlegHomunculus = this.body;
            if (body2._infos == null) {
                body2._infos = Data.mob.byId.get(body2.type);
            }
            var propsColor: Int = cast(body2._infos.props.color, Int);
            var rtChannelWeight1279: Float = 1.0;
            var var1412: Float = (((16777215 : UInt) >>> 16) : UInt);
            var var1418: Float = var1412 + (((propsColor >>> 16) : UInt) - var1412) * rtChannelWeight1279;
            p.r = Std.int((var1418 > 0.0 ? var1418 + 0.5 : (var1418 < 0.0 ? var1418 - 0.5 : 0.0))) / 255.0;
            var var1433: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var var1441: Float = var1433 + (((propsColor >>> 8 & 255) : UInt) - var1433) * rtChannelWeight1279;
            p.g = Std.int((var1441 > 0.0 ? var1441 + 0.5 : (var1441 < 0.0 ? var1441 - 0.5 : 0.0))) / 255.0;
            var var1454: Float = (((16777215 : UInt) & 255) : UInt);
            var var1460: Float = var1454 + (((propsColor & 255) : UInt) - var1454) * rtChannelWeight1279;
            p.b = Std.int((var1460 > 0.0 ? var1460 + 0.5 : (var1460 < 0.0 ? var1460 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            p.scaleX=p.scaleY=1.+Math.random();
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            p.rotation = Math.random() * 6.28;
            p.scaleMul = 0.97;
            p.set_lifeS(0.2 + Math.random() * 0.3);
            var assetsFxTile2: tool.FxTileCache = Assets.fxTile;
            p = this.pool.alloc(this.fxSb, assetsFxTile2._fxDotWhite[Std.random(assetsFxTile2._fxDotWhite.length)], Math.random() * 2.0 * (Std.random(2) * 2 - 1), Math.random() * 1.6 * (Std.random(2) * 2 - 1) + 3.0, (null : { var __alloc: Int; }), null);
            var body4: en.mob.BootlegHomunculus = this.body;
            if (body4._infos == null) {
                body4._infos = Data.mob.byId.get(body4.type);
            }
            var propsColor2: Int = cast(body4._infos.props.color, Int);
            var rtChannelWeight1304: Float = 1.0;
            var var1565: Float = (((16777215 : UInt) >>> 16) : UInt);
            var var1571: Float = var1565 + (((propsColor2 >>> 16) : UInt) - var1565) * rtChannelWeight1304;
            p.r = Std.int((var1571 > 0.0 ? var1571 + 0.5 : (var1571 < 0.0 ? var1571 - 0.5 : 0.0))) / 255.0;
            var var1586: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var var1594: Float = var1586 + (((propsColor2 >>> 8 & 255) : UInt) - var1586) * rtChannelWeight1304;
            p.g = Std.int((var1594 > 0.0 ? var1594 + 0.5 : (var1594 < 0.0 ? var1594 - 0.5 : 0.0))) / 255.0;
            var var1607: Float = (((16777215 : UInt) & 255) : UInt);
            var var1613: Float = var1607 + (((propsColor2 & 255) : UInt) - var1607) * rtChannelWeight1304;
            p.b = Std.int((var1613 > 0.0 ? var1613 + 0.5 : (var1613 < 0.0 ? var1613 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            p.scaleX=p.scaleY=1.+Math.random();
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            p.rotation = Math.random() * 6.28;
            p.scaleMul = 0.97;
            p.set_lifeS(0.2 + Math.random() * 0.3);
        }
        this.pool.update(super.get_tmod() * 0.5, null);
        var body5: en.mob.BootlegHomunculus = this.body;
        if (body5.life <= 0 || body5.destroyed) {
            return;
        }
        if (this.attachedToBody) {
            for (e in this.ligaments) {
                var var1678: Bool = this.visible && !this.onHead;
                e.visible = var1678;
                for (var114 in (cast e.parts : Array<HSpriteBE>)) {
                    var114.visible = var1678;
                }
                if (!this.onHead) {
                    var var1688: Float;
                    if (this.spr != null) {
                        var1688 = this.spr.x;
                    } else {
                        var cx10: Int = this.cx;
                        var cx11: Float = cx10;
                        var xr2: Float = this.xr;
                        var1688 = (cx11 + xr2) * 24.0;
                    }
                    var var1696: Float;
                    if (this.spr != null) {
                        var1696 = this.spr.y;
                    } else {
                        var cy3: Int = this.cy;
                        var cy4: Float = cy3;
                        var yr6: Float = this.yr;
                        var1696 = (cy4 + yr6) * 24.0;
                    }
                    var hei4: Float = this.hei;
                    var var1705: Float = var1696 - hei4 * 0.5;
                    var body3: en.mob.BootlegHomunculus = this.body;
                    var headX2: Float = body3.get_headX();
                    var body6: en.mob.BootlegHomunculus = this.body;
                    var headY2: Float = body6.get_headY();
                    var cd8: tool.Cooldown = this.cd;
                    var exists2: Bool = cd8.fastCheck.exists(1166016512);
                    var var1714: Float;
                    if (exists2) {
                        var1714 = 1.0;
                    } else {
                        var body7: en.mob.BootlegHomunculus = this.body;
                        var var1717: Float;
                        if (body7 == null) {
                            var1717 = 99999.0;
                        } else {
                            var var1719: Float;
                            if (body7 == null) {
                                var1719 = 99999.0;
                            } else {
                                var cx12: Int = this.cx;
                                var cx13: Float = cx12;
                                var xr3: Float = this.xr;
                                var var1724: Float = cx13 + xr3;
                                var cx14: Int = body7.cx;
                                var cx15: Float = cx14;
                                var xr4: Float = body7.xr;
                                var var1729: Float = var1724 - (cx15 + xr4);
                                var cy5: Int = this.cy;
                                var cy6: Float = cy5;
                                var yr7: Float = this.yr;
                                var var1733: Float = cy6 + yr7;
                                var hei2: Float = this.hei;
                                var var1735: Float = var1733 - 0.020833333333333332 * hei2;
                                var cy7: Int = body7.cy;
                                var cy8: Float = cy7;
                                var yr8: Float = body7.yr;
                                var var1739: Float = cy8 + yr8;
                                var hei3: Float = body7.hei;
                                var var1741: Float = var1739 - 0.020833333333333332 * hei3;
                                var1719 = var1729 * var1729 + (var1735 - var1741) * (var1735 - var1741);
                            }
                            var1717 = Math.sqrt(var1719);
                        }
                        var skillInf2: { var allowInAir: Bool; var allowSameSkillNearby: Bool; var breachResistance: Float; var charge: Float; @:optional var chargeAnim: String; @:optional var chargeAnimSpd: Null<Float>; var coolDown: Float; var disableAnnounceFx: Bool; @:optional var execAnim: String; @:optional var execAnimSpd: Null<Float>; @:optional var fxId: String; var hitFrame: Int; @:optional var id: String; var ignoreGlobalCD: Bool; var lockAiAfter: Float; var manual: Bool; @:optional var power: Dynamic; @:optional var props: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; }; var radius: Float; @:optional var sfxCharge: String; @:optional var sfxHit: String; @:optional var sfxRelease: String; };
                        skillInf2 = this.skillInf;
                        var skillInfProps: { @:optional var ang: Null<Float>; @:optional var bump: Null<Float>; @:optional var canCancelOtherSkills: Null<Bool>; @:optional var canTriggerThroughWall: Null<Bool>; @:optional var chance: Null<Float>; @:optional var count: Null<Int>; @:optional var delay: Null<Float>; @:optional var distance: Null<Float>; @:optional var dps: Null<Int>; @:optional var duration: Null<Float>; @:optional var duration2: Null<Float>; @:optional var effectCD: Null<Float>; @:optional var frict: Null<Float>; @:optional var height: Null<Float>; @:optional var life: Null<Float>; @:optional var lock: Null<Float>; @:optional var max: Null<Int>; @:optional var mob: String; @:optional var move: Null<Float>; @:optional var power2: Dynamic; @:optional var range: Null<Int>; @:optional var speed: Null<Float>; @:optional var stayDuration: Null<Float>; @:optional var stunTime: Null<Float>; @:optional var tick: Null<Float>; @:optional var triggerDelay: Null<Float>; @:optional var triggerDelay2: Null<Float>; @:optional var triggerDistance: Null<Float>; @:optional var width: Null<Float>; @:optional var x: Null<Float>; @:optional var y: Null<Float>; };
                        skillInfProps = this.skillInf.props;
                        var range2: Null<Int> = skillInfProps.range;
                        var var1750: Float = var1717 / cast(range2, Int);
                        var1714 = (var1750 < 0.0 ? 0.0 : (var1750 > 1.0 ? 1.0 : var1750));
                    }
                    e.render(var1688, var1705, headX2, headY2, var1714);
                }
            }
        }
    }

    public override function onTouchWall(wDir: Int): Void {
        super.onTouchWall(wDir);
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1912602624, 99999.0 * this.cd.baseFps, false);
    }

    public override function onTouchGround(): Void {
        super.onTouchGround();
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1912602624, 99999.0 * this.cd.baseFps, false);
    }

    public override function fixedUpdate(): Void {
        if (this.cd.fastCheck.exists(1170210816)) {
            this.bdx = this.dir * 0.95;
        }
        if (!this._level.game.hasCinematic()) {
            this.hasGravity = this.victim == null && !this.cd.fastCheck.exists(1170210816) && !this.wallClimbing && !this.cd.fastCheck.exists(1166016512);
        }
        if (this.cd.fastCheck.exists(1166016512)) {
            var body2: en.mob.BootlegHomunculus = this.body;
            var a1: Float = (body2 == null ? 0.0 : Math.atan2(body2.get_headY() - 4.0 - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), body2.get_headX() - (this.cx + this.xr) * 24.0));
            this.dx += Math.cos(a1) * 0.45;
            this.dy += Math.sin(a1) * 0.45;
            var var144: Float = Math.atan2(this.dy, this.dx);
            var var145: Float = a1;
            while (var145 < -3.141592653589793) {
                var145 += 6.283185307179586;
            }
            while (var145 > 3.141592653589793) {
                var145 -= 6.283185307179586;
            }
            var var151: Float = var144;
            while (var151 < -3.141592653589793) {
                var151 += 6.283185307179586;
            }
            while (var151 > 3.141592653589793) {
                var151 -= 6.283185307179586;
            }
            var var157: Float = var145 - var151;
            while (var157 < -3.141592653589793) {
                var157 += 6.283185307179586;
            }
            while (var157 > 3.141592653589793) {
                var157 -= 6.283185307179586;
            }
            this.frict = ((var157 < 0.0 ? -var157 : var157) >= 0.8 ? 0.5 : 0.8);
        }
        super.fixedUpdate();
        var var170: Bool;
        if (this.body != null) {
            var body4: en.mob.BootlegHomunculus = this.body;
            var170 = !(body4.life > 0 && !body4.destroyed);
        } else {
            var170 = true;
        }
        if (var170) {
            super.kill();
            return;
        }
        var var25: Bool;
        if (this.cd.fastCheck.exists(1166016512)) {
            var var180: Float = (this.cx + this.xr) * 24.0;
            var var190: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var headX: Float = this.body.get_headX();
            var headY: Float = this.body.get_headY();
            var25 = Math.sqrt((var180 - headX) * (var180 - headX) + (var190 - headY) * (var190 - headY)) <= 36.0;
        } else {
            var25 = false;
        }
        if (var25 && !this.cd.fastCheck.exists(1172307968)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1166016512);
            this.onReattach();
        }
        var atk: tool.atk.AttackData;
        if (!this.onHead && this.victim == null && !this.cd.fastCheck.exists(1914699776) && (!this.cd.fastCheck.exists(1912602624) || this.cd.fastCheck.exists(1166016512))) {
            var body5: en.mob.BootlegHomunculus = this.body;
            var var32: tool.Team.TeamIterator;
            if (body5._team == null) {
                var32 = null;
            } else {
                var var231: tool.Team;
                var231 = body5._team;
                var32 = var231.opponentsIterator.reset(var231);
            }
            var dh: tool.DecisionHelper<Entity> = new tool.DecisionHelper((cast var32.toArray() : Array<Entity>));
            for (var35 in 0...(dh.elementsCount)) {
                var dhAll: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                dhAll = cast dh.all;
                var var883: Bool;
                if (!dh.all[var35].out) {
                    var dhAll2: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll2 = cast dh.all;
                    var var241: tool.DecisionHelper.DecisionElement<Entity>;
                    var241 = dh.all[var35];
                    var item2: Entity;
                    item2 = var241.item;
                    var item3: Entity;
                    item3 = var241.item;
                    var var40: Bool;
                    if (item3.life > 0 && !item3.destroyed && item3.canBeHitBy(this)) {
                        var var250: Float;
                        if (item3 == null) {
                            var250 = 99999.0;
                        } else {
                            var var252: Float;
                            if (item3 == null) {
                                var252 = 99999.0;
                            } else {
                                var cx2: Int;
                                cx2 = (this : WeakHomunculusHead).cx;
                                var cx3: Float;
                                cx3 = (this : WeakHomunculusHead).cx;
                                var xr2: Float;
                                xr2 = (this : WeakHomunculusHead).xr;
                                var var257: Float;
                                var257 = cx3 + (this : WeakHomunculusHead).xr;
                                var cx4: Int;
                                cx4 = item3.cx;
                                var cx5: Float;
                                cx5 = item3.cx;
                                var xr3: Float;
                                xr3 = item3.xr;
                                var var262: Float;
                                var262 = var257 - (cx5 + item3.xr);
                                var cy2: Int;
                                cy2 = (this : WeakHomunculusHead).cy;
                                var cy3: Float;
                                cy3 = (this : WeakHomunculusHead).cy;
                                var yr2: Float;
                                yr2 = (this : WeakHomunculusHead).yr;
                                var var266: Float;
                                var266 = cy3 + (this : WeakHomunculusHead).yr;
                                var hei2: Float;
                                hei2 = (this : WeakHomunculusHead).hei;
                                var var269: Float;
                                var269 = var266 - 0.020833333333333332 * (this : WeakHomunculusHead).hei;
                                var cy4: Int;
                                cy4 = item3.cy;
                                var cy5: Float;
                                cy5 = item3.cy;
                                var yr3: Float;
                                yr3 = item3.yr;
                                var var273: Float;
                                var273 = cy5 + item3.yr;
                                var hei3: Float;
                                hei3 = item3.hei;
                                var var276: Float;
                                var276 = var273 - 0.020833333333333332 * item3.hei;
                                var252 = var262 * var262 + (var269 - var276) * (var269 - var276);
                            }
                            var250 = Math.sqrt(var252);
                        }
                        var40 = var250 > 4.0;
                    } else {
                        var40 = true;
                    }
                    if (!var40 && (this : WeakHomunculusHead).isOpponent(item3) && item3.canBeHitBy(this)) {
                        var is2: Bool;
                        var var314: Bool;
                        var tr0_var9: level.LevelMap;
                        var tr0_var129: level.LevelMap;
                        var tr0_var16: level.LevelMap;
                        var tr0_var215: level.LevelMap;
                        var tr0_var41: level.LevelTypes.SpotFlags;
                        var tr0_var231: level.LevelMap;
                        var tr0_var35: level.LevelMap;
                        var tr0_var322: level.LevelMap;
                        var tr0_var332: level.LevelTypes.SpotFlags;
                        var tr0_var354: Int;
                        var tr0_var364: level.LevelMap;
                        var tr0_var397: level.LevelMap;
                        var tr0_var451: level.LevelMap;
                        var tr0_var461: level.LevelTypes.SpotFlags;
                        var tr0_var480: level.LevelMap;
                        var tr0_var516: level.LevelMap;
                        var tr0_var573: level.LevelMap;
                        var tr0_var584: level.LevelTypes.SpotFlags;
                        var tr0_var615: Int;
                        var tr0_rtFlag0:Bool = false;
                        var tr0_rtLimit0:Null<Int> = null;
                        var tr0_rtOwner0:Entity = this;
                        var tr0_var13: Bool;
                        if (Std.is(item3, en.inter.Door) || Std.is(item3, en.active.EtheralDoorSocle)) {
                            if ((this : WeakHomunculusHead)._level == null) {
                                tr0_var9 = null;
                            } else {
                                tr0_var9 = (this : WeakHomunculusHead)._level.map;
                            }
                            var tr0_eCx: Int = item3.cx;
                            var tr0_eCy: Int = item3.cy;
                            tr0_var13 = tr0_var9.hasColl(tr0_eCx, tr0_eCy);
                        } else {
                            tr0_var13 = false;
                        }
                        if (tr0_var13) {
                            var314 = (this : WeakHomunculusHead).sightCheckCase(item3.cx - 1, item3.cy, (null : Null<Int>)) || (this : WeakHomunculusHead).sightCheckCase(item3.cx + 1, item3.cy, (null : Null<Int>));
                        } else {
                            var tr0_var95: Int = Std.int(((this : WeakHomunculusHead).cx + (this : WeakHomunculusHead).xr) * 24.0 / 24.0);
                            var tr0_var106: Int = Std.int((((this : WeakHomunculusHead).cy + (this : WeakHomunculusHead).yr) * 24.0 - (this : WeakHomunculusHead).hei * 0.5) / 24.0);
                            var tr0_var115: Int = Std.int((item3.cx + item3.xr) * 24.0 / 24.0);
                            var tr0_var126: Int = Std.int(((item3.cy + item3.yr) * 24.0 - item3.hei * 0.5) / 24.0);
                            if (tr0_rtLimit0 != null) {
                                var tr0_var127: Int = tr0_var95;
                                var tr0_var29: Int = tr0_var106;
                                var tr0_var30: Int = tr0_var115;
                                var tr0_var31: Int = tr0_var126;
                                if ((this : Entity)._level == null) {
                                    tr0_var129 = null;
                                } else {
                                    tr0_var129 = (this : Entity)._level.map;
                                }
                                var tr0_var37: Bool;
                                if (!(tr0_var95 >= 0 && tr0_var95 < tr0_var129.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var129.hei) || tr0_var129.hasColl(tr0_var95, tr0_var106) && tr0_var129.collisions[tr0_var95 + tr0_var106 * tr0_var129.wid] & 4 == 0) {
                                    if (tr0_rtFlag0) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var16 = null;
                                        } else {
                                            tr0_var16 = (this : Entity)._level.map;
                                        }
                                        if (tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_var106 >= 0 && tr0_var106 < tr0_var16.hei) {
                                            if (tr0_var16.collisions[tr0_var95 + tr0_var106 * tr0_var16.wid] & 8 != 0) {
                                                if (tr0_var16.hasColl(tr0_var95, tr0_var106 + 1)) {
                                                    var tr0_rtIndex = tr0_var106 - 1;
                                                    tr0_var37 = tr0_var95 >= 0 && tr0_var95 < tr0_var16.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var16.hei && tr0_var16.collisions[tr0_var95 + (tr0_rtIndex) * tr0_var16.wid] & 512 != 0;
                                                } else {
                                                    tr0_var37 = true;
                                                }
                                            } else {
                                                tr0_var37 = false;
                                            }
                                        } else {
                                            tr0_var37 = false;
                                        }
                                    } else {
                                        tr0_var37 = false;
                                    }
                                } else {
                                    tr0_var37 = true;
                                }
                                var tr0_var40: Bool;
                                if (!tr0_var37) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var215 = null;
                                    } else {
                                        tr0_var215 = (this : Entity)._level.map;
                                    }
                                    var tr0_var217: Int = cast(tr0_rtLimit0, Int);
                                    var tr0_var220: Int = tr0_var95 + tr0_var106 * tr0_var215.wid;
                                    if (tr0_var220 >= tr0_var215.fastSpots.length) {
                                        tr0_var40 = false;
                                    } else {
                                        tr0_var41 = tr0_var215.fastSpots[tr0_var220];
                                        if (tr0_var41 != null && (tr0_var217 > 31 ? tr0_var41.high : tr0_var41.low) & 1 << tr0_var217 != 0) { tr0_var40 = true; } else { tr0_var40 = false; }
                                    }
                                } else {
                                    tr0_var40 = true;
                                }
                                var tr0_var341: Bool;
                                if (tr0_var40) {
                                    if ((this : Entity)._level == null) {
                                        tr0_var231 = null;
                                    } else {
                                        tr0_var231 = (this : Entity)._level.map;
                                    }
                                    var tr0_var44: Bool;
                                    if (!(tr0_var115 >= 0 && tr0_var115 < tr0_var231.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var231.hei) || tr0_var231.hasColl(tr0_var115, tr0_var126) && tr0_var231.collisions[tr0_var115 + tr0_var126 * tr0_var231.wid] & 4 == 0) {
                                        if (tr0_rtFlag0) {
                                            if ((this : Entity)._level == null) {
                                                tr0_var35 = null;
                                            } else {
                                                tr0_var35 = (this : Entity)._level.map;
                                            }
                                            if (tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_var126 >= 0 && tr0_var126 < tr0_var35.hei) {
                                                if (tr0_var35.collisions[tr0_var115 + tr0_var126 * tr0_var35.wid] & 8 != 0) {
                                                    if (tr0_var35.hasColl(tr0_var115, tr0_var126 + 1)) {
                                                        var tr0_rtIndex = tr0_var126 - 1;
                                                        tr0_var44 = tr0_var115 >= 0 && tr0_var115 < tr0_var35.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var35.hei && tr0_var35.collisions[tr0_var115 + (tr0_rtIndex) * tr0_var35.wid] & 512 != 0;
                                                    } else {
                                                        tr0_var44 = true;
                                                    }
                                                } else {
                                                    tr0_var44 = false;
                                                }
                                            } else {
                                                tr0_var44 = false;
                                            }
                                        } else {
                                            tr0_var44 = false;
                                        }
                                    } else {
                                        tr0_var44 = true;
                                    }
                                    var tr0_var45: Bool;
                                    if (!tr0_var44) {
                                        if ((this : Entity)._level == null) {
                                            tr0_var322 = null;
                                        } else {
                                            tr0_var322 = (this : Entity)._level.map;
                                        }
                                        var tr0_var324: Int = cast(tr0_rtLimit0, Int);
                                        var tr0_var327: Int = tr0_var115 + tr0_var126 * tr0_var322.wid;
                                        if (tr0_var327 >= tr0_var322.fastSpots.length) {
                                            tr0_var45 = false;
                                        } else {
                                            tr0_var332 = tr0_var322.fastSpots[tr0_var327];
                                            if (tr0_var332 != null && (tr0_var324 > 31 ? tr0_var332.high : tr0_var332.low) & 1 << tr0_var324 != 0) { tr0_var45 = true; } else { tr0_var45 = false; }
                                        }
                                    } else {
                                        tr0_var45 = true;
                                    }
                                    tr0_var341 = !tr0_var45;
                                } else {
                                    tr0_var341 = true;
                                }
                                if (tr0_var341) {
                                    var314 = false;
                                } else {
                                    var tr0_var344: Int = tr0_var126 - tr0_var106;
                                    var tr0_var345: Int = tr0_var115 - tr0_var95;
                                    var tr0_var347: Int = (tr0_var344 < 0 ? -tr0_var344 : tr0_var344);
                                    var tr0_var349: Int = (tr0_var345 < 0 ? -tr0_var345 : tr0_var345);
                                    var tr0_var350: Bool = tr0_var347 > tr0_var349;
                                    if (tr0_var350) {
                                        tr0_var127 = tr0_var106;
                                        tr0_var29 = tr0_var95;
                                        tr0_var30 = tr0_var126;
                                        tr0_var31 = tr0_var115;
                                    }
                                    if (tr0_var30 < tr0_var127) {
                                        var tr0_var351: Int = tr0_var127;
                                        tr0_var127 = tr0_var30;
                                        tr0_var30 = tr0_var351;
                                        var tr0_var352: Int = tr0_var29;
                                        tr0_var29 = tr0_var31;
                                        tr0_var31 = tr0_var352;
                                    }
                                    var tr0_var353: Int = tr0_var30 - tr0_var127;
                                    var tr0_var354: Int = tr0_var31 - tr0_var29;
                                    var tr0_var356T: Int = (tr0_var354 < 0 ? -tr0_var354 : tr0_var354);
                                    var tr0_var356: Int = Math.floor(tr0_var356T);
                                    var tr0_var360: Int = Math.floor(tr0_var353 / 2.0);
                                    var tr0_var49: Int = tr0_var29;
                                    var tr0_var50: Int = (tr0_var29 < tr0_var31 ? 1 : -1);
                                    var tr0_var361: Bool = true;
                                    if (tr0_var350) {
                                        for (tr0_var362 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var364 = null;
                                            } else {
                                                tr0_var364 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var58: Bool;
                                            if (!(tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei) || (tr0_var49 >= 0 && tr0_var49 < tr0_var364.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var364.hei ? tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 1 != 0 : true) && tr0_var364.collisions[tr0_var49 + tr0_var362 * tr0_var364.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var397 = null;
                                                    } else {
                                                        tr0_var397 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_var362 >= 0 && tr0_var362 < tr0_var397.hei) {
                                                        if (tr0_var397.collisions[tr0_var49 + tr0_var362 * tr0_var397.wid] & 8 != 0) {
                                                            if (tr0_var397.hasColl(tr0_var49, tr0_var362 + 1)) {
                                                                var tr0_rtIndex = tr0_var362 - 1;
                                                                tr0_var58 = tr0_var49 >= 0 && tr0_var49 < tr0_var397.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var397.hei && tr0_var397.collisions[tr0_var49 + (tr0_rtIndex) * tr0_var397.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var58 = true;
                                                            }
                                                        } else {
                                                            tr0_var58 = false;
                                                        }
                                                    } else {
                                                        tr0_var58 = false;
                                                    }
                                                } else {
                                                    tr0_var58 = false;
                                                }
                                            } else {
                                                tr0_var58 = true;
                                            }
                                            var tr0_var60: Bool;
                                            if (!tr0_var58) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var451 = null;
                                                } else {
                                                    tr0_var451 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var453: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var456: Int = tr0_var49 + tr0_var362 * tr0_var451.wid;
                                                if (tr0_var456 >= tr0_var451.fastSpots.length) {
                                                    tr0_var60 = false;
                                                } else {
                                                    tr0_var461 = tr0_var451.fastSpots[tr0_var456];
                                                    if (tr0_var461 != null && (tr0_var453 > 31 ? tr0_var461.high : tr0_var461.low) & 1 << tr0_var453 != 0) { tr0_var60 = true; } else { tr0_var60 = false; }
                                                }
                                            } else {
                                                tr0_var60 = true;
                                            }
                                            if (!tr0_var60) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var471: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var471;
                                            if (tr0_var471 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    } else {
                                        for (tr0_var478 in tr0_var127...(tr0_var30 + 1)) {
                                            if (tr0_rtOwner0._level == null) {
                                                tr0_var480 = null;
                                            } else {
                                                tr0_var480 = tr0_rtOwner0._level.map;
                                            }
                                            var tr0_var571: Bool;
                                            if (!(tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei) || (tr0_var478 >= 0 && tr0_var478 < tr0_var480.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var480.hei ? tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 1 != 0 : true) && tr0_var480.collisions[tr0_var478 + tr0_var49 * tr0_var480.wid] & 4 == 0) {
                                                if (tr0_rtFlag0) {
                                                    if (tr0_rtOwner0._level == null) {
                                                        tr0_var516 = null;
                                                    } else {
                                                        tr0_var516 = tr0_rtOwner0._level.map;
                                                    }
                                                    if (tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_var49 >= 0 && tr0_var49 < tr0_var516.hei) {
                                                        if (tr0_var516.collisions[tr0_var478 + tr0_var49 * tr0_var516.wid] & 8 != 0) {
                                                            if (tr0_var516.hasColl(tr0_var478, tr0_var49 + 1)) {
                                                                var tr0_rtIndex = tr0_var49 - 1;
                                                                tr0_var571 = tr0_var478 >= 0 && tr0_var478 < tr0_var516.wid && tr0_rtIndex >= 0 && tr0_rtIndex < tr0_var516.hei && tr0_var516.collisions[tr0_var478 + (tr0_rtIndex) * tr0_var516.wid] & 512 != 0;
                                                            } else {
                                                                tr0_var571 = true;
                                                            }
                                                        } else {
                                                            tr0_var571 = false;
                                                        }
                                                    } else {
                                                        tr0_var571 = false;
                                                    }
                                                } else {
                                                    tr0_var571 = false;
                                                }
                                            } else {
                                                tr0_var571 = true;
                                            }
                                            var tr0_var581: Bool;
                                            if (!tr0_var571) {
                                                if (tr0_rtOwner0._level == null) {
                                                    tr0_var573 = null;
                                                } else {
                                                    tr0_var573 = tr0_rtOwner0._level.map;
                                                }
                                                var tr0_var575: Int = cast(tr0_rtLimit0, Int);
                                                var tr0_var578: Int = tr0_var478 + tr0_var49 * tr0_var573.wid;
                                                if (tr0_var578 >= tr0_var573.fastSpots.length) {
                                                    tr0_var581 = false;
                                                } else {
                                                    tr0_var584 = tr0_var573.fastSpots[tr0_var578];
                                                    if (tr0_var584 != null && (tr0_var575 > 31 ? tr0_var584.high : tr0_var584.low) & 1 << tr0_var575 != 0) { tr0_var581 = true; } else { tr0_var581 = false; }
                                                }
                                            } else {
                                                tr0_var581 = true;
                                            }
                                            if (!tr0_var581) {
                                                tr0_var361 = false;
                                                break;
                                            }
                                            var tr0_var594: Int = tr0_var360 - tr0_var356;
                                            tr0_var360 = tr0_var594;
                                            if (tr0_var594 < 0) {
                                                tr0_var49 += tr0_var50;
                                                tr0_var360 += tr0_var353;
                                            }
                                        }
                                    }
                                    var314 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? (this : WeakHomunculusHead).isPositionEmptyWithoutOneWay : (this : WeakHomunculusHead).isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    var314 = false;
                                } else {
                                    var tr0_var605: Int = tr0_var126 - tr0_var106;
                                    var tr0_var606: Int = tr0_var115 - tr0_var95;
                                    var tr0_var608: Int = (tr0_var605 < 0 ? -tr0_var605 : tr0_var605);
                                    var tr0_var610: Int = (tr0_var606 < 0 ? -tr0_var606 : tr0_var606);
                                    var tr0_var611: Bool = tr0_var608 > tr0_var610;
                                    if (tr0_var611) {
                                        tr0_var598 = tr0_var106;
                                        tr0_var599 = tr0_var95;
                                        tr0_var600 = tr0_var126;
                                        tr0_var601 = tr0_var115;
                                    }
                                    if (tr0_var600 < tr0_var598) {
                                        var tr0_var612: Int = tr0_var598;
                                        tr0_var598 = tr0_var600;
                                        tr0_var600 = tr0_var612;
                                        var tr0_var613: Int = tr0_var599;
                                        tr0_var599 = tr0_var601;
                                        tr0_var601 = tr0_var613;
                                    }
                                    var tr0_var614: Int = tr0_var600 - tr0_var598;
                                    var tr0_var615: Int = tr0_var601 - tr0_var599;
                                    var tr0_var619T: Int = (tr0_var615 < 0 ? -tr0_var615 : tr0_var615);
                                    var tr0_var619: Int = Math.floor(tr0_var619T);
                                    var tr0_var623: Int = Math.floor(tr0_var614 / 2.0);
                                    var tr0_var624: Int = tr0_var599;
                                    var tr0_var625: Int = (tr0_var599 < tr0_var601 ? 1 : -1);
                                    var tr0_var626: Bool = true;
                                    if (tr0_var611) {
                                        for (tr0_var630 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var624, tr0_var630)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var633: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var633;
                                            if (tr0_var633 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    } else {
                                        for (tr0_var640 in tr0_var598...(tr0_var600 + 1)) {
                                            if (!tr0_var61(tr0_var640, tr0_var624)) {
                                                tr0_var626 = false;
                                                break;
                                            }
                                            var tr0_var643: Int = tr0_var623 - tr0_var619;
                                            tr0_var623 = tr0_var643;
                                            if (tr0_var643 < 0) {
                                                tr0_var624 += tr0_var625;
                                                tr0_var623 += tr0_var614;
                                            }
                                        }
                                    }
                                    var314 = tr0_var626;
                                }
                            }
                        }
                        var883 = !var314;
                    } else {
                        var883 = true;
                    }
                } else {
                    var883 = false;
                }
                if (var883) {
                    var dhAll3: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll3 = cast dh.all;
                    dh.all[var35].out = true;
                }
            }
            for (var894 in 0...(dh.elementsCount)) {
                var dhAll4: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                dhAll4 = cast dh.all;
                var var957: Bool;
                if (!dh.all[var894].out) {
                    var dhAll5: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll5 = cast dh.all;
                    var var903: tool.DecisionHelper.DecisionElement<Entity>;
                    var903 = dh.all[var894];
                    var item4: Entity;
                    item4 = var903.item;
                    var item5: Entity;
                    item5 = var903.item;
                    var cx12: Int;
                    cx12 = (this : WeakHomunculusHead).cx;
                    var cx13: Float;
                    cx13 = (this : WeakHomunculusHead).cx;
                    var xr6: Float;
                    xr6 = (this : WeakHomunculusHead).xr;
                    var var913: Float;
                    var913 = (cx13 + (this : WeakHomunculusHead).xr) * 24.0;
                    var cx14: Int;
                    cx14 = item5.cx;
                    var cx15: Float;
                    cx15 = item5.cx;
                    var xr7: Float;
                    xr7 = item5.xr;
                    var var920: Float;
                    var920 = var913 - (cx15 + item5.xr) * 24.0;
                    var957 = (var920 < 0.0 ? -var920 : var920) > 48.0 || ((this : WeakHomunculusHead).cy + (this : WeakHomunculusHead).yr) * 24.0 - (this : WeakHomunculusHead).hei * 0.5 < item5.get_headY() - 36.0 - (this : WeakHomunculusHead).radius || (item5.cy + item5.yr) * 24.0 + 15.0 < ((this : WeakHomunculusHead).cy + (this : WeakHomunculusHead).yr) * 24.0 - (this : WeakHomunculusHead).hei * 0.5;
                } else {
                    var957 = false;
                }
                if (var957) {
                    var dhAll6: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll6 = cast dh.all;
                    dh.all[var894].out = true;
                }
            }
            for (var966 in 0...(dh.elementsCount)) {
                var dhAll7: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                dhAll7 = cast dh.all;
                var var998: Bool;
                if (!dh.all[var966].out) {
                    var dhAll8: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll8 = cast dh.all;
                    var var975: tool.DecisionHelper.DecisionElement<Entity>;
                    var975 = dh.all[var966];
                    var item6: Entity;
                    item6 = var975.item;
                    var item7: Entity;
                    item7 = var975.item;
                    var cd3: tool.Cooldown;
                    cd3 = (this : WeakHomunculusHead).cd;
                    if ((this : WeakHomunculusHead).cd.fastCheck.exists(1166016512)) {
                        var body3: en.mob.BootlegHomunculus;
                        body3 = (this : WeakHomunculusHead).body;
                        var var984: Int = (item7 == null ? body3.dir : ((body3.cx + body3.xr) * 24.0 > (item7.cx + item7.xr) * 24.0 ? -1 : 1));
                        var998 = var984 == (this : WeakHomunculusHead).comeBackDir;
                    } else {
                        var998 = false;
                    }
                } else {
                    var998 = false;
                }
                if (var998) {
                    var dhAll9: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll9 = cast dh.all;
                    dh.all[var966].out = true;
                }
            }
            for (var1007 in 0...(dh.elementsCount)) {
                var dhAll10: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                dhAll10 = cast dh.all;
                if (!dh.all[var1007].out) {
                    var dhAll11: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll11 = cast dh.all;
                    var var1016: tool.DecisionHelper.DecisionElement<Entity>;
                    var1016 = dh.all[var1007];
                    var score2: Float;
                    score2 = var1016.score;
                    var dhAll12: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll12 = cast dh.all;
                    var var86: tool.DecisionHelper.DecisionElement<Entity>;
                    var86 = dh.all[var1007];
                    var item8: Entity;
                    item8 = var86.item;
                    var item9: Entity;
                    item9 = var86.item;
                    var var1027: Float;
                    if (item9 == null) {
                        var1027 = 99999.0;
                    } else {
                        var var1029: Float;
                        if (item9 == null) {
                            var1029 = 99999.0;
                        } else {
                            var cx20: Int;
                            cx20 = (this : WeakHomunculusHead).cx;
                            var cx21: Float;
                            cx21 = (this : WeakHomunculusHead).cx;
                            var xr10: Float;
                            xr10 = (this : WeakHomunculusHead).xr;
                            var var1034: Float;
                            var1034 = cx21 + (this : WeakHomunculusHead).xr;
                            var cx22: Int;
                            cx22 = item9.cx;
                            var cx23: Float;
                            cx23 = item9.cx;
                            var xr11: Float;
                            xr11 = item9.xr;
                            var var1039: Float;
                            var1039 = var1034 - (cx23 + item9.xr);
                            var cy12: Int;
                            cy12 = (this : WeakHomunculusHead).cy;
                            var cy13: Float;
                            cy13 = (this : WeakHomunculusHead).cy;
                            var yr6: Float;
                            yr6 = (this : WeakHomunculusHead).yr;
                            var var1043: Float;
                            var1043 = cy13 + (this : WeakHomunculusHead).yr;
                            var hei6: Float;
                            hei6 = (this : WeakHomunculusHead).hei;
                            var var1046: Float;
                            var1046 = var1043 - 0.020833333333333332 * (this : WeakHomunculusHead).hei;
                            var cy14: Int;
                            cy14 = item9.cy;
                            var cy15: Float;
                            cy15 = item9.cy;
                            var yr7: Float;
                            yr7 = item9.yr;
                            var var1050: Float;
                            var1050 = cy15 + item9.yr;
                            var hei7: Float;
                            hei7 = item9.hei;
                            var var1053: Float;
                            var1053 = var1050 - 0.020833333333333332 * item9.hei;
                            var1029 = var1039 * var1039 + (var1046 - var1053) * (var1046 - var1053);
                        }
                        var1027 = Math.sqrt(var1029);
                    }
                    var1016.score = score2 + -var1027 * 0.5;
                }
            }
            var e: Entity = dh.getBest();
            if (e != null) {
                atk = tool.atk.AttackUtils.createFromMob(this.body, this.skillInf.power, null);
                tool.atk.AttackUtils.hit(atk, e);
                if (atk.isSuccess() && !Std.is(e, en.PerfectDodgeCollision)) {
                    var cd4: tool.Cooldown;
                    cd4 = this.cd;
                    cd4._setF(1916796928, cast(this.skillInf.props.duration, Float) * this.cd.baseFps, false);
                    this.victim = e;
                    this.collisionMode = CollisionMode.None;
                    if (cast(this.skillInf.props.duration2, Float) > 0.0) {
                        this.victim.setAffectS(15, cast(this.skillInf.props.duration2, Float));
                    }
                    var cd5: tool.Cooldown;
                    cd5 = this.cd;
                    cd5._unsetK(1170210816);
                    var cd6: tool.Cooldown;
                    cd6 = this.cd;
                    cd6._unsetK(1166016512);
                    var cd7: tool.Cooldown;
                    cd7 = this.cd;
                    cd7._setF(1918894080, cast(this.skillInf.props.tick, Float) * this.cd.baseFps, false);
                    var cd8: tool.Cooldown;
                    cd8 = this.cd;
                    cd8._setF(1914699776, 99999.0 * this.cd.baseFps, false);
                }
            }
        }
        if (this.victim != null && !this.cd.fastCheck.exists(1166016512) && !this.cd.fastCheck.exists(1916796928)) {
            this.comeBack();
        }
        var var1243: Bool;
        if (this.attachedToBody && !this.cd.fastCheck.exists(1166016512)) {
            var body6: en.mob.BootlegHomunculus = this.body;
            var var1207: Float;
            if (body6 == null) {
                var1207 = 99999.0;
            } else {
                var var1209: Float;
                if (body6 == null) {
                    var1209 = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var var1219: Float;
                    var1219 = this.cx + this.xr - (body6.cx + body6.xr);
                    var var1234: Float;
                    var1234 = this.cy + this.yr - ctlHalf * this.hei - (body6.cy + body6.yr - ctlHalf * body6.hei);
                    var1209 = var1219 * var1219 + var1234 * var1234;
                }
                var1207 = Math.sqrt(var1209);
            }
            var1243 = var1207 >= cast(this.skillInf.props.distance, Float);
        } else {
            var1243 = false;
        }
        if (var1243) {
            if (this.victim != null) {
                super.kill();
                this.body.kill();
            } else {
                this.comeBack();
            }
        }
        if (this.victim != null) {
            var victim2: Entity = this.victim;
            if (victim2.life <= 0 || victim2.destroyed) {
                this.comeBack();
            } else {
                super.cancelVelocities();
                if (!this.cd._hasSetF(1918894080, cast(this.skillInf.props.tick, Float) * this.cd.baseFps, false)) {
                    var a: tool.atk.AttackData;
                    a = tool.atk.AttackUtils.createFromMob(this.body, cast(this.skillInf.props.dps, Int) * cast(this.skillInf.props.tick, Float), null);
                    a.addTags([7, 4, 9]);
                    tool.atk.AttackUtils.hit(a, this.victim);
                }
            }
        }
        if (!this._level.game.hasCinematic()) {
            var bodyScale2: Float = (this : WeakHomunculusHead).bodyScale;
            var var1326: Float = (1.0 - (this : WeakHomunculusHead).bodyScale) * 0.3;
            (this : WeakHomunculusHead).bodyScale = bodyScale2 + var1326;
        }
    }

    public override function getCLID(): Int {
        return en.mob.WeakHomunculusHead.__clid;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.frameWalkSpd = 0.0;
        this.frameClimbSpeed = 0.0;
        this.moveCos = 0.0;
        this.accelFactor = 0.0;
        this.jumpExtra = 0;
        this.wallClimbing = false;
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.WeakHomunculusHead.__eclids;
    }

    public dynamic function onReattach(): Void {
    }
}
