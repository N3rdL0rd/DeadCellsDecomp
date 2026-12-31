// This file has been completely decompiled.
package en.inter;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;

class RockPile extends en.Interactive {
    public static var __eclids: Array<Int> = [3848, 47977, 38538];

    public var blocks: Array<{ var dx: Float; var dy: Float; var e: HSprite; var fixed: Bool; var onGround: Bool; var x: Float; var y: Float; }>;
    public var rockColor: Int = 3237767;
    public var hole: tool.FPoint;

    public function new(lvl: pr.Level, x: Int, y: Int) {
        super(lvl, x, y);
        this.xr = 0.5;
        this.hei = 48.0;
        this.radius = this.hei * 0.5;
        super.disableAllPhysics();
    }

    public override function initGfx(): Void {
        super.initGfx();
        this.hole = new tool.FPoint((this.cx + this.xr) * 24.0 - 16.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5 - 9.0);
        super.initSprite(this._level.slib, "gravats", 0.5, 1.0, Const.DP_ROOM_BACK, null, null, null);
        var e: HSprite;
        this.blocks = ([] : Array<{ var dx: Float; var dy: Float; var e: HSprite; var fixed: Bool; var onGround: Bool; var x: Float; var y: Float; }>);
        var n: Int = 10;
        for (i in 0...n) {
            var a: Float;
            a = i / (n - 1) * 6.28 + Math.random() * 0.3 * (Std.random(2) * 2 - 1);
            var d: Float;
            d = 3.0 + Math.random() * 10.0;
            var slib: SpriteLib;
            slib = this._level.slib;
            var rtSpriteRandom: ((Int) -> Int) = null;
            var rtSpriteParent: h2d.Object = null;
            var rtSpriteZero: Int = 0;
            if (rtSpriteZero < 0 || !slib.groups.exists("gravatsParticle") || (slib.groups.get("gravatsParticle") : LibGroup).frames.length <= rtSpriteZero) {
                throw "Unknown group " + "gravatsParticle";
            }
            var n2: Null<Int> = (rtSpriteRandom == null ? Std.random : rtSpriteRandom)((slib.groups.get("gravatsParticle") : LibGroup).frames.length);
            var rtSpriteSmooth: Null<Bool> = null;
            if (n2 == null) {
                n2 = 0;
            }
            e = new HSprite(slib, "gravatsParticle", n2);
            if (rtSpriteParent != null) {
                rtSpriteParent.addChild(e);
            }
            var ePivot: SpritePivot;
            ePivot = e.pivot;
            ePivot.centerFactorX = 0.0;
            ePivot.centerFactorY = 0.0;
            ePivot.usingFactor = true;
            ePivot.isUndefined = false;
            if (rtSpriteSmooth != null) {
                e.smooth = rtSpriteSmooth;
            }
            this._level.scroller.addChildAt(e, Const.DP_ROOM_BACK_FX);
            var value: Float;
            value = Math.random() * 0.3;
            var value2: Float;
            value2 = Std.random(2) * 2 - 1;
            e.rotation = value * value2;
            var scaleX: Float;
            scaleX = 0.9 + Math.random() * 0.20000000000000007;
            e.scaleX = scaleX;
            e.scaleY = scaleX;
            var ePivot2: SpritePivot;
            ePivot2 = e.pivot;
            ePivot2.centerFactorX = 0.5;
            ePivot2.centerFactorY = 0.5;
            ePivot2.usingFactor = true;
            ePivot2.isUndefined = false;
            if (i == 0) {
                e.x = this.hole.x;
                e.y = this.hole.y;
                                e.set(null, "gravatsRock");
            } else {
                var x2: Float;
                x2 = this.hole.x + Math.cos(a) * d + Math.random() * 8.0 * (Std.random(2) * 2 - 1);
                var y2: Float;
                y2 = this.hole.y + Math.sin(a) * d + Math.random() * 8.0 * (Std.random(2) * 2 - 1);
                e.x = x2;
                e.y = y2;
            }
            this.blocks.push({ e: e, x: e.x, y: e.y, fixed: true, onGround: false, dx: cast 0, dy: cast 0 });
        }
    }

    public override function dispose(): Void {
        super.dispose();
        for (e in this.blocks) {
            var eE: HSprite;
            eE = e.e;
            if (eE != null && eE.parent != null) {
                eE.parent.removeChild(eE);
            }
        }
        this.blocks = null;
    }

    public function shakeForS(t: Float): Void {
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(1163919360, t * this.cd.baseFps, false);
    }

