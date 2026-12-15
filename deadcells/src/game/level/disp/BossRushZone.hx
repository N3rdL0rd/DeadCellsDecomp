// This file has been completely decompiled.
package level.disp;

import level.DecoFlag;
import level.DecoTypes.DecoZone;
import level.LevelMap;
import level.LevelTypes.SpotFlags;
import level.Room;
import libs.Rand;
import libs.heaps.slib.AnimManager;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSpriteBE;
import libs.heaps.slib.HSpriteBatch;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import libs.misc.TType;
import libs.misc.Tweenie;
import libs.misc.Tweenie.Tween;
import libs.Cooldown;
import libs.Cooldown.CdInst;
import level.BiomeDisp;
class BossRushZone extends BiomeDisp {
    public var gears: Array<{ var delay: Float; var hbe: HSpriteBE; }>;
    public var smallDoorTiles: Array<{ var space: Int; var tile: String; }>;

    public function new(p: pr.Level, m: LevelMap) {
        super(p, m, null);
        var tex: h3d.mat.Texture = (cast hxd.Res.get_loader().loadCache("rgbCloud.png", hxd.res.Image) : hxd.res.Image).toTexture();
        tex.set_wrap(h3d.mat.Wrap.Repeat);
        var c: Int = 16777215;
        this.gears = ([] : Array<{ var delay: Float; var hbe: HSpriteBE; }>);
        var var21: hl.NativeArray<{ var space: Int; var tile: String; }> = new hl.NativeArray<{ var space: Int; var tile: String; }>(1);
        var21[0] = cast { tile: "smallDoor", space: 3 };
        this.smallDoorTiles = cast hl.types.ArrayObj.alloc(var21);
        this.fxTorch = "fxTorchTurquoise";
        this.fxCauldron = "fxTorchTurquoise";
        this.fxBrasero = "fxTorchTurquoise";
    }

