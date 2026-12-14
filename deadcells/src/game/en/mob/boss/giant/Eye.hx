// This file has been completely decompiled.
package en.mob.boss.giant;

import cine.GiantDeath;
import cine.GiantDeath4;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpritePivot;
import ui.LifeBar;
class Eye extends en.Mob {
    public static var __eclids: Array<Int> = [35089, 32068, 38538];
    public static var __clid: Int = hxbit.Serializer.registerClass(en.mob.boss.giant.Eye);

    public var giant: en.mob.boss.Giant;
    public var poppedOut: Bool;
    public var stableTime: Float;
    public var poppingIn: Bool;
    public var right: Bool;
    public var levelUpSteps: Array<{ var cond: (Void -> Bool); var curLB: Int; var lifeStep: Float; }>;
    public var nerve: HSprite;
    public var dropAmmoOnNextUpdate: Bool;
    public var vx: tool.SmoothDamp.Ref;
    public var vy: tool.SmoothDamp.Ref;

    public function new(giant: en.mob.boss.Giant, damageTier: Int, lifeTier: Int) {
        this.vy = new tool.SmoothDamp.Ref(0.0);
        this.vx = new tool.SmoothDamp.Ref(0.0);
        super(giant._level, giant.cx, giant.cy, "GiantEye", damageTier, lifeTier);
        this.giant = giant;
        this.radius = 24.0;
        super.disableAllPhysics(true);
        super.setAffectS(5, 99999.0, 0.0, null);
        this.hasGravity = true;
        this.gravity = 0.065 * 2.0;
        this.frict = 0.85;
        this.stableTime = 99999.0;
        this.poppedOut = false;
        super.set_targetable(false);
        super.setAffectResist(133, 1.0);
        super.setAffectResist(23, 1.0);
        super.setAffectResist(46, 1.0);
        super.setAffectResist(15, 1.0);
        super.setAffectResist(24, 1.0);
        if (pr.Game.ME.user.br_numActivated() >= 1) {
            giant.bossLevel = 2;
            super.initLife(this.maxLife * 0.75, null);
        }
    }

    public static function create(giant: en.mob.boss.Giant, damageTier: Int, lifeTier: Int): en.mob.boss.giant.Eye {
        var e: en.mob.boss.giant.Eye = new en.mob.boss.giant.Eye(giant, damageTier, lifeTier);
        e.init();
        return e;
    }

    public override function tryToPreventDeath(a: tool.atk.AttackData, prevLife: Float): Bool {
        var var11: User;
        var var40: User;
        super.tryToPreventDeath(a, prevLife);
        this.giant.leftHand.lockAiS(99999.0);
        this.giant.rightHand.lockAiS(99999.0);
        this.giant.leftHand.resetAction();
        this.giant.rightHand.resetAction();
        this.giant.leftHand.setAffectS(5, 99999.0, 0.0, null);
        this.giant.rightHand.setAffectS(5, 99999.0, 0.0, null);
        if (this._level == null) {
            var11 = null;
        } else {
            var11 = this._level.game.user;
        }
        var br_numActivated2: Int = var11.br_numActivated();
        if (br_numActivated2 == 4) {
            if (this._level == null) {
                var40 = null;
            } else {
                var40 = this._level.game.user;
            }
            if (!var40.itemMeta.hasPermanentItem("BossRune5") && !this._level.game.hero.inventory.hasAspect() && !this._level.game.get_isInSubMode()) {
                new GiantDeath4(this._level.game.hero);
            } else {
                new GiantDeath(this._level.game.hero);
            }
        } else {
            new GiantDeath(this._level.game.hero);
        }
        this.life = 1;
        super.notifyHeroOfDeath();
        return false;
    }

