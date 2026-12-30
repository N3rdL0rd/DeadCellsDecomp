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
            var dookuBatManager2: en.DookuBatManager = new en.DookuBatManager(this._level);
            dookuBatManager2.init();
            this.dookuBatManager = dookuBatManager2;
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
            var viewport2: Viewport = this._level.viewport;
            var getter = function(): Dynamic { return viewport2.zoom; };
            var setter = function(value: Dynamic): Void { viewport2.set_zoom(cast(value, Float)); };
            var nFalse: Null<Bool> = null;
            viewport2.tw.create_(getter, setter, null, 0.76, null, 150.0, nFalse).update(viewport2.updateSizes);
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
            var var77: Null<Float>;
            var var79: Null<Float>;
            var var110: Null<Float>;
            var var112: Null<Float>;
            var lvlDispDookuCandle: HSprite;
            var var159: Null<Float>;
            var var161: Null<Float>;
            var var207: Null<Float>;
            var var209: Null<Float>;
            switch (intensity) {
                case 0:
                    this.hero._level.viewport.shakeS(0.4, 0.6, 0.5);
                    var110 = 0.1;
                    var112 = 0.2;
                    if (var112 == null) {
                        var112 = 0.1;
                    }
                    if (var110 == null) {
                        var110 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(var110, Float), 0.04, cast(var112, Float), cast(var112, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.0);
                    lvlDispDookuCandle = lvlDisp.dookuCandle;
                    if (lvlDispDookuCandle != null && lvlDispDookuCandle.parent != null) {
                        lvlDispDookuCandle.parent.removeChild(lvlDispDookuCandle);
                    }
                case 1:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 7, null, null);
                    this.hero._level.viewport.shakeS(0.6, 0.8, 0.5);
                    var159 = 0.15;
                    var161 = 0.3;
                    if (var161 == null) {
                        var161 = 0.1;
                    }
                    if (var159 == null) {
                        var159 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(var159, Float), 0.04, cast(var161, Float), cast(var161, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.0);
                    lvlDisp.incDestroyPhase();
                case 2:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 8, null, null);
                    this.hero._level.viewport.shakeS(1.0, 1.4, 1.0);
                    var207 = 0.2;
                    var209 = 0.3;
                    if (var209 == null) {
                        var209 = 0.1;
                    }
                    if (var207 == null) {
                        var207 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(var207, Float), 0.04, cast(var209, Float), cast(var209, Float) * 1.5, null);
                    this._level.fx.fallingRocks(this.roomMiddle.cx * 24, this.roomMiddle.cy * 24, 1.5);
                    lvlDisp.incDestroyPhase();
                default:
                    this.fe.setPosCase(this._level.game.hero.cx, this.roomMiddle.cy - 9, null, null);
                    this.hero._level.viewport.shakeS(1.3, 1.9, 1.5);
                    var77 = 0.25;
                    var79 = 0.35;
                    if (var79 == null) {
                        var79 = 0.1;
                    }
                    if (var77 == null) {
                        var77 = 0.35;
                    }
                    this._level.fx.customMask(16777215, cast(var77, Float), 0.04, cast(var79, Float), cast(var79, Float) * 1.5, null);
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
