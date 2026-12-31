// This file has been completely decompiled.
package level.disp;

import level.DynamicBiomeDisp;
import level.LevelAudio.Event;
import level.LevelMap;
import level.LevelTypes.Marker;
import level.Room;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import libs.Delayer;
import libs.Rand;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpritePivot;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import light.TopFx;
import parallax.ScrollingDir;
import parallax.ScrollingParallax;
import shader.Dissolve;

class DookuArena extends DynamicBiomeDisp {
    public var fallingObjectParallax: Array<{ var dissolve: Bool; var kind: String; var randDepth: Bool; }>;
    public var fallingObject: Array<{ var data: { var dissolve: Bool; var kind: String; var randDepth: Bool; }; var inf: Rows.LevelParallaxRow; var p: Parallax; var speed: Float; }>;
    public var parralaxesPhase1: Array<String>;
    public var parralaxesPhase2: Array<String>;
    public var destroyedParralaxesPerPhase: Array<{ var destroyed: Bool; var pClean: String; var pDestroy: String; var phase: Int; }>;
    public var allParallaxes: Array<{ var inf: Rows.LevelParallaxRow; var p: Parallax; var pg: ParallaxGroup; }>;
    public var columnSize: Int;
    public var parallaxToRotate: Array<{ var p: Parallax; var speed: Float; }>;
    public var horizonCY: Int;
    public var horizonY: Float;
    public var centerX: Float;
    public var phase: Int;
    public var destroyPhase: Int;
    public var dookuCandle: HSprite;
    public var candleAnchorPoint: Parallax;
    public var foDissolveSpeed: Float;
    public var sbBgTop: TopFx;
    public var sbAddTop: TopFx;
    public var sbTop: TopFx;
    public var sbBg: HSpriteBatch;
    public var sbLightning: HSpriteBatch;
    public var emitterSpot: tool.FPoint;
    public var mobPreload: Array<SpriteLib>;
    public var thunderSoundsDeck: Array<hxd.res.Sound>;
    public var intensityTween: Tween;

