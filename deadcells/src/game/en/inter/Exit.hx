// This file has been completely decompiled.
package en.inter;

import cine.ClassicDiscreetDoor;
import level.GameplayMod;
import level.LevelMap;
import level.Platform;
import level.Room;
import ui.Confirmation;
import ui.HUD;
import ui.LightTip;
import ui.ModalPopUp;
import libs.data.GetText;
import libs.heaps.slib.AnimManager.SpriteLib;
import libs.heaps.slib.HSprite;
import libs.heaps.slib.SpriteLib.FrameData;
import libs.heaps.slib.SpriteLib.LibGroup;
import libs.heaps.slib.SpritePivot;
import steam.Api;

class Exit extends en.Interactive {
    public static var __eclids: Array<Int> = [52268, 47977, 38538];

    @:s public var destLevel: String;
    @:s public var destName: String;
    public var destColor: Null<Int>;
    @:s public var locked: Bool;
    public var twitchIcon: HSprite;
    public var aboveIcon: h2d.Bitmap;
    public var explorationIncentive: Bool = false;
    public var cursed: Bool = false;

    public function new(lvl: pr.Level, x: Int, y: Int, destLevel: String, _destName: String, _destColor: Null<Int>) {
        super(lvl, x, y);
        super.disableAllPhysics();
        this.locked = false;
        this.destLevel = destLevel;
        this.destName = _destName;
        this.destColor = _destColor;
        this.activationPriority = 1.0;
        var var15: LevelMap = (this._level == null ? null : this._level.map);
        var var17: Null<Int> = 3;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = var15.infos.flagsProps;
        var var43: Bool;
        if (null != null) {
            var43 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var43 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (var17 != null) {
                    var43 = infosFlagsProps.gameplayFlags & 1 << cast(var17, Int) != 0;
                } else {
                    if (null != null) {
                        var43 = infosFlagsProps.metaFlags & 1 << cast(null, Int) != 0;
                    } else {
                        var43 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        if (var43 || pr.Game.ME != null && pr.Game.ME.hasGameplayMod(GameplayMod.ForcedDarkness) && var15.infos.group != 3 && var15.infos.group != 1) {
            var var28: Bool;
            if (super.get_pf() != null) {
                var pf2: Platform;
                pf2 = super.get_pf();
                var var84: Int;
                var84 = pf2.left + pf2.wid - 1 - this.cx;
                var pf: Platform;
                pf = super.get_pf();
                var28 = var84 > this.cx - pf.left;
            } else {
                var28 = true;
            }
            var lDir: Int = (var28 ? 1 : -1);
            var var32: Null<Bool> = true;
            if (var32 == null) {
                var32 = false;
            }
            (new en.inter.DarknessRemover(lvl, this.cx + 3 * lDir, this.cy, cast 5, var32)).init();
        }
    }

    public override function initGfx(): Void {
        var dest: Rows.LevelRow2;
        var var37: Rows.LevelRow2;
        var destLevelData: Rows.LevelRow2;
        var game2: pr.Game;
        var data2: tool.GameData;
        var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; };
        var tile: h2d.Tile;
        super.initGfx();
        if (this.destLevel == null) {
            dest = null;
        } else {
            var get3: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            if ((cast get3 : Data.Level).transitionTo != null) {
                var37 = (cast ((cast get3 : Data.Level).transitionTo));
            } else {
                var37 = get3;
            }
            dest = var37;
        }
        if (dest != null && this.destColor == null) {
            this.destColor = dest.props.doorColor;
        }
        if (dest != null && dest.id == "T_Bank" && (cast Data.level.byId.get(this._level.map.id) : Rows.LevelRow2).props.doorColor != null) {
            this.destColor = (cast Data.level.byId.get(this._level.map.id) : Rows.LevelRow2).props.doorColor;
        }
        var lightTip: LightTip;
        if (this.destLevel != null && this.destLevel != "IllegalLevel" && this.permanentLT == null) {
            lightTip = super.setPermanentLightTip(this.getDestName(), 16775057, Direction.Up);
        }
        if (this.destLevel != null) {
            var destHasBonusIncentive: Bool = this._level.game.data.isLevelIncentivized(this.destLevel);
            if (!destHasBonusIncentive) {
                destLevelData = Data.level.byId.get(this.destLevel);
                if (destLevelData.nextLevels != null) {
                    for (next in destLevelData.nextLevels) {
                        game2 = this._level.game;
                        data2 = game2.data;
                        if (game2.data.isLevelIncentivized(next.level)) {
                            destHasBonusIncentive = true;
                            break;
                        }
                    }
                }
            }
            if (destHasBonusIncentive) {
                this.explorationIncentive = true;
                get2 = Data.truelle.byId.get("CellBonusIncentiveRatio");
                tile = Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size);
                this.setAboveIcon(tile);
            }
        }
        if (this._level.game.nextCursedLevels.indexOf(this.getDestBasedOnNextLevels(), null) != -1) {
            this.cursed = true;
            var get4: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("CursedMobs");
            tile = Assets.truelleIcons.sub(get4.tile.x * get4.tile.size, get4.tile.y * get4.tile.size, get4.tile.size, get4.tile.size);
            this.setAboveIcon(tile);
        }
    }

    public function setAboveIcon(tile: h2d.Tile): Void {
        this._level.scroller.removeChild(this.aboveIcon);
        tile.dx = -Std.int(0.5 * tile.width);
        tile.dy = -Std.int(0.5 * tile.height);
        var spr: h2d.Object = new h2d.Object(null);
        this.aboveIcon = new h2d.Bitmap(tile, spr);
        var aboveIcon2: h2d.Bitmap = this.aboveIcon;
        var headX: Float = super.get_headX();
        var headY: Float = super.get_headY();
        aboveIcon2.x = headX;
        aboveIcon2.y = headY;
        this._level.scroller.addChildAt(this.aboveIcon, Const.DP_ROOM_FRONT);
    }

    public override function disposeGfx(): Void {
        super.disposeGfx();
        if (this.twitchIcon != null) {
            var twitchIcon2: HSprite = this.twitchIcon;
            if (twitchIcon2 != null && twitchIcon2.parent != null) {
                twitchIcon2.parent.removeChild(twitchIcon2);
            }
            this.twitchIcon = null;
        }
        if (this.aboveIcon != null) {
            var aboveIcon2: h2d.Bitmap = this.aboveIcon;
            if (aboveIcon2 != null && aboveIcon2.parent != null) {
                aboveIcon2.parent.removeChild(aboveIcon2);
            }
            this.aboveIcon = null;
        }
    }

    public function close(delayMs: Int = 1200, offsetMs: Int = 0): Void {
    }

    public function lock(): Void {
        this.locked = true;
    }

    public function getDestBasedOnNextLevels(): String {
        var var11: { var gates: Int; var level: String; };
        if (this.destLevel == null) {
            return null;
        }
        var inf: { var baseLootLevel: Int; var biome: String; var bonusTripleScrollAfterBC: String; var cellBonus: Float; var dlc: String; var doubleUps: Int; var eliteRoomChance: Float; var eliteWanderChance: Float; var flagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; }; var group: Int; var icon: Rows.ItemRowIcon; var id: String; var index: Int; var loreDescriptions: Array<{ var text: String; }>; var mapDepth: Int; var minGold: Int; var mobDensity: Float; var mobs: Array<DynElem>; var name: String; var nextLevels: Array<Data.Level_nextLevels>; var parallax: Array<DynElem>; var props: Rows.LevelRowProps; var quarterUpsBC3: Int; var quarterUpsBC4: Int; var specificLoots: Array<{ @:optional var kind: Null<Int>; @:optional var maxDistToSpawn: Null<Int>; var minDistToSpawn: Int; }>; var specificSubBiome: Array<DynElem>; var transitionTo: String; var tripleUps: Int; var worldDepth: Int; } = Data.level.byId.get(this.destLevel);
        if (inf.group == 1) {
            if (inf.nextLevels == null) {
                return null;
            }
            if (inf.nextLevels.length == 1) {
                return inf.nextLevels[0].level.id;
            }
            return null;
        }
        return this.destLevel;
    }

