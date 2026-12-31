// This file has been completely decompiled.
package en.ltrap;

import level.LevelMap;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;

class UnstablePF extends en.LevelTrap {
    public static var __eclids: Array<Int> = [56619, 41441, 38538];

    @:s public var beforeOpenS: Float;
    @:s public var openedDurationS: Float;
    @:s public var ready: Bool;
    @:s public var leftEdge: Bool;
    @:s public var rightEdge: Bool;
    public var sprOffsetY: Float;
    public var mode: en.ltrap.UnstablePFMode;
    public var canRepop: Bool = true;
    public var tIdle: String;
    public var tDown: String;
    public var tUp: String;

    public function new(h: pr.Level, cx: Int, cy: Int, leftEdge: Bool, rightEdge: Bool) {
        super(h, cx, cy);
        this.leftEdge = leftEdge;
        this.rightEdge = rightEdge;
        super.disableAllPhysics();
        super.setPosCase(cx, cy, 0.5, 1.0);
        this.beforeOpenS = (this._level.map.id == "DebugMat" ? 1.25 : 0.25);
        this.openedDurationS = 1.1;
        this.ready = true;
        this.mode = en.ltrap.UnstablePFMode.WoodenTrap;
    }

    public override function init(): Void {
        var biomeId: String = this._level.map.biome.id;
        switch (biomeId) {
            case "LighthouseBottom":
                this.mode = en.ltrap.UnstablePFMode.WoodenTrap;
                this.canRepop = true;
                this.beforeOpenS = 0.55;
            case "Throne":
                this.mode = en.ltrap.UnstablePFMode.Crystal;
            case "Tumulus":
                this.mode = en.ltrap.UnstablePFMode.Stones;
                this.canRepop = false;
                this.beforeOpenS = 0.55;
            default:
                this.mode = en.ltrap.UnstablePFMode.WoodenTrap;
                this.beforeOpenS = 0.25;
        }
        if (this._level.map.id == "DebugMat") {
            this.mode = en.ltrap.UnstablePFMode.Crystal;
            this.beforeOpenS = 1.25;
        }
        super.init();
        this.setCollisionState(true);
    }

