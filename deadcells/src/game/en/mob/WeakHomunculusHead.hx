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
    @:generated public static var __eclids: Array<Int> = [4821, 38538];

    public var body: en.mob.BootlegHomunculus;
    public var skillInf: Rows.MobSkillRow;
    public var comeBackDir: Int;
    public var attachedToBody: Bool;
    public var frameWalkSpd: Float = 0.0;
    public var frameClimbSpeed: Float = 0.0;
    public var moveCos: Float = 0.0;
    public var accelFactor: Float = 0.0;
    public var jumpExtra: Int = 0;
    public var wallClimbing: Bool = false;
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

    public function new(lvl: pr.Level, x: Int, y: Int, body: en.mob.BootlegHomunculus, skillInf: Rows.MobSkillRow, attachedToBody: Bool) {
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
        var n: Int = Std.int((body.brutalityTier + body.survivalTier + body.tacticTier) / 3.0);
        super.setBrutalityTier(n);
        super.setSurvivalTier(n);
        super.setTacticTier(n);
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
        var parts: Array<HSprite> = ([] : Array<HSprite>);
        parts[8] = cast null;
        this.parts = parts;
        var partsLength: Int = this.parts.length;
        var backParts: Array<HSprite> = ([] : Array<HSprite>);
        if (partsLength > 0) {
            backParts[partsLength - 1] = cast null;
        }
        this.backParts = backParts;
        var assetsGameElements: SpriteLib = Assets.gameElements;
        var spriteFrame: Int = 0;
        if (spriteFrame < 0 || !assetsGameElements.groups.exists("bodyPart") || (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length <= spriteFrame) {
            throw "Unknown group " + "bodyPart";
        }
        var max: Int = (assetsGameElements.groups.get("bodyPart") : LibGroup).frames.length;
        for (i in 0...(this.parts.length)) {
            var n2: Null<Int>;
            n2 = i % max;
            var centerFactorX: Null<Float>;
            centerFactorX = 0.5;
            var centerFactorY: Null<Float>;
            centerFactorY = 0.9;
            if (centerFactorY == null) {
                centerFactorY = 0.0;
            }
            if (centerFactorX == null) {
                centerFactorX = 0.0;
            }
            if (n2 == null) {
                n2 = 0;
            }
            var parent1: h2d.Object = null;
            var smooth1: Null<Bool> = null;
            var e1: HSprite;
            e1 = new HSprite(Assets.gameElements, "bodyPart", n2);
            if (parent1 != null) {
                parent1.addChild(e1);
            }
            var e1Pivot: SpritePivot;
            e1Pivot = e1.pivot;
            e1Pivot.centerFactorX = cast(centerFactorX, Float);
            e1Pivot.centerFactorY = cast(centerFactorY, Float);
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
            var flesh: Int;
            flesh = cast(body2._infos.flesh2, Int);
            var e1Color: h3d.Vector;
            e1Color = e1.color;
            var value: Null<Float>;
            value = 1.0;
            if (value == null) {
                value = 1.0;
            }
            var n3: Int;
            n3 = Std.int(cast(value, Float) * 255.0) << 24 | flesh;
            e1Color.x = (n3 >> 16 & 255) / 255.0;
            e1Color.y = (n3 >> 8 & 255) / 255.0;
            e1Color.z = (n3 & 255) / 255.0;
            e1Color.w = (n3 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e1, layer);
            this.backParts[i] = e1;
        }
        for (i in 0...(this.parts.length)) {
            var n4: Null<Int>;
            n4 = i % max;
            var centerFactorX2: Null<Float>;
            centerFactorX2 = 0.5;
            var centerFactorY2: Null<Float>;
            centerFactorY2 = 0.9;
            if (centerFactorY2 == null) {
                centerFactorY2 = 0.0;
            }
            if (centerFactorX2 == null) {
                centerFactorX2 = 0.0;
            }
            if (n4 == null) {
                n4 = 0;
            }
            var parent2: h2d.Object = null;
            var smooth2: Null<Bool> = null;
            var e11: HSprite;
            e11 = new HSprite(Assets.gameElements, "bodyPart", n4);
            if (parent2 != null) {
                parent2.addChild(e11);
            }
            var e11Pivot: SpritePivot;
            e11Pivot = e11.pivot;
            e11Pivot.centerFactorX = cast(centerFactorX2, Float);
            e11Pivot.centerFactorY = cast(centerFactorY2, Float);
            e11Pivot.usingFactor = true;
            e11Pivot.isUndefined = false;
            if (smooth2 != null) {
                e11.smooth = smooth2;
            }
            var flesh2: Int;
            if (i % 3 == 0) {
                var body3: en.mob.BootlegHomunculus;
                body3 = this.body;
                if (body3._infos == null) {
                    body3._infos = Data.mob.byId.get(body3.type);
                }
                flesh2 = cast(body3._infos.flesh2, Int);
            } else {
                flesh2 = this.color;
            }
            var e11Color: h3d.Vector;
            e11Color = e11.color;
            var value2: Null<Float>;
            value2 = 1.0;
            if (value2 == null) {
                value2 = 1.0;
            }
            var n5: Int;
            n5 = Std.int(cast(value2, Float) * 255.0) << 24 | flesh2;
            e11Color.x = (n5 >> 16 & 255) / 255.0;
            e11Color.y = (n5 >> 8 & 255) / 255.0;
            e11Color.z = (n5 & 255) / 255.0;
            e11Color.w = (n5 >>> 24) / 255.0;
            this._level.scroller.addChildAt(e11, layer);
            this.parts[i] = e11;
        }
        var n6: Null<Int> = 0;
        var centerFactorX3: Null<Float> = 0.5;
        var centerFactorY3: Null<Float> = 0.5;
        if (centerFactorY3 == null) {
            centerFactorY3 = 0.0;
        }
        if (centerFactorX3 == null) {
            centerFactorX3 = 0.0;
        }
        if (n6 == null) {
            n6 = 0;
        }
        var parent3: h2d.Object = null;
        var smooth3: Null<Bool> = null;
        var hSprite: HSprite = new HSprite(Assets.fx, "fxSmallStar", n6);
        if (parent3 != null) {
            parent3.addChild(hSprite);
        }
        var pivot: SpritePivot = hSprite.pivot;
        pivot.centerFactorX = cast(centerFactorX3, Float);
        pivot.centerFactorY = cast(centerFactorY3, Float);
        pivot.usingFactor = true;
        pivot.isUndefined = false;
        if (smooth3 != null) {
            hSprite.smooth = smooth3;
        }
        this.eye = hSprite;
        var eye2: HSprite = this.eye;
        eye2.rotation = 1.57;
        var eyeColor: h3d.Vector = this.eye.color;
        var value3: Null<Float> = 1.0;
        if (value3 == null) {
            value3 = 1.0;
        }
        var n7: Int = Std.int(cast(value3, Float) * 255.0) << 24 | 54783;
        eyeColor.x = (n7 >> 16 & 255) / 255.0;
        eyeColor.y = (n7 >> 8 & 255) / 255.0;
        eyeColor.z = (n7 & 255) / 255.0;
        eyeColor.w = (n7 >>> 24) / 255.0;
        var eye3: HSprite = this.eye;
        eye3.x = (this.cx + this.xr) * 24.0;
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
        var fxSb: HSpriteBatch = this.fxSb;
        fxSb.x = this.spr.x;
        fxSb.y = this.spr.y;
        var eye: HSprite = this.eye;
        eye.x = this.spr.x;
        eye.y = this.spr.y;
        var parts: Array<HSprite> = cast this.parts;
        var p: HSprite = null;
        for (p_it in parts) {
            p = p_it;
            p.x = this.spr.x;
            p.y = this.spr.y;
        }
        for (p in this.backParts) {
            p.x = this.spr.x;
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

    public override function setSpriteParent(body: h2d.Object): Void {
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
        var fxSb: HSpriteBatch = this.fxSb;
        if (fxSb != null && fxSb.parent != null) {
            fxSb.parent.removeChild(fxSb);
        }
        var eye: HSprite = this.eye;
        if (eye != null && eye.parent != null) {
            eye.parent.removeChild(eye);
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
        var ligamentSb: HSpriteBatch = this.ligamentSb;
        if (ligamentSb != null && ligamentSb.parent != null) {
            ligamentSb.parent.removeChild(ligamentSb);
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
        var dir2: Int = (dir >= 0 ? 1 : -1);
        if (this.onDirChange != null && this.dir != dir2) {
            this.onDirChange(dir2);
        }
        @:bypassAccessor this.dir = dir2;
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
        var dir: Int = (body2 == null ? this.dir : ((body2.cx + body2.xr) * 24.0 < (this.cx + this.xr) * 24.0 ? -1 : 1));
        this.comeBackDir = dir;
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
            var victim: Entity = this.victim;
            if (victim.life > 0) {
                return !victim.destroyed;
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
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var collision: Int;
        if (x >= 0 && x < levelMap.wid && y >= 0 && y < levelMap.hei) {
            collision = levelMap.collisions[x + y * levelMap.wid];
        } else {
            return false;
        }
        return collision & 64 != 0;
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
            @:bypassAccessor spr2.x += 5 * this.dir;
        }
        {    var eye2: HSprite = this.eye;
            var deltax=eye2.x+(this.spr.x + this.dir * (this.dx + this.bdx != 0.0 ? 6 : 3) + Math.cos(pr.Game.ME.ftime * 0.052) * 2.0-this.eye.x)*0.6;
            eye2.posChanged = true;
            @:bypassAccessor eye2.x=deltax;}
        {    var eye3: HSprite = this.eye;
            var deltay=eye3.y+(this.spr.y - 9.0*this.bodyScale + Math.sin(pr.Game.ME.ftime * 0.07)-this.eye.y)*0.8;
            eye3.posChanged = true;
            @:bypassAccessor eye3.y=deltay;}
        {    var eye4: HSprite = this.eye;
            var eyeX: Float = Std.int(this.eye.x);
            eye4.posChanged = true;
            @:bypassAccessor eye4.x = eyeX;}
        {    var eye5: HSprite = this.eye;
            var eyeY: Float = Std.int(this.eye.y);
            eye5.posChanged = true;
            @:bypassAccessor eye5.y = eyeY;}
        this.eye.set_visible(this.visible);
        var fxSb: HSpriteBatch = this.fxSb;
        fxSb.posChanged = true;
        @:bypassAccessor fxSb.x = this.eye.x;
        fxSb.posChanged = true;
        @:bypassAccessor fxSb.y = this.eye.y;
        this.fxSb.set_visible(this.visible);
        if (this.wallClimbing) {
            var eye6: HSprite = this.eye;
            eye6.posChanged = true;
            @:bypassAccessor eye6.x += 5 * -this.dir;
        }
        if(!this.onHead){    var flag: Bool;
            if (this.visible) {
                flag = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag = false;
            }
            var value2: Float;
            var flag2: Bool;
            if (flag && this.dx + this.bdx != 0.0) {
                flag2=!this.cd._hasSetF(1904214016,0.05*this.cd.baseFps,false);
            } else {
                flag2 = false;
            }
            var value3: Float;
            var value4: Float;
            var value5: Float;
            var value6: Float;
            var value7: Float;
            var value8: Float;
            var value9: Float;
            var value10: Float;
            if (flag2) {
                var fx2: Fx = this._level.fx;
                var baseColor=this.color;var cr=baseColor>>16&255;var cg=baseColor>>8&255;var cb=baseColor&255;var value11=cr/255.;var value12=cg/255.;var value13=cb/255.;
                var value14: Float;
                if (value12 >= value11 && value13 >= value11) {
                    value14 = value11;
                } else {
                    if (value13 >= value12) {
                        value14 = value12;
                    } else {
                        value14 = value13;
                    }
                }
                var value5:Float;        if (value11 >= value12 && value11 >= value13) {
                    value5 = value11;
                } else {
                    if (value12 >= value13) {
                        value5 = value12;
                    } else {
                        value5 = value13;
                    }
                }
                var value15: Float = value5 - value14;
                var value6: Float = 0.0;
                var value8=0.0; var value=0.0;
                if (value15 != 0.0) {
                    value8 = value15 / value5;
                    var value16: Float = ((value5 - value11) / 6.0 + value15 / 2.0) / value15;
                    var value17: Float = ((value5 - value12) / 6.0 + value15 / 2.0) / value15;
                    var value18: Float = ((value5 - value13) / 6.0 + value15 / 2.0) / value15;
                    if (value11 == value5) {
                        value6 = value18 - value17;
                    } else {
                        if (value12 == value5) {
                            value6 = 0.3333333333333333 + value16 - value18;
                        } else {
                            if (value13 == value5) {
                                value6 = 0.6666666666666666 + value17 - value16;
                            }
                        }
                    }
                    if (value6 < 0.0) {
                        value6 += 1.0;
                    }
                    if (value6 > 1.0) {
                        value6 -= 1.0;
                    }
                }
                value=0.4;
                var red=0; var green=0; var blue=0;
                var fr=0.0; var fg=0.0; var fb=0.0;
                if(value8==0.0) {
                    var n = Math.round(value*255.);
                    blue=n; green=n; red=n;
                } else {
                    var d=value6*6.;
                    var n=Math.floor(d);
                    var p=value*(1.0-value8);
                    var q=value*(1.0-value8*(d-n));
                    var t=value*(1.0-value8*(1.0-(d-n)));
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
            var flag3: Bool;
            if (this.hasMoveSounds) {
                flag3 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag3 = false;
            }
            var flag4: Bool;
            if (flag3) {
                var value19: Float = this.dx + this.bdx;
                flag4 = (value19 < 0.0 ? -value19 : value19) >= 0.05;
            } else {
                flag4 = false;
            }
            var flag6: Bool;
            if (flag4) {
                flag6=!this.cd._hasSetF(1906311168,0.5*this.cd.baseFps,false);
            } else {
                flag6 = false;
            }
            var value20: Float;
            if (flag6) {
                var fx3: Fx = this._level.fx;
                var baseColor=this.color;var cr=baseColor>>16&255;var cg=baseColor>>8&255;var cb=baseColor&255;var value11=cr/255.;var value12=cg/255.;var value13=cb/255.;
                var value14: Float;
                if (value12 >= value11 && value13 >= value11) {
                    value14 = value11;
                } else {
                    if (value13 >= value12) {
                        value14 = value12;
                    } else {
                        value14 = value13;
                    }
                }
                var value5:Float;        if (value11 >= value12 && value11 >= value13) {
                    value5 = value11;
                } else {
                    if (value12 >= value13) {
                        value5 = value12;
                    } else {
                        value5 = value13;
                    }
                }
                var value15: Float = value5 - value14;
                var value6: Float = 0.0;
                var value8=0.0; var value=0.0;
                if (value15 != 0.0) {
                    value8 = value15 / value5;
                    var value16: Float = ((value5 - value11) / 6.0 + value15 / 2.0) / value15;
                    var value17: Float = ((value5 - value12) / 6.0 + value15 / 2.0) / value15;
                    var value18: Float = ((value5 - value13) / 6.0 + value15 / 2.0) / value15;
                    if (value11 == value5) {
                        value6 = value18 - value17;
                    } else {
                        if (value12 == value5) {
                            value6 = 0.3333333333333333 + value16 - value18;
                        } else {
                            if (value13 == value5) {
                                value6 = 0.6666666666666666 + value17 - value16;
                            }
                        }
                    }
                    if (value6 < 0.0) {
                        value6 += 1.0;
                    }
                    if (value6 > 1.0) {
                        value6 -= 1.0;
                    }
                }
                value=0.4;
                var red=0; var green=0; var blue=0;
                var fr=0.0; var fg=0.0; var fb=0.0;
                if(value8==0.0) {
                    var n = Math.round(value*255.);
                    blue=n; green=n; red=n;
                } else {
                    var d=value6*6.;
                    var n=Math.floor(d);
                    var p=value*(1.0-value8);
                    var q=value*(1.0-value8*(d-n));
                    var t=value*(1.0-value8*(1.0-(d-n)));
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
                var lAudio: LevelAudio = this._level.lAudio;
                var introSlimeMove: hxd.res.Sound = (this.moveSoundToggle ? (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/intro_slime_move1.wav", hxd.res.Sound); }) : hxd.res.Sound) : (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/enm/intro_slime_move2.wav", hxd.res.Sound); }) : hxd.res.Sound));
                lAudio.playEvent(introSlimeMove, 0.5, null, null);
                var moveSoundToggle: Bool = this.moveSoundToggle;
                this.moveSoundToggle = !moveSoundToggle;
            }
            if (this.visible && !this.cd._hasSetF(377487360, 0.03*this.cd.baseFps, false)) {
                this._level.fx.tailLine(this, 16208154, 0.5, 1.0, 0.6);
                var value21: Float = this.dx + this.bdx;
                var flag7:Bool; if(!((value21<0.?-value21:value21)>=0.07)){var v=this.dy+this.bdy;flag7=(v<0.?-v:v)>=0.07;}else flag7=true;if(flag7){this._level.fx.tailHomunculus(this,this.color,this.wallClimbing?(this.dir*5:Float):cast 0,cast 0);
                }
            }
            var flag8: Bool;
            if (this.visible && this.hasMoveSounds) {
                flag8 = this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));
            } else {
                flag8 = false;
            }
            var flag9: Bool;
            if (flag8) {
                var value22: Float = this.dx + this.bdx;
                flag9 = (value22 < 0.0 ? -value22 : value22) >= 0.05;
            } else {
                flag9 = false;
            }
            if (flag9 && !this.cd.fastCheck.exists(1908408320)) {
                this.cd._setF(1908408320, 99999.0*this.cd.baseFps, false);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                var e11: Event = audioRecv.playEvent((cast loader.loadCache("sfx/enm/intro_slime_move_loop.wav", hxd.res.Sound) : hxd.res.Sound), 0.7, null, null);
                e11.holdWhile(function(): Bool {
                    var headY: LevelMap;
                    var flag: Int;
                    var levelMap: LevelMap;
                    var value20: LevelMap;
                    var lAudio: Int;
                    var flag5: Bool;
                    if (this.life > 0 && !this.destroyed) {
                        var value23: LevelMap;
                        var value23: Float = this.dx + this.bdx;
                        flag5 = (value23 < 0.0 ? -value23 : value23) >= 0.05;
                    } else {
                        flag5 = false;
                    }
                    if(flag5)return this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));return false;
                }, true, (null : Null<(hxd.snd.Channel) -> Void>));
            }
            var flag10: Bool;
            if (this.cd.fastCheck.exists(1908408320)) {
                var value24: Float = this.dx + this.bdx;
                flag10 = (value24 < 0.0 ? -value24 : value24) < 0.05;
            } else {
                flag10 = false;
            }
            if (flag10) {
                var cd6: tool.Cooldown = this.cd;
                cd6._unsetK(1908408320);
            }
            if (this.wallClimbing) {
                @:bypassAccessor this.rotation+=(this.dy+this.bdy)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.)*super.get_tmod();
            } else {
                @:bypassAccessor this.rotation+=((this.dx+this.bdx)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?1.:0.5)+(this.dy+this.bdy)*0.4)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?1.:0.5)*(this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }))?0.9+0.1*Math.cos(this.moveCos*0.4):1.)*super.get_tmod();
            }}
        var pcx=0;var pcy=0;    for (i in 0...this.parts.length) {
            var a=this.rotation+6.28*i/this.parts.length;var flag11:Bool;if(this.collisionMode!=CollisionMode.None){var ground=this._level != null && (this._level == null ? null : this._level.map) != null && ((this._level == null ? null : this._level.map).hasColl(this.cx, this.cy + 1) && this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0 || !this.ignoreSlopes && Math.abs(this.dy) < 0.1 && ({ var slopeMap: LevelMap = (this._level == null ? null : this._level.map); var slopeX: Int = this.cx; var slopeY: Int = this.cy; slopeX >= 0 && slopeX < slopeMap.wid && slopeY >= 0 && slopeY < slopeMap.hei && slopeMap.collisions[slopeX + slopeY * slopeMap.wid] & 512 != 0; }));flag11=!ground;}else flag11=false;var fallStretch=flag11&&this.bodyScale>=0.9;
            var e1: HSprite = this.parts[i];
            e1.set_visible(this.visible);
            var spr4: HSprite = this.spr;
            var sprX: Float = spr4.x;
            var value25: Float = Math.cos(a);
            var value26: Float = value25 * (!fallStretch ? 5 : 3);
            var bodyScale2: Float = this.bodyScale;
            var tx: Float = sprX + value26 * bodyScale2;
            var spr5: HSprite = this.spr;
            var sprY: Float = spr5.y;
            var value27: Float = Math.sin(a);
            var value28: Float = value27 * (!fallStretch ? 8 : 12);
            var bodyScale3: Float = this.bodyScale;
            var ty: Float = sprY + value28 * bodyScale3;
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
            var value29: Float = tx - e1X;
            @:bypassAccessor e1.x = e1X + value29 * 0.75;
            e1.posChanged = true;
            var e1Y: Float = e1.y;
            var e1Y2: Float = e1.y;
            var value30: Float = ty - e1Y;
            @:bypassAccessor e1.y = e1Y + value30 * 0.75;
            var bodyScale4: Float = this.bodyScale;
            var scaleFactor=bodyScale4 * (1.0 + 0.3 * Math.cos(pr.Game.ME.ftime * 0.031 + i * 0.9));
            e1.posChanged = true;
            @:bypassAccessor e1.scaleX=scaleFactor;
            var bodyScale5: Float = this.bodyScale;
            var sc=1.0+0.3*Math.sin(pr.Game.ME.ftime * 0.042 + i * 1.2);
            e1.posChanged = true;
            @:bypassAccessor e1.scaleY=bodyScale5*(sc+(!fallStretch?0.:0.2));
            var e2: HSprite = this.backParts[i];
            e2.set_visible(this.visible);
            var spr3: HSprite = this.spr;
            var sprX2: Float = spr3.x;
            var dir: Int = this.dir;
            var value31: Float = sprX2 + -dir;
            var value32: Float = Math.cos(a);
            var value33: Float = value32 * (!fallStretch ? 6 : 4);
            var bodyScale6: Float = this.bodyScale;
            var tx1: Float = value31 + value33 * bodyScale6;
            var spr6: HSprite = this.spr;
            var sprY2: Float = spr6.y;
            var value34: Float = Math.sin(a);
            var value35: Float = value34 * (!fallStretch ? 9 : 13);
            var bodyScale7: Float = this.bodyScale;
            var ty1: Float = sprY2 + value35 * bodyScale7;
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
            var value36: Float = tx1 - e2X;
            @:bypassAccessor e2.x = e2X + value36 * 0.75;
            e2.posChanged = true;
            var e2Y: Float = e2.y;
            var e2Y2: Float = e2.y;
            var value37: Float = ty1 - e2Y;
            @:bypassAccessor e2.y = e2Y + value37 * 0.75;
            var bodyScale8: Float = this.bodyScale;
            var scaleFactor=bodyScale8 * (1.0 + 0.3 * Math.cos(pr.Game.ME.ftime * 0.031 + i * 1.7));
            e2.posChanged = true;
            @:bypassAccessor e2.scaleX=scaleFactor;
            var bodyScale9: Float = this.bodyScale;
            var sc=1.0+0.3*Math.sin(pr.Game.ME.ftime * 0.042 + i * 0.7);
            e2.posChanged = true;
            @:bypassAccessor e2.scaleY=bodyScale9*(sc+(!fallStretch?0.:0.2));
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
            var value38: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value39: Float = value38 + (((propsColor >>> 16) : UInt) - value38) * rtChannelWeight1279;
            p.r = Std.int((value39 > 0.0 ? value39 + 0.5 : (value39 < 0.0 ? value39 - 0.5 : 0.0))) / 255.0;
            var value40: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value41: Float = value40 + (((propsColor >>> 8 & 255) : UInt) - value40) * rtChannelWeight1279;
            p.g = Std.int((value41 > 0.0 ? value41 + 0.5 : (value41 < 0.0 ? value41 - 0.5 : 0.0))) / 255.0;
            var value42: Float = (((16777215 : UInt) & 255) : UInt);
            var value43: Float = value42 + (((propsColor & 255) : UInt) - value42) * rtChannelWeight1279;
            p.b = Std.int((value43 > 0.0 ? value43 + 0.5 : (value43 < 0.0 ? value43 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            @:bypassAccessor p.scaleX=@:bypassAccessor p.scaleY=1.+Math.random();
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            @:bypassAccessor p.rotation = Math.random() * 6.28;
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
            var value44: Float = (((16777215 : UInt) >>> 16) : UInt);
            var value45: Float = value44 + (((propsColor2 >>> 16) : UInt) - value44) * rtChannelWeight1304;
            p.r = Std.int((value45 > 0.0 ? value45 + 0.5 : (value45 < 0.0 ? value45 - 0.5 : 0.0))) / 255.0;
            var value46: Float = (((16777215 : UInt) >>> 8 & 255) : UInt);
            var value47: Float = value46 + (((propsColor2 >>> 8 & 255) : UInt) - value46) * rtChannelWeight1304;
            p.g = Std.int((value47 > 0.0 ? value47 + 0.5 : (value47 < 0.0 ? value47 - 0.5 : 0.0))) / 255.0;
            var value48: Float = (((16777215 : UInt) & 255) : UInt);
            var value49: Float = value48 + (((propsColor2 & 255) : UInt) - value48) * rtChannelWeight1304;
            p.b = Std.int((value49 > 0.0 ? value49 + 0.5 : (value49 < 0.0 ? value49 - 0.5 : 0.0))) / 255.0;
            p.setFadeS(0.2 + Math.random() * 0.2, 0.1, 0.5);
            @:bypassAccessor p.scaleX=@:bypassAccessor p.scaleY=1.+Math.random();
            p.gy = -(0.02 + Math.random() * 0.06999999999999999);
            p.dr = Math.random() * 0.1 * (Std.random(2) * 2 - 1);
            p.frictX = p.frictY = 0.9;
            @:bypassAccessor p.rotation = Math.random() * 6.28;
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
                var flag12: Bool = this.visible && !this.onHead;
                e.visible = flag12;
                for (part in (cast e.parts : Array<HSpriteBE>)) {
                    part.visible = flag12;
                }
                if (!this.onHead) {
                    var value50: Float;
                    if (this.spr != null) {
                        value50 = this.spr.x;
                    } else {
                        var cx10: Int = this.cx;
                        var cx11: Float = cx10;
                        var xr2: Float = this.xr;
                        value50 = (cx11 + xr2) * 24.0;
                    }
                    var value51: Float;
                    if (this.spr != null) {
                        value51 = this.spr.y;
                    } else {
                        var cy3: Int = this.cy;
                        var cy4: Float = cy3;
                        var yr6: Float = this.yr;
                        value51 = (cy4 + yr6) * 24.0;
                    }
                    var hei4: Float = this.hei;
                    var value52: Float = value51 - hei4 * 0.5;
                    var body3: en.mob.BootlegHomunculus = this.body;
                    var headX2: Float = body3.get_headX();
                    var body6: en.mob.BootlegHomunculus = this.body;
                    var headY2: Float = body6.get_headY();
                    var cd8: tool.Cooldown = this.cd;
                    var exists: Bool = cd8.fastCheck.exists(1166016512);
                    var value53: Float;
                    if (exists) {
                        value53 = 1.0;
                    } else {
                        var body7: en.mob.BootlegHomunculus = this.body;
                        var value54: Float;
                        if (body7 == null) {
                            value54 = 99999.0;
                        } else {
                            var value55: Float;
                            if (body7 == null) {
                                value55 = 99999.0;
                            } else {
                                var cx12: Int = this.cx;
                                var cx13: Float = cx12;
                                var xr3: Float = this.xr;
                                var value56: Float = cx13 + xr3;
                                var cx14: Int = body7.cx;
                                var cx15: Float = cx14;
                                var xr4: Float = body7.xr;
                                var value57: Float = value56 - (cx15 + xr4);
                                var cy5: Int = this.cy;
                                var cy6: Float = cy5;
                                var yr7: Float = this.yr;
                                var value58: Float = cy6 + yr7;
                                var hei2: Float = this.hei;
                                var value59: Float = value58 - 0.020833333333333332 * hei2;
                                var cy7: Int = body7.cy;
                                var cy8: Float = cy7;
                                var yr8: Float = body7.yr;
                                var value60: Float = cy8 + yr8;
                                var hei3: Float = body7.hei;
                                var value61: Float = value60 - 0.020833333333333332 * hei3;
                                value55 = value57 * value57 + (value59 - value61) * (value59 - value61);
                            }
                            value54 = Math.sqrt(value55);
                        }
                        var skillInf: Rows.MobSkillRow;
                        skillInf = this.skillInf;
                        var skillInfProps: Rows.MobSkillRowProps;
                        skillInfProps = this.skillInf.props;
                        var range: Null<Int> = skillInfProps.range;
                        var value62: Float = value54 / cast(range, Int);
                        value53 = (value62 < 0.0 ? 0.0 : (value62 > 1.0 ? 1.0 : value62));
                    }
                    e.render(value50, value52, headX2, headY2, value53);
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
            var value: Float = Math.atan2(this.dy, this.dx);
            var a1_2: Float = a1;
            while (a1_2 < -3.141592653589793) {
                a1_2 += 6.283185307179586;
            }
            while (a1_2 > 3.141592653589793) {
                a1_2 -= 6.283185307179586;
            }
            var value2: Float = value;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            var value3: Float = a1_2 - value2;
            while (value3 < -3.141592653589793) {
                value3 += 6.283185307179586;
            }
            while (value3 > 3.141592653589793) {
                value3 -= 6.283185307179586;
            }
            this.frict = ((value3 < 0.0 ? -value3 : value3) >= 0.8 ? 0.5 : 0.8);
        }
        super.fixedUpdate();
        var flag: Bool;
        if (this.body != null) {
            var body4: en.mob.BootlegHomunculus = this.body;
            flag = !(body4.life > 0 && !body4.destroyed);
        } else {
            flag = true;
        }
        if (flag) {
            super.kill();
            return;
        }
        var flag2: Bool;
        if (this.cd.fastCheck.exists(1166016512)) {
            var value4: Float = (this.cx + this.xr) * 24.0;
            var value5: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
            var headX: Float = this.body.get_headX();
            var headY: Float = this.body.get_headY();
            flag2 = Math.sqrt((value4 - headX) * (value4 - headX) + (value5 - headY) * (value5 - headY)) <= 36.0;
        } else {
            flag2 = false;
        }
        if (flag2 && !this.cd.fastCheck.exists(1172307968)) {
            var cd2: tool.Cooldown = this.cd;
            cd2._unsetK(1166016512);
            this.onReattach();
        }
        var atk: tool.atk.AttackData;
        if (!this.onHead && this.victim == null && !this.cd.fastCheck.exists(1914699776) && (!this.cd.fastCheck.exists(1912602624) || this.cd.fastCheck.exists(1166016512))) {
            var body5: en.mob.BootlegHomunculus = this.body;
            var reset: tool.Team.TeamIterator;
            if (body5._team == null) {
                reset = null;
            } else {
                var team: tool.Team;
                team = body5._team;
                reset = team.opponentsIterator.reset(team);
            }
            var dh: tool.DecisionHelper<Entity> = new tool.DecisionHelper((cast reset.toArray() : Array<Entity>));
            for (i in 0...(dh.elementsCount)) {
                var dhAll: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                dhAll = cast dh.all;
                var flag3: Bool;
                if (!dh.all[i].out) {
                    var dhAll2: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll2 = cast dh.all;
                    var all: tool.DecisionHelper.DecisionElement<Entity>;
                    all = dh.all[i];
                    var item2: Entity;
                    item2 = all.item;
                    var item3: Entity;
                    item3 = all.item;
                    var flag4: Bool;
                    if (item3.life > 0 && !item3.destroyed && item3.canBeHitBy(this)) {
                        var value6: Float;
                        if (item3 == null) {
                            value6 = 99999.0;
                        } else {
                            var value7: Float;
                            if (item3 == null) {
                                value7 = 99999.0;
                            } else {
                                var cx2: Int;
                                cx2 = (this : WeakHomunculusHead).cx;
                                var cx3: Float;
                                cx3 = (this : WeakHomunculusHead).cx;
                                var xr2: Float;
                                xr2 = (this : WeakHomunculusHead).xr;
                                var value8: Float;
                                value8 = cx3 + (this : WeakHomunculusHead).xr;
                                var cx4: Int;
                                cx4 = item3.cx;
                                var cx5: Float;
                                cx5 = item3.cx;
                                var xr3: Float;
                                xr3 = item3.xr;
                                var value9: Float;
                                value9 = value8 - (cx5 + item3.xr);
                                var cy2: Int;
                                cy2 = (this : WeakHomunculusHead).cy;
                                var cy3: Float;
                                cy3 = (this : WeakHomunculusHead).cy;
                                var yr2: Float;
                                yr2 = (this : WeakHomunculusHead).yr;
                                var value10: Float;
                                value10 = cy3 + (this : WeakHomunculusHead).yr;
                                var hei2: Float;
                                hei2 = (this : WeakHomunculusHead).hei;
                                var value11: Float;
                                value11 = value10 - 0.020833333333333332 * (this : WeakHomunculusHead).hei;
                                var cy4: Int;
                                cy4 = item3.cy;
                                var cy5: Float;
                                cy5 = item3.cy;
                                var yr3: Float;
                                yr3 = item3.yr;
                                var value12: Float;
                                value12 = cy5 + item3.yr;
                                var hei3: Float;
                                hei3 = item3.hei;
                                var value13: Float;
                                value13 = value12 - 0.020833333333333332 * item3.hei;
                                value7 = value9 * value9 + (value11 - value13) * (value11 - value13);
                            }
                            value6 = Math.sqrt(value7);
                        }
                        flag4 = value6 > 4.0;
                    } else {
                        flag4 = true;
                    }
                    if (!flag4 && (this : WeakHomunculusHead).isOpponent(item3) && item3.canBeHitBy(this)) {
                        var is2: Bool;
                        var tr0_var361_2: Bool;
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
                            tr0_var361_2 = (this : WeakHomunculusHead).sightCheckCase(item3.cx - 1, item3.cy, (null : Null<Int>)) || (this : WeakHomunculusHead).sightCheckCase(item3.cx + 1, item3.cy, (null : Null<Int>));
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
                                    tr0_var361_2 = false;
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
                                    tr0_var361_2 = tr0_var361;
                                }
                            } else {
                                var tr0_var598: Int = tr0_var95;
                                var tr0_var599: Int = tr0_var106;
                                var tr0_var600: Int = tr0_var115;
                                var tr0_var601: Int = tr0_var126;
                                var tr0_var61: ((Int, Int) -> Bool) = (tr0_rtFlag0 ? (this : WeakHomunculusHead).isPositionEmptyWithoutOneWay : (this : WeakHomunculusHead).isPositionEmpty);
                                if (!(tr0_var61(tr0_var95, tr0_var106) && tr0_var61(tr0_var115, tr0_var126))) {
                                    tr0_var361_2 = false;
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
                                    tr0_var361_2 = tr0_var626;
                                }
                            }
                        }
                        flag3 = !tr0_var361_2;
                    } else {
                        flag3 = true;
                    }
                } else {
                    flag3 = false;
                }
                if (flag3) {
                    var dhAll3: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll3 = cast dh.all;
                    dh.all[i].out = true;
                }
            }
            for (i2 in 0...(dh.elementsCount)) {
                var dhAll4: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                dhAll4 = cast dh.all;
                var flag5: Bool;
                if (!dh.all[i2].out) {
                    var dhAll5: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll5 = cast dh.all;
                    var all2: tool.DecisionHelper.DecisionElement<Entity>;
                    all2 = dh.all[i2];
                    var item4: Entity;
                    item4 = all2.item;
                    var item5: Entity;
                    item5 = all2.item;
                    var cx12: Int;
                    cx12 = (this : WeakHomunculusHead).cx;
                    var cx13: Float;
                    cx13 = (this : WeakHomunculusHead).cx;
                    var xr6: Float;
                    xr6 = (this : WeakHomunculusHead).xr;
                    var value14: Float;
                    value14 = (cx13 + (this : WeakHomunculusHead).xr) * 24.0;
                    var cx14: Int;
                    cx14 = item5.cx;
                    var cx15: Float;
                    cx15 = item5.cx;
                    var xr7: Float;
                    xr7 = item5.xr;
                    var value15: Float;
                    value15 = value14 - (cx15 + item5.xr) * 24.0;
                    flag5 = (value15 < 0.0 ? -value15 : value15) > 48.0 || ((this : WeakHomunculusHead).cy + (this : WeakHomunculusHead).yr) * 24.0 - (this : WeakHomunculusHead).hei * 0.5 < item5.get_headY() - 36.0 - (this : WeakHomunculusHead).radius || (item5.cy + item5.yr) * 24.0 + 15.0 < ((this : WeakHomunculusHead).cy + (this : WeakHomunculusHead).yr) * 24.0 - (this : WeakHomunculusHead).hei * 0.5;
                } else {
                    flag5 = false;
                }
                if (flag5) {
                    var dhAll6: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll6 = cast dh.all;
                    dh.all[i2].out = true;
                }
            }
            for (i3 in 0...(dh.elementsCount)) {
                var dhAll7: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                dhAll7 = cast dh.all;
                var flag6: Bool;
                if (!dh.all[i3].out) {
                    var dhAll8: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll8 = cast dh.all;
                    var all3: tool.DecisionHelper.DecisionElement<Entity>;
                    all3 = dh.all[i3];
                    var item6: Entity;
                    item6 = all3.item;
                    var item7: Entity;
                    item7 = all3.item;
                    var cd3: tool.Cooldown;
                    cd3 = (this : WeakHomunculusHead).cd;
                    if ((this : WeakHomunculusHead).cd.fastCheck.exists(1166016512)) {
                        var body3: en.mob.BootlegHomunculus;
                        body3 = (this : WeakHomunculusHead).body;
                        var dir: Int = (item7 == null ? body3.dir : ((body3.cx + body3.xr) * 24.0 > (item7.cx + item7.xr) * 24.0 ? -1 : 1));
                        flag6 = dir == (this : WeakHomunculusHead).comeBackDir;
                    } else {
                        flag6 = false;
                    }
                } else {
                    flag6 = false;
                }
                if (flag6) {
                    var dhAll9: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll9 = cast dh.all;
                    dh.all[i3].out = true;
                }
            }
            for (i4 in 0...(dh.elementsCount)) {
                var dhAll10: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                dhAll10 = cast dh.all;
                if (!dh.all[i4].out) {
                    var dhAll11: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll11 = cast dh.all;
                    var all4: tool.DecisionHelper.DecisionElement<Entity>;
                    all4 = dh.all[i4];
                    var score: Float;
                    score = all4.score;
                    var dhAll12: Array<tool.DecisionHelper.DecisionElement<Entity>>;
                    dhAll12 = cast dh.all;
                    var all5: tool.DecisionHelper.DecisionElement<Entity>;
                    all5 = dh.all[i4];
                    var item8: Entity;
                    item8 = all5.item;
                    var item9: Entity;
                    item9 = all5.item;
                    var value16: Float;
                    if (item9 == null) {
                        value16 = 99999.0;
                    } else {
                        var value17: Float;
                        if (item9 == null) {
                            value17 = 99999.0;
                        } else {
                            var cx20: Int;
                            cx20 = (this : WeakHomunculusHead).cx;
                            var cx21: Float;
                            cx21 = (this : WeakHomunculusHead).cx;
                            var xr10: Float;
                            xr10 = (this : WeakHomunculusHead).xr;
                            var value18: Float;
                            value18 = cx21 + (this : WeakHomunculusHead).xr;
                            var cx22: Int;
                            cx22 = item9.cx;
                            var cx23: Float;
                            cx23 = item9.cx;
                            var xr11: Float;
                            xr11 = item9.xr;
                            var value19: Float;
                            value19 = value18 - (cx23 + item9.xr);
                            var cy12: Int;
                            cy12 = (this : WeakHomunculusHead).cy;
                            var cy13: Float;
                            cy13 = (this : WeakHomunculusHead).cy;
                            var yr6: Float;
                            yr6 = (this : WeakHomunculusHead).yr;
                            var value20: Float;
                            value20 = cy13 + (this : WeakHomunculusHead).yr;
                            var hei6: Float;
                            hei6 = (this : WeakHomunculusHead).hei;
                            var value21: Float;
                            value21 = value20 - 0.020833333333333332 * (this : WeakHomunculusHead).hei;
                            var cy14: Int;
                            cy14 = item9.cy;
                            var cy15: Float;
                            cy15 = item9.cy;
                            var yr7: Float;
                            yr7 = item9.yr;
                            var value22: Float;
                            value22 = cy15 + item9.yr;
                            var hei7: Float;
                            hei7 = item9.hei;
                            var value23: Float;
                            value23 = value22 - 0.020833333333333332 * item9.hei;
                            value17 = value19 * value19 + (value21 - value23) * (value21 - value23);
                        }
                        value16 = Math.sqrt(value17);
                    }
                    all4.score = score + -value16 * 0.5;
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
        var flag7: Bool;
        if (this.attachedToBody && !this.cd.fastCheck.exists(1166016512)) {
            var body6: en.mob.BootlegHomunculus = this.body;
            var value24: Float;
            if (body6 == null) {
                value24 = 99999.0;
            } else {
                var value25: Float;
                if (body6 == null) {
                    value25 = 99999.0;
                } else {
                    var ctlHalf = 0.020833333333333332;
                    var value26: Float;
                    value26 = this.cx + this.xr - (body6.cx + body6.xr);
                    var value27: Float;
                    value27 = this.cy + this.yr - ctlHalf * this.hei - (body6.cy + body6.yr - ctlHalf * body6.hei);
                    value25 = value26 * value26 + value27 * value27;
                }
                value24 = Math.sqrt(value25);
            }
            flag7 = value24 >= cast(this.skillInf.props.distance, Float);
        } else {
            flag7 = false;
        }
        if (flag7) {
            if (this.victim != null) {
                super.kill();
                this.body.kill();
            } else {
                this.comeBack();
            }
        }
        if (this.victim != null) {
            var victim: Entity = this.victim;
            if (victim.life <= 0 || victim.destroyed) {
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
            var bodyScale: Float = (this : WeakHomunculusHead).bodyScale;
            var value28: Float = (1.0 - (this : WeakHomunculusHead).bodyScale) * 0.3;
            (this : WeakHomunculusHead).bodyScale = bodyScale + value28;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.WeakHomunculusHead.__eclids;
    }

    public dynamic function onReattach(): Void {
    }
}