    public function getDestName(): String {
        if (this.destLevel == null) {
            return null;
        }
        var var3: Rows.LevelRow2;
        if (this.destLevel == null) {
            var3 = null;
        } else {
            var get2: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var var35: Rows.LevelRow2 = ((cast get2 : Data.Level).transitionTo != null ? (cast ((cast get2 : Data.Level).transitionTo)) : get2);
            var3 = var35;
        }
        if (var3.id == "ModedLevel" && this.destName != null) {
            return Lang.t.untranslated(this.destName);
        }
        var var16: Null<Int> = 0;
        var infosFlagsProps: { var gameplayFlags: Int; var genFlags: Int; var lootFlags: Int; var metaFlags: Int; var visualFlags: Int; } = this._level.map.infos.flagsProps;
        var var21: Bool;
        if (null != null) {
            var21 = infosFlagsProps.genFlags & 1 << cast(null, Int) != 0;
        } else {
            if (null != null) {
                var21 = infosFlagsProps.lootFlags & 1 << cast(null, Int) != 0;
            } else {
                if (null != null) {
                    var21 = infosFlagsProps.gameplayFlags & 1 << cast(null, Int) != 0;
                } else {
                    if (var16 != null) {
                        var21 = infosFlagsProps.metaFlags & 1 << cast(var16, Int) != 0;
                    } else {
                        var21 = null == null || infosFlagsProps.visualFlags & 1 << cast(null, Int) != 0;
                    }
                }
            }
        }
        var var29: Bool;
        if (var21) {
            var var24: Array<Room> = ([] : Array<Room>);
            for (var28 in this._level.map.rooms) {
                if (var28.rType == "Exit") {
                    var24.push(var28);
                }
            }
            var29 = var24.length <= 1;
        } else {
            var29 = false;
        }
        if (var29) {
            return GetText.inlineL113(Lang.t, "Next level", null);
        }
        var langT: GetText = Lang.t;
        var var91: Rows.LevelRow2;
        if (this.destLevel == null) {
            var91 = null;
        } else {
            var get3: Rows.LevelRow2 = Data.level.byId.get(this.destLevel);
            var var98: Rows.LevelRow2 = ((cast get3 : Data.Level).transitionTo != null ? (cast ((cast get3 : Data.Level).transitionTo)) : get3);
            var91 = var98;
        }
        return langT.get(var91.name, null);
    }