    public override function decorateRoom(r: Room): Void {
        super.decorateRoom(r);
        for (m in r.getMarkersOfType("CustomDeco")) {
            if (m.customId == "slammerSkeleton") {
                super.addTile(this.groupFrontWallProps, "slammerSkeleton", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
            if (m.customId == "snakeSkeleton") {
                super.addTile(this.groupFrontWallProps, "snakeSkeleton", r.x + m.cx, r.y + m.cy, 0.5, cast 0, cast 0, null, null, null, null, null, null, null);
            }
        }
    }

    public override function initDecoEntities(): Void {
        var array: Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>;
        super.initDecoEntities();
        if (pr.Game.ME != null && pr.Game.ME.isBossRush() && pr.Game.ME.bossRush.currentStageBosses != null) {
            for (r in this.lmap.rooms) {
                if (r.rTemplate == "BossRushUpChoice") {
                    array = ([] : Array<{ var active: Bool; @:optional var blueprints: Array<Dynamic>; var canBeElite: Bool; @:optional var colorSwaps: Array<Dynamic>; @:optional var dlc: String; @:optional var flesh1: Null<Int>; @:optional var flesh2: Null<Int>; var genTags: Int; @:optional var glowInnerColor: Null<Int>; @:optional var glowOuterColor: Null<Int>; var group: Int; @:optional var icon: { @:optional var file: String; @:optional var height: Null<Int>; var size: Int; @:optional var width: Null<Int>; var x: Int; var y: Int; }; @:optional var id: String; var index: Int; @:optional var life: Dynamic; var maxPerPlatform: Int; var maxPerRoom: Int; @:optional var metaItems: Array<Dynamic>; var minPfHeight: Int; var minPfSize: Int; @:optional var mobTags: Array<Dynamic>; @:optional var name: String; @:optional var newSkill: Array<Dynamic>; @:optional var particles: Array<Dynamic>; var pfCost: Float; @:optional var props: { @:optional var actionCost: Null<Float>; @:optional var armor: Null<Float>; @:optional var bloodGauge: Null<Float>; @:optional var bounceFrequence: Null<Float>; @:optional var bounceMagnitude: Null<Float>; @:optional var bumpResistance: Null<Float>; @:optional var cannotBeBackstabbed: Null<Bool>; @:optional var cannotBeHooked: Null<Bool>; @:optional var cannotBeNecromanced: Null<Bool>; @:optional var cannotBeShield: Null<Bool>; @:optional var cannotChangeDir: Null<Bool>; @:optional var cellLoot: Null<Int>; @:optional var cellRatioCount: Null<Float>; @:optional var chainSegmentCount: Null<Int>; @:optional var climbEndDist: Null<Int>; @:optional var color: Null<Int>; @:optional var color2: Null<Int>; @:optional var combatMusic: String; @:optional var combatMusicIntro: String; @:optional var delay: Null<Float>; @:optional var directHitBumpForce: Null<Float>; @:optional var directHitStunChance: Null<Float>; @:optional var directHitStunDuration: Null<Float>; @:optional var disableEliteSidekicks: Null<Bool>; @:optional var dmgSoftCap: Dynamic; @:optional var doNotScaleLife: Null<Bool>; @:optional var dontSpatialiseSounds: Null<Bool>; @:optional var duration: Null<Float>; @:optional var evolveThreshold: Dynamic; @:optional var fallResistance: Null<Float>; @:optional var far: Null<Float>; @:optional var fixedCD: Null<Float>; @:optional var gemDropSize: Null<Int>; @:optional var hideInStatPanel: Null<Bool>; @:optional var highlightOnKill: Null<Bool>; @:optional var idleAnimSpeed: Null<Float>; @:optional var immortalityDuration: Null<Float>; @:optional var immortalityLifeMul: Null<Float>; @:optional var insensitiveSpike: Null<Bool>; @:optional var isTrashMob: Null<Bool>; @:optional var lockAiPhase: Null<Float>; @:optional var maxSpeed: Null<Float>; @:optional var minSpeed: Null<Float>; @:optional var moveCD: Null<Float>; @:optional var movePauseMul: Null<Float>; @:optional var moveSpeedMul: Null<Float>; @:optional var near: Null<Float>; @:optional var noCollideHero: Null<Bool>; @:optional var noContactAttack: Null<Bool>; @:optional var noHitDistort: Null<Bool>; @:optional var obstruateDoors: Null<Bool>; @:optional var pickUpScale: Null<Float>; @:optional var prct: Null<Float>; @:optional var range: Null<Float>; @:optional var reducedGravityFactor: Null<Float>; @:optional var runFactor: Null<Float>; @:optional var sfxMaxDistance: Null<Float>; @:optional var speed: Null<Float>; @:optional var stunDurationAfterFall: Null<Float>; @:optional var walkAnimSpeed: Null<Float>; @:optional var yStepOffset: Null<Float>; }; var score: Int; @:optional var skill: Array<Dynamic>; @:optional var volteDelay: Null<Float>; @:optional var weight: Null<Float>; }>);
                    if (pr.Game.ME.bossRush.currentBossRushData != null) {
                        array.push(cast (pr.Game.ME.bossRush.currentBossRushData.bossData : Data.BossRush_bosses).boss);
                    }
                    for (b in pr.Game.ME.bossRush.currentStageBosses) {
                        array.push(cast (b.bossData : Data.BossRush_bosses).boss);
                    }
                    super.initBossParts(r, array, true);
                }
            }
        }
    }

    public override function decorateZone(z: DecoZone): Void {
        var lmap2: LevelMap;
        var var56: Int;
        var var63: Int;
        var var12: Bool;
        var lmap4: LevelMap;
        var var74: Int;
        var var19: Bool;
        var var20: SpotFlags;
        var var79: Int;
        var var99: Bool;
        var lmap5: LevelMap;
        var var105: Int;
        var var115: Int;
        var lmap3: LevelMap;
        var var124: Int;
        var var133: Int;
        var var27: Bool;
        var rng4: Rand;
        var var178: Float;
        var var181: Float;
        var var185: Float;
        var rng5: Rand;
        var var199: Float;
        var var203: Float;
        var var208: Float;
        var rng6: Rand;
        var var234: Float;
        var var238: Float;
        var var243: Float;
        super.decorateZone(z);
        if (z.gFlags & 64 != 0) {
            return;
        }
        var canGear: Bool = true;
        var zXmax: Int = z.xmax;
        for (x in z.xmin...zXmax) {
            if (z.hasCeiling) {
                lmap2 = this.lmap;
                var56 = z.ymin - 1;
                if (x >= 0 && x < lmap2.wid && var56 >= 0 && var56 < lmap2.hei) {
                    var63 = lmap2.decoGrid[x + var56 * lmap2.wid];
                } else {
                    var63 = 0;
                }
                var12 = var63 & 128 != 0;
            } else {
                var12 = true;
            }
            if (!var12) {
                lmap4 = this.lmap;
                var74 = x + z.ymin * lmap4.wid;
                if (var74 >= lmap4.fastSpots.length) {
                    var19 = false;
                } else {
                    var20 = lmap4.fastSpots[var74];
                    if (var20 != null) {
                        if (31 < 17) {
                            var79 = var20.high;
                        } else {
                            var79 = var20.low;
                        }
                        var19 = var79 & 1 << 17 != 0;
                    } else {
                        var19 = false;
                    }
                }
            } else {
                var19 = true;
            }
            if (!var19 && (z.ymax - z.ymin != 1 || !z.hasGround)) {
                continue;
            }
            canGear = false;
        }
        if (canGear) {
            var rng2: Rand = this.rng;
            var var92: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var92;
            var99 = ((Std.int(var92) & 1073741823) : Int) % 100 < 75;
        } else {
            var99 = false;
        }
        if (var99) {
            var can3: Bool = true;
            var zXmax2: Int = z.xmax;
            for (x in z.xmin...zXmax2) {
                lmap5 = this.lmap;
                var105 = z.ymin - 1;
                if (x >= 0 && x < lmap5.wid && var105 >= 0 && var105 < lmap5.hei) {
                    var115 = lmap5.decoGrid[x + var105 * lmap5.wid];
                } else {
                    var115 = 0;
                }
                if (var115 & 64 != 0) {
                    lmap3 = this.lmap;
                    var124 = z.ymin - 2;
                    if (x >= 0 && x < lmap3.wid && var124 >= 0 && var124 < lmap3.hei) {
                        var133 = lmap3.decoGrid[x + var124 * lmap3.wid];
                    } else {
                        var133 = 0;
                    }
                    var27 = var133 & 64 == 0;
                } else {
                    var27 = true;
                }
                if (var27) {
                    can3 = false;
                }
            }
            var px: Float = 0.0;
            var ids: Array<String> = ["engrenageSmall"];
            if (z.xmax - z.xmin >= 2) {
                ids.push("engrenageMedium");
            }
            if (z.xmax - z.xmin >= 3 && can3) {
                ids.push("engrenageBig");
            }
            var id: String = this.rng.arrayPick((cast ids : Array<Dynamic>));
            switch (id) {
                case "engrenageBig":
                    rng4 = this.rng;
                    var178 = z.xmin + 1.5;
                    var181 = z.xmax - 1.5;
                    var185 = (rng4.seed * 16807.0) % 2147483647.0;
                    rng4.seed = var185;
                    px = var178 + ((Std.int(var185) & 1073741823) : Int) % 10007 / 10007.0 * (var181 - var178);
                case "engrenageMedium":
                    rng5 = this.rng;
                    var199 = z.xmin + 1;
                    var203 = z.xmax - 1;
                    var208 = (rng5.seed * 16807.0) % 2147483647.0;
                    rng5.seed = var208;
                    px = var199 + ((Std.int(var208) & 1073741823) : Int) % 10007 / 10007.0 * (var203 - var199);
                case "engrenageSmall":
                    if (z.xmax - z.xmin == 1) {
                        px = (z.xmax + z.xmin) * 0.5;
                    } else {
                        rng6 = this.rng;
                        var234 = z.xmin + 0.5;
                        var238 = z.xmax - 0.5;
                        var243 = (rng6.seed * 16807.0) % 2147483647.0;
                        rng6.seed = var243;
                        px = var234 + ((Std.int(var243) & 1073741823) : Int) % 10007 / 10007.0 * (var238 - var234);
                    }
            }
            var levelSlib: SpriteLib = this.level.slib;
            var sbLevelPropsFront2: HSpriteBatch = this.sbLevelPropsFront;
            if (sbLevelPropsFront2.tile.isDisposed() && levelSlib.pages.length == 1) {
                sbLevelPropsFront2.tile.setTexture(levelSlib.pages[0].innerTex);
            }
            var hbe: HSpriteBE = new HSpriteBE(sbLevelPropsFront2, levelSlib, id, 0);
            var hbePivot: SpritePivot = hbe.pivot;
            hbePivot.centerFactorX = 0.0;
            hbePivot.centerFactorY = 0.0;
            hbePivot.usingFactor = true;
            hbePivot.isUndefined = false;
            hbe.updateTile();
            if (hbe._animManager == null) {
                hbe._animManager = new AnimManager(hbe);
                if (hbe.batch != null) {
                    hbe.batch.hasUpdate = true;
                }
                if (hbe.onAnimManAlloc != null) {
                    hbe.onAnimManAlloc(hbe._animManager);
                }
            }
            hbe._animManager.genSpeed = 0.25;
            var hbePivot2: SpritePivot = hbe.pivot;
            hbePivot2.centerFactorX = 0.5;
            hbePivot2.centerFactorY = 0.5;
            hbePivot2.usingFactor = true;
            hbePivot2.isUndefined = false;
            hbe.updateTile();
            hbe.x = px * 24.0;
            hbe.y = z.ymin * 24;
            var rng7: Rand = this.rng;
            var var291: Float = (rng7.seed * 16807.0) % 2147483647.0;
            rng7.seed = var291;
            this.gears.push(cast { hbe: hbe, delay: ((Std.int(var291) & 1073741823) : Int) % 10007 / 10007.0 });
        }
        var rng8: Rand = this.rng;
        var var307: Float = (rng8.seed * 16807.0) % 2147483647.0;
        rng8.seed = var307;
        if (((Std.int(var307) & 1073741823) : Int) % 100 < 25 && z.flags & 16 == 0 && z.hasGround && z.xmax - z.xmin >= 3 && z.ymax - z.ymin >= 4) {
            this.addSmallDoors(z);
        }
        z.updateFlags(this.lmap);
        if (z.hasGround && z.xmax - z.xmin >= 5 && z.ymax - z.ymin >= 5 && z.flags & 16 == 0 && z.flags & 262144 == 0) {
            var rng3: Rand = this.rng;
            var var348: Float = (rng3.seed * 16807.0) % 2147483647.0;
            rng3.seed = var348;
            if (((Std.int(var348) & 1073741823) : Int) % 100 < 65) {
                this.addAlcoves(z);
            } else {
                this.addSmallArch(z);
            }
        }
    }

    public function addSmallDoors(z: DecoZone): Void {
        var rng2: Rand;
        var seed2: Float;
        var var64: Float;
        var cx: Float;
        var doorX: Int;
        var var93: Int;
        var decoGrid2: Array<Int>;
        var var96: Int;
        var d: { var space: Int; var tile: String; } = this.rng.arrayPick((cast this.smallDoorTiles : Array<Dynamic>));
        var ndoors: Int = Std.int((z.xmax - z.xmin) / d.space);
        if (ndoors == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTile(d.tile, 0, 0.5, 1.0, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - ndoors * tile.width) / (ndoors + 1);
        var floorY: Int = z.ymax * 24;
        for (i in 0...ndoors) {
            rng2 = this.rng;
            seed2 = rng2.seed;
            var64 = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var64;
            if (((Std.int(var64) & 1073741823) : Int) % 100 < 50) {
                continue;
            }
            cx = (margin + tile.width) * (i + 1) - (tile.width >> 1);
            doorX = Std.int(z.xmin * 24 + cx);
            this.groupBackWallProps.add(doorX, floorY, tile);
        }
        var lmap2: LevelMap = this.lmap;
        var var34: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var87: Int = z.xmax - z.xmin;
        var var90: Int = z.ymax - z.ymin;
        for (var91 in 0...var90) {
            for (var37 in 0...var87) {
                var93 = zXmin + var37 + (zYmin + var91) * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                var96 = 1 << Type.enumIndex(var34);
                decoGrid2[var93] = decoGrid2[var93] | var96;
            }
        }
    }

    public function addAlcoves(z: DecoZone): Void {
        var levelSlib: SpriteLib;
        var rngRandom: ((Int) -> Int);
        var var37: ((Int) -> Int);
        var groups2: haxe.ds.StringMap<LibGroup>;
        var get2: LibGroup;
        var frames2: Array<Dynamic>;
        var frame: Int;
        var var40: Float;
        var tileWidth: Int;
        var var104: Float;
        var tileWidth2: Int;
        var px: Int;
        var lightX: Int;
        var var141: Int;
        var rng2: Rand;
        var var147: Float;
        var var170: Int;
        var decoGrid2: Array<Int>;
        var var173: Int;
        var r: Room = z.rooms[0];
        var size: Int = 8;
        var nalcoves: Int = Std.int((z.xmax - z.xmin) / size);
        if (nalcoves == 0) {
            return;
        }
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - nalcoves * tile.width) / (nalcoves + 1);
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        for (i in 0...nalcoves) {
            levelSlib = this.level.slib;
            rngRandom = this.rng.random;
            if (0 < 0 || !levelSlib.groups.exists("alcove") || (levelSlib.groups.get("alcove") : LibGroup).frames.length <= 0) {
                throw "Unknown group " + "alcove";
            }
            var37 = (rngRandom == null ? Std.random : rngRandom);
            groups2 = levelSlib.groups;
            get2 = levelSlib.groups.get("alcove");
            frames2 = get2.frames;
            frame = var37(get2.frames.length);
            tile = this.level.slib.getTile("alcove", frame, 0.5, 1.0, null);
            var40 = z.xmin * 24;
            tileWidth = tile.width;
            var104 = var40 + (margin + tile.width) * (i + 1);
            tileWidth2 = tile.width;
            px = Std.int(var104 - (tile.width >> 1));
            this.groupBackWallProps.add(px, floorY, tile);
            if (frame == 1) {
                (new en.deco.TrainingPuppet(this.level, px + 24, floorY - 49)).init();
            }
            if (i < nalcoves - 1) {
                lightX = px + (Std.int(tile.width + margin) >> 1);
                this.addWallLight(r, lightX, lightY);
            }
            if (nalcoves == 1) {
                var141 = Std.int(((z.xmax - z.xmin) * 24 - tile.width) * 0.25 + tile.width * 0.45);
                rng2 = this.rng;
                var147 = (rng2.seed * 16807.0) % 2147483647.0;
                rng2.seed = var147;
                lightX = px + var141 * (((Std.int(var147) & 1073741823) : Int) % 2 > 0 ? 1 : -1);
                this.addWallLight(r, lightX, lightY);
            }
        }
        var lmap2: LevelMap = this.lmap;
        var var54: DecoFlag = DecoFlag.WallUsed;
        var zXmin: Int = z.xmin;
        var zYmin: Int = z.ymin;
        var var158: Int = z.xmax - z.xmin;
        var var162: Int = z.ymax - z.ymin;
        for (var163 in 0...var162) {
            for (var166 in 0...var158) {
                var170 = zXmin + var166 + (zYmin + var163) * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                var173 = 1 << Type.enumIndex(var54);
                decoGrid2[var170] = decoGrid2[var170] | var173;
            }
        }
    }

    public function addSmallArch(z: DecoZone): Void {
        var lmap2: LevelMap;
        var wid2: Int;
        var var32: Int;
        var decoGrid2: Array<Int>;
        var lightX: Float;
        var cx: Int = Std.int((z.xmax + z.xmin) * 0.5);
        var cy1: Int = Std.int(z.ymax - 1);
        super.addTile(this.groupBackWallProps, "archeSmall", cx, cy1, 0.5, 1.0, 0.5, 1.0, null, null, null, null, null, null);
        var xmin: Int = Std.int(cx - (((z.xmax - z.xmin) : Int) % 2 == 0 ? 1 : 2));
        var xmax: Int = cx + 3;
        var ymin: Int = cy1 - 4;
        var ymax: Int = cy1 + 1;
        for (cy in ymin...ymax) {
            for (cx in xmin...xmax) {
                lmap2 = this.lmap;
                wid2 = lmap2.wid;
                var32 = cx + cy * lmap2.wid;
                decoGrid2 = lmap2.decoGrid;
                decoGrid2[var32] = decoGrid2[var32] | 16;
            }
        }
        var bg2: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/secretRooms/archeSmallBg_0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.75, cast 1, true, null, null);
        var bg1: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/secretRooms/archeSmallFg_0.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.85, cast 1, true, null, null);
        var fo0: h2d.Bitmap = super.addBgScroller(xmin, xmax, ymin, ymax, (cast hxd.Res.get_loader().loadCache("scroller/secretRooms/fog.png", hxd.res.Image) : hxd.res.Image).toTile(), 0.9, cast 1, true, null, null);
        fo0.blendMode = h2d.BlendMode.Add;
        fo0.alpha = 0.25;
        var tile: h2d.Tile = this.level.slib.getTileRandom("alcove", 0.5, 1.0, this.rng.random, null);
        var margin: Float = ((z.xmax - z.xmin) * 24 - tile.width) / 2.0;
        var px: Int = Std.int(z.xmin * 24 + (margin + tile.width) - (tile.width >> 1));
        var floorY: Int = z.ymax * 24;
        var lightY: Int = floorY - 72;
        if (z.xmax - z.xmin == 7) {
            var rng2: Rand = this.rng;
            var var150: Float = (rng2.seed * 16807.0) % 2147483647.0;
            rng2.seed = var150;
            if (((Std.int(var150) & 1073741823) : Int) % 2 > 0) {
                lightX = (cx + 1) * 24 + tile.width * 0.5;
            } else {
                lightX = cx * 24 - tile.width * 0.5;
            }
            this.addWallLight(z.rooms[0], lightX, lightY);
        } else {
            if (z.xmax - z.xmin >= 8) {
                lightX = (cx + 1) * 24 + tile.width * 0.5;
                this.addWallLight(z.rooms[0], lightX, lightY);
                lightX = cx * 24 - tile.width * 0.5;
                this.addWallLight(z.rooms[0], lightX, lightY);
            }
        }
    }