    public function new(p: pr.Level, m: LevelMap, biome1: String, biome2: String) {
        this.mobPreload = ([] : Array<SpriteLib>);
        this.foDissolveSpeed = 0.01;
        this.destroyPhase = 0;
        this.phase = 0;
        this.parallaxToRotate = ([] : Array<{ var p: Parallax; var speed: Float; }>);
        this.columnSize = 0;
        var blendConf: { var blendAmbient: Bool; var blendAmbientFog: Bool; var blendCamDust: Bool; var blendCamFog: Bool; var blendGroundSmoke: Bool; var blendLights: Bool; var blendShadows: Bool; } = { blendLights: true, blendCamDust: true, blendCamFog: true, blendAmbientFog: true, blendAmbient: true, blendGroundSmoke: true, blendShadows: true };
        super(p, m, biome1, biome2, blendConf, (cast Data.level.byId.get("DookuArena") : Rows.LevelRow2).parallax);
        Assets.loadAtlas(DynamicLoadAtlas.FxDooku);
        this.fxTorch = "fxTorchDoubleBlue";
        this.fxCauldron = "fxTorchPurple";
        this.fxBrasero = "fxTorchYellow";
        this.computeHorizonY();
        this.fallingObject = ([] : Array<{ var data: { var dissolve: Bool; var kind: String; var randDepth: Bool; }; var inf: Rows.LevelParallaxRow; var p: Parallax; var speed: Float; }>);
        this.fallingObjectParallax = ([] : Array<{ var dissolve: Bool; var kind: String; var randDepth: Bool; }>);
        this.parralaxesPhase1 = ([] : Array<String>);
        this.parralaxesPhase2 = ([] : Array<String>);
        this.allParallaxes = ([] : Array<{ var inf: Rows.LevelParallaxRow; var p: Parallax; var pg: ParallaxGroup; }>);
        this.destroyedParralaxesPerPhase = ([] : Array<{ var destroyed: Bool; var pClean: String; var pDestroy: String; var phase: Int; }>);
        this.fallingObjectParallax.push({ kind: "DBA_towerExtensionLeft", dissolve: false, randDepth: false });
        this.fallingObjectParallax.push({ kind: "DBA_towerExtensionRight", dissolve: false, randDepth: false });
        this.fallingObjectParallax.push({ kind: "DBA_cloudLV0", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudLV1", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudLV2", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudRV0", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudRV1", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudRV2", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudWind0", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudWind1", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudWind2", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudWind3", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_cloudWind4", dissolve: false, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_arcBridgeLeft", dissolve: true, randDepth: false });
        this.fallingObjectParallax.push({ kind: "DBA_arcBridgeRight", dissolve: true, randDepth: false });
        this.fallingObjectParallax.push({ kind: "DBA_fallingStaires", dissolve: true, randDepth: true });
        this.fallingObjectParallax.push({ kind: "DBA_fallingColumn", dissolve: true, randDepth: true });
        this.destroyedParralaxesPerPhase.push({ pClean: "DA_archBack1", pDestroy: "DA_archBack1_destroyed", phase: 1, destroyed: false });
        this.destroyedParralaxesPerPhase.push({ pClean: "DA_hotel", pDestroy: "DA_hotel_destroyed", phase: 2, destroyed: false });
        this.parralaxesPhase1.push("DA_sky");
        this.parralaxesPhase1.push("DA_stars");
        this.parralaxesPhase1.push("DA_scatter");
        this.parralaxesPhase1.push("DA_moon");
        this.parralaxesPhase1.push("DA_cloudsFarAway");
        this.parralaxesPhase1.push("DA_cloudBand2_0");
        this.parralaxesPhase1.push("DA_cloudBand2_1");
        this.parralaxesPhase1.push("DA_cloudBand2_2");
        this.parralaxesPhase1.push("DA_cloudBand2_3");
        this.parralaxesPhase1.push("DA_cloudBand2_4");
        this.parralaxesPhase1.push("DA_cloudBand_0");
        this.parralaxesPhase1.push("DA_cloudBand_1");
        this.parralaxesPhase1.push("DA_cloudBand_2");
        this.parralaxesPhase1.push("DA_cloudBand_3");
        this.parralaxesPhase1.push("DA_cloudBand_4");
        this.parralaxesPhase1.push("DA_entrance");
        this.parralaxesPhase1.push("DA_entranceExtension");
        this.parralaxesPhase1.push("DA_backgroundArena1");
        this.parralaxesPhase1.push("DA_archBack3");
        this.parralaxesPhase1.push("DA_archBack2");
        this.parralaxesPhase1.push("DA_archBack1");
        this.parralaxesPhase1.push("DA_hotel");
        this.parralaxesPhase1.push("DA_Light");
        this.parralaxesPhase1.push("DA_PillarRight3");
        this.parralaxesPhase1.push("DA_PillarLeft3");
        this.parralaxesPhase1.push("DA_PillarRight2");
        this.parralaxesPhase1.push("DA_PillarLeft2");
        this.parralaxesPhase1.push("DA_PillarRight2CorrectLight");
        this.parralaxesPhase1.push("DA_PillarLeft2CorrectLight");
        this.parralaxesPhase1.push("DA_PillarRight1");
        this.parralaxesPhase1.push("DA_PillarLeft1");
        this.parralaxesPhase2.push("DBA_sky");
        this.parralaxesPhase2.push("DBA_scatter");
        this.parralaxesPhase2.push("DBA_moon");
        this.parralaxesPhase2.push("DBA_cloud0");
        this.parralaxesPhase2.push("DBA_cloudMask");
        this.parralaxesPhase2.push("DBA_cloudBand_0");
        this.parralaxesPhase2.push("DBA_cloudBand_1");
        this.parralaxesPhase2.push("DBA_cloudBand_2");
        this.parralaxesPhase2.push("DBA_cloudBand_3");
        this.parralaxesPhase2.push("DBA_cloudBand_4");
        this.parralaxesPhase2.push("DBA_cloudBand2_0");
        this.parralaxesPhase2.push("DBA_cloudBand2_1");
        this.parralaxesPhase2.push("DBA_cloudBand2_2");
        this.parralaxesPhase2.push("DBA_cloudBand2_3");
        this.parralaxesPhase2.push("DBA_cloudBand2_4");
        this.parralaxesPhase2.push("DBA_leftColumn");
        this.parralaxesPhase2.push("DBA_rightColumn");
        this.parralaxesPhase2.push("DBA_rampRedAmbiant");
        this.foDissolveSpeed = 0.06;
        var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
        this.sbBgTop = new TopFx(null);
        this.sbBgTop.blendMode = h2d.BlendMode.Add;
        this.level.scroller.addChildAt(this.sbBgTop, Const.DP_ROOM_MAIN);
        this.sbAddTop = new TopFx(null);
        this.sbAddTop.blendMode = h2d.BlendMode.Add;
        this.level.scroller.addChildAt(this.sbAddTop, Const.DP_FOREGROUND_FX);
        this.sbTop = new TopFx(null);
        this.level.scroller.addChildAt(this.sbTop, Const.DP_FOREGROUND_FX);
        if (fxDooku.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbLightning = new HSpriteBatch(fxDooku.pages[0], null);
        this.sbLightning.hasRotationScale = true;
        this.level.scroller.addChildAt(this.sbLightning, Const.DP_ROOM_WALLS_BG);
        this.level.scroller.under(this.sbLightning);
        var assetsFx: SpriteLib = Assets.fx;
        if (assetsFx.pages.length > 1) {
            throw "Cannot access tile when there is multiple pages";
        }
        this.sbBg = new HSpriteBatch(assetsFx.pages[0], this.sbBgTop);
        var sbBg: HSpriteBatch = this.sbBg;
        sbBg.x = 0.0;
        sbBg.y = 0.0;
        this.sbBg.hasRotationScale = true;
        this.sbBg.blendMode = h2d.BlendMode.Add;
        if (this.lmap.id != "T_DookuArena" && this.lmap.id != "T_DeathArena") {
            for (r in this.lmap.rooms) {
                for (m1 in (cast r.markers : Array<Marker>)) {
                    if (m1.kind == "CustomSpot" && m1.customId == "viewportLimitXMin") {
                        this.emitterSpot = new tool.FPoint((r.x + m1.cx) * 24, (r.y + m1.cy) * 24);
                    }
                }
            }
            var nativeArray: hl.NativeArray<SpriteLib> = new hl.NativeArray<SpriteLib>(6);
            nativeArray[0] = Assets.lib.get("atlas/BoneThrower.atlas");
            nativeArray[1] = Assets.lib.get("atlas/Harpy.atlas");
            nativeArray[2] = Assets.lib.get("atlas/HauntedArmor.atlas");
            nativeArray[3] = Assets.lib.get("atlas/Merman.atlas");
            nativeArray[4] = Assets.lib.get("atlas/lancerPurple.atlas");
            nativeArray[5] = Assets.lib.get("atlas/werewolf.atlas");
            this.mobPreload = cast hl.types.ArrayObj.alloc(nativeArray);
            this.thunderSoundsDeck = [(cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder1.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder2.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder3.wav", hxd.res.Sound); }) : hxd.res.Sound), (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("sfx/env/cliff_thunder4.wav", hxd.res.Sound); }) : hxd.res.Sound)];
        }
    }

    public function getParallax(id: String): Parallax {
        var filteredParallaxes: Array<{ var inf: Rows.LevelParallaxRow; var p: Parallax; var pg: ParallaxGroup; }> = ([] : Array<{ var inf: Rows.LevelParallaxRow; var p: Parallax; var pg: ParallaxGroup; }>);
        for (allParallaxe in this.allParallaxes) {
            if (allParallaxe.inf.name == id) {
                filteredParallaxes.push(allParallaxe);
            }
        }
        var filteredParallaxe: { var inf: Rows.LevelParallaxRow; var p: Parallax; var pg: ParallaxGroup; };
        if (filteredParallaxes.length > 0) {
            filteredParallaxe = filteredParallaxes[0];
        } else {
            return null;
        }
        return filteredParallaxe.p;
    }

    public function computeHorizonY(): Void {
        var rooms: Array<Room> = cast this.lmap.rooms;
        var entranceRooms: Array<Room> = ([] : Array<Room>);
        for (room in rooms) {
            if (room.name == "start") {
                entranceRooms.push(room);
            }
        }
        if (entranceRooms.length > 0) {
            var entranceRoom: Room = entranceRooms[0];
            var entrance: Marker = entranceRoom.getMarker("SpecialEquipment", null);
            this.horizonCY = this.lmap.getGroundY(entranceRoom.x + entrance.cx, entranceRoom.y + entrance.cy) + 7;
            this.centerX = (entranceRoom.x + entrance.cx + entrance.width / 2.0) * 24.0;
        } else {
            this.horizonCY = 0;
        }
        this.horizonY = this.horizonCY * 24;
    }

    public override function getBlendRatioAt(_arg: Float, py: Float): Float {
        var bufferZone: Float = cast(this.mainBiome.camEffects.ambianceChangeBufferSize, Float) * 24.0;
        var ratio: Float = (py - this.horizonY + bufferZone / 2.0) / bufferZone;
        if (ratio < 0.0) {
            return 0.0;
        }
        return (ratio > 1.0 ? 1.0 : ratio);
    }

    public override function render(): Void {
        super.render();
        Boot.tryRender();
        var manager: Array<en.DookuManager> = pr.Level.inlineL41(this.level.entitiesByClass, 23126);
        if (manager.length > 0) {
            this.startPhase(manager[0].phase);
        } else {
            this.startPhase(this.phase);
        }
        Boot.tryRender();
        var dookuArr: Array<en.mob.boss.Dooku> = pr.Level.inlineL41(this.level.entitiesByClass, 35699);
        if (this.phase == 0 && dookuArr.length > 0 && !dookuArr[0].started) {
            var fakeDooku: en.FakeDooku = new en.FakeDooku(this.level, 0, 0);
            fakeDooku.init();
            manager[0].fakeDooku = fakeDooku;
        }
    }

    public override function renderBackWalls(): Void {
        super.renderBackWalls();
        this.renderFrise();
    }

    public function renderFrise(): Void {
        var lmapHei: Int = this.lmap.hei;
        for (cy in 0...lmapHei) {
            var lmapWid: Int;
            lmapWid = this.lmap.wid;
            for (cx in 0...lmapWid) {
                var lmap5: LevelMap;
                lmap5 = this.lmap;
                var df: Int = (cx >= 0 && cx < lmap5.wid && cy >= 0 && cy < lmap5.hei ? lmap5.decoGrid[cx + cy * lmap5.wid] : 0);
                if (df & 24 == 8) {
                    var lmap2: LevelMap;
                    lmap2 = this.lmap;
                    if (lmap2.hasCollEq(cx, cy + 1, 225, 1)) {
                        var tileToAdd: String;
                        tileToAdd = "frieze";
                        var lmap3: LevelMap;
                        lmap3 = this.lmap;
                        var n: Int;
                        n = cx + 1;
                        if (!(lmap3.hasCollEq(n, cy + 1, 225, 1))) {
                            tileToAdd = "friezecornerRight";
                        } else {
                            var lmap4: LevelMap;
                            lmap4 = this.lmap;
                            var n2: Int;
                            n2 = cx - 1;
                            if (!(lmap4.hasCollEq(n2, cy + 1, 225, 1))) {
                                tileToAdd = "friezecornerLeft";
                            }
                        }
                        super.addTile(this.groupBackWalls, tileToAdd, cx, cy, null, null, null, null, null, null, null, null, null, null);
                    }
                }
            }
        }
    }

    public override function updateBiomeFx(): Void {
        super.updateBiomeFx();
        if (this.phase == 1) {
            this.level.fx.dookuArenaAmbient(this.sbBg, this.emitterSpot.x, this.emitterSpot.y + 168.0);
        }
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "entranceColumns") {
                super.addTile(this.groupBackWallProps2, "entranceColumns", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "entranceStairs") {
                super.addTile(this.groupFrontWallProps, "entranceStairs", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "entranceStairsFences") {
                super.addTile(this.groupBackWallProps2, "entranceStairsFences", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "carpet") {
                super.addTile(this.groupFrontWallProps, "carpet", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "enterColumn") {
                super.addTile(this.groupBackWallProps2, "enterColumn", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "curtainTop") {
                super.addTile(this.groupBackWallProps, "curtainTop", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "bigColumn") {
                super.addTile(this.groupBackWallProps, "bigColumn", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
        }
    }

    public function startPhase(phase: Int, noParallax: Bool = false): Void {
        this.phase = phase;
        if (noParallax == false) {
            this.renderParallaxesPhase();
        }
    }

    public function incDestroyPhase(): Void {
        this.destroyPhase++;
        for (par in this.destroyedParralaxesPerPhase) {
            if (!par.destroyed && par.phase <= this.destroyPhase) {
                var p: Parallax;
                p = this.getParallax(par.pClean);
                var pDest: Parallax;
                pDest = null;
                var parallaxInfo = this.parallaxInfo;
                var i: Int = 0;
                while (i < parallaxInfo.length) {
                    var pInf = parallaxInfo[i++];
                    if (pInf.name == par.pDestroy) {
                        pDest = super.generateParallax(pInf);
                        break;
                    }
                }
                if (pDest != null) {
                    var bmpChild: h2d.Bitmap;
                    bmpChild = this.getBmpChild(p);
                    if (bmpChild != null && bmpChild.parent != null) {
                        bmpChild.parent.removeChild(bmpChild);
                    }
                    p.addChild(this.getBmpChild(pDest));
                    if (pDest != null && pDest.parent != null) {
                        pDest.parent.removeChild(pDest);
                    }
                }
            }
        }
    }

    public override function renderParallaxes(): Void {
    }

    public function renderParallaxesPhase(): Void {
        this.destroyAllParallaxes();
        if (this.phase == 0) {
            for (p in this.parralaxesPhase1) {
                super.renderParallax(null, p);
            }
        } else {
            for (p in this.parralaxesPhase2) {
                super.renderParallax(null, p);
            }
            var cd2: Cooldown = this.cd;
            cd2._setCd(658505728, 5.0 * this.cd.baseFps, false, null);
            var getCdObject: CdInst = this.cd._getCdObject(658505728);
            if (getCdObject == null) {
                throw 'cannot bind onComplete(${658505728}): cooldown ${658505728} isn\'t running';
            }
            getCdObject.cb = this.initFallingObject.bind(false);
            if (Main.ME.options.lightFlashes) {
                var delayer: Delayer;
                delayer = this.delayer;
                var rng: Rand;
                rng = this.rng;
                var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                if (Data.truelle == null) {
                    info = null;
                } else {
                    info = Data.truelle.byId.get("DookuParallaxLightningDelay");
                }
                var values: Array<Float>;
                if (info == null) {
                    values = null;
                } else {
                    values = info.value0;
                }
                var value: Float;
                value = values[0];
                var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
                if (Data.truelle == null) {
                    info2 = null;
                } else {
                    info2 = Data.truelle.byId.get("DookuParallaxLightningDelay");
                }
                var values2: Array<Float>;
                if (info2 == null) {
                    values2 = null;
                } else {
                    values2 = info2.value0;
                }
                var value2: Float;
                value2 = values2[1];
                var seed: Float;
                seed = (rng.seed * 16807.0) % 2147483647.0;
                rng.seed = seed;
                delayer.addS("initThunderLoop", () -> this.initThunderLoop(), value + ((Std.int(seed) & 1073741823) : Int) % 10007 / 10007.0 * (value2 - value));
            }
        }
        this.onAfterRenderParallaxes(this.phase);
    }

    public function onAfterRenderParallaxes(phase: Int): Void {
        if (phase == 0) {
            this.candleAnchorPoint = this.getParallax("DA_hotel");
        }
    }

    public function destroyAllParallaxes(): Void {
        for (p in this.allParallaxes) {
            if (p.p != null) {
                var pP: Parallax;
                pP = p.p;
                if (pP != null && pP.parent != null) {
                    pP.parent.removeChild(pP);
                }
            } else {
                if (p.pg != null) {
                    var pPg: ParallaxGroup;
                    pPg = p.pg;
                    if (pPg != null && pPg.parent != null) {
                        pPg.parent.removeChild(pPg);
                    }
                }
            }
            this.allParallaxes.remove(p);
        }
    }

    public function initFallingObject(afterDissolve: Bool = false): Void {
        for (obj in this.fallingObjectParallax) {
            if (afterDissolve && obj.dissolve == true || !afterDissolve) {
                this.createFallingObject(obj);
            }
        }
    }

    public function initThunderLoop(): Void {
        var isLastThunder: Bool = false;
        var time: Float = 0.0;
        var thunderCount: Int = 0;
        while (isLastThunder == false) {
            var rng2: Rand = this.rng;
            var seed: Float = rng2.seed;
            var seed3: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = seed3;
            var value: Float = ((Std.int(seed3) & 1073741823) : Int) % 10007 / 10007.0;
            var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuLightningFlashes"));
            var thunderCount2: Float = thunderCount;
            var values: Array<Float> = (info == null ? null : info.value0);
            var value2: Float = thunderCount2 - values[0];
            var info2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuLightningFlashes"));
            var values2: Array<Float> = (info2 == null ? null : info2.value0);
            var value3: Float = values2[1];
            var info3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuLightningFlashes"));
            var values3: Array<Float> = (info3 == null ? null : info3.value0);
            var value4: Float = value2 / (value3 - values3[0]);
            isLastThunder = value < (value4 < 0.0 ? 0.0 : (value4 > 1.0 ? 1.0 : value4));
            var value5: Float;
            if (isLastThunder) {
                var rng3: Rand = this.rng;
                var info4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuParallaxLightningDelay"));
                var values4: Array<Float> = (info4 == null ? null : info4.value0);
                var value6: Float = values4[0];
                var info5: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuParallaxLightningDelay"));
                var values5: Array<Float> = (info5 == null ? null : info5.value0);
                var value7: Float = values5[1];
                var seed4: Float = (rng3.seed * 16807.0) % 2147483647.0;
                rng3.seed = seed4;
                value5 = value6 + ((Std.int(seed4) & 1073741823) : Int) % 10007 / 10007.0 * (value7 - value6);
            } else {
                var rng4: Rand = this.rng;
                var info6: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuParallaxLightningDelay"));
                var values6: Array<Float> = (info6 == null ? null : info6.value1);
                var value8: Float = values6[0];
                var info7: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuParallaxLightningDelay"));
                var values7: Array<Float> = (info7 == null ? null : info7.value1);
                var value9: Float = values7[1];
                var seed5: Float = (rng4.seed * 16807.0) % 2147483647.0;
                rng4.seed = seed5;
                value5 = value8 + ((Std.int(seed5) & 1073741823) : Int) % 10007 / 10007.0 * (value9 - value8);
            }
            var value10: Float = time + value5;
            time = value10;
            this.initThunder(thunderCount, value10, isLastThunder);
            thunderCount++;
        }
    }

    public function initThunder(index: Int, time: Float, isLastThunder: Bool): Void {
        this.delayer.addS("thunder" + index, () -> {
        this.thunderSoundDelay(index);
        this.thunder(index, time);
        if (isLastThunder) {
            this.initThunderLoop();
        }
        return;
    }, time);
    }

    public function thunder(thunderDepth: Int, time: Float): Void {
        if (!Main.ME.options.lightFlashes) {
            return;
        }
        this.level.scroller.lightningShadowIntensity = 0.3;
        var _tween: Tween;
        if (this.intensityTween != null) {
            this.intensityTween.endWithoutCallbacks();
            var baseIntensity: Float = this.level.scroller.lightningAmount;
            var tw2: Tweenie = this.tw;
            _tween = Tweenie.inlineL357(tw2, function(): Dynamic { return this.level.scroller.lightningAmount; }, function(_setV: Dynamic): Void { this.level.scroller.lightningAmount = cast(_setV, Float); }, baseIntensity, 1.0, 0.2 * (1.0 - baseIntensity) * 1000.0);
            this.intensityTween = _tween;
        } else {
            var tw3: Tweenie = this.tw;
            _tween = Tweenie.inlineL357(tw3, function(): Dynamic { return this.level.scroller.lightningAmount; }, function(_setV: Dynamic): Void { this.level.scroller.lightningAmount = cast(_setV, Float); }, cast 0, 1.0, 200.0);
            this.intensityTween = _tween;
        }
        this.intensityTween.onEnd = function() {
        var arg0Tw: Tweenie = this.tw;

        var _tween: Tween = Tweenie.inlineL357(arg0Tw, function(): Dynamic { return this.level.scroller.lightningAmount; }, function(_setV: Dynamic): Void { this.level.scroller.lightningAmount = cast(_setV, Float); }, cast 1, 0.0, 600.0);
        this.intensityTween = _tween;
    };
        var i: Int = 0;
        var n: Int = 4 + Std.random(5);
        while (i < n) {
            i++;
            var list: Array<{ var inf: Rows.LevelParallaxRow; var p: Parallax; var pg: ParallaxGroup; }> = ([] : Array<{ var inf: Rows.LevelParallaxRow; var p: Parallax; var pg: ParallaxGroup; }>);
            for (allParallaxe in this.allParallaxes) {
                if (allParallaxe.inf.name == "DBA_moon") {
                    list.push(allParallaxe);
                }
            }
            this.lightningFx(list[0]);
        }
    }

    public function lightningFx(pData: { var inf: Rows.LevelParallaxRow; var p: Parallax; var pg: ParallaxGroup; }): Void {
        var fxDooku: SpriteLib = Assets.tryGetAtlas(DynamicLoadAtlas.FxDooku);
        var rng: Rand = this.rng;
        var seed: Float = (rng.seed * 16807.0) % 2147483647.0;
        rng.seed = seed;
        var i: Int = 1 + ((Std.int(seed) & 1073741823) : Int) % 2;
        var sbLightning: HSpriteBatch = this.sbLightning;
        var str: String = "fxCliffLightning_" + i;
        if (sbLightning.tile.isDisposed() && fxDooku.pages.length == 1) {
            sbLightning.tile.setTexture(fxDooku.pages[0].innerTex);
        }
        var fx: HSpriteBE = new HSpriteBE(sbLightning, fxDooku, str, 0);
        var fxPivot: SpritePivot = fx.pivot;
        fxPivot.centerFactorX = 0.0;
        fxPivot.centerFactorY = 0.0;
        fxPivot.usingFactor = true;
        fxPivot.isUndefined = false;
        fx.updateTile();
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        fx._animManager.play(str, 1, null);
        var pBounds: h2d.col.Bounds = pData.p.bounds;
        var newX: Float = pData.p.x / (pBounds.xMax - pBounds.xMin) * pData.p.vwid + pData.p.view.x - pData.p.vwid * 0.5;
        var pBounds2: h2d.col.Bounds = pData.p.bounds;
        var newY: Float = pData.p.y / (pBounds2.yMax - pBounds2.yMin) * pData.p.vhei + pData.p.view.y - pData.p.vhei * 0.5;
        var value: Float = -80.0 + Math.random() * 160.0;
        var value2: Float = -230.0 + Math.random() * 260.0;
        fx.x = newX + value;
        fx.y = newY + value2;
        fx.scaleX = cast(pData.inf.scaling.scaleX, Float) * 2.0 * (Std.random(2) * 2 - 1);
        fx.scaleY = cast(pData.inf.scaling.scaleY, Float) * 2.0;
        if (fx._animManager == null) {
            fx._animManager = new AnimManager(fx);
            if (fx.batch != null) {
                fx.batch.hasUpdate = true;
            }
            if (fx.onAnimManAlloc != null) {
                fx.onAnimManAlloc(fx._animManager);
            }
        }
        var animManager: AnimManager = fx._animManager;
        if (!animManager.destroyed && animManager.stack.length > 0) {
            animManager.stack[animManager.stack.length - 1].speed = 1.0;
        }
        fx.a = 1.0;
        this.level.scroller.lightningPos = this.level.viewport.getNormalizeScreenPos(fx.x, fx.y);
    }

    public function thunderSoundDelay(thunderDepth: Int): Void {
        var cd2: Cooldown = this.cd;
        cd2._setCd(654311424 | (thunderDepth & 4194303), (thunderDepth + 1) * 0.6 * this.cd.baseFps, false, () -> {
            var volume: Float = 1.0 - thunderDepth * 0.1;
            if (volume > 0.0) {
                var sound: hxd.res.Sound = this.rng.arrayPick((cast this.thunderSoundsDeck : Array<Dynamic>));
                var event: Event = this.level.lAudio.playEvent(sound, volume, null, null);
                var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuParallaxThunderLowPass"));
                var values: Array<Float> = (info == null ? null : info.value0);
                var lowPassGain: Float = values[thunderDepth];
                event.lowPass = lowPassGain;
            }
        });
    }

    public function stopThunder(): Void {
        var cd2: Cooldown = this.cd;
        for (item in cd2.cdList) {
            if (item.k == 654311424) {
                cd2.cdList.remove(item);
                item.frames = 0.0;
                item.cb = null;
                cd2.fastCheck.remove(item.k);
                break;
            }
        }
        var info: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = (Data.truelle == null ? null : Data.truelle.byId.get("DookuLightningFlashes"));
        var values: Array<Float> = (info == null ? null : info.value0);
        var n: Int = Std.int(values[1] * 2.0);
        for (i in 0...n) {
            if (this.delayer.hasId("thunder" + i)) {
                this.delayer.cancelById("thunder" + i);
            }
        }
    }

    public function createFallingObject(par: { var dissolve: Bool; var kind: String; var randDepth: Bool; }): Void {
        if (this.cd.fastCheck.exists(650117120) && par.dissolve) {
            return;
        }
        super.renderParallax(null, par.kind);
        var levelParallaxes: Array<Rows.LevelParallaxRow> = ([] : Array<Rows.LevelParallaxRow>);
        for (item in this.parallaxInfo) {
            if (item.name == par.kind) {
                levelParallaxes.push(item);
            }
        }
        var parallaxObj: Rows.LevelParallaxRow = levelParallaxes[0];
        var propsCount: Int = cast(parallaxObj.props.count, Int);
        this.delayer.addS("fallingObj" + par.kind, () -> this.createFallingObject(par), Math.random() * propsCount + cast(parallaxObj.props.duration, Float));
    }

    public function isAColumn(name: String): Bool {
        switch (name) {
            case "DBA_leftColumn", "DBA_rightColumn":
                return true;
            default:
                return false;
        }
    }

    public override function onAddParallax(inf: Rows.LevelParallaxRow, p: Parallax, pg: ParallaxGroup): Void {
        this.allParallaxes.push({ inf: inf, p: p, pg: pg });
        if (inf.props.scrollY != null) {
            var fallingObjFilter: Array<{ var dissolve: Bool; var kind: String; var randDepth: Bool; }> = ([] : Array<{ var dissolve: Bool; var kind: String; var randDepth: Bool; }>);
            for (item in this.fallingObjectParallax) {
                if (item.kind == inf.name) {
                    fallingObjFilter.push(item);
                }
            }
            if (fallingObjFilter.length > 0) {
                var depthFactor: Float;
                depthFactor = 1.0;
                if (fallingObjFilter[0].randDepth) {
                    depthFactor = 0.45 + Math.random() * 0.6500000000000001;
                    p.scaleX = depthFactor;
                    p.scaleY = depthFactor;
                    if (depthFactor <= 1.0) {
                        var color2: h3d.Vector;
                        color2 = this.getBmpChild(p).color;
                        var color3: h3d.Vector;
                        color3 = this.getBmpChild(p).color;
                        var tx: Float = 0.0;
                        var ty: Float = 0.0;
                        var tz: Float = 0.0;
                        var tw: Float = 1.0;
                        var value: Float = 1.0 - depthFactor;
                        var x1: Float = color3.x;
                        var nx: Float = x1 + value * (tx - x1);
                        var y1: Float = color3.y;
                        var ny: Float = y1 + value * (ty - y1);
                        var z1: Float = color3.z;
                        var nz: Float = z1 + value * (tz - z1);
                        var w1: Float = color3.w;
                        var nw: Float = w1 + value * (tw - w1);
                        color2.x = nx;
                        color2.y = ny;
                        color2.z = nz;
                        color2.w = nw;
                    } else {
                        var color4: h3d.Vector;
                        color4 = this.getBmpChild(p).color;
                        var color5: h3d.Vector;
                        color5 = this.getBmpChild(p).color;
                        var tx: Float = 1.0;
                        var ty: Float = 1.0;
                        var tz: Float = 1.0;
                        var tw: Float = 1.0;
                        var value2: Float = 1.0 - depthFactor;
                        var x2: Float = color5.x;
                        var nx: Float = x2 + value2 * (tx - x2);
                        var y2: Float = color5.y;
                        var ny: Float = y2 + value2 * (ty - y2);
                        var z2: Float = color5.z;
                        var nz: Float = z2 + value2 * (tz - z2);
                        var w2: Float = color5.w;
                        var nw: Float = w2 + value2 * (tw - w2);
                        color4.x = nx;
                        color4.y = ny;
                        color4.z = nz;
                        color4.w = nw;
                    }
                }
                var pX: Float;
                pX = p.x;
                var propsRange: Dynamic;
                propsRange = inf.props.range;
                var random: Float;
                random = Math.random();
                var rng: Rand;
                rng = this.rng;
                var x: Float;
                x = pX + cast(propsRange, Float) * random * (rng.random(2) * 2 - 1);
                p.x = x;
                this.fallingObject.push({ p: p, inf: inf, speed: (cast(inf.props.scrollY, Float) + Math.random() / 7.0) * depthFactor, data: fallingObjFilter[0] });
            } else {
                if (this.isAColumn(inf.name)) {
                    if (p.children[0] == null || this.getBmpChild(p) == null) {
                        return;
                    }
                    this.columnSize = this.getBmpChild(p).tile.height;
                    var sp: ScrollingParallax;
                    sp = new ScrollingParallax(this.level, ScrollingDir.BottomToTop, p, inf, p.bounds.yMax - this.columnSize * 4, 4);
                }
            }
        }
        if (inf.name == "DA_hotel") {
            for (r in this.lmap.rooms) {
                for (m in (cast r.markers : Array<Marker>)) {
                    if (m.kind == "CustomDeco" && m.customId == "chandelier") {
                        var hSprite: HSprite;
                        var rtSpriteParent: h2d.Object = null;
                        var rtSpriteSmooth: Null<Bool> = null;
                        hSprite = new HSprite(this.level.slib, "hotelFx", 0);
                        if (rtSpriteParent != null) {
                            rtSpriteParent.addChild(hSprite);
                        }
                        var pivot: SpritePivot;
                        pivot = hSprite.pivot;
                        pivot.centerFactorX = 0.0;
                        pivot.centerFactorY = 0.0;
                        pivot.usingFactor = true;
                        pivot.isUndefined = false;
                        if (rtSpriteSmooth != null) {
                            hSprite.smooth = rtSpriteSmooth;
                        }
                        hSprite.get_anim().play("hotelFx", 99999, null);
                        this.dookuCandle = hSprite;
                        var anim: AnimManager;
                        anim = this.dookuCandle.get_anim();
                        var speed2: Float;
                        speed2 = 0.13 + Math.random() * 0.04999999999999999;
                        if (!anim.destroyed && anim.stack.length > 0) {
                            anim.stack[anim.stack.length - 1].speed = speed2;
                        }
                        this.level.scroller.addChildAt(this.dookuCandle, Const.DP_BACKGROUND);
                    }
                }
            }
        }
        if (inf.props.rotation != null && p != null) {
            this.parallaxToRotate.push({ p: p, speed: inf.props.rotation });
        }
    }

    public function getBmpChild(p: Parallax): h2d.Bitmap {
        return (cast p.children[0] : h2d.Bitmap);
    }

    public function dissolveAllFallingObj(forS: Float = 10.0): Void {
        var cd2: Cooldown = this.cd;
        cd2._setCd(650117120, forS * this.cd.baseFps, false, null);
        var getCdObject: CdInst = this.cd._getCdObject(650117120);
        if (getCdObject == null) {
            throw 'cannot bind onComplete(${650117120}): cooldown ${650117120} isn\'t running';
        }
        getCdObject.cb = this.initFallingObject.bind(true);
        var noiseTex: h3d.mat.Texture = (cast ({ var loader = hxd.Res.get_loader(); loader.loadCache("perlinNoise.png", hxd.res.Image); }) : hxd.res.Image).toTexture();
        noiseTex.set_wrap(h3d.mat.Data.Wrap.Repeat);
        noiseTex.set_filter(h3d.mat.Data.Filter.Nearest);
        for (p in this.fallingObject) {
            if (p.data.dissolve == true) {
                var bmp: h2d.Bitmap;
                bmp = (cast p.p.children[0] : h2d.Bitmap);
                var shader_: Dissolve;
                shader_ = new Dissolve(noiseTex);
                (cast bmp.addShader(shader_) : Dissolve);
            }
        }
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        for (toRotate in this.parallaxToRotate) {
            var toRotateP: Parallax;
            toRotateP = toRotate.p;
            toRotateP.posChanged = true;
            var rotation: Float;
            rotation = toRotateP.rotation;
            @:bypassAccessor toRotateP.rotation += this.tmod * toRotate.speed;
        }
        for (m in this.mobPreload) {
            m.preventAutoDispose();
        }
        super.updateAmbianceBlends();
        for (toScroll in this.fallingObject) {
            if (toScroll.p != null) {
                var toScrollP: Parallax;
                toScrollP = toScroll.p;
                toScrollP.posChanged = true;
                @:bypassAccessor toScrollP.y += this.tmod * toScroll.speed;
            }
            var pY: Float;
            pY = toScroll.p.y;
            var pBounds: h2d.col.Bounds;
            pBounds = toScroll.p.bounds;
            var yMin: Float;
            yMin = pBounds.yMin;
            if (pY < pBounds.yMin * 1.5) {
                this.fallingObject.remove(toScroll);
                var toScrollP2: Parallax;
                toScrollP2 = toScroll.p;
                if (toScrollP2 != null && toScrollP2.parent != null) {
                    toScrollP2.parent.removeChild(toScrollP2);
                }
            }
        }
        if (this.cd.fastCheck.exists(650117120) && this.fallingObject.length > 0) {
            var fallingObjectLength: Int = this.fallingObject.length;
            for (i in 0...fallingObjectLength) {
                var shader_: Dissolve;
                shader_ = (cast ((cast this.fallingObject[i].p.children[0] : h2d.Bitmap).getShader(Dissolve)) : Dissolve);
                if (shader_ != null) {
                    shader_.sTime += this.foDissolveSpeed * this.tmod;
                }
            }
        }
        if (this.candleAnchorPoint != null && this.dookuCandle != null) {
            var candleAnchorPointBounds2: h2d.col.Bounds = this.candleAnchorPoint.bounds;
            var x0: Float = this.candleAnchorPoint.x / (candleAnchorPointBounds2.xMax - candleAnchorPointBounds2.xMin) * this.candleAnchorPoint.vwid + this.candleAnchorPoint.view.x - this.candleAnchorPoint.vwid * 0.5;
            var x1: Float = this.candleAnchorPoint.x;
            var candleAnchorPointBounds: h2d.col.Bounds = this.candleAnchorPoint.bounds;
            var y0: Float = this.candleAnchorPoint.y / (candleAnchorPointBounds.yMax - candleAnchorPointBounds.yMin) * this.candleAnchorPoint.vhei + this.candleAnchorPoint.view.y - this.candleAnchorPoint.vhei * 0.5;
            var y1: Float = this.candleAnchorPoint.y;
            var posX: Int = Math.round((x1 - x0) * this.candleAnchorPoint.scrollX + x0);
            var posY: Int = Math.round((y1 - y0) * this.candleAnchorPoint.scrollY + y0);
            var dookuCandle: HSprite = this.dookuCandle;
            dookuCandle.posChanged = true;
            @:bypassAccessor dookuCandle.x = posX;
            dookuCandle.posChanged = true;
            @:bypassAccessor dookuCandle.y = posY;
        }
    }

    public override function getDepthFromInfos(inf: Rows.LevelParallaxRow): Int {
        var parralaxesPhase1 = this.parralaxesPhase1;
        var infName: String = inf.name;
        var n: Int = -1;
        var n2: Int = -1;
        for (item in parralaxesPhase1) {
            n2++;
            if (item == infName) {
                n = n2;
                break;
            }
        }
        if (n >= 0) {
            return super.getDepthFromInfos(inf);
        }
        if (inf.props.customDepth == null) {
            return Const.DP_ROOM_WALLS_BG;
        }
        return switch (cast(inf.props.customDepth, Int)) {
            case 0: Const.DP_BACKGROUND;
            case 1: Const.DP_ROOM_WALLS_BG;
            case 2: Const.DP_ROOM_WALLS;
            case 3: Const.DP_ROOM_WALLS_FX;
            case 4: Const.DP_ROOM_BACK_DECO;
            case 5: Const.DP_ROOM_BACK;
            case 6: Const.DP_ROOM_BACK_FX;
            case 7: Const.DP_ROOM_MAIN_BACK;
            case 8: Const.DP_ROOM_MAIN;
            case 9: Const.DP_ROOM_MAIN_HERO;
            case 10: Const.DP_ROOM_FRONT_HERO;
            case 11: Const.DP_ROOM_MAIN_FX;
            case 12: Const.DP_ROOM_FRONT;
            case 13: Const.DP_ROOM_SMOKE;
            case 14: Const.DP_FOREGROUND_BG;
            case 15: Const.DP_FOREGROUND;
            case 16: Const.DP_FOREGROUND_FX;
            case 17: Const.DP_CTX_UI;
            case 18: Const.DP_DEBUG;
            case 19: Const.DP_MAX;
            default: 0;
        };
    }

    public override function onDispose(): Void {
        super.onDispose();
        Assets.disposeAtlas(DynamicLoadAtlas.FxDooku);
        if (this.level != null && this.level.scroller != null) {
            this.level.scroller.lightningShadowIntensity = 0.55;
            this.level.scroller.lightningAmount = 0.0;
        }
        if (this.intensityTween != null) {
            this.intensityTween.endWithoutCallbacks();
        }
    }
}