    public override function minimapTracking(): Void {
        super.minimapTracking();
        if (this.destLevel != null) {
            HUD.ME.minimap.track(this, 16744448, "minimapExit2", null, null, null, this.getDestName(), null);
        } else {
            HUD.ME.minimap.track(this, 16744448, "minimapStart", null, null, null, null, null);
        }
    }

    public override function canBeActivated(by: en.Hero): Bool {
        var var20: Bool;
        if (super.canBeActivated(by) && this.destLevel != null) {
            if (by._level != null) {
                var var5: LevelMap = (by._level == null ? null : by._level.map);
                if (var5 != null) {
                    var var30: LevelMap = (by._level == null ? null : by._level.map);
                    var byCx: Int;
                    byCx = by.cx;
                    var var32: Int;
                    var32 = by.cy + 1;
                    var var56: LevelMap;
                    var var58: Int;
                    var var59: Int;
                    if ((var30.hasColl(byCx, var32)) && by.yr >= (by._level == null ? null : by._level.map).getGroundYr(by.cx, by.cy, by.xr, by.yr) && by.dy == 0.0) {
                        var20 = true;
                    } else {
                        if (!by.ignoreSlopes && Math.abs(by.dy) < 0.1) {
                            if (by._level == null) {
                                var56 = null;
                            } else {
                                var56 = by._level.map;
                            }
                            var58 = by.cx;
                            var59 = by.cy;
                            var20 = var58 >= 0 && var58 < var56.wid && var59 >= 0 && var59 < var56.hei && var56.collisions[var58 + var59 * var56.wid] & 512 != 0;
                        } else {
                            var20 = false;
                        }
                    }
                } else {
                    var20 = false;
                }
            } else {
                var20 = false;
            }
        } else {
            var20 = false;
        }
        var var89: Bool;
        if (var20 && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo")) {
            var89 = this._level.game.isBossRush() && this._level.map.id != "BossRushHUB" && this._level.game.bossRush.hasBossRemaining(null);
        } else {
            return false;
        }
        return !var89;
    }