    public function updateScale(): Void {
        if (this.poppedOut) {
            var t: Float = 1.0;
            var q: Float = this.stableTime;
            if (q > 1.0) {
                q = 1.0;
            }
            var r: Float = 1.0 - q;
            var r1: Float = 1.0 - r * r;
            var spr2: HSprite = this.spr;
            spr2.posChanged = true;
            spr2.scaleX = q;
            spr2.posChanged = true;
            spr2.scaleY = q;
        } else {
            var var3: Float = this.stableTime / 0.5;
            var var31: Float = (var3 > 1.0 ? 1.0 : var3);
            var var17: Float = 1.0 - var31 * var31;
            var spr3: HSprite = this.spr;
            spr3.posChanged = true;
            spr3.scaleX = var17;
            spr3.posChanged = true;
            spr3.scaleY = var17;
        }
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.lib.get("atlas/giant.atlas"), "eye", 0.5, 0.5, null, null, null, null);
        this.spr.get_anim().play("eyePulse", 99999, null);
        var get2: SpriteLib = Assets.lib.get("atlas/giant.atlas");
        var var32: Null<Int> = 0;
        var var34: Null<Float> = 0.5;
        var var36: Null<Float> = 0.0;
        if (var36 == null) {
            var36 = 0.0;
        }
        if (var34 == null) {
            var34 = 0.0;
        }
        if (var32 == null) {
            var32 = 0;
        }
        var hSprite: HSprite = new HSprite(get2, "eyeNerve", var32, null);
        if (null != null) {
            null.addChild(hSprite);
        }
        var pivot2: SpritePivot = hSprite.pivot;
        pivot2.centerFactorX = cast(var34, Float);
        pivot2.centerFactorY = cast(var36, Float);
        pivot2.usingFactor = true;
        pivot2.isUndefined = false;
        if (null != null) {
            hSprite.smooth = null;
        }
        this.nerve = hSprite;
        this.updateScale();
    }

    public override function getMobSprites(): Array<h2d.Drawable> {
        return super.getMobSprites().concat([this.nerve]);
    }

    public override function init(): Void {
        super.init();
        this.levelUpSteps = ([] : Array<{ var cond: (Void -> Bool); var curLB: Int; var lifeStep: Float; }>);
        this.levelUpSteps.push(cast { curLB: 1, lifeStep: 0.75, cond: null });
        this.levelUpSteps.push(cast { curLB: 2, lifeStep: 0.5, cond: null });
        this.disableDeathSplatter = true;
    }

    public override function canReceiveAttack(a: tool.atk.AttackData): Bool {
        if (this.giant.isReady() && !this._level.game.hasCinematic()) {
            return this.poppedOut;
        }
        return false;
    }

    public override function canBeHitBy(a: Entity): Bool {
        if (super.canBeHitBy(a) && this.giant.isReady() && !this._level.game.hasCinematic()) {
            return this.poppedOut;
        }
        return false;
    }

    public override function onLeaveMap(): Void {
    }

    public function popOut(right: Bool): Void {
        var orig: h2d.col.Point;
        this.right = right;
        this.poppedOut = true;
        super.set_targetable(true);
        if (right) {
            orig = this.giant.rightEyePoint;
        } else {
            orig = this.giant.leftEyePoint;
        }
        super.setPosPixel(orig.x, orig.y + this.hei * 0.5);
        super.removeAllAffects(5);
        this.stableTime = 0.0;
    }

    public function popIn(): Void {
        this.dropAmmoOnNextUpdate = true;
        this.poppedOut = false;
        this.poppingIn = true;
        super.set_targetable(false);
        super.setAffectS(5, 99999.0, 0.0, null);
        super.cleanDOT();
        this.stableTime = 0.0;
    }

    public override function canBeGrabbedByHomunculus(): Bool {
        if (super.canBeGrabbedByHomunculus()) {
            return this.poppedOut;
        }
        return false;
    }

    public override function fixedUpdate(): Void {
        var orig: h2d.col.Point;
        var a: Float;
        var origX: Float;
        var origY: Float;
        var var65: Float;
        var var73: Float;
        var d: Float;
        var maxLength: Float;
        var q: Float;
        var var142: Float;
        var var141: Float;
        if (this.right) {
            orig = this.giant.rightEyePoint;
        } else {
            orig = this.giant.leftEyePoint;
        }
        if (!this.poppedOut && this.poppingIn) {
            if (this.smoothMove(orig.x, orig.y, 0.15)) {
                this.poppingIn = false;
            }
            this.hasGravity = false;
        } else {
            if (!this.poppedOut) {
                super.setPosPixel(orig.x, orig.y + this.hei * 0.5);
                this.hasGravity = false;
            } else {
                this.hasGravity = true;
                a = Math.atan2(orig.y - ((this.cy + this.yr) * 24.0 - this.hei * 0.5), orig.x - (this.cx + this.xr) * 24.0);
                origX = orig.x;
                origY = orig.y;
                var65 = (this.cx + this.xr) * 24.0;
                var73 = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
                d = Math.sqrt((var65 - origX) * (var65 - origX) + (var73 - origY) * (var73 - origY));
                maxLength = 48.0;
                q = d / maxLength;
                if (q < 0.0) {
                    var142 = 0.0;
                } else {
                    var141 = (q > 1.0 ? 1.0 : q);
                    var142 = var141;
                }
                var142 *= 0.2;
                q = var142;
                this.dx += Math.cos(a) * q;
                this.dy += Math.sin(a) * q;
                this.dx += Math.cos(this.stableTime * 2.0) * 0.02;
            }
        }
        super.fixedUpdate();
        for (slu in this.levelUpSteps) {
            if (slu.curLB == this.giant.bossLevel && super.getLifeRatio() < slu.lifeStep && (slu.cond == null || slu.cond())) {
                this.giant.prepareLevelUp();
                break;
            }
        }
        if (this.dropAmmoOnNextUpdate) {
            en.loot.Ammo.dropFromEntity(this, null, null);
            this.dropAmmoOnNextUpdate = false;
        }
    }

    public function smoothMove(px: Float, py: Float, time: Float): Bool {
        var var4: Float = px - (this.cx + this.xr) * 24.0;
        var var27: Float = py - ((this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var dist: Float = Math.sqrt(var4 * var4 + var27 * var27) / 24.0;
        if (dist < 0.1) {
            return true;
        }
        var dt: Float = 0.03333333333333333;
        tool.SmoothDamp.update((this.cx + this.xr) * 24.0 / 24.0, px / 24.0, this.vx, time, Math.POSITIVE_INFINITY, dt);
        tool.SmoothDamp.update(((this.cy + this.yr) * 24.0 - this.hei * 0.5) / 24.0, py / 24.0, this.vy, time, Math.POSITIVE_INFINITY, dt);
        this.dx = this.vx.value / 30.0;
        this.dy = this.vy.value / 30.0;
        return false;
    }

    public override function postUpdate(): Void {
        var orig: h2d.col.Point;
        var var35: h2d.col.IPoint;
        var var47: Bool;
        var var198: Float;
        var get2: tool.Cooldown.CdInst;
        var cdInst: tool.Cooldown.CdInst;
        var var216: Bool;
        super.postUpdate();
        if (this.lifeBar != null) {
            var lifeBar2: LifeBar = this.lifeBar;
            lifeBar2.visible = false;
            lifeBar2.outline.visible = lifeBar2.lastMax.visible = lifeBar2.bar.visible = lifeBar2.bg.visible = lifeBar2.visible;
            for (var54 in lifeBar2.lines) {
                var54.visible = lifeBar2.visible;
            }
        }
        this.stableTime += super.get_tmod() / 30.0;
        var spr2: HSprite = this.spr;
        spr2.posChanged = true;
        spr2.y -= this.hei * 0.5;
        this.updateScale();
        if (this.right) {
            orig = this.giant.rightEyePoint;
        } else {
            orig = this.giant.leftEyePoint;
        }
        var nerve3: HSprite = this.nerve;
        nerve3.posChanged = true;
        nerve3.x = orig.x;
        nerve3.posChanged = true;
        nerve3.y = orig.y;
        var a: Float = Math.atan2(this.spr.y - orig.y, this.spr.x - orig.x);
        var nerve4: HSprite = this.nerve;
        nerve4.posChanged = true;
        nerve4.rotation = a - Math.PI * 0.5;
        if (this.right) {
            orig = this.giant.rightEyePoint;
        } else {
            orig = this.giant.leftEyePoint;
        }
        var origX: Float = orig.x;
        var origY: Float = orig.y;
        var var93: Float = (this.cx + this.xr) * 24.0;
        var var101: Float = (this.cy + this.yr) * 24.0 - this.hei * 0.5;
        var d: Float = Math.sqrt((var93 - origX) * (var93 - origX) + (var101 - origY) * (var101 - origY));
        var nerve5: HSprite = this.nerve;
        var nerve2: HSprite = this.nerve;
        if (!nerve2.destroyed && nerve2.lib != null && nerve2.groupName != null && nerve2.frameData != null) {
            var frameData2: FrameData = nerve2.frameData;
            nerve2.rawTile.setPosition(frameData2.x, frameData2.y);
            nerve2.rawTile.setSize(frameData2.wid, frameData2.hei);
            var realX2: Float = frameData2.realX;
            var realY2: Float = frameData2.realY;
            var realWid2: Float = frameData2.realWid;
            var realHei2: Float = frameData2.realHei;
            var35 = new h2d.col.IPoint();
            if (!nerve2.pivot.isUndefined && !nerve2.pivot.usingFactor) {
                var35.x = -Std.int(nerve2.pivot.coordX + realX2);
                var35.y = -Std.int(nerve2.pivot.coordY + realY2);
            } else {
                if (!nerve2.pivot.isUndefined && nerve2.pivot.usingFactor) {
                    var35.x = -Std.int(realWid2 * nerve2.pivot.centerFactorX + realX2);
                    var35.y = -Std.int(realHei2 * nerve2.pivot.centerFactorY + realY2);
                }
            }
        } else {
            var rawTileWidth: Float = nerve2.rawTile.width;
            var rawTileHeight: Float = nerve2.rawTile.height;
            var35 = new h2d.col.IPoint();
            if (!nerve2.pivot.isUndefined && !nerve2.pivot.usingFactor) {
                var35.x = -Std.int(nerve2.pivot.coordX);
                var35.y = -Std.int(nerve2.pivot.coordY);
            } else {
                if (!nerve2.pivot.isUndefined && nerve2.pivot.usingFactor) {
                    var35.x = -Std.int(rawTileWidth * nerve2.pivot.centerFactorX);
                    var35.y = -Std.int(rawTileHeight * nerve2.pivot.centerFactorY);
                }
            }
        }
        nerve2.rawTile.dx = var35.x;
        nerve2.rawTile.dy = var35.y;
        nerve5.posChanged = true;
        nerve5.scaleY = d / nerve2.rawTile.height;
        var nerve6: HSprite = this.nerve;
        nerve6.posChanged = true;
        nerve6.scaleX = this.spr.scaleX;
        if (this.poppedOut && !this.poppingIn) {
            var cd2: tool.Cooldown = this.cd;
            var var191: Float = 0.03 * this.cd.baseFps;
            if (cd2.fastCheck.exists(-1629487104)) {
                var47 = true;
            } else {
                var198 = Math.ffloor(var191 * 1000.0) / 1000.0;
                get2 = cd2.fastCheck.get(-1629487104);
                if (get2 == null || var198 >= get2.frames || !false) {
                    if (var198 <= 0.0 && get2 != null) {
                        if (get2 != null) {
                            cd2.cdList.remove(get2);
                            get2.frames = 0.0;
                            cd2.fastCheck.remove(get2.k);
                        }
                    } else {
                        if (get2 != null) {
                            get2.frames = var198;
                        } else {
                            cdInst = new tool.Cooldown.CdInst(-1629487104, var198);
                            cd2.fastCheck.set(-1629487104, cdInst);
                            cd2.cdList.push(cdInst);
                        }
                    }
                }
                var47 = false;
            }
            var216 = !var47;
        } else {
            var216 = false;
        }
        if (var216) {
            this.giant.fxEyeSmoke((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, 12847369);
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.mob.boss.giant.Eye.__eclids;
    }

    public override function getCLID(): Int {
        return en.mob.boss.giant.Eye.__clid;
    }

    public override function serialize(__ctx: hxbit.Serializer): Void {
        super.serialize(__ctx);
        __ctx.addKnownRef(this.giant);
        var var5: Int = (this.poppedOut ? 1 : 0);
        var out2: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out2.pos) == (@:privateAccess out2.size)) {
            (@:privateAccess out2.__expand(0));
        }
        var b2: hl.Bytes = (@:privateAccess out2.b);
        var pos2: Int = (@:privateAccess out2.pos);
        @:privateAccess out2.pos = pos2 + 1;
        b2[pos2] = var5;
        var stableTime2: Float = this.stableTime;
        var out3: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out3.size) < (@:privateAccess out3.pos) + 4) {
            (@:privateAccess out3.__expand(0));
        }
        if ((@:privateAccess out3.pos) & 3 == 0) {
            (@:privateAccess out3.b).setF32((@:privateAccess out3.pos), stableTime2);
        } else {
            var bytesAlignBuffer: hl.Bytes = (@:privateAccess haxe.io.Bytes.alignBuffer);
            bytesAlignBuffer.setF32(0, stableTime2);
            ((@:privateAccess out3.b)).blit((@:privateAccess out3.pos), (@:privateAccess haxe.io.Bytes.alignBuffer), 0, 4);
        }
        @:privateAccess out3.pos += 4;
        var var43: Int = (this.poppingIn ? 1 : 0);
        var out4: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out4.pos) == (@:privateAccess out4.size)) {
            (@:privateAccess out4.__expand(0));
        }
        var b3: hl.Bytes = (@:privateAccess out4.b);
        var pos3: Int = (@:privateAccess out4.pos);
        @:privateAccess out4.pos = pos3 + 1;
        b3[pos3] = var43;
        var var53: Int = (this.right ? 1 : 0);
        var out5: haxe.io.BytesBuffer = __ctx.out;
        if ((@:privateAccess out5.pos) == (@:privateAccess out5.size)) {
            (@:privateAccess out5.__expand(0));
        }
        var b4: hl.Bytes = (@:privateAccess out5.b);
        var pos4: Int = (@:privateAccess out5.pos);
        @:privateAccess out5.pos = pos4 + 1;
        b4[pos4] = var53;
    }

    public override function getSerializeSchema(): hxbit.Schema {
        var schema: hxbit.Schema = super.getSerializeSchema();
        schema.fieldsNames.push("giant");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PSerializable("en.mob.boss.Giant"));
        schema.fieldsNames.push("poppedOut");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("stableTime");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PFloat);
        schema.fieldsNames.push("poppingIn");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.fieldsNames.push("right");
        schema.fieldsTypes.push(hxbit.PropTypeDesc.PBool);
        schema.isFinal = hxbit.Serializer.isClassFinal(en.mob.boss.giant.Eye.__clid);
        return schema;
    }

    public override function unserializeInit(): Void {
        super.unserializeInit();
        this.vx = new tool.SmoothDamp.Ref(0.0);
        this.vy = new tool.SmoothDamp.Ref(0.0);
    }

    public override function unserialize(__ctx: hxbit.Serializer): Void {
        super.unserialize(__ctx);
        this.giant = (cast __ctx.getRef(en.mob.boss.Giant, en.mob.boss.Giant.__clid) : en.mob.boss.Giant);
        var input2: haxe.io.Bytes = __ctx.input;
        var inPos2: Int = __ctx.inPos;
        __ctx.inPos = inPos2 + 1;
        this.poppedOut = input2.get(inPos2) != 0;
        var float: Float = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos += 4;
        this.stableTime = float;
        var input3: haxe.io.Bytes = __ctx.input;
        var inPos3: Int = __ctx.inPos;
        __ctx.inPos = inPos3 + 1;
        this.poppingIn = input3.get(inPos3) != 0;
        var input4: haxe.io.Bytes = __ctx.input;
        var inPos4: Int = __ctx.inPos;
        __ctx.inPos = inPos4 + 1;
        this.right = input4.get(inPos4) != 0;
    }
}