    public function explode(): Void {
        for (e in this.blocks) {
            e.fixed = false;
            e.dx = -(5.0 + Math.random() * 10.0);
            e.dy = -(2.0 + Math.random() * 6.0);
        }
    }

    public override function postUpdate(): Void {
    var story: tool.StoryManager = (this._level == null ? null : this._level.game.user).story;
    var counter: Null<Int>;
    if (story.counters.exists("kingKilled")) {
        counter = story.counters.get("kingKilled");
    } else {
        counter = 0;
    }
    var visible: Bool;
    if (counter == 1) {
        visible = (this._level == null ? null : this._level.game.user).itemMeta.hasUnlockedItem("KingDefault") ? false : true;
    } else {
        visible = false;
    }
    this.visible = visible;
    super.postUpdate();
    var spr2: HSprite = this.spr;
    spr2.x -= 10.0;
    var i: Int = 0;
    for (e in this.blocks) {
        var eE: HSprite;
        eE = e.e;
        eE.x = e.x;
        var eE2: HSprite;
        eE2 = e.e;
        eE2.y = e.y;
        e.e.set_visible(this.visible);
        if (this.cd.fastCheck.exists(1163919360)) {
            var eE3: HSprite;
            eE3 = e.e;
            var inlineL243: Float;
            inlineL243 = tool.Cooldown.inlineL243(eE3.x, Math.cos(pr.Game.ME.ftime * 1.5 + i * (2.0 + Math.random() * 0.5)), this.cd, 1163919360);
            eE3.x = inlineL243;
            var eE4: HSprite;
            eE4 = e.e;
            var inlineL243_2: Float;
            inlineL243_2 = tool.Cooldown.inlineL243(eE4.y, Math.cos(4.0 + pr.Game.ME.ftime * 1.3 + i * (2.0 + Math.random() * 0.5)), this.cd, 1163919360);
            eE4.y = inlineL243_2;
        }
        i++;
    }
    if (this.cd.fastCheck.exists(1163919360)) {
        var spr3: HSprite = this.spr;
        var inlineL243_3: Float = tool.Cooldown.inlineL243(spr3.x, Math.cos(pr.Game.ME.ftime * 1.5), this.cd, 1163919360);
        spr3.x = inlineL243_3;
    }
}

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        for (e in this.blocks) {
            if (e.fixed) {
                continue;
            }
            var levelMap: LevelMap = (this._level == null ? null : this._level.map);
            var n: Int;
            n = Std.int(e.x / 24.0);
            var n2: Int;
            n2 = Std.int((e.y + 2.0) / 24.0);
            if (!(levelMap.hasColl(n, n2))) {
                e.onGround = false;
            }
            if (!e.onGround) {
                e.dy += 0.4;
            }
            e.x += e.dx;
            e.y += e.dy;
            e.dx *= 0.96;
            e.dy *= 0.96;
            var eE: HSprite = e.e;
            var rotation: Float = eE.rotation;
            var value: Float = e.dx * 0.03;
            var flag: Bool;
            if (this._level != null) {
                var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
                if (levelMap2 != null) {
                    var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                    if (levelMap3.hasColl(this.cx, this.cy + 1)) {
                        if (this.yr >= (this._level == null ? null : this._level.map).getGroundYr(this.cx, this.cy, this.xr, this.yr) && this.dy == 0.0) {
                            flag = true;
                        } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                            var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                            flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                        } else {
                            flag = false;
                        }
                    } else if (!this.ignoreSlopes && Math.abs(this.dy) < 0.1) {
                        var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                        flag = this.cx >= 0 && this.cx < levelMap4.wid && this.cy >= 0 && this.cy < levelMap4.hei && levelMap4.collisions[this.cx + this.cy * levelMap4.wid] & 512 != 0;
                    } else {
                        flag = false;
                    }
                } else {
                    flag = false;
                }
            } else {
                flag = false;
            }
            eE.rotation = rotation + (value < 0.0 ? -value : value) * (flag ? 1.0 : 0.5);
            var hasColl: Bool;
            if (!e.onGround) {
                var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                var n3: Int = Std.int(e.x / 24.0);
                var n4: Int = Std.int((e.y + 2.0) / 24.0);
                hasColl = levelMap5.hasColl(n3, n4);
            } else {
                hasColl = false;
            }
            if (hasColl) {
                e.dy = 0.0;
                e.onGround = true;
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.RockPile.__eclids;
    }
}