    public function addWallLight(r: Room, px: Float, py: Float): Void {
        super.addTorch(px, py, null);
    }

    public override function renderFloorStamps(): Void {
        super.addCeilingStamps("stampCeiling", null, null);
        super.addFloorStamps("floorStamp", null, null);
    }

    public override function updateBiomeFx(): Void {
        var g: { var delay: Float; var hbe: HSpriteBE; };
        var cd2: Cooldown;
        var var47: Int;
        var var48: Float;
        var fastCheck2: haxe.ds.IntMap<Dynamic>;
        var var18: Bool;
        var var51: Float;
        var var22: CdInst;
        var var68: CdInst;
        var gHbe: HSpriteBE;
        var var85: AnimManager;
        var var90: Bool;
        var tw2: Tweenie;
        var var37: (Void -> Dynamic);
        var var38: (Void -> Float);
        var var39: ((Dynamic) -> Void);
        var var40: ((Float) -> Void);
        var _tween: Tween;
        super.updateBiomeFx();
        var gearsLength: Int = this.gears.length;
        for (i in 0...gearsLength) {
            g = this.gears[i];
            cd2 = this.cd;
            var47 = 411041792 | (i & 4194303);
            var48 = g.delay * this.cd.baseFps;
            fastCheck2 = cd2.fastCheck;
            if (cd2.fastCheck.exists(var47)) {
                var18 = true;
            } else {
                var51 = Math.ffloor(var48 * 1000.0) / 1000.0;
                var22 = cd2._getCdObject(var47);
                if (var22 == null || !(var51 < var22.frames) || !false) {
                    if (var51 <= 0.0) {
                        if (var22 != null) {
                            cd2.cdList.remove(var22);
                            var22.frames = 0.0;
                            var22.cb = null;
                            cd2.fastCheck.remove(var22.k);
                        }
                    } else {
                        cd2.fastCheck.set(var47, true);
                        if (var22 != null) {
                            var22.frames = var51;
                        } else {
                            cd2.cdList.push(new CdInst(var47, var51));
                        }
                    }
                    if (null != null) {
                        if (var51 <= 0.0) {
                            (null : () -> Dynamic)();
                        } else {
                            var68 = cd2._getCdObject(var47);
                            if (var68 == null) {
                                throw 'cannot bind onComplete($var47): cooldown $var47 isn\'t running';
                            }
                            var68.cb = null;
                        }
                    }
                }
                var18 = false;
            }
            if (!var18) {
                gHbe = g.hbe;
                if (gHbe._animManager == null) {
                    gHbe._animManager = new AnimManager(gHbe);
                    if (gHbe.batch != null) {
                        gHbe.batch.hasUpdate = true;
                    }
                    if (gHbe.onAnimManAlloc != null) {
                        gHbe.onAnimManAlloc(gHbe._animManager);
                    }
                }
                var85 = gHbe._animManager;
                var90 = !(!var85.destroyed && var85.stack.length > 0);
            } else {
                var90 = false;
            }
            if (var90) {
                tw2 = this.tw;
                var37 = () -> g.hbe.rotation;
                if (var37 == null) {
                    var38 = null;
                } else {
                    var38 = () -> cast(var37(), Float);
                }
                var39 = (_setV) -> g.hbe.rotation = cast(_setV, Float);
                var40 = var39;
                _tween = tw2.create_(var38, var40, null, g.hbe.rotation + 0.10466666666666667, TType.TElasticEnd, 200.0);
            }
        }
    }
}
