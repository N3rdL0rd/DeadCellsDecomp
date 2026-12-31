// This file has been completely decompiled.
package en;

import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import level.disp.DookuArena;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import cine.FakeKillDooku;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.misc.Tweenie;

class DookuManager extends Entity {
    @:generated public static var __eclids: Array<Int> = [23126, 38538];

    @:s public var hero: en.Hero;
    @:s public var phase: Int = 0;
    public var dookuMainTex: h3d.mat.Texture;
    public var dookuHeadTex: SpriteLib;
    public var fakeDooku: en.FakeDooku;
    public var dookuBatManager: en.DookuBatManager;
    public var dookuBeast: en.mob.boss.DookuBeast;
    public var middleM: Marker = null;
    public var roomMiddle: tool.CPoint;
    @:s public var noDamage: Bool = true;
    public var ambiantChannel: hxd.snd.Channel;
    @:s public var fe: en.FocusEntity;

    public function new(lvl: pr.Level, cx: Int, cy: Int, hero: en.Hero) {
        super(lvl, cx, cy);
        this.hero = hero;
        this.radius = 0.0;
        this.isAlwaysUpdated = true;
        super.cancelVelocities();
        super.disableAllPhysics();
        this.colLayer = 0;
    }

    public override function init(): Void {
        super.init();
        for (r in this._level.map.rooms) {
            if (this.middleM == null) {
                this.middleM = (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).getMarker("CustomSpot", "middle", false);
            } else {
                break;
            }
        }
        if (this.middleM != null) {
            this.roomMiddle = new tool.CPoint((this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).x + this.middleM.cx, (this._level == null ? null : (this._level == null ? null : this._level.map).getRoomAt(this.cx, this.cy)).y + this.middleM.cy);
        }
        var dookuMainTex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuBeast/dookuBeast.png", hxd.res.Image); }) : hxd.res.Image).toTile().innerTex;
        ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuBeast/dookuBeast.satlas", hxd.res.Resource); });
        ({ var loader = hxd.Res.get_loader(); loader.loadCache("anims/dookuBeast/dookuBeast.json", hxd.res.Resource); });
        var dookuHeadTex: SpriteLib = Assets.lib.get("atlas/dookuHead.atlas");
        var path: String = "cinematics/purple_end/";
        var endCineFile: Array<String> = ["cinefinal.aep.comp-1-Composition 1", "cinefinal.aep.comp-54-Composition 2", "cinefinal.aep.comp-138-Composition 4", "cinefinal.aep.comp-217-Composition 5", "cinefinal.aep.comp-266-Composition 6"];
        for (file in endCineFile) {
            hxd.Res.load(path + file + ".kf.json");
        }
        if (this.dookuBatManager == null) {
            var dookuBatManager: en.DookuBatManager = new en.DookuBatManager(this._level);
            dookuBatManager.init();
            this.dookuBatManager = dookuBatManager;
        }
        if (this.phase == 0) {
            this.ambiantChannel = this._level.lAudio.addAmbientLoop((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/purpleDLC_ambDookuArena.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0);
        }
    }

    public override function canBeHit(): Bool {
        return false;
    }

    public override function postCreate(): Void {
        this.dookuBeast = (pr.Level.inlineL41(this._level.entitiesByClass, 34100) : Array<en.mob.boss.DookuBeast>)[0];
    }

    public override function postDeserialize(): Void {
        super.postDeserialize();
        if (this.phase == 1) {
            this.hero.lockMap = true;
            var viewport: Viewport = this._level.viewport;
            var getter = function(): Dynamic { return viewport.zoom; };
            var setter = function(value: Dynamic): Void { viewport.set_zoom(cast(value, Float)); };
            var nFalse: Null<Bool> = null;
            viewport.tw.create_(getter, setter, null, 0.76, null, 150.0, nFalse).update(viewport.updateSizes);
            this.startBeastPhase(this.dookuBeast, true);
        } else {
            this._level.fx.gravityFactor = 1.0;
            this.hero.lockMap = false;
        }
    }

    public function startBeastPhase(dooku: en.mob.boss.DookuBeast, noParralax: Bool = false): Void {
        this.ambiantChannel = this._level.lAudio.addAmbientLoop((cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/purpleDLC_amb_DookuBeastArena.wav", hxd.res.Sound); }) : hxd.res.Sound), 1.0);
        if (dooku == null) {
            return;
        }
        if (this.hero != null && this.hero.cd != null) {
            var heroCd: tool.Cooldown = this.hero.cd;
            heroCd._setF(182452224, 99999.0 * this.hero.cd.baseFps, false);
        }
        this.phase = 1;
        this.hero.lockMap = true;
        this._level.fx.gravityFactor = -1.0;
        var lvlDisp: DookuArena = (cast this._level.lDisp : DookuArena);
        lvlDisp.startPhase(this.phase, noParralax);
        var lvlDispCd: Cooldown = lvlDisp.cd;
        lvlDispCd._setCd(650117120, 10.0 * lvlDisp.cd.baseFps, false, null);
        dooku.anchorPoint = lvlDisp.getParallax("DBA_moon");
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this.dookuMainTex != null) {
            this.dookuMainTex.preventAutoDispose();
        }
        if (this.dookuHeadTex != null) {
            this.dookuHeadTex.preventAutoDispose();
        }
        if (this.cd.fastCheck.exists(1665138688) && this.roomMiddle != null && !this.cd._hasSetF(1667235840, 0.15 * this.cd.baseFps, false)) {
            this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 0.1);
        }
    }

    public override function onLeaveMap(): Void {
    }

    public override function onDamage(a: tool.atk.AttackData): Void {
    }

    public override function onDie(): Void {
    }

    public override function canApplyRepelling(): Bool {
        return false;
    }

    public function prepareDookuBeast(intensity: Int): Void {
        var lvlDisp: DookuArena = (cast this.hero._level.lDisp : DookuArena);
        var audioRecv = this._level.lAudio;
        var loader: hxd.res.Loader = hxd.Res.get_loader();
        audioRecv.playEvent((cast loader.loadCache("sfx/cine/rtc_dracula_impact.wav", hxd.res.Sound) : hxd.res.Sound), cast 1, null, null);
        if (this.roomMiddle != null && lvlDisp != null) {
            if (this.fe == null) {
                var focusEntity: en.FocusEntity;
                focusEntity = new en.FocusEntity(this._level, this._level.game.hero.cx, this.roomMiddle.cy - 6, false);
                focusEntity.init();
                this.fe = focusEntity;
                this.fe.isActive = true;
            }
            this._level.fx.dispShockWave(this.roomMiddle.cx * 24, (this.roomMiddle.cy - 10) * 24, 720.0, null, null);
            var value: Null<Float>;
            var value2: Null<Float>;
            var value3: Null<Float>;
            var value4: Null<Float>;
            var lvlDispDookuCandle: HSprite;
            var value5: Null<Float>;
            var value6: Null<Float>;
            var value7: Null<Float>;
            var value8: Null<Float>;
            switch (intensity) {
                case 0:
                    this.hero._level.viewport.shakeS(0.4, 0.6, 0.5);
                    value3 = 0.1;
                    value4 = 0.2;
                    if (value4 == null) {
                        value4 = 0.1;
                    }
                    if (value3 == null) {
                        value3 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(value3, Float), 0.04, cast(value4, Float), cast(value4, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.0);
                    lvlDispDookuCandle = lvlDisp.dookuCandle;
                    if (lvlDispDookuCandle != null && lvlDispDookuCandle.parent != null) {
                        lvlDispDookuCandle.parent.removeChild(lvlDispDookuCandle);
                    }
                case 1:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 7, null, null);
                    this.hero._level.viewport.shakeS(0.6, 0.8, 0.5);
                    value5 = 0.15;
                    value6 = 0.3;
                    if (value6 == null) {
                        value6 = 0.1;
                    }
                    if (value5 == null) {
                        value5 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(value5, Float), 0.04, cast(value6, Float), cast(value6, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.0);
                    lvlDisp.incDestroyPhase();
                case 2:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 8, null, null);
                    this.hero._level.viewport.shakeS(1.0, 1.4, 1.0);
                    value7 = 0.2;
                    value8 = 0.3;
                    if (value8 == null) {
                        value8 = 0.1;
                    }
                    if (value7 == null) {
                        value7 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(value7, Float), 0.04, cast(value8, Float), cast(value8, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.5);
                    lvlDisp.incDestroyPhase();
                default:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 9, null, null);
                    this.hero._level.viewport.shakeS(1.3, 1.9, 1.5);
                    value = 0.25;
                    value2 = 0.35;
                    if (value2 == null) {
                        value2 = 0.1;
                    }
                    if (value == null) {
                        value = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(value, Float), 0.04, cast(value2, Float), cast(value2, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 2.0);
                    lvlDisp.incDestroyPhase();
            }
        }
    }

    public override function onCooldownEnd(k: String, idx: Int): Void {
        super.onCooldownEnd(k, idx);
        if (k == "dookuNextPhase") {
            new FakeKillDooku(this.hero, this);
        } else {
            if (k == "dookuNextPhaseInstant") {
                new FakeKillDooku(this.hero, this, true);
            } else {
                if (k == "startShake") {
                    this.prepareDookuBeast(0);
                    var cd2: tool.Cooldown;
                    cd2 = this.cd;
                    cd2._setF(1665138688, 10.0 * this.cd.baseFps, false);
                    this._level.game.delayer.addS(null, function() {
        this.prepareDookuBeast(1);
        this._level.game.delayer.addS(null, function() {
        this.prepareDookuBeast(2);
        this._level.game.delayer.addS(null, () -> this.prepareDookuBeast(3), 1.2);
        }, 1.2);
    }, 1.5);
                }
            }
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.DookuManager.__eclids;
    }
}
