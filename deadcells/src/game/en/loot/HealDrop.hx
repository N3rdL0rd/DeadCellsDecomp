// This file has been completely decompiled.
package en.loot;

import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class HealDrop extends en.Loot {
    public static function create(lvl: pr.Level, x: Int, y: Int, healPct: Float): en.loot.HealDrop {
        var e: en.loot.HealDrop = new en.loot.HealDrop(lvl, x, y, healPct);
        e.init();
        return e;
    }

    public static var __eclids: Array<Int> = [53189, 35645, 38538];

    @:s public var dr: Float;
    @:s public var healPct: Float;

    public function new(lvl: pr.Level, x: Int, y: Int, healPct: Float) {
        super(lvl, x, y);
        this.healPct = healPct;
        this.magnetDist = 3.0;
        this.tailColor = 16749082;
        if (this.spr != null) {
            var sprPivot: SpritePivot = this.spr.pivot;
            sprPivot.centerFactorX = 0.5;
            sprPivot.centerFactorY = 1.0;
            sprPivot.usingFactor = true;
            sprPivot.isUndefined = false;
        }
        @:bypassAccessor this.floating = false;
        this.needSightToMagnet = false;
        this.detectsWater = false;
        this._level.fx.lootSpawn(this, 0.5, 1, cast(this.tailColor, Int));
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(371195904, 0.6 * this.cd.baseFps, false);
        var cd3: tool.Cooldown = this.cd;
        cd3._setF(455081984, (1.0 + Math.random()) * cd3.baseFps, false);
        this.radius = 4.0;
        this.hei = 4.0;
        this.dy = -(0.9 + Math.random() * 0.09999999999999998);
        this.frict = 0.92 + Math.random() * 0.039999999999999925;
    }

    public override function initGfx(): Void {
        super.initGfx();
        super.initSprite(Assets.gameElements, "redPotionSmall", 0.5, 0.5, null, null, null, null);
        super.setDepth(Const.DP_FOREGROUND);
        var spr2: HSprite = this.spr;
        var chooseFrame:Int->Int = null;
            if (!spr2.destroyed && spr2.lib != null && spr2.groupName != null) {
            var overrideLib:SpriteLib = null;
                var groupName: String = spr2.groupName;
            var chooseFrame2: ((Int) -> Int) = (chooseFrame == null ? Std.random : chooseFrame);
            var lib: SpriteLib = spr2.lib;
            var firstFrame:Int = 0;
                if (groupName == null || firstFrame < 0 || !lib.groups.exists(groupName) || (lib.groups.get(groupName) : LibGroup).frames.length <= firstFrame) {
                throw "Unknown group " + groupName;
            }
            var currentGroup: LibGroup = (groupName == null ? lib.currentGroup : lib.groups.get(groupName));
            var n: Int = (chooseFrame2 == null ? Std.random : chooseFrame2)(currentGroup.frames.length);
                        spr2.set(overrideLib, groupName, n);
        }
        var spr3: HSprite = this.spr;
        var rotation: Float = Math.random() * 0.4 * (Std.random(2) * 2 - 1);
        spr3.rotation = rotation;
        this.dr = (0.4 + Math.random() * 0.19999999999999996) * (Std.random(2) * 2 - 1);
    }

    public override function onDropAsLoot(): Void {
        super.onDropAsLoot();
        var la: level.LevelAudio = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        la.playEventAt((cast loader.loadCache("sfx/inter/drop_food.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
    }

    public override function onLand(floors: Float): Void {
        super.onLand(floors);
        this.dr *= -0.3;
        var spr: HSprite = this.spr;
        spr.rotation *= 0.75;
        var sprPivot: SpritePivot = this.spr.pivot;
        sprPivot.centerFactorX = 0.5;
        sprPivot.centerFactorY = 1.0;
        sprPivot.usingFactor = true;
        sprPivot.isUndefined = false;
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(459276288, 99999.0 * this.cd.baseFps, false);
        if (!this.cd._hasSetF(461373440, 99999.0 * this.cd.baseFps, false)) {
            this.dy = -(0.15 + Math.random() * 0.05000000000000002);
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (!this.cd.fastCheck.exists(455081984) && !this._level.game.hasCinematic()) {
            var cd2: tool.Cooldown = this.cd;
            var cdB: tool.Cooldown = this.cd;
            cd2._setF(455081984, (0.7 + Math.random() * 0.5) * cdB.baseFps, false);
            this._level.fx.moneyShine((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        }
        if (!this.cd.fastCheck.exists(459276288)) {
            var spr2: HSprite = this.spr;
            spr2.y -= 8.0;
        } else {
            var e = this;
            var dr2: Float = e.dr;
            var value: Float = 0.0;
            var sprRotation: Float = this.spr.rotation;
            while (value < -3.141592653589793) {
                value += 6.283185307179586;
            }
            while (value > 3.141592653589793) {
                value -= 6.283185307179586;
            }
            var sprRotation2: Float = sprRotation;
            while (sprRotation2 < -3.141592653589793) {
                sprRotation2 += 6.283185307179586;
            }
            while (sprRotation2 > 3.141592653589793) {
                sprRotation2 -= 6.283185307179586;
            }
            var value2: Float = value - sprRotation2;
            while (value2 < -3.141592653589793) {
                value2 += 6.283185307179586;
            }
            while (value2 > 3.141592653589793) {
                value2 -= 6.283185307179586;
            }
            e.dr = dr2 + value2 * 0.15;
        }
        this.dr *= Math.pow(0.94, super.get_tmod());
        var spr3: HSprite = this.spr;
        var rotation: Float = this.spr.rotation + this.dr * super.get_tmod();
        while (rotation < -3.141592653589793) {
            rotation += 6.283185307179586;
        }
        while (rotation > 3.141592653589793) {
            rotation -= 6.283185307179586;
        }
        spr3.rotation = rotation;
    }

    public override function pickUp(h: en.Hero): Void {
        super.pickUp(h);
        var value: Float = h.maxLife * this.healPct;
        new pow.Heal(h, Const.getIdealMobTier(Std.int((value > 0.0 ? value + 0.5 : (value < 0.0 ? value - 0.5 : 0.0)))), null, null);
        this._level.fx.pickUpLeech((this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/inter/pick_flask.wav", hxd.res.Sound) : hxd.res.Sound), null, null, null);
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.loot.HealDrop.__eclids;
    }
}