    public override function initGfx(): Void {
        super.initGfx();
        if (this._level.map.biome.id != "Astrolab") {
            this.tIdle = "unstablePlatform";
            this.tDown = "unstablePlatformDown";
            this.tUp = "unstablePlatformUp";
        } else {
            this.tIdle = "unstablePlatformAL";
            this.tDown = "unstablePlatformALDown";
            this.tUp = "unstablePlatformALUp";
        }

        switch (Type.enumIndex(this.mode)) {
            case 0:
                super.initSprite(Assets.gameElements, this.tIdle, 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
            case 1:
                var tname: String = "unstablePlatformAlt";
                if (this.leftEdge && this.rightEdge) {
                    tname = tname + "Solo";
                } else {
                    if (this.leftEdge) {
                        tname = tname + "_L";
                    } else {
                        if (this.rightEdge) {
                            tname = tname + "_R";
                        }
                    }
                }
                super.initSprite(Assets.gameElements, tname, 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
            case 2:
                super.initSprite(Assets.gameElements, "unstablePFTumulus", 0.5, cast 0, Const.DP_ROOM_MAIN, null, null, null);
        }
        this.sprOffsetY = 0.0;
    }

    public function openGfx(): Void {
        var enumIndex: Int = Type.enumIndex(this.mode);
        switch (enumIndex) {
            case 0:
                this.spr.get_anim().play(this.tDown, null, null);
                var audioRecv2 = this._level.lAudio;
                var loader2: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv2.playEventAt((cast loader2.loadCache("sfx/hero/step_trap.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            case 1:
                this._level.fx.breakGround(this.cx, this.cy, 1, 1);
                this.visible = false;
                var audioRecv1 = this._level.lAudio;
                var loader1: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv1.playEventAt((cast loader1.loadCache("sfx/inter/crystal_trap_open.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            case 2:
                this._level.fx.breakGround(this.cx, this.cy, 1, 1);
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/inter/unstable_platform_break.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
                this._level.needReparsePlatforms(null);
        }
    }

    public function closeGfx(): Void {
        switch (Type.enumIndex(this.mode)) {
            case 0:
                this.spr.get_anim().play(this.tUp, null, null).onEnd(function() {
                    this.spr.set(null, this.tIdle);
                });
            case 1:
                this.sprOffsetY = (8 + Std.random(17)) * (Std.random(2) * 2 - 1);
                var _tween: Tween = this.tw.create_(function(): Dynamic { return this.sprOffsetY; }, function(_setV: Dynamic): Void { this.sprOffsetY = cast(_setV, Float); }, null, 0.0, TType.TElasticEnd, 300.0);
                _tween = Tweenie.inlineL357(this.tw, function(): Dynamic { return this.spr.alpha; }, function(_setV: Dynamic): Void { this.spr.alpha = cast(_setV, Float); }, cast 0, 1.0, 200.0);
                this.visible = true;
                var audioRecv = this._level.lAudio;
                var loader: hxd.res.Loader = hxd.Res.get_loader();
                audioRecv.playEventAt((cast loader.loadCache("sfx/inter/crystal_trap_close.wav", hxd.res.Sound) : hxd.res.Sound), (this.cx + this.xr) * 24.0, (this.cy + this.yr) * 24.0 - this.hei * 0.5, null, null, null);
            case 2:
        }
    }

    public override function onOutOfGameChange(): Void {
        super.onOutOfGameChange();
    }

    public function setCollisionState(closed: Bool): Void {
        var levelMap: LevelMap = (this._level == null ? null : this._level.map);
        var c: Int = levelMap.collisions[this.cx + this.cy * levelMap.wid];
        c = c | 4;
        c = c | 32;
        c = c | 8;
        c = (closed ? c | 2 : c & -3);
        c = (closed ? c | 1 : c & -2);
        var levelMap2: LevelMap = (this._level == null ? null : this._level.map);
        levelMap2.collisions[this.cx + this.cy * levelMap2.wid] = c;
        if (this.leftEdge || this.rightEdge) {
            if (this.leftEdge) {
                var levelMap3: LevelMap = (this._level == null ? null : this._level.map);
                levelMap3.addSpot(15, this.cx - 1, this.cy);
                if (closed) {
                    var levelMap4: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap4.removeSpot(21, this.cx - 1, this.cy);
                } else {
                    var levelMap5: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap5.addSpot(21, this.cx - 1, this.cy);
                }
            }
            if (this.rightEdge) {
                var levelMap6: LevelMap = (this._level == null ? null : this._level.map);
                levelMap6.addSpot(14, this.cx + 1, this.cy);
                if (closed) {
                    var levelMap7: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap7.removeSpot(21, this.cx + 1, this.cy);
                } else {
                    var levelMap8: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap8.addSpot(21, this.cx + 1, this.cy);
                }
            }
            if (this.leftEdge) {
                var levelMap9: LevelMap = (this._level == null ? null : this._level.map);
                levelMap9.addSpot(15, this.cx - 1, this.cy + 1);
                if (closed) {
                    var levelMap10: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap10.removeSpot(21, this.cx - 1, this.cy + 1);
                } else {
                    var levelMap11: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap11.addSpot(21, this.cx - 1, this.cy + 1);
                }
            }
            if (this.rightEdge) {
                var levelMap12: LevelMap = (this._level == null ? null : this._level.map);
                levelMap12.addSpot(14, this.cx + 1, this.cy + 1);
                if (closed) {
                    var levelMap13: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap13.removeSpot(21, this.cx + 1, this.cy + 1);
                } else {
                    var levelMap14: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap14.addSpot(21, this.cx + 1, this.cy + 1);
                }
            }
            if (this.leftEdge) {
                var levelMap15: LevelMap = (this._level == null ? null : this._level.map);
                levelMap15.addSpot(15, this.cx - 1, this.cy + 2);
                if (closed) {
                    var levelMap16: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap16.removeSpot(21, this.cx - 1, this.cy + 2);
                } else {
                    var levelMap17: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap17.addSpot(21, this.cx - 1, this.cy + 2);
                }
            }
            if (this.rightEdge) {
                var levelMap18: LevelMap = (this._level == null ? null : this._level.map);
                levelMap18.addSpot(14, this.cx + 1, this.cy + 2);
                if (closed) {
                    var levelMap19: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap19.removeSpot(21, this.cx + 1, this.cy + 2);
                } else {
                    var levelMap20: LevelMap = (this._level == null ? null : this._level.map);
                    levelMap20.addSpot(21, this.cx + 1, this.cy + 2);
                }
            }
        }
    }

    public override function onCooldownEnd(k: String, subIndex: Int): Void {
        super.onCooldownEnd(k, subIndex);
        if (k == "pfOpen") {
            this.openGfx();
            this.setCollisionState(false);
            var cd2: tool.Cooldown = this.cd;
            cd2._setF(933232640, this.openedDurationS * this.cd.baseFps, false);
            if (!this.canRepop) {
                super.destroy();
            }
        }
        if (k == "pfClose") {
            this.close();
        }
    }

    public function open(): Void {
        this.ready = false;
        if (this.mode != en.ltrap.UnstablePFMode.Stones) {
            this._level.fx.unstablePfTriggered(this, this.beforeOpenS);
        }
        var cd2: tool.Cooldown = this.cd;
        cd2._setF(935329792, this.beforeOpenS * this.cd.baseFps, false);
    }

    public function close(): Void {
        if (this.canRepop) {
            this.closeGfx();
            this.setCollisionState(true);
            this.ready = true;
        }
    }

    public override function preUpdate(): Void {
        if (this._level.game.hasCinematic()) {
            return;
        }
        super.preUpdate();
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        var spr2: HSprite = this.spr;
        spr2.y -= 24.0 + this.sprOffsetY;
        if (this.cd.fastCheck.exists(935329792)) {
            var spr3: HSprite = this.spr;
            var y: Float = spr3.y + Std.random(2) * (Std.random(2) * 2 - 1);
            spr3.y = y;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        var flag: Bool;
        if (this.ready) {
            var hero: en.Hero = pr.Game.ME.hero;
            flag = hero.cx == this.cx && hero.cy == this.cy - 1;
        } else {
            flag = false;
        }
        if (flag && pr.Game.ME.hero.yr >= 0.6) {
            this.open();
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.ltrap.UnstablePF.__eclids;
    }
}