    public override function onFocus(): Void {
        if (this.destLevel == null) {
            return;
        }
        super.onFocus();
        var e: LightTip = super.createLightTip(null);
        e.addActivate(GetText.inlineL113(Lang.t, "Sortir", null), null, null);
        if (this.explorationIncentive && this._level.game.user.tutorial.dones.get("explorationBonusIncentive") != true) {
            var msgBox: ModalPopUp = new ModalPopUp();
            msgBox.text(GetText.inlineL113(Lang.t, "Incentivized biomes || Incentive door desc", null), 16774541, true);
            var get2: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("ExplorationBonusIncentiveLevelRand");
            msgBox.icon(Assets.truelleIcons.sub(get2.tile.x * get2.tile.size, get2.tile.y * get2.tile.size, get2.tile.size, get2.tile.size));
            msgBox.text("", null);
            msgBox.text(GetText.inlineL113(Lang.t, "You have visited this next biome way less than the other available from the current one.", null), null);
            msgBox.text(GetText.inlineL113(Lang.t, "Visiting it will provide a bonus to cells and gold drop.", null), null);
            this._level.game.user.tutorial.complete("explorationBonusIncentive", true);
        }
        if (this.cursed && this._level.game.user.tutorial.dones.get("seenCursedLevel") != true) {
            var msgBox1: ModalPopUp = new ModalPopUp();
            msgBox1.text(GetText.inlineL113(Lang.t, "U35_CURSED_LEVEL_POPUP_TITLE - Cursed Level", null), 16774541, true);
            var get3: { @:optional var color: Null<Int>; @:optional var comment: String; @:optional var id: String; @:optional var tile: Rows.ItemRowIcon; @:optional var value0: Dynamic; @:optional var value1: Dynamic; } = Data.truelle.byId.get("CursedMobs");
            msgBox1.icon(Assets.truelleIcons.sub(get3.tile.x * get3.tile.size, get3.tile.y * get3.tile.size, get3.tile.size, get3.tile.size));
            msgBox1.text("", null);
            msgBox1.text(GetText.inlineL113(Lang.t, "U35_CURSED_LEVEL_POPUP_LINE1 - This level is cursed!", null), null);
            msgBox1.text(GetText.inlineL113(Lang.t, "U35_CURSED_LEVEL_POPUP_LINE2 - Cursed mobs will appear in it.", null), null);
            this._level.game.user.tutorial.complete("seenCursedLevel", true);
        }
    }

    public override function onActivate(by: en.Hero, lp: Bool): Void {
        super.onActivate(by, lp);
        if (by.inventory.hasItem("ASP_Damned")) {
            var inf: Rows.ItemRow2 = Data.item.byId.get("ASP_Damned");
            var propsCount: Null<Int> = inf.props.count;
            var var14: libs.Rand = null;
            var var79: Bool = false;
            var count: Float;
            if (propsCount == null) {
                count = 0.0;
            } else {
                var typeof2: Type.ValueType;
                typeof2 = Type.typeof(propsCount);
                switch (typeof2) {
                    case TInt, TFloat:
                    count = cast(propsCount, Float);
                    case TBool:
                    count = (cast(propsCount, Bool) == true ? 1.0 : 0.0);
                    case TClass(Array):
                    var var26: Array<Float>;
                    var26 = cast cast propsCount;
                    if (var26.length == 1) {
                        if (var79 || Cdb.NO_RANDOM) {
                            count = var26[0];
                        } else {
                            var var93: Float = var26[0];
                            var var30: Float;
                            if (var14 == null) {
                                var30 = 0.9 + Math.random() * 0.20000000000000007;
                            } else {
                                var30 = 0.9 + var14.rand() * 0.20000000000000007;
                            }
                            var var115: Float;
                            var115 = var93 * var30;
                            var var128: Float = (Type.typeof(var26[0]) == Type.ValueType.TInt ? Std.int((var115 > 0.0 ? var115 + 0.5 : (var115 < 0.0 ? var115 - 0.5 : 0.0))) : var115);
                            count = var128;
                        }
                    } else {
                        if (var79) {
                            count = (var26[0] + var26[1]) * 0.5;
                        } else {
                            if (var14 == null) {
                                var var146: Float;
                                var146 = var26[0];
                                var var152: Float = var26[1];
                                count = var146 + Math.random() * (var152 - var146);
                            } else {
                                var var162: Float;
                                var162 = var26[0];
                                count = var162 + var14.rand() * (var26[1] - var162);
                            }
                        }
                    }
                    case TClass(String):
                    count = cast(Std.parseInt("0x" + (propsCount == null ? null : Std.string(propsCount)).substr(1, 999)), Int);
                    default:
                    count = 0.0;
                }
            }
            this._level.game.cursedChestsSpawnMul = Std.int(count);
        }
        var dlcId: String = (cast Data.level.byId.get(this.destLevel) : Rows.LevelRow2).dlc;
        var var263: Bool;
        if (dlcId != null) {
            var enumFromCdbId: tool.DLCId = tool.DLC.getEnumFromCdbId(dlcId);
            tool.DLC.installMaskCacheDirty = true;
            if (tool.DLC.installMaskCacheDirty) {
                var var206: Int;
                var206 = 0;
                var var207: Int;
                var207 = 1;
                for (var49 in Type.allEnums(tool.DLCId)) {
                    if (Api.isDlcInstalled(tool.DLC.getSteamId(var49))) {
                        var206 = var206 | var207;
                    }
                    var207 = var207 << 1;
                }
                tool.DLC.installMask = var206;
                tool.DLC.installMaskCacheDirty = false;
            }
            var var205: Bool;
            switch (enumFromCdbId) {
                case RiseOfTheGiant:
                var205 = tool.DLC.installMask & 1 != 0;
                case BadSeed:
                var205 = tool.DLC.installMask & 2 != 0;
                case FatalFalls:
                var205 = tool.DLC.installMask & 4 != 0;
                case TheQueenAndTheSea:
                var205 = tool.DLC.installMask & 8 != 0;
                case Purple:
                var205 = tool.DLC.installMask & 16 != 0;
            }
            var var247: Bool;
            if (var205) {
                var247 = true;
            } else {
                var get2: String;
                get2 = Lang.t.get("Nécessite le DLC ::dlcName::", { _dlcName: tool.DLC.getDLCName(enumFromCdbId) });
                var get3: String;
                get3 = Lang.t.get("Aller sur la boutique || PC terminology for Shop", null);
                var var255: pr.Game;
                var255 = pr.Game.ME;
                if (var255 != null && tool.DLC.canShowStore()) {
                    var255.modalPause();
                    new Confirmation(null, get2, () -> {
                        var255.resume();
                        tool.DLC.showStore(enumFromCdbId);
                        return;
                    }, () -> var255.resume(), get3, Lang.t.get("Annuler", null), null);
                } else {
                    super.popError(get2, null);
                }
                var247 = false;
            }
            var263 = !var247;
        } else {
            var263 = false;
        }
        if (var263) {
            return;
        }
        if (this.locked) {
            this.launchClosedDoorCine(by);
        } else {
            if (this.destLevel != null) {
                if (this._level.map.infos.group == 1 && this._level.map.infos.nextLevels != null) {
                    var dataGameTimePerLevel: Array<{ var id: String; var t: Float; }>;
                    dataGameTimePerLevel = cast this._level.game.data.gameTimePerLevel;
                    var lastMainLevel: { var id: String; var t: Float; };
                    lastMainLevel = dataGameTimePerLevel[dataGameTimePerLevel.length - 1];
                    if (lastMainLevel != null) {
                        var lastMainLevelInfo: Rows.LevelRow2;
                        lastMainLevelInfo = Data.level.byId.get(lastMainLevel.id);
                        var var291: Float;
                        var291 = 0.1 / lastMainLevelInfo.nextLevels.length;
                        var nextLevels = lastMainLevelInfo.nextLevels;
                        var index: Int = 0;
                        while (index < nextLevels.length) {
                            var levelTransition = nextLevels[index++];
                            if ((cast levelTransition : Data.Level_nextLevels).level.nextLevels == null) {
                                continue;
                            }
                            var subLevels = (cast levelTransition : Data.Level_nextLevels).level.nextLevels;
                            var subIndex: Int = 0;
                            while (subIndex < subLevels.length) {
                                var l = subLevels[subIndex++];
                                var var75: User = (this._level == null ? null : this._level.game.user);
                                var userStatsIncentivizedBiomesStats: haxe.Constraints.IMap<String, Float>;
                                userStatsIncentivizedBiomesStats = cast var75.userStats.incentivizedBiomesStats;
                                var lLevel: String;
                                lLevel = l.level;
                                var var312: User = (this._level == null ? null : this._level.game.user);
                                var cur: Float = (cast var312.userStats.incentivizedBiomesStats : haxe.Constraints.IMap<String, Float>).get(l.level);
                                var var321: Float = cur + (l.level == this.destLevel ? var291 : -var291);
                                var clamped: Float = libs.MLib.fclamp(var321, 0.0, 1.0);
                                userStatsIncentivizedBiomesStats.set(lLevel, clamped);
                            }
                        }
                    }
                }
                by.cancelMainSkills(null);
                by.cancelVelocities();
                this.startExitCinematic(by);
            }
        }
    }

    public function launchClosedDoorCine(by: en.Hero): Void {
        new ClassicDiscreetDoor(by, this, null);
    }

    public function startExitCinematic(hero: en.Hero): Void {
    }

    public override function postUpdate(): Void {
        super.postUpdate();
        if (this.twitchIcon != null) {
            var twitchIcon2: HSprite = this.twitchIcon;
            var headX: Float = super.get_headX();
            var headY: Float = super.get_headY();
            twitchIcon2.x = headX;
            twitchIcon2.y = headY;
            var s: Float = 2.0;
            if (!this.cd._hasSetF(895483904, 0.5 * this.cd.baseFps, false)) {
                var twitchIcon3: HSprite;
                twitchIcon3 = this.twitchIcon;
                var var47: Float;
                var47 = s + 0.8;
                twitchIcon3.scaleX = var47;
                twitchIcon3.scaleY = var47;
            }
            var twitchIcon4: HSprite = this.twitchIcon;
            twitchIcon4.scaleX += ((s - this.twitchIcon.scaleX) * 0.3);
            var twitchIcon5: HSprite = this.twitchIcon;
            twitchIcon5.scaleY += ((s - this.twitchIcon.scaleY) * 0.3);
        }
        if (this.aboveIcon != null) {
            var aboveIcon2: h2d.Bitmap = this.aboveIcon;
            var var75: Float = super.get_headY() + 3.0 * Math.cos(pr.Game.ME.ftime * 0.05);
            aboveIcon2.y = var75;
        }
    }

    public override function fixedUpdate(): Void {
        super.fixedUpdate();
        if (this._level.game.data._twitchMode && this.destLevel != null) {
            if (this.twitchIcon == null && tool.vote.NextLevel.isRunning()) {
                var var9: Null<Int>;
                var9 = 0;
                var var11: Null<Float>;
                var11 = 0.5;
                var var12: Null<Float>;
                var12 = 0.5;
                if (var12 == null) {
                    var12 = 0.0;
                }
                if (var11 == null) {
                    var11 = 0.0;
                }
                if (var9 == null) {
                    var9 = 0;
                }
                var hSprite: HSprite;
                hSprite = new HSprite(Assets.gameElements, "ok", var9);
                if (null != null) {
                    null.addChild(hSprite);
                }
                var pivot2: SpritePivot;
                pivot2 = hSprite.pivot;
                pivot2.centerFactorX = cast(var11, Float);
                pivot2.centerFactorY = cast(var12, Float);
                pivot2.usingFactor = true;
                pivot2.isUndefined = false;
                if (null != null) {
                    hSprite.smooth = null;
                }
                this.twitchIcon = hSprite;
                this._level.scroller.addChildAt(this.twitchIcon, Const.DP_CTX_UI);
            }
            if (this.twitchIcon != null && !tool.vote.NextLevel.isRunning()) {
                var twitchIcon2: HSprite;
                twitchIcon2 = this.twitchIcon;
                if (twitchIcon2 != null && twitchIcon2.parent != null) {
                    twitchIcon2.parent.removeChild(twitchIcon2);
                }
                this.twitchIcon = null;
            }
            if (this.twitchIcon != null) {
                if (tool.vote.NextLevel.isBestLevelId(this.destLevel)) {
                    var twitchIcon3: HSprite;
                    twitchIcon3 = this.twitchIcon;
                                        twitchIcon3.set(null, "ok");
                } else {
                    var twitchIcon4: HSprite;
                    twitchIcon4 = this.twitchIcon;
                                        twitchIcon4.set(null, "affectNoPower");
                }
            }
        }
        var var57: Bool;
        if (!this.locked && (!this._level.game.isTraining() || this._level.map.id == "TrainingDojo") && (!this._level.game.isBossRush() || this._level.map.id == "BossRushHUB" || !this._level.game.bossRush.hasBossRemaining(null))) {
            var57 = false;
        } else {
            var gameHero: en.Hero = this._level.game.hero;
            var var247: Float;
            if (gameHero == null) {
                var247 = 99999.0;
            } else {
                var var248: Float;
                if (gameHero == null) {
                    var248 = 99999.0;
                } else {
                    var var255: Float;
                    var255 = this.cx + this.xr - (gameHero.cx + gameHero.xr);
                    var var268: Float;
                    var268 = this.cy + this.yr - 0.020833333333333332 * this.hei - (gameHero.cy + gameHero.yr - 0.020833333333333332 * gameHero.hei);
                    var248 = var255 * var255 + var268 * var268;
                }
                var247 = Math.sqrt(var248);
            }
            var57 = var247 <= 10.0;
        }
        if (var57 && !this.cd._hasSetF(901775360, 99999.0 * this.cd.baseFps, false)) {
            this.close();
        }
        if (!this.locked && this.destLevel != null) {
            super.setAffectS(31, 1.0);
        }
        if (this.permanentLT != null) {
            this.permanentLT.offY = -40.0 * this._level.scroller.scaleY;
        }
    }

    public override function getEntityCLIDS(): Array<Int> {
        return en.inter.Exit.__eclids;
    }
}
